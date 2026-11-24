local __vmf = function(...)
    local B,x,s,k,Y,r,P,_;
    local L,e,w,T,E,u,d=t(h),G;
    local h,G=a,o();
    if h==43 then
        while true do
            local o=j[e];
            if o<18 then
                if o>=9 then
                    if o>=13 then
                        if o<15 then
                            if o==14 then
                                L[M[e]]();
                            else
                                u=R[C[e]];
                                u[3][u[5]][L[V[e]]]=L[M[e]];
                            end;elseif o>=16 then
                            if o==17 then
                                e=if L[V[e]]<=C[e]then M[e]else e;
                            else
                                L[V[e]]=L[M[e]]==L[C[e]];
                            end;
                        else
                            u,E,P=V[e],C[e],M[e];
                            s=P<16384 and 7 or(P<2097152 and 14 or 21);
                            T,B=y(P,N(1,s)-1),Z(P,s);
                            local a,O=M,v:d0(T);
                            a[e]=v:d0(v:H0(2147483649,4294967295)+v:H0(2147483648,O)+(v:H0(2147483648,87)+v:H0(2147483647,(i((U(O,87)))))));
                            local a,n,J=V,v:d0(u),v:d0(T);
                            a[e]=v:d0(U(n,37)+v:H0(1195183911,4294967295)+(v:H0(3099783385,J)+v:H0(3099783385,(i(J)))));
                            C[e]=v:d0(U(v:d0(E),114)+v:H0(235243795,4294967295)+(v:H0(4059723501,114)+v:H0(4059723501,(i(114)))));
                            O,a,J=j,v:d0(B),v:d0(s);
                            O[e]=v:d0(U(a,10)+v:H0(1779278,4294967295)+(v:H0(4293188018,J)+v:H0(4293188018,(i(J)))));
                            e-=1;
                        end;elseif o>=11 then
                        if o==12 then
                            u,E={...},V[e];
                            Q(u,1,M[e],E,L);
                        else
                            u=R[C[e]];
                            L[M[e]]=u[3][u[5]][L[V[e]]];
                        end;elseif o~=10 then
                        L[M[e]]=z[e];
                    end;elseif o<4 then
                    if o<2 then
                        if o==1 then
                            u=L[C[e]];
                            L[V[e]]=f(D(u,M[e],u[F]));
                        else
                            u,E,P=V[e],M[e],C[e];
                            s=u<16384 and 7 or(u<2097152 and 14 or 21);
                            T,B=y(u,N(1,s)-1),Z(u,s);
                            local a,O=M,v:d0(E);
                            a[e]=v:d0(U(O,81)+v:H0(223402337,4294967295)+(v:H0(4071564959,O)+v:H0(4071564959,(i(O)))));
                            local a,n,J,S=V,v:d0(T),v:d0(E),v:d0(P);
                            a[e]=v:d0(U(n,106)+v:H0(1425540300,J)+(v:H0(1425540300,S)+(v:H0(2869426996,(y(J,S)))+v:H0(2869426996,(m(J,S))))));
                            C[e]=v:d0(U(v:d0(P),7)+v:H0(375692852,4294967295)+(v:H0(3919274444,7)+v:H0(3919274444,(i(7)))));
                            O,n=j,v:d0(B);
                            O[e]=v:d0(U(n,68)+v:H0(1787991444,4294967295)+(v:H0(2506975852,n)+v:H0(2506975852,(i(n)))));
                            e-=1;
                        end;elseif o==3 then
                        local a,O,n=g,V[e],C[e];
                        local J=a[1];
                        a=J[7];
                        local S=U(a[O],163112689);
                        a[O]=S;
                        a,O=J[6],S+1;
                        J=W(a,O);
                        local vB,RB;
                        if J<128 then
                            vB,RB=J,O+1;
                        else
                            S=W(a,O+1);
                            if S<128 then
                                vB,RB=J-128+S*128,O+2;
                            else
                                local gB=W(a,O+2);
                                if gB<128 then
                                    vB,RB=J-128+(S-128)*128+gB*16384,O+3;
                                else
                                    local tB=W(a,O+3);
                                    vB,RB=J-128+(S-128)*128+(gB-128)*16384+tB*2097152,O+4;
                                end;
                            end;
                        end;
                        for O=RB,RB+vB-1,1 do
                            K(a,O,(U(W(a,O),n)));
                        end;
                        V[e],C[e],M[e],j[e]=161,237,230,10;
                    else
                        L[C[e]]=L[V[e]]%M[e];
                    end;elseif o<6 then
                    if o==5 then
                        if _ then
                            for a in l,_,nil do
                                if _ then
                                    local O=_[a];
                                    if O then
                                        O[3]=O;
                                        O[4]=L[a];
                                        O[5]=4;
                                        _[a]=nil;
                                    end;
                                end;
                            end;
                        end;
                        return;
                    else
                        u=V[e]+1;
                        for a=1,M[e],1 do
                            E=y(U(C[e],a),127);
                            M[u]=U(M[u],E);
                            V[u]=U(V[u],E);
                            C[u]=U(C[u],E);
                            j[u]=U(j[u],E);
                            u+=1;
                        end;
                        j[e]=10;
                    end;elseif o<7 then
                    L[C[e]]=M[e]*L[V[e]];elseif o==8 then
                    u=R[V[e]];
                    u[3][u[5]]=L[M[e]];
                else
                    u=C[e];
                    E,P,s=L[u],L[u+1],L[u+2];
                    L[u]=E(P,s);
                end;elseif o<27 then
                if o<22 then
                    if o>=20 then
                        if o~=21 then
                            L[V[e]]=v[M[e]];
                        else
                            L[M[e]]=L[C[e]](H[e]);
                        end;elseif o==19 then
                        L[C[e]]=L[V[e]];
                    else
                        L[M[e]]=not L[V[e]];
                    end;elseif o>=24 then
                    if o>=25 then
                        if o~=26 then
                            L[M[e]](L[C[e]]);
                        else
                            L[V[e]]=M[e];
                        end;
                    else
                        e=V[e];
                    end;elseif o~=23 then
                    e=L[V[e]];
                else
                    u=R[V[e]];
                    L[M[e]]=u[3][u[5]];
                end;elseif o<31 then
                if o>=29 then
                    if o==30 then
                        L[M[e]]=L[C[e]]+V[e];
                    else
                        e=if L[V[e]]then M[e]else C[e];
                    end;elseif o==28 then
                    u,E,P=C[e],{...},V[e];
                    Q(E,1,u-1,P,L);
                    L[P+u-1]=f(q(u,...));
                else
                    u,E,P=M[e],C[e],V[e];
                    s=E<16384 and 7 or(E<2097152 and 14 or 21);
                    T,B=y(E,N(1,s)-1),Z(E,s);
                    local q,a,O=M,v:d0(u),v:d0(E);
                    q[e]=v:d0(U(a,6)+v:H0(1196699960,4294967295)+(v:H0(3098267336,O)+v:H0(3098267336,(i(O)))));
                    O,a,q=V,v:d0(P),v:d0(T);
                    O[e]=v:d0(U(a,117)+v:H0(1516861425,4294967295)+(v:H0(2778105871,q)+v:H0(2778105871,(i(q)))));
                    a,O=C,v:d0(T);
                    a[e]=v:d0(v:H0(2147483649,4294967295)+v:H0(2147483648,O)+(v:H0(2147483648,106)+v:H0(2147483647,(i((U(O,106)))))));
                    a,O,q=j,v:d0(B),v:d0(T);
                    a[e]=v:d0(U(O,53)+v:H0(1305409224,4294967295)+(v:H0(2989558072,q)+v:H0(2989558072,(i(q)))));
                    e-=1;
                end;
            else
                local q=e;
                if o<33 then
                    if o==32 then
                        L[M[q]]=L[C[q]](L[V[q]]);
                    else
                        L[C[q]]=L[M[q]]==V[q];
                    end;elseif o<34 then
                    u=z[q];
                    local a,O=X[q],R;
                    local n=a and#a/2 or 0;
                    local J,S=n>0 and{};
                    if J then
                        S=_;
                        for vB=1,n,1 do
                            local n=(vB-1)*2;
                            local RB,gB=a[n+2],a[n+1];
                            if RB==2 then
                                S=if not S then{}else S;
                                local a,n=S[gB];
                                if not a then
                                    a={[5]=gB,[3]=L};
                                    S[gB]=a;
                                    n=a;
                                else
                                    n=a;
                                end;
                                J[vB]=n;elseif RB==1 then
                                J[vB]=L[gB];elseif RB==0 then
                                J[vB]={[5]=gB,[3]=L};elseif RB==3 then
                                J[vB]=O[gB];
                            end;
                        end;
                    else
                        S=_;
                    end;
                    P=v[u[3]](v,nil,J,u);
                    b(P,G);
                    L[V[q]]=P;
                    E,_=J,S;elseif o~=35 then
                    h,e=M[q],V[q]+1;
                    break;
                else
                    if _ then
                        for o in l,_,nil do
                            if _ then
                                local a=_[o];
                                if a then
                                    a[3]=a;
                                    a[4]=L[o];
                                    a[5]=4;
                                    _[o]=nil;
                                end;
                            end;
                        end;
                    end;
                    return L[M[q]];
                end;
            end;
            e+=1;
        end;
    end;
    if h==15 then
        while true do
            local o=j[e];
            if o>=40 then
                if o>=60 then
                    if o<70 then
                        if o>=65 then
                            if o>=67 then
                                if o<68 then
                                    e=L[C[e]];elseif o==69 then
                                    L[C[e]]=L[V[e]]%X[e];
                                else
                                    L[M[e]]=not L[V[e]];
                                end;elseif o==66 then
                                u,E,P=V[e],C[e],M[e];
                                s=u<2097152 and 7 or 14;
                                T,B=y(u,N(1,s)-1),Z(u,s);
                                local q,a=M,v:d0(P);
                                q[e]=v:d0(v:H0(2147483649,4294967295)+v:H0(2147483648,a)+(v:H0(2147483648,57)+v:H0(2147483647,(i((U(a,57)))))));
                                q,a=C,v:d0(E);
                                q[e]=v:d0(v:H0(2147483649,4294967295)+v:H0(2147483648,a)+(v:H0(2147483648,22)+v:H0(2147483647,(i((U(a,22)))))));
                                local a,O,n=V,v:d0(T),v:d0(u);
                                a[e]=v:d0(U(O,81)+v:H0(1232880779,4294967295)+(v:H0(3062086517,n)+v:H0(3062086517,(i(n)))));
                                a,n,q=j,v:d0(B),v:d0(E);
                                a[e]=v:d0(U(n,99)+v:H0(80222685,4294967295)+(v:H0(4214744611,q)+v:H0(4214744611,(i(q)))));
                                e-=1;
                            end;elseif o>=62 then
                            if o<63 then
                                e=if L[M[e]]then C[e]else V[e];elseif o~=64 then
                                L[V[e]]=L[C[e]]==L[M[e]];
                            else
                                L[M[e]]=L[C[e]]-L[V[e]];
                            end;elseif o==61 then
                            L[C[e]][L[V[e]]]=L[M[e]];
                        else
                            u=R[C[e]];
                            u[3][u[5]][L[M[e]]]=L[V[e]];
                        end;elseif o<75 then
                        if o>=72 then
                            if o>=73 then
                                if o==74 then
                                    L[M[e]]();
                                else
                                    L[C[e]]=g;
                                end;
                            else
                                L[V[e]]=M[e]-L[C[e]];
                            end;elseif o~=71 then
                            L[V[e]]=U(L[M[e]],L[C[e]]);
                        else
                            L[M[e]]=z[e];
                        end;elseif o<78 then
                        if o>=76 then
                            if o==77 then
                                r,w,Y,k=k[5],k[7],k[6],k[8];
                            else
                                local q=C[e];
                                if _ then
                                    local a=_[q];
                                    if a then
                                        a[3]=a;
                                        a[4]=L[q];
                                        a[5]=4;
                                        _[q]=nil;
                                    end;
                                end;
                            end;
                        else
                            L[M[e]]=t(V[e]);
                        end;elseif o<79 then
                        L[C[e]]=M[e];elseif o==80 then
                        u=R[V[e]];
                        u[3][u[5]]=L[M[e]];
                    else
                        e=if L[M[e]]<=C[e]then V[e]else e;
                    end;elseif o>=50 then
                    if o>=55 then
                        if o>=57 then
                            if o<58 then
                                u,E,P,s=V[e],r();
                                if E then
                                    L[u+1]=P;
                                    L[u+2]=s;
                                    e=M[e];
                                end;elseif o~=59 then
                                L[M[e]]=L[C[e]];
                            else
                                k,u,E={[7]=w,[5]=r,[8]=k,[6]=Y},V[e],p(I);
                                E(v,L[u],L[u+1],L[u+2]);
                                e,r=M[e],E;
                            end;elseif o~=56 then
                            L[M[e]][z[e]]=L[V[e]];
                        else
                            u,E,P=V[e],C[e],M[e];
                            s=u<16384 and 7 or(u<2097152 and 14 or 21);
                            T,B=y(u,N(1,s)-1),Z(u,s);
                            local q,a,O=M,v:d0(P),v:d0(E);
                            q[e]=v:d0(U(a,81)+v:H0(2298185313,4294967295)+(v:H0(1996781983,O)+v:H0(1996781983,(i(O)))));
                            O,a,q=C,v:d0(E),v:d0(T);
                            O[e]=v:d0(U(a,108)+v:H0(151319770,4294967295)+(v:H0(4143647526,q)+v:H0(4143647526,(i(q)))));
                            q,O=V,v:d0(T);
                            q[e]=v:d0(v:H0(2147483649,4294967295)+v:H0(2147483648,O)+(v:H0(2147483648,70)+v:H0(2147483647,(i((U(O,70)))))));
                            q,O=j,v:d0(B);
                            q[e]=v:d0(U(O,49)+v:H0(104216960,4294967295)+(v:H0(4190750336,O)+v:H0(4190750336,(i(O)))));
                            e-=1;
                        end;elseif o>=52 then
                        if o>=53 then
                            if o==54 then
                                L[M[e]](L[C[e]]);
                            else
                                L[M[e]]=L[C[e]]-V[e];
                            end;
                        else
                            L[M[e]]=L[V[e]](L[C[e]]);
                        end;elseif o~=51 then
                        L[C[e]]=L[M[e]][L[V[e]]];
                    else
                        L[M[e]]=U(L[C[e]],V[e]);
                    end;elseif o>=45 then
                    if o>=47 then
                        if o>=48 then
                            if o==49 then
                                L[V[e]]=X[e]+z[e];
                            else
                                e=V[e];
                            end;
                        else
                            L[C[e]]=M[e];
                            L[C[e+1]]=M[e+1];
                            e+=1;
                        end;elseif o==46 then
                        local q,a,O=g,M[e],C[e];
                        local n=q[1];
                        q=n[7];
                        local J=U(q[a],163112689);
                        q[a]=J;
                        q,a=n[6],J+1;
                        J=W(q,a);
                        local S,vB;
                        if J<128 then
                            S,vB=J,a+1;
                        else
                            n=W(q,a+1);
                            if n<128 then
                                S,vB=J-128+n*128,a+2;
                            else
                                local RB=W(q,a+2);
                                if RB<128 then
                                    S,vB=J-128+(n-128)*128+RB*16384,a+3;
                                else
                                    local gB=W(q,a+3);
                                    S,vB=J-128+(n-128)*128+(RB-128)*16384+gB*2097152,a+4;
                                end;
                            end;
                        end;
                        for a=vB,vB+S-1,1 do
                            K(q,a,(U(W(q,a),O)));
                        end;
                        M[e],C[e],V[e],j[e]=65,57,152,65;
                    else
                        L[M[e]]=L[V[e]]<=C[e];
                    end;elseif o>=42 then
                    if o<43 then
                        L[M[e]]=L[V[e]](D(L[C[e]],1,L[C[e]][F]));elseif o==44 then
                        L[M[e]]=L[C[e]]==V[e];
                    else
                        L[M[e]]=L[V[e]][C[e]];
                    end;elseif o==41 then
                    L[M[e]]=v[C[e]];
                else
                    u,E,P=C[e],M[e],V[e];
                    s=L[u];
                    Q(L,u+1,u+E,P+1,s);
                end;elseif o>=20 then
                if o<30 then
                    if o<25 then
                        if o<22 then
                            if o~=21 then
                                L[M[e]]=L[V[e]]%C[e];
                            else
                                L[M[e]]=L[V[e]]<C[e];
                            end;elseif o>=23 then
                            if o~=24 then
                                L[V[e]](L[C[e]],X[e]);
                            else
                                L[M[e]]={};
                            end;
                        else
                            u=V[e]+1;
                            for q=1,M[e],1 do
                                E=y(U(C[e],q),127);
                                M[u]=U(M[u],E);
                                C[u]=U(C[u],E);
                                V[u]=U(V[u],E);
                                j[u]=U(j[u],E);
                                u+=1;
                            end;
                            j[e]=65;
                        end;elseif o>=27 then
                        if o>=28 then
                            if o~=29 then
                                for q=C[e],M[e],1 do
                                    L[q]=nil;
                                end;
                            else
                                L[M[e]]=R[V[e]];
                            end;
                        else
                            L[V[e]]=L[M[e]]+L[C[e]];
                        end;elseif o==26 then
                        L[V[e]][C[e]]=L[M[e]];
                    else
                        L[M[e]]=L[V[e]]>=L[C[e]];
                    end;elseif o<35 then
                    if o<32 then
                        if o==31 then
                            if _ then
                                for q in l,_,nil do
                                    if _ then
                                        local a=_[q];
                                        if a then
                                            a[3]=a;
                                            a[4]=L[q];
                                            a[5]=4;
                                            _[q]=nil;
                                        end;
                                    end;
                                end;
                            end;
                            return;
                        else
                            L[M[e]]=L[C[e]]();
                        end;elseif o<33 then
                        u,E,P=V[e],M[e],C[e];
                        s=E<2097152 and 7 or 14;
                        T,B=y(E,N(1,s)-1),Z(E,s);
                        local q,a=M,v:d0(T);
                        q[e]=v:d0(v:H0(2526772657,a)+v:H0(2526772657,50)+(v:H0(3536389278,(y(a,50)))+v:H0(1768194640,(U(a,50)))));
                        local O,n,J=C,v:d0(P),v:d0(B);
                        O[e]=v:d0(U(n,99)+v:H0(152720478,4294967295)+(v:H0(4142246818,J)+v:H0(4142246818,(i(J)))));
                        a,J,O=V,v:d0(u),v:d0(s);
                        a[e]=v:d0(U(J,74)+v:H0(971064072,4294967295)+(v:H0(3323903224,O)+v:H0(3323903224,(i(O)))));
                        q,O,J=j,v:d0(B),v:d0(e);
                        q[e]=v:d0(U(O,86)+v:H0(523176843,4294967295)+(v:H0(3771790453,J)+v:H0(3771790453,(i(J)))));
                        e-=1;elseif o~=34 then
                        u=C[e];
                        E,P,s=L[u],L[u+1],L[u+2];
                        L[u]=E(P,s);
                    else
                        L[M[e]]=L[V[e]][z[e]];
                    end;elseif o<37 then
                    if o~=36 then
                        L[C[e]]=L[V[e]]+M[e];
                    else
                        L[C[e]]=#L[M[e]];
                    end;elseif o<38 then
                    u,E=C[e],M[e];
                    P={[F]=E-u+1};
                    Q(L,u,E,1,P);
                    L[V[e]]=P;elseif o~=39 then
                    L[V[e]]=M[e]*L[C[e]];
                else
                    L[V[e]]=L[C[e]]<=L[M[e]];
                end;elseif o<10 then
                if o<5 then
                    local q=e;
                    if o<2 then
                        if o~=1 then
                            u,E=C[q],L[M[q]];
                            L[u+1]=E;
                            L[u]=E[H[q]];
                        else
                            u=R[M[q]];
                            L[C[q]]=u[3][u[5]];
                        end;elseif o<3 then
                        u,E,P=M[q],C[q],V[q];
                        s,T,B=u+P-1,u+E,f(L[u](D(L,u+1,u+E)));
                        Q(B,1,P,u,L);elseif o~=4 then
                        h,e=M[q],V[q]+1;
                        break;
                    else
                        L[V[q]]=L[M[q]]/C[q];
                    end;elseif o<7 then
                    if o~=6 then
                        L[V[e]]=L[M[e]](z[e]);
                    else
                        u,E,P=M[e],C[e],V[e];
                        s=u+E;
                        L[u]=f(L[u](D(L,u+1,s)));
                    end;elseif o>=8 then
                    if o==9 then
                        u,E,P=C[e],V[e],M[e];
                        s=u<2097152 and 7 or 14;
                        T,B=y(u,N(1,s)-1),Z(u,s);
                        local q,a=M,v:d0(P);
                        q[e]=v:d0(U(a,100)+v:H0(835669082,4294967295)+(v:H0(3459298214,a)+v:H0(3459298214,(i(a)))));
                        local q,O,n=C,v:d0(T),v:d0(E);
                        q[e]=v:d0(U(O,63)+v:H0(1010238354,4294967295)+(v:H0(3284728942,n)+v:H0(3284728942,(i(n)))));
                        n,a=V,v:d0(E);
                        n[e]=v:d0(v:H0(2147483649,4294967295)+v:H0(2147483648,a)+(v:H0(2147483648,63)+v:H0(2147483647,(i((U(a,63)))))));
                        n,q,O=j,v:d0(B),v:d0(e);
                        n[e]=v:d0(U(q,41)+v:H0(438978937,4294967295)+(v:H0(3855988359,O)+v:H0(3855988359,(i(O)))));
                        e-=1;
                    else
                        u=R[M[e]];
                        u[3][u[5]]=z[e];
                    end;
                else
                    L[M[e]](L[V[e]],L[C[e]]);
                end;elseif o>=15 then
                if o>=17 then
                    if o>=18 then
                        if o==19 then
                            u=R[C[e]];
                            u[3][u[5]][H[e]]=L[M[e]];
                        else
                            e=if L[V[e]]==M[e]then C[e]else e;
                        end;
                    else
                        u=R[V[e]];
                        L[M[e]]=u[3][u[5]][L[C[e]]];
                    end;elseif o~=16 then
                    u,E,P=C[e],V[e],M[e];
                    s,T=L[u],u+E;
                    B=L[T];
                    Q(L,u+1,T-1,P+1,s);
                    Q(B,1,B.n,P+E,s);
                else
                    if _ then
                        for q in l,_,nil do
                            if _ then
                                local a=_[q];
                                if a then
                                    a[3]=a;
                                    a[4]=L[q];
                                    a[5]=4;
                                    _[q]=nil;
                                end;
                            end;
                        end;
                    end;
                    return H[e];
                end;elseif o<12 then
                if o~=11 then
                    u,E,P=C[e],M[e],V[e];
                    s=u<16384 and 7 or(u<2097152 and 14 or 21);
                    T,B=y(u,N(1,s)-1),Z(u,s);
                    local q,a,O=M,v:d0(E),v:d0(e);
                    q[e]=v:d0(U(a,39)+v:H0(2963075070,4294967295)+(v:H0(1331892226,O)+v:H0(1331892226,(i(O)))));
                    a,q=C,v:d0(T);
                    a[e]=v:d0(v:H0(440281964,q)+v:H0(440281964,58)+(v:H0(3414403368,(m(58,q)))+v:H0(440281965,(U(q,58)))));
                    O,q,a=V,v:d0(P),v:d0(T);
                    O[e]=v:d0(U(q,13)+v:H0(322200936,4294967295)+(v:H0(3972766360,a)+v:H0(3972766360,(i(a)))));
                    j[e]=v:d0(U(v:d0(B),18)+v:H0(1071772708,4294967295)+(v:H0(3223194588,18)+v:H0(3223194588,(i(18)))));
                    e-=1;
                else
                    u,E,P=V[e],C[e],M[e];
                    s,T=u+P-1,u+E;
                    B=L[T];
                    x=B[F];
                    B[F]=E+x-1;
                    Q(B,1,x,E,B);
                    Q(L,u+1,T-1,1,B);
                    d=f(L[u](D(B,1,B[F])));
                    Q(d,1,P,u,L);
                end;elseif o>=13 then
                if o==14 then
                    u,E,P=V[e],M[e],C[e];
                    s=E<16384 and 7 or(E<2097152 and 14 or 21);
                    T,B=y(E,N(1,s)-1),Z(E,s);
                    local o,q,a=M,v:d0(T),v:d0(E);
                    o[e]=v:d0(U(q,47)+v:H0(45709036,4294967295)+(v:H0(4249258260,a)+v:H0(4249258260,(i(a)))));
                    o,a,q=C,v:d0(P),v:d0(B);
                    o[e]=v:d0(U(a,125)+v:H0(518690575,4294967295)+(v:H0(3776276721,q)+v:H0(3776276721,(i(q)))));
                    local o,a,O,n=V,v:d0(u),v:d0(e),v:d0(P);
                    o[e]=v:d0(U(a,47)+v:H0(2147483648,O)+(v:H0(2147483648,n)+v:H0(2147483648,(U(n,O)))));
                    a,q,o=j,v:d0(B),v:d0(T);
                    a[e]=v:d0(U(q,84)+v:H0(590600743,4294967295)+(v:H0(3704366553,o)+v:H0(3704366553,(i(o)))));
                    e-=1;
                else
                    u=z[e];
                    local o,q=H[e],R;
                    local H=o and#o/2 or 0;
                    local a,O=H>0 and{};
                    if a then
                        O=_;
                        for n=1,H,1 do
                            local H=(n-1)*2;
                            local J,S=o[H+2],o[H+1];
                            if J==2 then
                                O=if not O then{}else O;
                                local o,H=O[S];
                                if not o then
                                    o={[5]=S,[3]=L};
                                    O[S]=o;
                                    H=o;
                                else
                                    H=o;
                                end;
                                a[n]=H;elseif J==1 then
                                a[n]=L[S];elseif J==0 then
                                a[n]={[5]=S,[3]=L};elseif J==3 then
                                a[n]=q[S];
                            end;
                        end;
                    else
                        O=_;
                    end;
                    P=v[u[3]](v,nil,a,u);
                    b(P,G);
                    L[M[e]]=P;
                    E,_=a,O;
                end;
            else
                L[M[e]]=L[V[e]]*C[e];
            end;
            e+=1;
        end;
    end;
    if h==40 then
        while true do
            local o=V[e];
            if o<44 then
                if o>=22 then
                    if o>=33 then
                        if o<38 then
                            if o<35 then
                                if o==34 then
                                    e=if L[j[e]]<=C[e]then M[e]else e;
                                else
                                    L[C[e]]=Z(L[M[e]],j[e]);
                                end;elseif o>=36 then
                                if o~=37 then
                                    L[C[e]]=y(L[j[e]],X[e]);
                                else
                                    L[j[e]]=L[C[e]]==L[M[e]];
                                end;
                            else
                                L[M[e]][C[e]]=L[j[e]];
                            end;elseif o<41 then
                            if o>=39 then
                                if o==40 then
                                    L[M[e]]=L[C[e]]+L[j[e]];
                                else
                                    L[j[e]]=L[M[e]]%C[e];
                                end;
                            else
                                L[M[e]]=j[e]+L[C[e]];
                            end;elseif o>=42 then
                            if o==43 then
                                L[C[e]]=L[j[e]]>=X[e];
                            else
                                L[M[e]]=m(L[C[e]],c[e]);
                            end;
                        else
                            L[C[e]]=y(c[e],X[e]);
                        end;elseif o<27 then
                        if o>=24 then
                            if o>=25 then
                                if o==26 then
                                    u,E,P=C[e],j[e],M[e];
                                    s=P<2097152 and 7 or 14;
                                    T,B=y(P,N(1,s)-1),Z(P,s);
                                    local q,H=M,v:d0(T);
                                    q[e]=v:d0(v:H0(2147483649,4294967295)+v:H0(2147483648,H)+(v:H0(2147483648,85)+v:H0(2147483647,(i((U(H,85)))))));
                                    q,H=C,v:d0(u);
                                    q[e]=v:d0(U(H,19)+v:H0(1860333285,4294967295)+(v:H0(2434634011,H)+v:H0(2434634011,(i(H)))));
                                    local H,a,O,n=j,v:d0(E),v:d0(e),v:d0(B);
                                    H[e]=v:d0(U(a,97)+v:H0(2147483648,O)+(v:H0(2147483648,n)+v:H0(2147483648,(U(n,O)))));
                                    q,a=V,v:d0(B);
                                    q[e]=v:d0(v:H0(2147483649,4294967295)+v:H0(2147483648,a)+(v:H0(2147483648,20)+v:H0(2147483647,(i((U(a,20)))))));
                                    e-=1;
                                else
                                    L[C[e]]=M[e];
                                end;
                            else
                                local q,H,a=M[e],L[C[e]],L[j[e]];
                                local O,n=y(H,4294967295),y(a,4294967295);
                                local H,a,J,S=y(O,65535),Z(O,16),y(n,65535),Z(n,16);
                                L[q]=y(H*J+N(y(H*S+a*J,65535),16),4294967295)%4294967296;
                            end;elseif o==23 then
                            L[C[e]]=v[X[e]];
                        else
                            u=R[j[e]];
                            u[3][u[5]]=L[M[e]];
                        end;elseif o>=30 then
                        if o<31 then
                            u=R[j[e]];
                            L[C[e]]=u[3][u[5]][L[M[e]]];elseif o~=32 then
                            L[M[e]]=L[C[e]]>j[e];
                        else
                            L[M[e]][L[C[e]]]=L[j[e]];
                        end;elseif o>=28 then
                        if o~=29 then
                            if _ then
                                for q in l,_,nil do
                                    if _ then
                                        local H=_[q];
                                        if H then
                                            H[3]=H;
                                            H[4]=L[q];
                                            H[5]=4;
                                            _[q]=nil;
                                        end;
                                    end;
                                end;
                            end;
                            return;
                        else
                            u,E,P=j[e],C[e],M[e];
                            s,T,B=u+P-1,u+E,f(L[u](D(L,u+1,u+E)));
                            Q(B,1,P,u,L);
                        end;
                    else
                        local q,H,a=M[e],z[e],c[e];
                        local O,n=y(H,4294967295),y(a,4294967295);
                        local H,a,J,S=y(O,65535),Z(O,16),y(n,65535),Z(n,16);
                        L[q]=y(H*J+N(y(H*S+a*J,65535),16),4294967295)%4294967296;
                    end;elseif o>=11 then
                    if o>=16 then
                        if o<19 then
                            if o<17 then
                                L[j[e]]=L[C[e]]*L[M[e]];elseif o~=18 then
                                L[C[e]]=L[M[e]];
                            else
                                L[j[e]]=L[C[e]]*X[e];
                            end;elseif o>=20 then
                            if o~=21 then
                                L[C[e]]=M[e]*L[j[e]];
                            else
                                L[j[e]]=t(C[e]);
                            end;
                        else
                            L[C[e]]=X[e];
                        end;elseif o>=13 then
                        if o<14 then
                            L[M[e]]=L[C[e]][j[e]];elseif o~=15 then
                            L[M[e]]=v;
                        else
                            L[j[e]]=X[e]+z[e];
                        end;elseif o~=12 then
                        L[j[e]]=#L[M[e]];
                    else
                        e=M[e];
                    end;elseif o<5 then
                    if o<2 then
                        if o~=1 then
                            L[C[e]]=i(L[M[e]]);
                        else
                            L[j[e]]=L[C[e]]-L[M[e]];
                        end;elseif o<3 then
                        L[M[e]]=L[C[e]]==j[e];elseif o==4 then
                        u=R[M[e]];
                        L[C[e]]=u[3][u[5]];
                    else
                        L[C[e]]=j[e]%L[M[e]];
                    end;elseif o>=8 then
                    if o<9 then
                        L[C[e]]=not L[M[e]];elseif o~=10 then
                        L[M[e]]=U(L[C[e]],c[e]);
                    else
                        L[M[e]]=v[C[e]];
                    end;elseif o>=6 then
                    if o~=7 then
                        local q,H,a=g,M[e],C[e];
                        local O=q[1];
                        q=O[7];
                        local n=U(q[H],163112689);
                        q[H]=n;
                        H,q=O[6],n+1;
                        O=W(H,q);
                        local J,S;
                        if O<128 then
                            J,S=O,q+1;
                        else
                            n=W(H,q+1);
                            if n<128 then
                                J,S=O-128+n*128,q+2;
                            else
                                local vB=W(H,q+2);
                                if vB<128 then
                                    J,S=O-128+(n-128)*128+vB*16384,q+3;
                                else
                                    local RB=W(H,q+3);
                                    J,S=O-128+(n-128)*128+(vB-128)*16384+RB*2097152,q+4;
                                end;
                            end;
                        end;
                        for q=S,S+J-1,1 do
                            K(H,q,(U(W(H,q),a)));
                        end;
                        M[e],C[e],j[e],V[e]=44,193,236,84;
                    else
                        L[j[e]]=m(X[e],L[C[e]]);
                    end;
                else
                    if _ then
                        for q in l,_,nil do
                            if _ then
                                local H=_[q];
                                if H then
                                    H[3]=H;
                                    H[4]=L[q];
                                    H[5]=4;
                                    _[q]=nil;
                                end;
                            end;
                        end;
                    end;
                    return L[j[e]];
                end;elseif o<66 then
                if o<55 then
                    if o<49 then
                        if o>=46 then
                            if o<47 then
                                L[C[e]]=L[M[e]]<=L[j[e]];elseif o==48 then
                                L[M[e]]=L[j[e]]%L[C[e]];
                            else
                                u=M[e]+1;
                                for q=1,C[e],1 do
                                    E=y(U(j[e],q),127);
                                    M[u]=U(M[u],E);
                                    C[u]=U(C[u],E);
                                    j[u]=U(j[u],E);
                                    V[u]=U(V[u],E);
                                    u+=1;
                                end;
                                V[e]=84;
                            end;elseif o==45 then
                            L[j[e]]=L[M[e]]<C[e];
                        else
                            L[M[e]]=L[C[e]]+j[e];
                        end;elseif o<52 then
                        if o>=50 then
                            if o~=51 then
                                L[C[e]]=L[M[e]];
                                L[C[e+1]]=L[M[e+1]];
                                e+=1;
                            else
                                e=if L[M[e]]==C[e]then j[e]else e;
                            end;
                        else
                            L[M[e]]=j[e]-L[C[e]];
                        end;elseif o<53 then
                        L[j[e]]=L[C[e]]-M[e];
                        L[j[e+1]]=L[M[e+1]]*C[e+1];
                        L[M[e+2]]=L[C[e+2]]+L[j[e+2]];
                        e+=2;elseif o~=54 then
                        L[M[e]]=L[j[e]](z[e]);
                    else
                        L[j[e]]={};
                    end;elseif o<60 then
                    if o>=57 then
                        if o>=58 then
                            if o~=59 then
                                if _ then
                                    for q in l,_,nil do
                                        if _ then
                                            local H=_[q];
                                            if H then
                                                H[3]=H;
                                                H[4]=L[q];
                                                H[5]=4;
                                                _[q]=nil;
                                            end;
                                        end;
                                    end;
                                end;
                                return c[e];
                            else
                                u,E,P=j[e],C[e],M[e];
                                s=u<16384 and 7 or(u<2097152 and 14 or 21);
                                T,B=y(u,N(1,s)-1),Z(u,s);
                                local q,H=M,v:d0(P);
                                q[e]=v:d0(v:H0(2147483649,4294967295)+v:H0(2147483648,H)+(v:H0(2147483648,112)+v:H0(2147483647,(i((U(H,112)))))));
                                H,q=C,v:d0(E);
                                H[e]=v:d0(v:H0(2147483649,4294967295)+v:H0(2147483648,q)+(v:H0(2147483648,3)+v:H0(2147483647,(i((U(q,3)))))));
                                H,q=j,v:d0(T);
                                H[e]=v:d0(v:H0(2147483649,4294967295)+v:H0(2147483648,q)+(v:H0(2147483648,43)+v:H0(2147483647,(i((U(q,43)))))));
                                local q,H,a=V,v:d0(B),v:d0(P);
                                q[e]=v:d0(U(H,38)+v:H0(1283564896,4294967295)+(v:H0(3011402400,a)+v:H0(3011402400,(i(a)))));
                                e-=1;
                            end;
                        else
                            e=if L[j[e]]then M[e]else C[e];
                        end;elseif o~=56 then
                        L[j[e]]=L[C[e]](L[M[e]]);
                    else
                        u,E,P=M[e],j[e],C[e];
                        s=E<2097152 and 7 or 14;
                        T,B=y(E,N(1,s)-1),Z(E,s);
                        M[e]=v:d0(U(v:d0(u),113)+v:H0(842440091,4294967295)+(v:H0(3452527205,113)+v:H0(3452527205,(i(113)))));
                        local q,H=C,v:d0(P);
                        q[e]=v:d0(U(H,91)+v:H0(344233271,4294967295)+(v:H0(3950734025,H)+v:H0(3950734025,(i(H)))));
                        local q,H,a,O=j,v:d0(T),v:d0(e),v:d0(E);
                        q[e]=v:d0(U(H,64)+v:H0(2147483648,a)+(v:H0(2147483648,O)+v:H0(2147483648,(U(O,a)))));
                        O,H=V,v:d0(B);
                        O[e]=v:d0(v:H0(2147483649,4294967295)+v:H0(2147483648,H)+(v:H0(2147483648,85)+v:H0(2147483647,(i((U(H,85)))))));
                        e-=1;
                    end;elseif o>=63 then
                    if o>=64 then
                        if o==65 then
                            u,E,P=j[e],M[e],C[e];
                            s=L[u];
                            Q(L,u+1,u+E,P+1,s);
                        else
                            L[C[e]]=L[M[e]];
                            L[C[e+1]]=M[e+1];
                            e+=1;
                        end;
                    else
                        L[M[e]]=L[C[e]]~=j[e];
                    end;elseif o<61 then
                    L[j[e]]=L[C[e]]-X[e];elseif o==62 then
                    L[C[e]]=L[j[e]]<=M[e];
                else
                    L[M[e]]();
                end;elseif o<77 then
                if o>=71 then
                    if o>=74 then
                        if o<75 then
                            L[C[e]]=y(L[M[e]],j[e]);elseif o==76 then
                            L[C[e]]=N(L[j[e]],M[e]);
                        else
                            local q,H,a=C[e],L[j[e]],X[e];
                            local O,n=y(H,4294967295),y(a,4294967295);
                            local H,a,J,S=y(O,65535),Z(O,16),y(n,65535),Z(n,16);
                            L[q]=y(H*J+N(y(H*S+a*J,65535),16),4294967295)%4294967296;
                        end;elseif o>=72 then
                        if o==73 then
                            L[C[e]]=U(L[j[e]],L[M[e]]);
                        else
                            local q,H,a=C[e],X[e],L[j[e]];
                            local O,n=y(H,4294967295),y(a,4294967295);
                            local H,a,J,S=y(O,65535),Z(O,16),y(n,65535),Z(n,16);
                            L[q]=y(H*J+N(y(H*S+a*J,65535),16),4294967295)%4294967296;
                        end;
                    else
                        L[M[e]]=y(L[C[e]],L[j[e]]);
                    end;elseif o>=68 then
                    if o<69 then
                        e=L[M[e]];elseif o~=70 then
                        L[C[e]]=L[j[e]][L[M[e]]];
                    else
                        local q,H,a=M[e],j[e],L[C[e]];
                        local O,n=y(H,4294967295),y(a,4294967295);
                        local H,a,J,S=y(O,65535),Z(O,16),y(n,65535),Z(n,16);
                        L[q]=y(H*J+N(y(H*S+a*J,65535),16),4294967295)%4294967296;
                    end;elseif o~=67 then
                    L[j[e]]=-L[M[e]];
                else
                    L[M[e]]=L[j[e]]%4294967296;
                end;elseif o<83 then
                if o<80 then
                    if o<78 then
                        L[C[e]]=M[e];
                        L[C[e+1]]=M[e+1];
                        e+=1;
                    else
                        local q=e;
                        if o~=79 then
                            L[j[q]]=m(L[M[q]],L[C[q]]);
                        else
                            h,e=j[q],C[q]+1;
                            break;
                        end;
                    end;elseif o>=81 then
                    if o==82 then
                        L[j[e]]=L[M[e]]*C[e];
                    else
                        L[M[e]]=L[j[e]]>=L[C[e]];
                    end;
                else
                    u,E,P=C[e],M[e],j[e];
                    s=u<2097152 and 7 or 14;
                    T,B=y(u,N(1,s)-1),Z(u,s);
                    local q,H,a=M,v:d0(E),v:d0(e);
                    q[e]=v:d0(U(H,60)+v:H0(612859840,4294967295)+(v:H0(3682107456,a)+v:H0(3682107456,(i(a)))));
                    a,q,H=C,v:d0(T),v:d0(e);
                    a[e]=v:d0(U(q,1)+v:H0(2420693612,4294967295)+(v:H0(1874273684,H)+v:H0(1874273684,(i(H)))));
                    j[e]=v:d0(U(v:d0(P),19)+v:H0(118909764,4294967295)+(v:H0(4176057532,19)+v:H0(4176057532,(i(19)))));
                    local q,H,a,O=V,v:d0(B),v:d0(E),v:d0(u);
                    q[e]=v:d0(H+(61+v:H0(4294967294,(y(H,61))))+(v:H0(2147483648,a)+(v:H0(2147483648,O)+v:H0(2147483648,(U(O,a))))));
                    e-=1;
                end;elseif o>=86 then
                if o>=87 then
                    e=if o==88 then if C[e]<L[M[e]]then j[e]else e else if L[C[e]]<j[e]then M[e]else e;
                else
                    L[j[e]]=L[C[e]]-M[e];
                end;elseif o<84 then
                u,E,P=M[e],C[e],j[e];
                s=E<16384 and 7 or(E<2097152 and 14 or 21);
                T,B=y(E,N(1,s)-1),Z(E,s);
                local q,H,a=M,v:d0(u),v:d0(E);
                q[e]=v:d0(U(H,108)+v:H0(140491550,4294967295)+(v:H0(4154475746,a)+v:H0(4154475746,(i(a)))));
                H,q,a=C,v:d0(T),v:d0(s);
                H[e]=v:d0(U(q,91)+v:H0(941906808,4294967295)+(v:H0(3353060488,a)+v:H0(3353060488,(i(a)))));
                q,a,H=j,v:d0(P),v:d0(E);
                q[e]=v:d0(U(a,126)+v:H0(1007527453,4294967295)+(v:H0(3287439843,H)+v:H0(3287439843,(i(H)))));
                H,a=V,v:d0(B);
                H[e]=v:d0(v:H0(2147483649,4294967295)+v:H0(2147483648,a)+(v:H0(2147483648,121)+v:H0(2147483647,(i((U(a,121)))))));
                e-=1;elseif not(o~=85)then
                u,E,P=C[e],j[e],M[e];
                s=P<16384 and 7 or(P<2097152 and 14 or 21);
                T,B=y(P,N(1,s)-1),Z(P,s);
                local o,q=M,v:d0(T);
                o[e]=v:d0(v:H0(319738146,q)+v:H0(319738146,29)+(v:H0(3655491004,(m(q,29)))+v:H0(319738147,(U(q,29)))));
                local o,H,a=C,v:d0(u),v:d0(T);
                o[e]=v:d0(U(H,11)+v:H0(1229560530,4294967295)+(v:H0(3065406766,a)+v:H0(3065406766,(i(a)))));
                q,o=j,v:d0(E);
                q[e]=v:d0(v:H0(1799752150,o)+v:H0(1799752150,92)+(v:H0(695462996,(y(o,92)))+v:H0(2495215147,(U(o,92)))));
                o,H,a=V,v:d0(B),v:d0(T);
                o[e]=v:d0(U(H,14)+v:H0(45994350,4294967295)+(v:H0(4248972946,a)+v:H0(4248972946,(i(a)))));
                e-=1;
            end;
            e+=1;
        end;
    end;
    if h==86 then
        while true do
            local o=V[e];
            if o<48 then
                if o>=24 then
                    if o>=36 then
                        if o>=42 then
                            if o>=45 then
                                if o<46 then
                                    e=if M[e]<L[C[e]]then j[e]else e;elseif o~=47 then
                                    L[j[e]](L[M[e]]);
                                    L[j[e+1]]=L[C[e+1]][M[e+1]];
                                    L[j[e+2]](L[M[e+2]]);
                                    L[j[e+3]]=L[C[e+3]][M[e+3]];
                                    e+=3;
                                else
                                    u=z[e];
                                    local q,H=c[e],R;
                                    local h=q and#q/2 or 0;
                                    local a,O=h>0 and{};
                                    if a then
                                        O=_;
                                        for n=1,h,1 do
                                            local h=(n-1)*2;
                                            local J,S=q[h+2],q[h+1];
                                            if J==2 then
                                                O=if not O then{}else O;
                                                local q,h=O[S];
                                                if not q then
                                                    q={[5]=S,[3]=L};
                                                    O[S]=q;
                                                    h=q;
                                                else
                                                    h=q;
                                                end;
                                                a[n]=h;elseif J==1 then
                                                a[n]=L[S];elseif J==0 then
                                                a[n]={[5]=S,[3]=L};elseif J==3 then
                                                a[n]=H[S];
                                            end;
                                        end;
                                    else
                                        O=_;
                                    end;
                                    P=v[u[3]](v,nil,a,u);
                                    b(P,G);
                                    L[M[e]]=P;
                                    E,_=a,O;
                                end;elseif o>=43 then
                                if o==44 then
                                    u,E,P=j[e],M[e],C[e];
                                    s,T=u+P-1,u+E;
                                    B=L[T];
                                    x=B[F];
                                    d=E+x-1;
                                    B[F]=d;
                                    Q(B,1,x,E,B);
                                    Q(L,u+1,T-1,1,B);
                                    T=f(L[u](D(B,1,B[F])));
                                    Q(T,1,P,u,L);
                                else
                                    L[C[e]]=L[j[e]]-L[M[e]];
                                end;
                            else
                                L[j[e]]=L[M[e]]>=L[C[e]];
                            end;elseif o>=39 then
                            if o<40 then
                                L[C[e]]=L[j[e]];elseif o==41 then
                                u,E,P,s=j[e],r();
                                if E then
                                    L[u+1]=P;
                                    L[u+2]=s;
                                    e=M[e];
                                end;
                            else
                                L[j[e]]=L[M[e]]%L[C[e]];
                            end;elseif o<37 then
                            L[j[e]]();elseif o~=38 then
                            u=C[e];
                            E,P,s=L[u],L[u+1],L[u+2];
                            L[u]=E(P,s);
                        else
                            u,E,P=j[e],M[e],C[e];
                            s,T=L[u],u+E;
                            B=L[T];
                            Q(L,u+1,T-1,P+1,s);
                            Q(B,1,B[F],P+E,s);
                        end;elseif o>=30 then
                        if o>=33 then
                            if o<34 then
                                L[j[e]]=X[e]+z[e];elseif o==35 then
                                local q=j[e];
                                if _ then
                                    local b=_[q];
                                    if b then
                                        b[3]=b;
                                        b[4]=L[q];
                                        b[5]=4;
                                        _[q]=nil;
                                    end;
                                end;
                            else
                                L[j[e]][z[e]]=X[e];
                            end;elseif o>=31 then
                            if o~=32 then
                                u,E,P=j[e],C[e],M[e];
                                s=E<16384 and 7 or(E<2097152 and 14 or 21);
                                T,B=y(E,N(1,s)-1),Z(E,s);
                                local q,b,H=j,v:d0(u),v:d0(B);
                                q[e]=v:d0(U(b,109)+v:H0(1156888167,4294967295)+(v:H0(3138079129,H)+v:H0(3138079129,(i(H)))));
                                b,q,H=C,v:d0(T),v:d0(s);
                                b[e]=v:d0(U(q,88)+v:H0(562530459,4294967295)+(v:H0(3732436837,H)+v:H0(3732436837,(i(H)))));
                                H,b=M,v:d0(P);
                                H[e]=v:d0(v:H0(2147483649,4294967295)+v:H0(2147483648,b)+(v:H0(2147483648,42)+v:H0(2147483647,(i((U(b,42)))))));
                                H,b=V,v:d0(B);
                                H[e]=v:d0(v:H0(2147483649,4294967295)+v:H0(2147483648,b)+(v:H0(2147483648,34)+v:H0(2147483647,(i((U(b,34)))))));
                                e-=1;
                            else
                                L[C[e]]=y(L[M[e]],j[e]);
                            end;
                        else
                            L[C[e]]=L[M[e]]-j[e];
                        end;elseif o>=27 then
                        if o<28 then
                            u,E,P=M[e],C[e],j[e];
                            s=L[u];
                            Q(L,u+1,u+E,P+1,s);elseif o~=29 then
                            L[C[e]]=L[j[e]]+L[M[e]];
                        else
                            e=if L[C[e]]<j[e]then M[e]else e;
                        end;elseif o<25 then
                        L[C[e]]=M[e]+L[j[e]];elseif o~=26 then
                        u,E,P=C[e],j[e],M[e];
                        s,T,B=u+P-1,u+E,f(L[u](D(L,u+1,u+E)));
                        Q(B,1,P,u,L);
                    else
                        L[j[e]][L[M[e]]]=z[e];
                    end;elseif o<12 then
                    if o<6 then
                        if o<3 then
                            if o>=1 then
                                if o~=2 then
                                    L[M[e]][j[e]]=C[e];
                                else
                                    L[M[e]]=L[C[e]]%4294967296;
                                end;
                            else
                                L[C[e]]=not L[j[e]];
                            end;elseif o>=4 then
                            if o~=5 then
                                L[C[e]]=L[M[e]](c[e]);
                            else
                                u=j[e]+1;
                                for q=1,C[e],1 do
                                    E=y(U(M[e],q),127);
                                    j[u]=U(j[u],E);
                                    C[u]=U(C[u],E);
                                    M[u]=U(M[u],E);
                                    V[u]=U(V[u],E);
                                    u+=1;
                                end;
                                V[e]=66;
                            end;
                        else
                            L[j[e]]=#L[M[e]];
                        end;elseif o<9 then
                        if o>=7 then
                            if o==8 then
                                L[j[e]]=L[C[e]]+M[e];
                            else
                                local q,b,H=g,j[e],C[e];
                                local g=q[1];
                                q=g[7];
                                local h=U(q[b],163112689);
                                q[b]=h;
                                b,q=g[6],h+1;
                                g=W(b,q);
                                local a,d;
                                if g<128 then
                                    a,d=g,q+1;
                                else
                                    h=W(b,q+1);
                                    if h<128 then
                                        a,d=g-128+h*128,q+2;
                                    else
                                        local O=W(b,q+2);
                                        if O<128 then
                                            a,d=g-128+(h-128)*128+O*16384,q+3;
                                        else
                                            local n=W(b,q+3);
                                            a,d=g-128+(h-128)*128+(O-128)*16384+n*2097152,q+4;
                                        end;
                                    end;
                                end;
                                for g=d,d+a-1,1 do
                                    K(b,g,(U(W(b,g),H)));
                                end;
                                j[e],C[e],M[e],V[e]=72,40,29,66;
                            end;
                        else
                            u,E,P=C[e],M[e],j[e];
                            s=E<16384 and 7 or(E<2097152 and 14 or 21);
                            T,B=y(E,N(1,s)-1),Z(E,s);
                            local g,W=j,v:d0(P);
                            g[e]=v:d0(v:H0(2502845955,W)+v:H0(2502845955,85)+(v:H0(3584242682,(y(85,W)))+v:H0(1792121342,(U(W,85)))));
                            W,g=C,v:d0(u);
                            W[e]=v:d0(U(g,32)+v:H0(5623754,4294967295)+(v:H0(4289343542,g)+v:H0(4289343542,(i(g)))));
                            local W,K,q=M,v:d0(T),v:d0(s);
                            W[e]=v:d0(U(K,65)+v:H0(226548001,4294967295)+(v:H0(4068419295,q)+v:H0(4068419295,(i(q)))));
                            W,g,q=V,v:d0(B),v:d0(e);
                            W[e]=v:d0(U(g,34)+v:H0(30564592,4294967295)+(v:H0(4264402704,q)+v:H0(4264402704,(i(q)))));
                            e-=1;
                        end;elseif o<10 then
                        L[M[e]]=G[z[e]];elseif o==11 then
                        u=R[C[e]];
                        L[j[e]]=u[3][u[5]];
                    else
                        local g,W,K=C[e],c[e],X[e];
                        local q,b=y(W,4294967295),y(K,4294967295);
                        local W,K,H,h=y(q,65535),Z(q,16),y(b,65535),Z(b,16);
                        L[g]=y(W*H+N(y(W*h+K*H,65535),16),4294967295)%4294967296;
                    end;elseif o<18 then
                    if o<15 then
                        if o>=13 then
                            if o==14 then
                                e=L[C[e]];
                            else
                                u,E,P=C[e],j[e],M[e];
                                s=P<2097152 and 7 or 14;
                                T,B=y(P,N(1,s)-1),Z(P,s);
                                local g,W=j,v:d0(E);
                                g[e]=v:d0(v:H0(2673432019,4294967295)+v:H0(4294967295,(i((U(W,69)))))+(v:H0(1621535278,W)+v:H0(1621535278,(i(W)))));
                                local g,K,q=C,v:d0(u),v:d0(B);
                                g[e]=v:d0(U(K,5)+v:H0(1010818257,4294967295)+(v:H0(3284149039,q)+v:H0(3284149039,(i(q)))));
                                W,g=M,v:d0(T);
                                W[e]=v:d0(v:H0(2147483649,4294967295)+v:H0(2147483648,g)+(v:H0(2147483648,101)+v:H0(2147483647,(i((U(g,101)))))));
                                W,K=V,v:d0(B);
                                W[e]=v:d0(v:H0(2147483649,4294967295)+v:H0(2147483648,K)+(v:H0(2147483648,84)+v:H0(2147483647,(i((U(K,84)))))));
                                e-=1;
                            end;
                        else
                            local g,W,K=M[e],L[C[e]],L[j[e]];
                            local q,b=y(W,4294967295),y(K,4294967295);
                            local W,K,H,h=y(q,65535),Z(q,16),y(b,65535),Z(b,16);
                            L[g]=y(W*H+N(y(W*h+K*H,65535),16),4294967295)%4294967296;
                        end;elseif o<16 then
                        u,E,P=j[e],C[e],M[e];
                        s=u+E;
                        L[u]=f(L[u](D(L,u+1,s)));elseif o~=17 then
                        L[C[e]][j[e]]=L[M[e]];
                    else
                        L[j[e]][C[e]]=X[e];
                    end;elseif o<21 then
                    if o<19 then
                        L[j[e]]=L[C[e]]<=M[e];elseif o==20 then
                        L[C[e]]=j[e];
                        L[C[e+1]]=j[e+1];
                        e+=1;
                    else
                        v[z[e]]=L[M[e]];
                    end;elseif o<22 then
                    e=if L[M[e]]<=C[e]then j[e]else e;elseif o==23 then
                    u,E,P=j[e],C[e],M[e];
                    s=E<2097152 and 7 or 14;
                    T,B=y(E,N(1,s)-1),Z(E,s);
                    local g,W=j,v:d0(u);
                    g[e]=v:d0(v:H0(414917303,W)+v:H0(414917303,106)+(v:H0(3465132690,(m(106,W)))+v:H0(414917304,(U(W,106)))));
                    local W,K,q=C,v:d0(T),v:d0(s);
                    W[e]=v:d0(U(K,97)+v:H0(3972602640,4294967295)+(v:H0(322364656,q)+v:H0(322364656,(i(q)))));
                    K,q=M,v:d0(P);
                    K[e]=v:d0(v:H0(397980439,q)+v:H0(397980439,12)+(v:H0(3499006418,(y(q,12)))+v:H0(3896986858,(U(q,12)))));
                    K,W,g=V,v:d0(B),v:d0(E);
                    K[e]=v:d0(U(W,121)+v:H0(94107740,4294967295)+(v:H0(4200859556,g)+v:H0(4200859556,(i(g)))));
                    e-=1;
                else
                    L[j[e]]=m(L[M[e]],L[C[e]]);
                end;elseif o>=72 then
                if o>=84 then
                    if o>=90 then
                        if o>=93 then
                            if o<94 then
                                L[M[e]]=f(L[j[e]](L[C[e]]));
                            else
                                if o==95 then
                                    k,u,E={[7]=w,[5]=r,[8]=k,[6]=Y},C[e],p(I);
                                    E(v,L[u],L[u+1],L[u+2]);
                                    e=M[e];
                                else
                                    if _ then
                                        for g in l,_,nil do
                                            if _ then
                                                local m=_[g];
                                                if m then
                                                    m[3]=m;
                                                    m[4]=L[g];
                                                    m[5]=4;
                                                    _[g]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return L[M[e]];
                                end;
                                r=E;
                            end;elseif o>=91 then
                            if o~=92 then
                                L[C[e]]=L;
                            else
                                L[M[e]]=L[C[e]](L[j[e]]);
                            end;
                        else
                            e=if L[j[e]]then M[e]else C[e];
                        end;elseif o>=87 then
                        if o>=88 then
                            if o~=89 then
                                u=R[M[e]];
                                u[3][u[5]]=L[j[e]];
                            else
                                if _ then
                                    for R in l,_,nil do
                                        if _ then
                                            local g=_[R];
                                            if g then
                                                g[3]=g;
                                                g[4]=L[R];
                                                g[5]=4;
                                                _[R]=nil;
                                            end;
                                        end;
                                    end;
                                end;
                                return;
                            end;
                        else
                            L[C[e]]=L[j[e]]();
                        end;elseif o>=85 then
                        if o~=86 then
                            e=j[e];
                        else
                            u,E,P=j[e],C[e],M[e];
                            s=u<2097152 and 7 or 14;
                            T,B=y(u,N(1,s)-1),Z(u,s);
                            local R,g,m=j,v:d0(T),v:d0(e);
                            R[e]=v:d0(U(g,29)+v:H0(915944547,4294967295)+(v:H0(3379022749,m)+v:H0(3379022749,(i(m)))));
                            g,R=C,v:d0(E);
                            g[e]=v:d0(U(R,65)+v:H0(1025135538,4294967295)+(v:H0(3269831758,R)+v:H0(3269831758,(i(R)))));
                            M[e]=v:d0(U(v:d0(P),26)+v:H0(364361305,4294967295)+(v:H0(3930605991,26)+v:H0(3930605991,(i(26)))));
                            R,g=V,v:d0(B);
                            R[e]=v:d0(v:H0(2147483649,4294967295)+v:H0(2147483648,g)+(v:H0(2147483648,21)+v:H0(2147483647,(i((U(g,21)))))));
                            e-=1;
                        end;
                    else
                        u,E=j[e],L[C[e]];
                        L[u+1]=E;
                        L[u]=E[X[e]];
                    end;elseif o<78 then
                    if o<75 then
                        if o>=73 then
                            if o==74 then
                                L[C[e]]=v[c[e]];
                            else
                                u,E,P=M[e],C[e],j[e];
                                s=P<16384 and 7 or(P<2097152 and 14 or 21);
                                T,B=y(P,N(1,s)-1),Z(P,s);
                                local R,g=j,v:d0(T);
                                R[e]=v:d0(U(g,96)+v:H0(86183143,4294967295)+(v:H0(4208784153,g)+v:H0(4208784153,(i(g)))));
                                local m,W,K=C,v:d0(E),v:d0(P);
                                m[e]=v:d0(U(W,59)+v:H0(241815552,4294967295)+(v:H0(4053151744,K)+v:H0(4053151744,(i(K)))));
                                g,R,W=M,v:d0(u),v:d0(T);
                                g[e]=v:d0(U(R,15)+v:H0(794469756,4294967295)+(v:H0(3500497540,W)+v:H0(3500497540,(i(W)))));
                                V[e]=v:d0(U(v:d0(B),10)+v:H0(938638370,4294967295)+(v:H0(3356328926,10)+v:H0(3356328926,(i(10)))));
                                e-=1;
                            end;
                        else
                            u,E,P=C[e],j[e],M[e];
                            s=u+E;
                            T=L[s];
                            B=T[F];
                            x=E+B-1;
                            T[F]=x;
                            Q(T,1,B,E,T);
                            Q(L,u+1,s-1,1,T);
                            L[u]=f(L[u](D(T,1,T[F])));
                        end;elseif o<76 then
                        L[C[e]]=L[j[e]]<M[e];elseif o~=77 then
                        L[j[e]](L[M[e]]);
                    else
                        L[C[e]]=L[M[e]]~=c[e];
                    end;elseif o<81 then
                    if o<79 then
                        L[M[e]]=v[C[e]];elseif o~=80 then
                        L[M[e]]=L[C[e]][L[j[e]]];
                    else
                        L[M[e]]=U(L[j[e]],L[C[e]]);
                    end;elseif o<82 then
                    L[M[e]]=L[j[e]]%C[e];elseif o==83 then
                    L[M[e]]=L[C[e]][c[e]];
                else
                    r,w,Y,k=k[5],k[7],k[6],k[8];
                end;elseif o<60 then
                if o<54 then
                    if o<51 then
                        if o<49 then
                            L[C[e]]=f(L[M[e]](D(L[j[e]],1,L[j[e]][F])));elseif o==50 then
                            local R,g,U=j[e],z[e],L[M[e]];
                            local Q,f=y(g,4294967295),y(U,4294967295);
                            local g,U,m,W=y(Q,65535),Z(Q,16),y(f,65535),Z(f,16);
                            L[R]=y(g*m+N(y(g*W+U*m,65535),16),4294967295)%4294967296;
                        else
                            if _ then
                                for R in l,_,nil do
                                    if _ then
                                        local g=_[R];
                                        if g then
                                            g[3]=g;
                                            g[4]=L[R];
                                            g[5]=4;
                                            _[R]=nil;
                                        end;
                                    end;
                                end;
                            end;
                            return D(L[M[e]],1,L[M[e]][F]);
                        end;elseif o>=52 then
                        if o==53 then
                            L[C[e]]=v;
                        else
                            L[C[e]]=M[e]*L[j[e]];
                        end;
                    else
                        L[M[e]][z[e]]=j[e];
                    end;elseif o>=57 then
                    if o>=58 then
                        if o==59 then
                            L[j[e]](L[C[e]],X[e]);
                        else
                            u=M[e];
                            E,P,s,T=L[u],L[u+1],L[u+2],L[u+3];
                            L[u]=E(P,s,T);
                        end;
                    else
                        L[C[e]]=L[M[e]]<=L[j[e]];
                    end;elseif o>=55 then
                    if o==56 then
                        L[C[e]]=t(j[e]);
                    else
                        v[C[e]]=L[j[e]];
                    end;
                else
                    L[C[e]]=i(L[M[e]]);
                end;elseif o<66 then
                if o<63 then
                    if o<61 then
                        L[C[e]]=M[e]-L[j[e]];elseif o~=62 then
                        L[C[e]]=j[e];
                    else
                        local R,g,t=C[e],j[e],L[M[e]];
                        local U,i=y(g,4294967295),y(t,4294967295);
                        local g,t,Q,f=y(U,65535),Z(U,16),y(i,65535),Z(i,16);
                        L[R]=y(g*Q+N(y(g*f+t*Q,65535),16),4294967295)%4294967296;
                    end;elseif o<64 then
                    L[C[e]]={};elseif o==65 then
                    L[j[e]]=L[C[e]][M[e]];
                    L[j[e+1]](L[M[e+1]]);
                    L[j[e+2]]=L[C[e+2]][M[e+2]];
                    L[j[e+3]](L[M[e+3]]);
                    e+=3;
                else
                    L[M[e]]=c[e];
                end;elseif o<69 then
                if not(o<67)then
                    if o~=68 then
                        L[j[e]]=L[C[e]][M[e]];
                    else
                        L[C[e]][L[M[e]]]=L[j[e]];
                    end;
                end;elseif o>=70 then
                if o~=71 then
                    L[j[e]][z[e]]=L[M[e]];
                else
                    L[M[e]](L[C[e]],L[j[e]]);
                end;
            else
                v[z[e]]=X[e];
            end;
            e+=1;
        end;
    end;
end
