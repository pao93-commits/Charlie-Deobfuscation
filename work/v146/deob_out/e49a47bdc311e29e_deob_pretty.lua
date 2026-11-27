local L=...;
return({w=function(_,p,E,w)
    E=(116);
    repeat
        if E>67.0 then
            w[16]=function(N,O,B,h)
                if O>B then
                    return;
                end;
                h=(B-O+1.0);
                if h>=8.0 then
                    return N[O],N[O+1.0],N[O+2.0],N[O+3.0],N[O+4.0],N[O+5.0],N[O+6.0],N[O+7.0],w[16](N,O+8.0,B);elseif h>=7.0 then
                    return N[O],N[O+1.0],N[O+2.0],N[O+3.0],N[O+4.0],N[O+5.0],N[O+6.0],w[16](N,O+7.0,B);elseif h>=6.0 then
                    return N[O],N[O+1.0],N[O+2.0],N[O+3.0],N[O+4.0],N[O+5.0],w[16](N,O+6.0,B);elseif h>=5.0 then
                    return N[O],N[O+1.0],N[O+2.0],N[O+3.0],N[O+4.0],w[16](N,O+5.0,B);
                else
                    if h>=4.0 then
                        return N[O],N[O+1.0],N[O+2.0],N[O+3.0],w[16](N,O+4.0,B);elseif h>=3.0 then
                        return N[O],N[O+1.0],N[O+2.0],w[16](N,O+3.0,B);
                    else
                        if h>=2.0 then
                            return N[O],N[O+1.0],w[16](N,O+2.0,B);
                        else
                            return N[O],w[16](N,O+1.0,B);
                        end;
                    end;
                end;
            end;
            if not p[31937]then
                E=_:I(p,E);
            else
                E=(p[31937]);
            end;
        else
            if E<116.0 then
                (w)[17]=_.M;
                break;
            end;
        end;
    until false;
    w[18]=(function(_,p,N)
        N=(N or 1.0);
        _=_ or#p;
        if not((_-N+1.0)>7997.0)then
            return w[10](p,N,_);
        else
            if w[16]==w[4]then
                if 19 then
                    w[16]=w[9];
                end;
                while w[9]do
                    return;
                end;
            end;
            return w[16](p,N,_);
        end;
    end);
    w[19]=nil;
    w[20]=(nil);
    return E;
end,nu=function(_,p,E,w)
    (w[37])[11.0]=_.Vu;
    (w[37])[13.0]=_.W;
    if not(not p[19733])then
        E=p[19733];
    else
        E=-942047333+(_.xu((_.yu(_.G[3]-p[21411]-p[20600]-p[26623]))-p[15421],_.G[7],_.G[6]));
        (p)[19733]=E;
    end;
    return E;
end,Sg=function(_,_,p,E)
    p[_]=(_+E);
end,Pu=function(_,p,E,w,N,O,B)
    B=(126);
    repeat
        if B<63.0 then
            (N)[37]={};
            break;elseif B>69.0 and B<126.0 then
            N[35]=function()
                local h,Z=10;
                while true do
                    if h==10.0 then
                        Z=N[34]();
                        h=97;
                        continue;
                    else
                        if h==97.0 then
                            if N[4]==N[29]then
                                (N)[32]=(18);
                            end;
                            break;
                        end;
                    end;
                end;
                if Z>=N[20]then
                    return Z-N[4];
                end;
                return Z;
            end;
            if not w[21411]then
                B=_:d(B,w);
            else
                B=(w[21411]);
            end;elseif B>96.0 then
            B=_:c(w,N,B);
            continue;elseif B>63.0 and B<96.0 then
            (N)[34]=(function()
                local h,Z;
                for d=80,299,103 do
                    if d==286 then
                        return h;
                    else
                        if d==80 then
                            h,Z=_:e(h,Z);
                        else
                            if d==183 then
                                repeat
                                    local d=N[12](L,N[24],N[24]);
                                    h+=((d>127.0 and d-128.0 or d)*Z);
                                    Z*=128.0;
                                    (N)[24]=N[24]+1.0;
                                until d<128.0;
                                continue;
                            end;
                        end;
                    end;
                end;
            end);
            if not(not w[29833])then
                B=(w[29833]);
            else
                B=_:q(B,w);
            end;
        else
            if B>18.0 and B<69.0 then
                B=_:T(w,N,B);
                continue;
            end;
        end;
    until false;
    (N)[38]=(nil);
    (N)[39]=nil;
    N[40]=nil;
    E=(nil);
    B=(78);
    while true do
        if B>79.0 then
            B=_:Bg(N,B,w);
            continue;elseif B>48.0 and B<79.0 then
            B=_:Wg(B,N,w);
        else
            if B<78.0 then
                B=_:Dg(B,w,N);
                continue;
            else
                if not(B>78.0 and B<85.0)then
                 else
                    E=function()
                        local w,h,Z,d,s;
                        h,s,Z,w,d=_:ag(N,d,w,s,Z,h);
                        w,s=_:mu(h,w,N,s,Z,d);
                        return _:Wu(s);
                    end;
                    break;
                end;
            end;
        end;
    end;
    p=(function(...)
        local w;
        w=_:iu(...);
        return _.t(w);
    end);
    O=E();
    return B,E,O,p;
end,Tg=function(_,p,E,w)
    for N=1.0,E,1 do
        _:qg(w,p,N);
    end;
end,Gu=function(_,p,E)
    E=(72);
    (p)[8]=_.M;
    return E;
end,lg=function(_,_,p,E,w)
    local N=(E/4.0);
    local O={[1]=E%4.0,[3]=N-N%1.0};
    p[1][E]=O;
    (_)[w]=O;
end,C=function(_,_,p)
    p=(_[24731]);
    return p;
end,Mu=function(_,p,E)
    p=62;
    E[37][9.0]=_.g;
    return p;
end,ru=bit32.lshift,iu=function(_,...)
    return{(...)()};
end,r=function(_,_,p)
    _=p[24057];
    return _;
end,pu=function(_,p,E)
    local w;
    if p[35]~=p[4]then
        local N=27;
        repeat
            w,N=_:lu(N,p);
            if w==49438 then
                break;
            end;
        until false;
        (p[37])[18.0]=_.Hu;
    end;
    p[37][10.0]=_.P;
    if p[37]~=p[35]then
     else
        while p[38]do
            (p)[16],p[38]=-p[16],(4);
            (p)[35],p[33]=p[39],-122;
        end;
    end;
    if p[19]==p[9]then
        E,p[40]=-p[39],(E);
    end;
    p[37][17.0]=_.F;
    p[37][19.0]=_.gu;
    return E;
end,O=function(_,_)
    _[33]=nil;
    (_)[34]=(nil);
    (_)[35]=(nil);
    _[36]=(nil);
    _[37]=(nil);
end,s=function(_,p,E,w)
    if E==101.0 then
        (w)[1]=nil;
        if not p[24057]then
            E=(-2762110911+(_.gu((_.Fu((_.gu(_.G[8]==_.G[3]and _.G[7]or _.G[1],(16)))))-_.G[7]+_.G[3],(_.Yu("\62\x69\56","\0\z\0\0\0\x00\0\0\5")))));
            (p)[24057]=E;
        else
            E=_:r(E,p);
        end;elseif E==0.0 then
        (w)[2]=_.W;
        if not p[28420]then
            E=(-8976+((_.yu((_.Fu((_.Hu(_.G[6])),_.G[8]))+_.G[9]))+E+_.G[1]));
            p[28420]=E;
        else
            E=p[28420];
        end;
    else
        if E==95.0 then
            w[3]=_.xu;
            return 5070,E;
        end;
    end;
    return nil,E;
end,ig=function(_,_,p,E,w)
    _=(nil);
    p=(nil);
    E=(nil);
    w=16;
    return p,_,E,w;
end,Xg=function(_,p)
    local E,w;
    if p[27]==p[33]then
        local N=98;
        repeat
            if N<98.0 then
                E,w=_:bg(p);
                if E==29788 then
                    break;
                else
                    if E==-2 then
                        return-2,w;
                    end;
                end;
            else
                if N>89.0 then
                    N=89;
                    while p[37]do
                        (p)[4]=p[38];
                        p[39],p[37]=p[35],(p[29]);
                    end;
                end;
            end;
        until false;
    end;
    return 60328;
end,Qu=function(_,p,E,w,N,O,B)
    O[37][6.0]=_._u;
    E=(88);
    repeat
        if E>87.0 then
            (O[37])[5.0]=_.X.bnot;
            if not N[10155]then
                E=(55+(_.yu((_.Hu((_.xu(N[29833]-N[22903]+N[29645]))+N[18311])))));
                N[10155]=E;
            else
                E=N[10155];
            end;
            continue;
        else
            O[37][7.0]=_.Y;
            break;
        end;
    until false;
    (O[37])[16.0]=(_.l.packsize);
    E=(80);
    while true do
        if E==111.0 then
            _:bu(O);
            break;
        else
            (O[37])[15.0]=_.X.lshift;
            if not(not N[6414])then
                E=_:Xu(N,E);
            else
                E=190507996+(((_.yu((_.Hu((_.gu(_.G[9],(N[9382])))+N[29833]))))>=N[24188]and N[31937]or N[28420])-_.G[8]);
                N[6414]=(E);
            end;
        end;
    end;
    O[37][12.0]=_.H.ceil;
    E=32;
    while true do
        if E==32.0 then
            E=_:nu(N,E,O);elseif E==82.0 then
            (O[37])[22.0]=(_.X.band);
            if not N[15216]then
                N[6159]=-9023+(((_.Eu((_.Hu((_.gu((_.yu(N[10155])),(N[29780]))))),(N[24057])))<_.G[3]and _.G[1]or _.G[8])+N[29780]);
                (N)[9762]=(-172+((_.Eu((_.ru(N[24731],(N[24057])))~=N[19733]and N[28420]or _.G[8],(N[24057])))+N[19733]+N[18311]+N[9382]));
                E=(-76+(_.xu((_.Fu(N[9382]+N[21411]-N[11923],N[22903]))+N[16160]-N[9093],N[18311])));
                (N)[15216]=(E);
            else
                E=N[15216];
            end;
        else
            if E~=9.0 then
             else
                O[37][14.0]=_.x;
                B=O[39](B,O[33])(_,p,_.m,O[26],w,O[32],O[27],O[29],_.G,O[39]);
                break;
            end;
        end;
    end;
    return E,B;
end,F=bit32.lrotate,ug=function(_,p,E,w,N)
    if E<117.0 then
        E=_:Jg(E,w,p,N);
        return 26986,E;
    else
        if E>110.0 then
            _:Eg(N,p);
            return 35265,E;
        end;
    end;
    return nil,E;
end,u=function(_,p,E,w)
    (p)[4]=(9007199254740992);
    if not w[11923]then
        E=87+(_.yu((_.yu(_.G[2]-_.G[4]-E<_.G[2]and _.G[3]or _.G[2]))+_.G[3]));
        w[11923]=E;
    else
        E=(w[11923]);
    end;
    return E;
end,qg=function(_,p,E,w)
    local N,O;
    for B=126,471,112 do
        if B<238.0 then
            O=p[27]();
            if p[33]~=p[26]then
                N=_:cg(p,O,N);
            end;
        else
            if B>238.0 then
                if not(E)then
                    _:eg(p,w,N);
                else
                    p[15][w]={N,O};
                end;
                break;
            else
                if not(B<350.0 and B>126.0)then
                 else
                end;
            end;
        end;
    end;
end,mg=function(_,_,p)
    p=_[18311];
    return p;
end,cg=function(_,p,E,w)
    if E>52.0 then
        if not(E>95.0)then
            w=(p[27]()==1.0);
        else
            w=p[32]();
        end;
    else
        w=_:hg(p,w,E);
    end;
    return w;
end,d=function(_,p,E)
    p=63+(_.Lu(_.G[3]-E[26623]-E[15421]-_.G[4]+E[26730]<=E[24057]and E[29780]or E[7486],(E[29780])));
    E[21411]=(p);
    return p;
end,H=math,Dg=function(_,p,E,w)
    w[40]=function()
        local N;
        N=(nil);
        local O,B,h,Z,d;
        h,B,Z,d=_:ig(B,h,Z,d);
        local s,Y,v,H,m;
        Z,s,H,Y,B,d,m,v,h=_:pg(s,Y,v,Z,H,B,m,d,w,h);
        local h,Z,t;
        N,d,h,H,t,Z,v,m,O=_:Qg(d,s,t,H,h,m,Z,v,w);
        if N~=-2 then
         else
            return O;
        end;
        N,O=_:Rg(h,Y,s,w,m,t,B,v,Z,H);
        if N==-1 then
            return;
        else
            if N==-2 then
                return O;
            end;
        end;
    end;
    if not E[25937]then
        (E)[24188]=(2811614384+(((_.ru(E[9093]+_.G[2]+E[15421]-E[31937],(E[24057])))<=E[20600]and E[7486]or p)-_.G[7]));
        p=58+(_.Fu((_.yu((_.gu((E[18311]+_.G[9]~=E[26623]and E[29645]or E[22903])+E[22903],(E[15421])))))));
        E[25937]=p;
    else
        p=E[25937];
    end;
    return p;
end,N=function(_,_)
    (_)[27]=(function()
        local p,E=_[12](L,_[24],_[24]),(1);
        while true do
            if E==1.0 then
                (_)[24]=(_[24]+1.0);
                E=(108);
            else
                if E~=108.0 then
                 else
                    return p;
                end;
            end;
        end;
    end);
end,G={9071,1180144386,410373299,229215017,23981672,1615637487,2811614399,190507980,3808724359},Wu=function(_,_)
    return _;
end,jg=function(_,p,E,w,N,O,B,h,Z,d,s,Y,v,H,m,t,I,V,X)
    local W,A;
    if O==282 then
        if v==7 then
            if not(d[17])then
                X[t]=(d[15][V]);
            else
                _:tg(h,v,t,d,V);
            end;elseif v==2 then
            w[t]=(V);
        else
            if v==4 then
                (w)[t]=(t+V);elseif v==3 then
                w[t]=(t-V);
            else
                if v~=1 then
                 else
                    _:sg(t,X,V,d);
                end;
            end;
        end;
        return 41353,v,Y,V,p,Z;
    else
        if O==64 then
            (E)[t]=B;elseif O==173 then
            if p==7 then
                if d[17]then
                    local E=d[15][Z];
                    local w=(#E);
                    E[w+1.0]=(h);
                    local B=110;
                    repeat
                        A,B=_:ug(w,B,t,E);
                        if A==35265 then
                            break;
                        else
                            if A~=26986 then
                             else
                                continue;
                            end;
                        end;
                    until false;
                else
                    _:Vg(N,Z,t,d);
                end;elseif p==2 then
                s[t]=(Z);
            else
                if p==4 then
                    s[t]=t+Z;elseif p==3 then
                    s[t]=t-Z;
                else
                    if p==1 then
                        local E=#d[8];
                        d[8][E+1.0]=(N);
                        (d[8])[E+2.0]=t;
                        d[8][E+3.0]=Z;
                    end;
                end;
            end;
            return 41353,v,Y,V,p,Z;
        else
            if O==391 then
                if Y==7 then
                    if not(d[17])then
                        (H)[t]=(d[15][I]);
                    else
                        local E,w;
                        for N=57,167,55 do
                            A,w,E=_:og(I,h,d,t,E,N,w);
                            if A==43066 then
                                break;
                            else
                                if A==29831 then
                                    continue;
                                end;
                            end;
                        end;
                        (E)[w+3.0]=(7.0);
                    end;elseif v==d[36]then
                    for E=108,283,124 do
                        A,Y,v=_:Ag(v,d,E,p,Y);
                        if A~=5769 then
                         else
                            break;
                        end;
                    end;elseif Y==2 then
                    (m)[t]=(I);elseif d[4]==d[36]then
                    for E=66,113,47 do
                        if E==66 then
                            if not(d[32])then
                             else
                                local w=(114);
                                while true do
                                    p,A,V,Z,w=_:Cg(w,Z,V,p,d);
                                    if A==42044 then
                                        break;
                                    else
                                        if A==4625 then
                                            continue;
                                        end;
                                    end;
                                end;
                            end;
                            continue;
                        else
                            if E==113 then
                                if d[26]then
                                    local E=(84);
                                    repeat
                                        if E==84.0 then
                                            p=(-(40 or 213));
                                            E=35;
                                            continue;
                                        else
                                            if E==35.0 then
                                                _:Kg();
                                                return-1,v,Y,V,p,Z;
                                            end;
                                        end;
                                    until false;
                                end;
                            end;
                        end;
                    end;elseif Y==4 then
                    _:Sg(t,m,I);elseif Y==3 then
                    (m)[t]=t-I;
                else
                    if Y~=1 then
                     else
                        Z,A,p,W=_:Ug(I,H,Z,p,d,v,t);
                        if A~=-2 then
                         else
                            return-2,v,Y,V,p,Z,W;
                        end;
                    end;
                end;
            end;
        end;
    end;
    return nil,v,Y,V,p,Z;
end,ag=function(_,p,E,w,N,O,B)
    local h;
    w=39;
    repeat
        if w<113.0 and w>39.0 then
            h,w=_:Og(p,w,h);
            continue;
        else
            if w>90.0 then
                p[15]=p[5](h);
                break;
            else
                if w<90.0 then
                    if p[16]==p[37]then
                     else
                        p[1]={};
                    end;
                    w=(90);
                    continue;
                end;
            end;
        end;
    until false;
    B=p[27]()~=0.0;
    for Z=85,207,121 do
        if Z>85.0 then
            _:Tg(B,h,p);
            break;
        else
            if not(Z<206.0)then
             else
                p[17]=B;
                continue;
            end;
        end;
    end;
    O=p[34]()-13341;
    E=p[5](O);
    N=(nil);
    return B,N,O,w,E;
end,n=bit32.bor,f=function(_,p,E,w)
    p[25]=_.n;
    (p)[26]=nil;
    p[27]=(nil);
    w=19;
    repeat
        if w>19.0 then
            _:N(p);
            break;
        else
            if not(w<86.0)then
             else
                p[26]=function(...)
                    return(...)[...];
                end;
                if not(not E[9093])then
                    w=E[9093];
                else
                    w=(86+(_.Eu((_.Lu((_.Fu((_.xu(E[11923]+E[24731])),E[22903],_.G[2]))==E[31937]and _.G[7]or E[15421],(E[15421]))),(E[15421]))));
                    (E)[9093]=(w);
                end;
                continue;
            end;
        end;
    until false;
    (p)[28]={};
    p[29]=(nil);
    (p)[30]=(nil);
    return w;
end,bg=function(_,_)
    while _[27]do
        return-2,_[32];
    end;
    return 29788;
end,g=bit32.bxor,b=table.move,Mg=function(_,p,E,w,N,O)
    if E==16.0 then
        E=47;
        w={_.M,nil,nil,_.M,nil,nil,_.M,_.M,nil,nil,nil};
        return O,E,15562,w,N;elseif E==47.0 then
        E=66;
        w[6]=p[34]();
    else
        if E==66.0 then
            O,E=_:Pg(E,p,O);
        else
            if E==57.0 then
                N=p[5](O);
                w[2]=(N);
                return O,E,34209,w,N;
            end;
        end;
    end;
    return O,E,nil,w,N;
end,uu=math.modf,Fg=function(_,_,p)
    p=_[35]();
    return p;
end,Hu=bit32.countrz,tg=function(_,_,p,E,w,N)
    local O,B;
    for h=28,424,99 do
        if h>325.0 then
            (O)[B+2.0]=E;
        else
            if h<424.0 and h>226.0 then
                (O)[B+1.0]=(_);
            else
                if h>28.0 and h<226.0 then
                    B=#O;
                    continue;elseif h<127.0 then
                    O=(w[15][N]);
                else
                    if h<325.0 and h>127.0 then
                        if p~=w[9]then
                         else
                            local _=(36);
                            while true do
                                if _>36.0 then
                                    w[4]=w[18];
                                    break;
                                else
                                    if not(_<51.0)then
                                     else
                                        while w[34]do
                                            w[33],w[35]=-w[33],(-(45*41));
                                        end;
                                        _=51;
                                        continue;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;
    O[B+3.0]=8.0;
end,Og=function(_,_,p,E)
    p=(113);
    E=(_[34]()-97168);
    return E,p;
end,fg=function(_,_,p,E)
    _=(103);
    E=(p[30]);
    return E,_;
end,Cg=function(_,p,E,w,N,O)
    if p~=114.0 then
        E,N=_:wg(O,E,N);
        return N,42044,w,E,p;
    else
        p,w=_:Ig(p,w);
        return N,4625,w,E,p;
    end;
    return N,nil,w,E,p;
end,Eu=bit32.lrotate,kg=function(_,_,p,E)
    _=(#E[8]);
    p=(114);
    return p,_;
end,vu=function(_,p)
    p[37][21.0]=_.uu;
end,Z=function(_,_)
    return _;
end,A=function(_,p,E,w,N)
    local O;
    repeat
        O,w=_:s(N,w,p);
        if O==5070 then
            break;
        end;
    until false;
    (p)[4]=(nil);
    (p)[5]=(nil);
    p[6]=(nil);
    (p)[7]=nil;
    p[8]=nil;
    w=39;
    repeat
        if not(w>39.0)then
            if not(w<39.0)then
                w=_:u(p,w,N);
                continue;
            else
                (p)[8]=_.M;
                break;
            end;
        else
            if w<=90.0 then
                p[5]=_.i.create;
                p[6]=coroutine.wrap;
                if not N[25302]then
                    w=-1806145263+((_.Lu((_.tu((_.gu(w,(N[24057])))))-N[24057]+_.G[8],(N[24057])))+_.G[6]);
                    N[25302]=w;
                else
                    w=_:J(N,w);
                end;
            else
                (p)[7]=_.P;
                if not N[15421]then
                    N[20600]=(-5529588719+((_.tu((_.Hu(w+_.G[1]))+_.G[8]))-_.G[8]+_.G[6]));
                    w=(-1180144358+((_.gu((_.gu(_.G[2]~=_.G[1]and _.G[2]or N[25302],(N[24057])))-N[24057]>=N[25302]and N[28420]or w,(N[24057])))<N[28420]and _.G[3]or _.G[2]));
                    N[15421]=w;
                else
                    w=_:E(w,N);
                end;
                continue;
            end;
        end;
    until false;
    E=_.v;
    (p)[9]={};
    (p)[10]=unpack;
    p[11]=setfenv;
    p[12]=_.l.byte;
    p[13]=nil;
    (p)[14]=nil;
    p[15]=(nil);
    w=(6);
    repeat
        if not(w>6.0)then
            (p)[13]=(getfenv);
            if not(not N[22903])then
                w=N[22903];
            else
                w=-1180144341+((_.ru((_.su(_.G[3])),(N[15421])))-N[20600]-w-_.G[5]~=_.G[5]and _.G[2]or _.G[1]);
                N[22903]=(w);
            end;
            continue;
        else
            O,w=_:o(w,p,N);
            if O==34909 then
                break;
            else
                if O==63350 then
                    continue;
                end;
            end;
        end;
    until false;
    (p)[16]=(nil);
    p[17]=nil;
    return w,E;
end,mu=function(_,p,E,w,N,O,B)
    for h=49,72,23 do
        if h==49.0 then
            (w)[8]=w[5](O*3.0);
        else
            N=_:Bu(N,O,B,p,w);
        end;
    end;
    E=38;
    repeat
        if E>38.0 then
            if E==72.0 then
                (w)[1]=_.M;
                break;
            else
                E=_:Gu(w,E);
                continue;
            end;
        else
            w[15]=_.M;
            E=(77);
        end;
    until false;
    return E,N;
end,Bu=function(_,_,p,E,w,N)
    for O=1.0,p,1 do
        E[O]=N[40]();
    end;
    for p=1.0,#N[8],3.0 do
        (N[8][p])[N[8][p+1.0]]=E[N[8][p+2.0]];
    end;
    if not(w)then
     else
        for p=6,27,21 do
            if p==6 then
                (N[37])[1]=(N[15]);
                continue;
            else
                if p~=27 then
                 else
                    N[37][2]=(E);
                end;
            end;
        end;
    end;
    _=(E[N[34]()]);
    return _;
end,k=function(_,p,E,w,N)
    (w)[24]=(nil);
    E=107;
    while true do
        if E==78.0 then
            (w)[23]=(select);
            (w)[24]=1.0;
            for O=0.0,255.0,1 do
                w[9][O]=p(O);
            end;
            break;
        else
            E=_:S(w,N,E);
        end;
    end;
    return E;
end,P=string.unpack,eg=function(_,_,p,E)
    _[15][p]=(E);
end,yg=function(_,p,E,w,N,O)
    if p<=14.0 then
        N=_:Fg(E,N);
        return 31567,w,N,O,p;
    else
        if p~=124.0 then
            p=14;
            w=E[35]();
            return 45154,w,N,O,p;
        else
            O,p=_:Yg(O,p,E);
            return 45154,w,N,O,p;
        end;
    end;
    return nil,w,N,O,p;
end,rg=function(_,_,p,E,w)
    _[8][E+2.0]=w;
    p=66;
    return p;
end,_g=function(_,_,p,E,w)
    E[w+1.0]=_;
    E[w+2.0]=(p);
end,vg=function(_,_,p,E,w)
    p[_]=w[1][E];
end,c=function(_,p,E,w)
    (E)[33]={};
    if not(not p[21842])then
        w=p[21842];
    else
        w=_:h(w,p);
    end;
    return w;
end,og=function(_,p,E,w,N,O,B,h)
    if B<112.0 then
        O=w[15][p];
    else
        if B<167.0 and B>57.0 then
            h=#O;
            return 29831,h,O;
        else
            if B>112.0 then
                _:_g(E,N,O,h);
                return 43066,h,O;
            end;
        end;
    end;
    return nil,h,O;
end,ng=function(_,p,E,w,N,O)
    local B,h;
    if E>9.0 then
        if E>=84.0 then
            E=35;
            p=w[5](O);
        else
            B,h=_:Xg(w);
            if B==60328 then
                return 27291,E,p,N;
            else
                if B==-2 then
                    return-2,E,p,N,h;
                end;
            end;
        end;
    else
        E=(84);
        N=w[5](O);
    end;
    return nil,E,p,N;
end,M=nil,xg=function(_,_,p,E,w,N,O,B,h,Z)
    N=(p-_)/8;
    h=Z[35]();
    O=(nil);
    B=(nil);
    E=(nil);
    w=(nil);
    return E,N,h,B,O,w;
end,x=bit32.countlz,Ng=function(_,_,p)
    p=_[19];
    return p,_[38];
end,Gg=function(_,p,E)
    p=(149+(((_.su((_.tu(E[22903]))-E[29645]-E[31937]))<=_.G[2]and E[22903]or E[15421])-E[26623]));
    E[18311]=p;
    return p;
end,_=function(_,_)
    (_)[15]=(nil);
end,Zg=function(_,_,p)
    (p)[10.0]=(_);
end,wg=function(_,_,p,E)
    E,p=174,(-_[26]);
    return p,E;
end,p=bit32.band,su=bit32.bor,m=function(...)
    (...)[...]=nil;
end,Ug=function(_,p,E,w,N,O,B,h)
    local Z,d,s=31;
    while true do
        if Z~=31.0 then
            if B==O[16]then
                if O[26]then
                    N,d=_:Ng(O,N);
                    return w,-2,N,d;
                end;
                if O[39]then
                    local B=40;
                    repeat
                        if B==40.0 then
                            w,B=_:fg(B,O,w);
                            continue;
                        else
                            if B~=103.0 then
                             else
                                O[29]=w;
                                break;
                            end;
                        end;
                    until false;
                end;
            end;
            O[8][s+1.0]=(E);
            break;
        else
            Z,s=_:kg(s,Z,O);
            continue;
        end;
    end;
    for _=123,230,107 do
        if _>123.0 then
            (O[8])[s+3.0]=(p);
        else
            if not(_<230.0)then
             else
                (O[8])[s+2.0]=h;
                continue;
            end;
        end;
    end;
    return w,nil,N;
end,Vg=function(_,_,p,E,w)
    (_)[E]=(w[15][p]);
end,R=function(_,p,E)
    E=-3808724310+(_.Fu((_.Fu((_.Eu(p[31937]~=p[28420]and p[7486]or p[11923],(p[15421])))>=_.G[3]and p[22903]or p[15421]))>_.G[8]and p[25302]or _.G[9]));
    p[16160]=E;
    return E;
end,E=function(_,_,p)
    _=(p[15421]);
    return _;
end,Ag=function(_,_,p,E,w,N)
    if not(E>108.0)then
        repeat
            _=(w);
        until false;
    else
        while p[18]do
            for E=119,183,64 do
                if E>119.0 then
                    N=p[4];
                else
                    if E<183.0 then
                        p[37],_=p[19]==-245,(p[38]);
                        continue;
                    end;
                end;
            end;
        end;
        return 5769,N,_;
    end;
    return nil,N,_;
end,Bg=function(_,p,E,w)
    (p)[39]=function(N,O)
        local B,h,Z,d,s,Y,v,H,m,t=N[6],N[1],N[3.0],N[8.0],N[5.0],N[4.0],N[10.0],N[9.0],(N[7.0]);
        if h~=1 then
            t=function(...)
                local h,I,V,X,W=p[5](B),1.0;
                local A,f,y;
                repeat
                    local j=Z[I];
                    if j>=3 then
                        if not(j<5)then
                            if j==6 then
                                I=(s[I]);
                            else
                                if p[32]==p[33]then
                                    p[18]=(p[27]);
                                    (p)[16],p[35]=164 and 185 or p[33],p[34];
                                end;
                                if p[36]~=p[33]then
                                    V={...};
                                    (h)[1.0]=(V[1.0]);
                                    (h)[2.0]=(V[2.0]);
                                    I+=1.0;
                                    (h)[3.0]=d[I];
                                    h[4.0]=h[2.0];
                                end;
                                I+=2.0;
                                if p[19]==p[9]then
                                 else
                                    (h)[5.0]=(H[I]);
                                    I+=1.0;
                                    W={[4]=A,[5]=y,[3]=W,[2]=f};
                                    A=h[5.0];
                                    y=(h[4.0]);
                                    f=h[3.0]-A;
                                end;
                                I=(v[I]);
                            end;
                        else
                            if j==4 then
                                if X then
                                    for g,U in X do
                                        if g>=1.0 then
                                            (U)[1]=U;
                                            U[2]=h[g];
                                            (U)[3]=(2);
                                            (X)[g]=nil;
                                        end;
                                    end;
                                end;
                                return;
                            else
                                f=W[2];
                                y=(W[5]);
                                A=(W[4]);
                                W=W[3];
                            end;
                        end;
                    else
                        if not(j>=1)then
                            if p[34]~=p[20]then
                             else
                                p[19],p[30]=p[38],(p[20]);
                            end;
                            if p[27]~=p[28]then
                                (h)[11.0]=(O[v[I]][h[10.0]]);
                                I+=1.0;
                                (h)[12.0]=h[10.0]+H[I];
                                I+=1.0;
                            end;
                            (h)[12.0]=(O[s[I]][h[12.0]]);
                            if p[9]~=p[38]then
                                I+=1.0;
                                h[13.0]=h[10.0]+d[I];
                            end;
                            I+=1.0;
                            if p[36]~=p[37]then
                             else
                                while-p[19]do
                                    p[27],p[35]=-I,(p[4]);
                                end;
                                return p[32];
                            end;
                            if p[28]==p[19]then
                             else
                                (h)[13.0]=O[s[I]][h[13.0]];
                                I+=1.0;
                                h[14.0]=(h[10.0]+d[I]);
                                I+=1.0;
                                (h)[14.0]=O[s[I]][h[14.0]];
                                h[15.0]=h[1.0][h[11.0]];
                                h[16.0]=h[1.0][h[12.0]];
                            end;
                            (h)[17.0]=(h[1.0][h[13.0]]);
                            if p[33]~=p[16]then
                             else
                                if 128 then
                                    (p)[30],p[19]=-p[9],(p[16]);
                                end;
                                return-(139<=40);
                            end;
                            if I==p[18]then
                                if not(p[20])then
                                 else
                                    p[33],p[38]=p[37],52;
                                end;
                            end;
                            if p[18]~=X then
                                h[18.0]=h[1.0][h[14.0]];
                                (h)[19.0]=nil;
                                h[20.0]=(h[15.0]+h[16.0]);
                                I+=7.0;
                                h[15.0]=(h[20.0]%m[I]);
                                I+=1.0;
                                h[19.0]=(p[3](h[18.0],h[15.0]));
                            end;
                            I+=1.0;
                            if p[32]==p[9]then
                                return 129;
                            end;
                            if p[27]==p[4]then
                             else
                                (h)[20.0]=(p[22](h[19.0],m[I]));
                                I+=1.0;
                                h[21.0]=(p[2](h[19.0],d[I]));
                                I+=1.0;
                                h[20.0]=(p[25](h[20.0],h[21.0]));
                                I+=1.0;
                                (h)[18.0]=(h[20.0]%d[I]);
                                (h)[20.0]=h[17.0]+h[18.0];
                                I+=2.0;
                                h[17.0]=h[20.0]%d[I];
                                I+=1.0;
                                h[19.0]=(p[3](h[16.0],h[17.0]));
                                I+=1.0;
                                (h)[20.0]=(p[22](h[19.0],d[I]));
                                I+=1.0;
                                (h)[21.0]=(p[2](h[19.0],d[I]));
                            end;
                            I+=1.0;
                            if p[18]==p[33]then
                             else
                                h[20.0]=(p[25](h[20.0],h[21.0]));
                                I+=1.0;
                                (h)[16.0]=h[20.0]%d[I];
                                h[20.0]=h[15.0]+h[16.0];
                                I+=2.0;
                            end;
                            h[15.0]=(p[14](h[20.0],d[I]));
                            if p[28]==p[4]then
                             else
                                I+=1.0;
                                (h)[19.0]=(p[3](h[18.0],h[15.0]));
                            end;
                            I+=1.0;
                            if p[38]==p[37]then
                             else
                                (h)[20.0]=(p[22](h[19.0],d[I]));
                            end;
                            I+=1.0;
                            if p[32]~=p[28]then
                                h[21.0]=(p[2](h[19.0],d[I]));
                                I+=1.0;
                                (h)[20.0]=(p[25](h[20.0],h[21.0]));
                            end;
                            I+=1.0;
                            h[18.0]=(h[20.0]%d[I]);
                            h[20.0]=h[17.0]+h[18.0];
                            I+=2.0;
                            h[17.0]=h[20.0]%d[I];
                            I+=1.0;
                            (h)[19.0]=(p[3](h[16.0],h[17.0]));
                            I+=1.0;
                            h[20.0]=(p[22](h[19.0],d[I]));
                            I+=1.0;
                            h[21.0]=(p[2](h[19.0],d[I]));
                            I+=1.0;
                            h[20.0]=(p[25](h[20.0],h[21.0]));
                            I+=1.0;
                            (h)[16.0]=(h[20.0]%d[I]);
                            (h[1.0])[h[11.0]]=(h[15.0]);
                            h[1.0][h[12.0]]=(h[16.0]);
                            (h[1.0])[h[13.0]]=(h[17.0]);
                            (h[1.0])[h[14.0]]=(h[18.0]);
                            I+=5.0;
                            I=(s[I]);
                        else
                            if p[9]==p[18]then
                             else
                                if j==2 then
                                    if p[37]~=p[34]then
                                     else
                                        (p)[16],p[30]=p[38],(p[26]);
                                        if not(p[26])then
                                         else
                                            return;
                                        end;
                                    end;
                                    (h)[7.0]=(d[I]);
                                    I+=1.0;
                                    (h)[8.0]=(H[I]);
                                    I+=1.0;
                                    (h)[9.0]=H[I];
                                    I+=1.0;
                                    W=({[4]=A,[5]=y,[3]=W,[2]=f});
                                    A=(h[9.0]);
                                    y=h[8.0];
                                    f=(h[7.0]-A);
                                    I=(v[I]);
                                else
                                    V=false;
                                    f+=A;
                                    if A<=0.0 then
                                        if X~=p[20]then
                                         else
                                            if-p[37]then
                                                return;
                                            end;
                                        end;
                                        V=(f>=y);
                                    else
                                        V=(f<=y);
                                    end;
                                    if V then
                                        h[s[I]+3.0]=f;
                                        I=(v[I]);
                                    end;
                                end;
                            end;
                        end;
                    end;
                    if p[16]==p[28]then
                        (p)[29],p[30]=X+-230,(p[16]);
                    end;
                    I+=1.0;
                until false;
            end;
        else
            t=(function(...)
                local h,I,V,X,W,A,f,y=1.0,0.0,p[5](B),(p[13]());
                local B,j,g,U,k,Q,a,C,z,P,M,J,c,S,D=1.0,1.0;
                repeat
                    local e=Z[j];
                    if p[27]==p[28]then
                     else
                        if not(e>=122)then
                            if e<61 then
                                if p[19]==p[4]then
                                    while p[32]do
                                        p[34],p[18]=p[36],p[27];
                                        p[37],p[36]=p[27]==24,(219);
                                    end;
                                    while p[26]do
                                        (p)[32]=(-29+p[38]);
                                    end;elseif p[26]==p[28]then
                                    return t or 54/21;
                                else
                                    if not(e<30)then
                                        if not(e<45)then
                                            if e>=53 then
                                                if e<57 then
                                                    if p[27]~=p[33]then
                                                        if not(e<55)then
                                                            if e~=56 then
                                                                V[Y[j]]=s;
                                                            else
                                                            end;
                                                        else
                                                            if p[20]~=p[30]then
                                                             else
                                                                if p[9]then
                                                                    return p[19];
                                                                end;
                                                                while p[33]do
                                                                    (p)[38],p[38]=p[34],121;
                                                                end;
                                                            end;
                                                            if e~=54 then
                                                                V[Y[j]][V[v[j]]]=(H[j]);
                                                            else
                                                                V[s[j]]=(d[j]==V[v[j]]);
                                                            end;
                                                        end;
                                                    end;
                                                else
                                                    if not(e<59)then
                                                        if p[30]~=p[28]then
                                                            if e==60 then
                                                                if p[20]==p[38]then
                                                                    p[20]=220;
                                                                    return;
                                                                end;
                                                                if not(D)then
                                                                 else
                                                                    for T,F,K in D do
                                                                        if T>=1.0 then
                                                                            if p[38]==p[33]then
                                                                                return-p[4];
                                                                            end;
                                                                            if p[33]~=p[38]then
                                                                             else
                                                                                if not(-(161 or 48))then
                                                                                 else
                                                                                    return 1;
                                                                                end;
                                                                            end;
                                                                            F[1]=F;
                                                                            (F)[2]=V[T];
                                                                            (F)[3]=(2);
                                                                            D[T]=(nil);
                                                                        end;
                                                                    end;
                                                                end;
                                                                return V[Y[j]];
                                                            else
                                                                k=(k[Q]);
                                                            end;
                                                        end;
                                                    else
                                                        if e~=58 then
                                                            V[v[j]]=V[s[j]]~=d[j];
                                                        else
                                                            k[Q]=(c);
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if not(e<49)then
                                                    if e<51 then
                                                        if e==50 then
                                                            Q=H[j];
                                                            c=(V);
                                                        else
                                                            V[v[j]]=#V[s[j]];
                                                        end;
                                                    else
                                                        if p[36]==p[4]then
                                                            return;
                                                        end;
                                                        if e~=52 then
                                                            if p[20]==p[29]then
                                                                while p[33]do
                                                                    (p)[30],p[38]=p[32],90;
                                                                end;
                                                                while-p[28]do
                                                                    (p)[37],p[33]=145<=(169<100),124;
                                                                    return-p[32];
                                                                end;
                                                            end;
                                                            if p[19]==p[4]then
                                                                return;
                                                            end;
                                                            k=V[Y[j]];
                                                            Q=k[2];
                                                            c=#Q;
                                                            W=c>0.0 and{};
                                                            J=p[39](k,W);
                                                            (p[11])(J,X);
                                                            (V)[s[j]]=J;
                                                            if p[28]==p[35]then
                                                                while p[38]do
                                                                    return p[20];
                                                                end;elseif p[33]==p[30]then
                                                                while p[16]do
                                                                    return;
                                                                end;
                                                                while-p[19]do
                                                                    (p)[18],p[37]=178*91,(-93);
                                                                end;
                                                            else
                                                                if not(W)then
                                                                 else
                                                                    for T=1.0,c do
                                                                        if p[16]~=p[37]then
                                                                         else
                                                                            if not(p[38])then
                                                                             else
                                                                                return;
                                                                            end;
                                                                        end;
                                                                        if p[9]~=p[35]then
                                                                            J=(Q[T]);
                                                                            k=J[1];
                                                                        end;
                                                                        A=(J[3]);
                                                                        if p[9]==p[38]then
                                                                            if not(78)then
                                                                             else
                                                                                p[4],p[33]=-p[20],p[37];
                                                                                return-p[26];
                                                                            end;
                                                                        else
                                                                            if p[34]==p[20]then
                                                                                W=0;
                                                                            else
                                                                                if k==0.0 then
                                                                                    if not(not D)then
                                                                                     else
                                                                                        D={};
                                                                                    end;
                                                                                    U=(D[A]);
                                                                                    if not(not U)then
                                                                                     else
                                                                                        U=({[1]=V,[3]=A});
                                                                                        D[A]=U;
                                                                                    end;
                                                                                    (W)[T-1.0]=(U);
                                                                                else
                                                                                    if k==1.0 then
                                                                                        (W)[T-1.0]=V[A];
                                                                                    else
                                                                                        (W)[T-1.0]=(O[A]);
                                                                                    end;
                                                                                end;
                                                                            end;
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        else
                                                            h=(Y[j]);
                                                            V[h]();
                                                            h-=1.0;
                                                        end;
                                                    end;
                                                else
                                                    if e>=47 then
                                                        if e~=48 then
                                                            if D then
                                                                for T,F in D do
                                                                    if T>=1.0 then
                                                                        if p[20]~=p[30]then
                                                                         else
                                                                            (p)[28]=110;
                                                                            if-p[4]then
                                                                                (p)[28]=(-p[16]);
                                                                                (p)[30]=(p[19]);
                                                                            end;
                                                                        end;
                                                                        if p[36]~=p[4]then
                                                                         else
                                                                            while-77 do
                                                                                (p)[19]=197/-18;
                                                                            end;
                                                                            p[28]=(p[34]);
                                                                        end;
                                                                        (F)[1]=F;
                                                                        F[2]=(V[T]);
                                                                        (F)[3]=(2);
                                                                        D[T]=nil;
                                                                    end;
                                                                end;
                                                            end;
                                                            return V[Y[j]]();
                                                        else
                                                            if p[28]==p[35]then
                                                                if p[26]then
                                                                    return;
                                                                end;
                                                                if not(p[38]*-31)then
                                                                 else
                                                                    return p[37];
                                                                end;
                                                            end;
                                                            V[s[j]]=(p[3](V[Y[j]],V[v[j]]));
                                                        end;
                                                    else
                                                        if e~=46 then
                                                            k=k[Q];
                                                        else
                                                            c=V;
                                                            W=(s[j]);
                                                            c=c[W];
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        else
                                            if e<37 then
                                                if not(e>=33)then
                                                    if t~=p[4]then
                                                     else
                                                        if not(p[20])then
                                                         else
                                                            return;
                                                        end;
                                                    end;
                                                    if not(e>=31)then
                                                        k-=Q;
                                                    else
                                                        if e~=32 then
                                                            if not(not(V[Y[j]]<V[v[j]]))then
                                                             else
                                                                j=(s[j]);
                                                            end;
                                                        else
                                                            c=(c[W]);
                                                            W=V;
                                                        end;
                                                    end;
                                                else
                                                    if not(e>=35)then
                                                        if e~=34 then
                                                            c+=W;
                                                            k[Q]=(c);
                                                        else
                                                            (V)[v[j]]=V[s[j]]>d[j];
                                                        end;
                                                    else
                                                        if e==36 then
                                                            if p[19]==p[4]then
                                                             else
                                                                if d[j]<V[s[j]]then
                                                                    j=(v[j]);
                                                                end;
                                                            end;
                                                        else
                                                            W=(s[j]);
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if not(e<41)then
                                                    if e<43 then
                                                        if p[19]==p[33]then
                                                            p[36]=(155<94==p[19]);
                                                        else
                                                            if e~=42 then
                                                                c=(c[W]);
                                                                W=(d[j]);
                                                                c=c[W];
                                                            else
                                                                J=(v[j]);
                                                                W=W[J];
                                                            end;
                                                        end;
                                                    else
                                                        if e==44 then
                                                            Q=Y[j];
                                                            for T=k,Q do
                                                                c=(V);
                                                                W=T;
                                                                T=nil;
                                                                (c)[W]=T;
                                                            end;
                                                        else
                                                            if not(not(V[Y[j]]<m[j]))then
                                                             else
                                                                j=s[j];
                                                            end;
                                                        end;
                                                    end;
                                                else
                                                    if e>=39 then
                                                        if t~=p[33]then
                                                            if e~=40 then
                                                                if V[s[j]]==V[v[j]]then
                                                                    j=(Y[j]);
                                                                end;
                                                            else
                                                                V[Y[j]]=H[j]<=m[j];
                                                            end;
                                                        end;
                                                    else
                                                        if e==38 then
                                                            c-=W;
                                                            k[Q]=(c);
                                                        else
                                                            c=V;
                                                            W=(Y[j]);
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    else
                                        if e>=15 then
                                            if p[33]==p[34]then
                                                while-110 do
                                                    return;
                                                end;
                                                return;elseif p[30]==p[33]then
                                                (p)[16]=(205);
                                            else
                                                if e>=22 then
                                                    if p[4]==p[30]then
                                                        while p[30]do
                                                            return;
                                                        end;
                                                        p[19],p[38]=t,(p[28]);
                                                    else
                                                        if not(e<26)then
                                                            if not(e<28)then
                                                                if e==29 then
                                                                    Q=(s[j]);
                                                                    c=(nil);
                                                                else
                                                                    if p[18]==p[33]then
                                                                     else
                                                                        (V)[Y[j]]=Y;
                                                                    end;
                                                                end;
                                                            else
                                                                if e~=27 then
                                                                    c=(O);
                                                                else
                                                                    k=(O[s[j]]);
                                                                    (k[1])[k[3]]=(V[v[j]]);
                                                                end;
                                                            end;
                                                        else
                                                            if t~=p[4]then
                                                             else
                                                                if 196 then
                                                                    p[4]=(116);
                                                                end;
                                                            end;
                                                            if p[19]==p[33]then
                                                                while-200 do
                                                                    p[30]=-p[16];
                                                                    (p)[33]=p[35];
                                                                end;
                                                                if not(p[33])then
                                                                 else
                                                                    return;
                                                                end;elseif p[33]==p[35]then
                                                                if not(t)then
                                                                 else
                                                                    (p)[28],p[30]=p[35],(-(-161));
                                                                    (p)[26],p[26]=p[4],(-t);
                                                                end;elseif not(e>=24)then
                                                                if p[36]==p[20]then
                                                                    return p[37];elseif p[19]==p[4]then
                                                                    p[33],p[34]=p[27]>-75,(-p[16]);
                                                                    while p[33]do
                                                                        return 38;
                                                                    end;elseif e~=23 then
                                                                    k=(V);
                                                                    Q=(s[j]);
                                                                    c=(d[j]);
                                                                else
                                                                    (V)[s[j]]=V[v[j]]==d[j];
                                                                end;
                                                            else
                                                                if e==25 then
                                                                    (V)[s[j]]=m[j]+d[j];
                                                                else
                                                                    O[v[j]][H[j]]=V[Y[j]];
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                else
                                                    if not(e>=18)then
                                                        if not(e>=16)then
                                                            if p[29]==p[4]then
                                                                return;
                                                            end;
                                                            V[v[j]]=d[j]~=H[j];
                                                        else
                                                            if e==17 then
                                                                Q=(Y[j]);
                                                                k=(k[Q]);
                                                            else
                                                                V[Y[j]]=V[s[j]];
                                                            end;
                                                        end;
                                                    else
                                                        if e>=20 then
                                                            if e==21 then
                                                                for T=k,Q do
                                                                    if p[34]~=p[9]then
                                                                     else
                                                                        while-(64*91)do
                                                                            p[30]=p[34];
                                                                            return 241;
                                                                        end;
                                                                    end;
                                                                    c=(V);
                                                                    W=T;
                                                                    T=(nil);
                                                                    (c)[W]=(T);
                                                                end;
                                                            else
                                                                Q=(s[j]);
                                                                c=V;
                                                            end;
                                                        else
                                                            if e~=19 then
                                                                (V)[s[j]]=(d[j]);
                                                            else
                                                                Q[c]=k;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        else
                                            if not(e<7)then
                                                if not(e<11)then
                                                    if not(e>=13)then
                                                        if e==12 then
                                                            (V)[v[j]]=Z;
                                                        else
                                                            Q=v[j];
                                                        end;
                                                    else
                                                        if e==14 then
                                                            k=(s[j]);
                                                            V[k]=V[k](V[k+1.0]);
                                                            h=k;
                                                        else
                                                            if p[9]~=p[18]then
                                                             else
                                                                while true do
                                                                    p[26]=(-241*p[35]);
                                                                    return;
                                                                end;
                                                                (p)[28],p[38]=p[19],p[35];
                                                            end;
                                                            k=d[j];
                                                            Q=k[2];
                                                            c=(#Q);
                                                            W=(c>0.0 and{});
                                                            J=p[39](k,W);
                                                            (p[11])(J,X);
                                                            V[v[j]]=(J);
                                                            if not(W)then
                                                             else
                                                                for T=1.0,c do
                                                                    J=Q[T];
                                                                    k=J[1];
                                                                    A=J[3];
                                                                    if k==0.0 then
                                                                        if not(not D)then
                                                                         else
                                                                            D=({});
                                                                        end;
                                                                        U=D[A];
                                                                        if not(not U)then
                                                                         else
                                                                            U=({[1]=V,[3]=A});
                                                                            D[A]=(U);
                                                                        end;
                                                                        W[T-1.0]=(U);
                                                                    else
                                                                        if k~=1.0 then
                                                                            (W)[T-1.0]=(O[A]);
                                                                        else
                                                                            W[T-1.0]=(V[A]);
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                else
                                                    if e<9 then
                                                        if e~=8 then
                                                            k=Y[j];
                                                            Q=(v[j]);
                                                            h=k+Q-1.0;
                                                            if not(D)then
                                                             else
                                                                for T,F,K in D do
                                                                    if not(T>=1.0)then
                                                                     else
                                                                        (F)[1]=(F);
                                                                        F[2]=V[T];
                                                                        (F)[3]=2;
                                                                        (D)[T]=(nil);
                                                                    end;
                                                                end;
                                                            end;
                                                            return V[k](p[18](h,V,k+1.0));
                                                        else
                                                            (V)[Y[j]]=(m[j]<=V[s[j]]);
                                                        end;
                                                    else
                                                        if e==10 then
                                                            if p[16]~=p[4]then
                                                                I=(v[j]);
                                                                f,g=p[38](...);
                                                                for T=1.0,I,1 do
                                                                    (V)[T]=g[T];
                                                                end;
                                                                B=(I+1.0);
                                                            end;
                                                        else
                                                            if p[29]==p[9]then
                                                                if not(p[36])then
                                                                 else
                                                                    p[30]=(206);
                                                                    p[35],p[27]=p[19]+t,(-1%p[34]);
                                                                end;
                                                                while p[26]do
                                                                    return-p[30];
                                                                end;
                                                            end;
                                                            if V[Y[j]]<=V[s[j]]then
                                                                j=v[j];
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if p[36]~=p[4]then
                                                 else
                                                    while true do
                                                        return;
                                                    end;
                                                    while p[16]do
                                                        (p)[37],p[38]=p[30],p[26];
                                                        return;
                                                    end;
                                                end;
                                                if e>=3 then
                                                    if e>=5 then
                                                        if e==6 then
                                                            k=(V);
                                                            Q=(s[j]);
                                                        else
                                                            c=(k);
                                                            k=(3);
                                                        end;
                                                    else
                                                        if e~=4 then
                                                            (V)[v[j]]=V[Y[j]]>=H[j];
                                                        else
                                                            (V)[s[j]]=d[j]<m[j];
                                                        end;
                                                    end;
                                                else
                                                    if not(e>=1)then
                                                        k=Y[j];
                                                        Q=(v[j]);
                                                        c=V[k];
                                                        (p[21])(V,k+1.0,k+s[j],Q+1.0,c);
                                                    else
                                                        if e~=2 then
                                                            (V)[s[j]]=N;
                                                        else
                                                            k=(nil);
                                                            Q=nil;
                                                            c=nil;
                                                            W=(69);
                                                            while true do
                                                                if W>63.0 then
                                                                    if not(W<=69.0)then
                                                                        c=4503599627370495;
                                                                        W=(-2147483584+((p[37][5.0]((p[37][19.0](e,(e)))-W))-W+W-W));
                                                                        continue;
                                                                    else
                                                                        k=(214.0);
                                                                        Q=0;
                                                                        W=93+((p[37][18.0]((p[37][15.0](e,(e)))))+W-e+e-W);
                                                                        continue;
                                                                    end;
                                                                else
                                                                    Q*=c;
                                                                    break;
                                                                end;
                                                            end;
                                                            c=p[37];
                                                            J=(nil);
                                                            A=(nil);
                                                            W=(92);
                                                            while true do
                                                                if W<110.0 and W>11.0 then
                                                                    J=(18.0);
                                                                    W=(-181+((p[37][17.0]((p[37][14.0]((p[37][5.0]((p[37][9.0](W,W))))<W and e or W)),(e)))+W));
                                                                    continue;
                                                                else
                                                                    if W<92.0 then
                                                                        if p[37]~=p[20]then
                                                                            c=(c[J]);
                                                                            J=(p[37]);
                                                                            A=(22.0);
                                                                            W=-22418+(p[37][15.0]((p[37][18.0]((p[37][22.0]((e>W and W or e)-e))))==e and e or W,(W)));
                                                                        end;
                                                                        continue;
                                                                    else
                                                                        if W>92.0 then
                                                                            J=(J[A]);
                                                                            A=(p[37]);
                                                                            break;
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                            U=nil;
                                                            W=(27);
                                                            repeat
                                                                if W~=27.0 then
                                                                    A=A[U];
                                                                    break;
                                                                else
                                                                    U=(5.0);
                                                                    W=35+((p[37][20.0]((p[37][20.0](e+e+W))-e))~=e and W or W);
                                                                    continue;
                                                                end;
                                                            until false;
                                                            U=p[37];
                                                            S=nil;
                                                            W=80;
                                                            while true do
                                                                if W==80.0 then
                                                                    S=14.0;
                                                                    W=-49+((p[37][20.0]((p[37][9.0]((e<=e and W or e)+W,e,W))-W))-e);elseif p[18]==p[37]then
                                                                    while p[33]+184 do
                                                                        return;
                                                                    end;
                                                                    if not(161)then
                                                                     else
                                                                        p[4]=p[38];
                                                                        (p)[27],p[37]=p[37],p[19];
                                                                    end;
                                                                else
                                                                    if W==111.0 then
                                                                        U=U[S];
                                                                        break;
                                                                    end;
                                                                end;
                                                            end;
                                                            S=e;
                                                            C=(nil);
                                                            W=11;
                                                            while true do
                                                                if p[35]~=p[20]then
                                                                    if not(W>11.0)then
                                                                        if p[35]~=p[20]then
                                                                         else
                                                                            if not(p[36])then
                                                                             else
                                                                                p[18],p[9]=p[30],p[36];
                                                                                p[19]=p[20];
                                                                            end;
                                                                        end;
                                                                        C=Z[j];
                                                                        W=69+((p[37][14.0](W+e+W>=W and W or W))+W+e);
                                                                    else
                                                                        S-=C;
                                                                        C=(e);
                                                                        break;
                                                                    end;
                                                                end;
                                                            end;
                                                            S-=C;
                                                            W=66;
                                                            repeat
                                                                if not(W>57.0)then
                                                                    if not(not S)then
                                                                     else
                                                                        if p[27]~=p[33]then
                                                                            S=(Z[j]);
                                                                        end;
                                                                    end;
                                                                    W=-4294967195+(p[37][5.0]((p[37][15.0]((p[37][17.0]((p[37][13.0](W,(e)))+W<=e and e or e,(e))),(e)))));elseif W~=68.0 then
                                                                    C=Z[j];
                                                                    S=(S==C);
                                                                    if S then
                                                                        S=(Z[j]);
                                                                    end;
                                                                    W=(-9+(((p[37][19.0]((p[37][19.0](e,(e)))-e-e,(e)))==e and e or e)<=W and W or W));
                                                                else
                                                                    U=U(S);
                                                                    break;
                                                                end;
                                                            until false;
                                                            A=A(U);
                                                            U=e;
                                                            S=Z[j];
                                                            W=(39);
                                                            while true do
                                                                if W~=90.0 then
                                                                    J=J(A,U,S);
                                                                    c=c(J);
                                                                    W=(170+((p[37][13.0](W-W+e,(e)))-W-e-W));
                                                                    continue;
                                                                else
                                                                    J=(e);
                                                                    break;
                                                                end;
                                                            end;
                                                            c=c>=J;
                                                            W=70;
                                                            while true do
                                                                if W>70.0 and W<109.0 then
                                                                    Q+=c;
                                                                    break;elseif W>104.0 then
                                                                    if not(not c)then
                                                                     else
                                                                        c=(Z[j]);
                                                                    end;
                                                                    W=(-4294966744+(p[37][15.0]((p[37][5.0]((((p[37][13.0](e,(e)))==e and W or W)<e and e or W)+e)),(e))));
                                                                else
                                                                    if not(W<104.0)then
                                                                     else
                                                                        if not(c)then
                                                                         else
                                                                            c=(Z[j]);
                                                                        end;
                                                                        W=(-29+((p[37][22.0]((p[37][22.0]((p[37][5.0](e)),W))+W))-e+e));
                                                                        continue;
                                                                    end;
                                                                end;
                                                            end;
                                                            k+=Q;
                                                            W=(126);
                                                            repeat
                                                                if W==126.0 then
                                                                    Z[j]=k;
                                                                    W=-57+((p[37][22.0]((e==W and e or W)-e-W-e,W,e))+W);
                                                                    continue;
                                                                else
                                                                    if W==69.0 then
                                                                        k=(V);
                                                                        break;
                                                                    end;
                                                                end;
                                                            until false;
                                                            Q=(s[j]);
                                                            c=m[j];
                                                            J=(d[j]);
                                                            W=(56);
                                                            while true do
                                                                if p[4]~=p[9]then
                                                                 else
                                                                    if not(p[27])then
                                                                     else
                                                                        return-234;
                                                                    end;
                                                                    while true do
                                                                        return p[9];
                                                                    end;
                                                                end;
                                                                if W<56.0 then
                                                                    if p[38]==p[28]then
                                                                     else
                                                                        k[Q]=(c);
                                                                        break;
                                                                    end;
                                                                else
                                                                    if W>55.0 then
                                                                        if p[18]~=p[28]then
                                                                            c=(c>=J);
                                                                            W=-1+((p[37][22.0]((p[37][14.0]((p[37][18.0]((p[37][17.0](e,(e))))))),e,W))-e>e and W or W);
                                                                        end;
                                                                        continue;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if e>=91 then
                                    if e<106 then
                                        if not(e>=98)then
                                            if p[34]==p[20]then
                                             else
                                                if e>=94 then
                                                    if p[36]==p[20]then
                                                        while p[16]do
                                                            (p)[27]=(p[9]);
                                                        end;elseif e>=96 then
                                                        if p[18]==p[9]then
                                                         else
                                                            if e==97 then
                                                                O[Y[j]][V[v[j]]]=V[s[j]];
                                                            else
                                                                V[s[j]]=(V[v[j]]<=d[j]);
                                                            end;
                                                        end;
                                                    else
                                                        if e~=95 then
                                                            if m[j]~=V[s[j]]then
                                                                j=(Y[j]);
                                                            end;
                                                        else
                                                            V[s[j]]=nil;
                                                        end;
                                                    end;
                                                else
                                                    if not(e<92)then
                                                        if e==93 then
                                                            (V)[v[j]]=V[Y[j]]^V[s[j]];
                                                        else
                                                            if p[35]~=p[9]then
                                                             else
                                                                if 112 then
                                                                    (p)[9],p[30]=p[33],(p[35]);
                                                                    (p)[19],p[36]=p[29],(153);
                                                                end;
                                                                (p)[29],p[32]=p[29]*p[18],161>p[30];
                                                            end;
                                                            c=(c[W]);
                                                            W=(m[j]);
                                                            c*=W;
                                                        end;
                                                    else
                                                        k=(Y[j]);
                                                        Q=(f-I-1.0);
                                                        if p[4]==p[35]then
                                                            if not(t^(58>=253))then
                                                             else
                                                                (p)[35]=p[35];
                                                                return p[18];
                                                            end;elseif p[38]==p[9]then
                                                            while p[4]*p[30]do
                                                                p[27]=(p[18]);
                                                                return 129;
                                                            end;elseif Q<0.0 then
                                                            if p[37]==p[29]then
                                                                (p)[18]=(p[4]);
                                                                (p)[18],p[19]=p[35],-73;
                                                            end;
                                                            Q=(-1.0);
                                                        end;
                                                        if p[18]==p[37]then
                                                            Q,p[35]=p[36],(p[38]);
                                                            return p[9];
                                                        end;
                                                        c=0.0;
                                                        for N=k,k+Q do
                                                            if p[20]~=p[28]then
                                                             else
                                                                return;
                                                            end;
                                                            (V)[N]=g[B+c];
                                                            c+=1.0;
                                                        end;
                                                        h=k+Q;
                                                    end;
                                                end;
                                            end;
                                        else
                                            if p[35]==p[4]then
                                                if not(214)then
                                                 else
                                                    (p)[33],p[18]=p[34],(p[29]);
                                                end;
                                                p[37],p[34]=p[38],p[34];
                                            end;
                                            if e<102 then
                                                if e>=100 then
                                                    if e~=101 then
                                                        (V)[s[j]]=m[j]<V[Y[j]];
                                                    else
                                                        J=v[j];
                                                        W=(W[J]);
                                                    end;
                                                else
                                                    if e==99 then
                                                        if p[30]~=p[33]then
                                                         else
                                                            while p[26]do
                                                                (p)[32],p[4]=p[27],(155);
                                                                return;
                                                            end;
                                                        end;
                                                        k=52.0;
                                                        Q=(nil);
                                                        c=(nil);
                                                        W=(74);
                                                        repeat
                                                            if W<74.0 and W>12.0 then
                                                                c=(4503599627370495);
                                                                W=(-21+((p[37][22.0]((p[37][9.0]((p[37][19.0]((p[37][22.0](e,e,e)),(2)))>=e and W or e,e)),W))+W));
                                                                continue;
                                                            else
                                                                if W>33.0 and W<123.0 then
                                                                    Q=0;
                                                                    W=(8+(p[37][14.0]((p[37][13.0]((e+e>=W and W or e)>=W and W or W,(11)))+W)));
                                                                    continue;
                                                                else
                                                                    if W>74.0 then
                                                                        c=(p[37]);
                                                                        break;
                                                                    else
                                                                        if not(W<33.0)then
                                                                         else
                                                                            if p[27]~=p[28]then
                                                                             else
                                                                                if not(p[33])then
                                                                                 else
                                                                                    p[37]=p[30];
                                                                                end;
                                                                                if not(-p[32])then
                                                                                 else
                                                                                    (p)[30],p[38]=104==166,p[27];
                                                                                end;
                                                                            end;
                                                                            Q*=c;
                                                                            W=210+((((p[37][22.0]((p[37][9.0](W))))+e<=e and e or e)<=e and W or e)-e);
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        until false;
                                                        J=(nil);
                                                        A=nil;
                                                        U=(nil);
                                                        W=(114);
                                                        while true do
                                                            if W>109.0 and W<116.0 then
                                                                J=20.0;
                                                                W=(-4294967254+(p[37][20.0]((p[37][5.0]((p[37][22.0](((p[37][20.0](e,W,W))<=e and e or e)-e)))),W,e)));
                                                            else
                                                                if W<67.0 then
                                                                    c=(c[J]);
                                                                    W=116+(p[37][13.0]((p[37][14.0]((p[37][9.0]((p[37][20.0](e>e and W or e))-W,W,e)))),(7)));elseif W>67.0 and W<109.0 then
                                                                    J=(J[A]);
                                                                    W=(-130962+(p[37][13.0]((p[37][9.0](e+W+e<e and e or W))-e,(p[37][10.0]('\>\i\56',"\0\u{000}\x00\0\0\0\u{000}\15")))));elseif W<114.0 and W>70.0 then
                                                                    A=(p[37]);
                                                                    U=22.0;
                                                                    break;
                                                                else
                                                                    if p[29]==p[4]then
                                                                        p[29]=p[29]*p[34];
                                                                        (p)[37],p[33]=p[37]<=-26,(116);
                                                                    else
                                                                        if W>114.0 then
                                                                            J=p[37];
                                                                            W=67+(p[37][19.0](((e+e+W~=e and W or e)>=W and W or e)-W,(0)));
                                                                            continue;
                                                                        else
                                                                            if W<70.0 and W>41.0 then
                                                                                A=14.0;
                                                                                W=(70+(p[37][18.0]((p[37][20.0]((p[37][18.0]((p[37][13.0](W+W-W,(25))))),W)))));
                                                                                continue;
                                                                            end;
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        if p[32]~=p[37]then
                                                         else
                                                            p[9]=p[16];
                                                        end;
                                                        if p[26]==p[9]then
                                                         else
                                                            S=nil;
                                                            W=74;
                                                            while true do
                                                                if W==74.0 then
                                                                    A=A[U];
                                                                    W=(107+((p[37][22.0]((p[37][15.0]((p[37][15.0]((p[37][18.0](W+W)),(4))),(29))),W,W))-W));
                                                                    continue;elseif W==33.0 then
                                                                    U=(e);
                                                                    W=-20+((p[37][14.0](e-W-W-W))-e+e);
                                                                    continue;elseif W==12.0 then
                                                                    S=(Z[j]);
                                                                    W=123+(p[37][15.0]((p[37][9.0]((p[37][13.0]((p[37][14.0](W))+e,(W))),e))-e,(W)));
                                                                    continue;elseif W==123.0 then
                                                                    U-=S;
                                                                    W=-69+((W-W+e<W and e or W)-W+W<W and e or e);
                                                                    continue;elseif W==30.0 then
                                                                    S=(Z[j]);
                                                                    W=(170+((p[37][20.0]((p[37][14.0](e+e+e-e)),W))-e));
                                                                    continue;
                                                                else
                                                                    if W==101.0 then
                                                                        U=U<S;
                                                                        break;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        if U then
                                                            U=Z[j];
                                                        end;
                                                        if p[34]~=p[4]then
                                                            if not U then
                                                                U=(Z[j]);
                                                            end;
                                                        end;
                                                        if p[32]==p[20]then
                                                         else
                                                            C=(nil);
                                                            W=45;
                                                            repeat
                                                                if W==45.0 then
                                                                    S=Z[j];
                                                                    U+=S;
                                                                    S=(Z[j]);
                                                                    W=39+(p[37][9.0]((p[37][18.0]((p[37][17.0](W,(29)))+e+W+W)),W,W));
                                                                else
                                                                    if W==40.0 then
                                                                        C=(Z[j]);
                                                                        A=A(U,S,C);
                                                                        break;
                                                                    end;
                                                                end;
                                                            until false;
                                                        end;
                                                        U=(e);
                                                        if p[38]==p[4]then
                                                            if not(-122 and-49)then
                                                             else
                                                                return;
                                                            end;
                                                        end;
                                                        W=119;
                                                        while true do
                                                            if p[37]==p[32]then
                                                                (p)[16],p[34]=p[9]/p[19],230;elseif W==119.0 then
                                                                A+=U;
                                                                W=106+(p[37][18.0]((p[37][14.0]((p[37][22.0]((p[37][13.0]((p[37][9.0](W,e,W)),(16)))))))-W));
                                                                continue;elseif W==106.0 then
                                                                J=J(A);
                                                                A=(e);
                                                                W=(-41+((p[37][9.0]((p[37][18.0]((p[37][5.0]((p[37][17.0]((p[37][9.0](W,W,e)),(18))))))),e,e))+W));
                                                                continue;
                                                            else
                                                                if t==p[37]then
                                                                    while p[36]<=p[29]do
                                                                        return;
                                                                    end;
                                                                    p[30],t=37,-k;
                                                                else
                                                                    if W==65.0 then
                                                                        U=Z[j];
                                                                        break;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        c=c(J,A,U);
                                                        W=(102);
                                                        repeat
                                                            if W==102.0 then
                                                                if p[27]~=p[4]then
                                                                 else
                                                                    if-p[9]then
                                                                        return;
                                                                    end;
                                                                end;
                                                                J=Z[j];
                                                                W=-86+((p[37][18.0](((p[37][9.0](W<W and W or e,e))<=W and W or e)-e))+e);
                                                                continue;elseif W==13.0 then
                                                                c-=J;
                                                                Q+=c;
                                                                W=(-4243069098+((p[37][19.0]((p[37][19.0](e,(W)))-e,(W)))-W-e+e));
                                                                continue;
                                                            else
                                                                if W~=8.0 then
                                                                 else
                                                                    k+=Q;
                                                                    break;
                                                                end;
                                                            end;
                                                        until false;
                                                        (Z)[j]=k;
                                                        W=89;
                                                        repeat
                                                            if W<=54.0 then
                                                                if W~=54.0 then
                                                                    k=k==Q;
                                                                    if p[26]==p[20]then
                                                                        while p[28]do
                                                                            p[35]=(t>=p[34]);
                                                                        end;
                                                                        return p[28]<(237<=176);
                                                                    else
                                                                        if not(k)then
                                                                         else
                                                                            k=(Y[j]);
                                                                            j=k;
                                                                        end;
                                                                    end;
                                                                    break;
                                                                else
                                                                    Q=(H[j]);
                                                                    W=(-4286578758+(p[37][9.0]((p[37][5.0]((p[37][13.0]((p[37][20.0](e,W))-W-e,(p[37][10.0]("<i8",'\x09\0\z  \x00\z \0\0\0\0\0')))))),e)));
                                                                    continue;
                                                                end;
                                                            else
                                                                if not(W<=89.0)then
                                                                    if W<115.0 then
                                                                        Q=v[j];
                                                                        W=114+(p[37][22.0](((p[37][18.0]((e>=e and W or W)-W))>=W and W or W)-e));
                                                                    else
                                                                        k=(k[Q]);
                                                                        W=-61+((p[37][19.0]((p[37][14.0](W+W+W)),(20)))+e<W and e or W);
                                                                    end;
                                                                else
                                                                    k=V;
                                                                    W=11+(W+W+e+e+e-e>W and W or W);
                                                                end;
                                                            end;
                                                        until false;
                                                    else
                                                        Q=(s[j]);
                                                    end;
                                                end;
                                            else
                                                if e<104 then
                                                    if e==103 then
                                                        V[v[j]]=p[5](Y[j]);
                                                    else
                                                        k=V;
                                                        Q=v[j];
                                                    end;
                                                else
                                                    if e~=105 then
                                                        (O[v[j]])[d[j]]=H[j];
                                                    else
                                                        k=(s[j]);
                                                        Q=0.0;
                                                        for N=k,k+(v[j]-1.0)do
                                                            V[N]=(g[B+Q]);
                                                            Q+=1.0;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    else
                                        if not(e<114)then
                                            if not(e>=118)then
                                                if e>=116 then
                                                    if e~=117 then
                                                        (V)[s[j]]=O[v[j]][V[Y[j]]];
                                                    else
                                                        if p[34]~=p[33]then
                                                            k=-62.0;
                                                            Q=(nil);
                                                        end;
                                                        c=(nil);
                                                        if p[4]==p[34]then
                                                            (p)[35],p[29]=110,p[28];
                                                            while p[30]do
                                                                return;
                                                            end;
                                                        end;
                                                        if p[20]~=p[19]then
                                                            W=(nil);
                                                            J=(24);
                                                            repeat
                                                                if J==24.0 then
                                                                    if p[27]==p[28]then
                                                                     else
                                                                        Q=0;
                                                                        J=140+(J+J+J-J-J-e-J);
                                                                    end;
                                                                else
                                                                    if J==23.0 then
                                                                        c=4503599627370495;
                                                                        J=8+(p[37][18.0]((p[37][9.0](J-J,e))-e-J-e));elseif J==10.0 then
                                                                        Q*=c;
                                                                        J=(-490733471+(p[37][19.0]((p[37][22.0]((p[37][22.0]((p[37][19.0]((p[37][20.0](e)),(J))),e,e))))+e,(J))));
                                                                        continue;
                                                                    else
                                                                        if J==97.0 then
                                                                            c=(p[37]);
                                                                            W=(5.0);
                                                                            J=-138+(((p[37][19.0](J,(18)))+J-e+e~=J and e or J)+J);
                                                                            continue;
                                                                        else
                                                                            if J~=76.0 then
                                                                             else
                                                                                c=(c[W]);
                                                                                break;
                                                                            end;
                                                                        end;
                                                                    end;
                                                                end;
                                                            until false;
                                                        end;
                                                        A=nil;
                                                        J=(101);
                                                        while true do
                                                            if J==101.0 then
                                                                W=p[37];
                                                                A=5.0;
                                                                J=-808+(p[37][19.0]((p[37][17.0]((p[37][20.0]((p[37][5.0](J))+J,e))==e and e or J,(10))),(7)));
                                                                continue;
                                                            else
                                                                if J~=0.0 then
                                                                 else
                                                                    if p[29]~=p[28]then
                                                                     else
                                                                        if p[26]then
                                                                            (p)[28],p[9]=-22~=(50==106),190;
                                                                            return 161;
                                                                        end;
                                                                        while p[16]do
                                                                            return;
                                                                        end;
                                                                    end;
                                                                    W=(W[A]);
                                                                    break;
                                                                end;
                                                            end;
                                                        end;
                                                        A=(p[37]);
                                                        U=14.0;
                                                        A=A[U];
                                                        U=e;
                                                        S=nil;
                                                        J=16;
                                                        repeat
                                                            if J>16.0 then
                                                                if J~=66.0 then
                                                                    A=A(U);
                                                                    J=60+(p[37][14.0]((p[37][20.0]((p[37][17.0](J,(20)))-J,e,J))+J+e));
                                                                else
                                                                    U=e;
                                                                    A+=U;
                                                                    break;
                                                                end;
                                                            else
                                                                S=(Z[j]);
                                                                U-=S;
                                                                J=(-16383953+((p[37][19.0]((p[37][20.0](J+e+e)),(J)))+J-J));
                                                                continue;
                                                            end;
                                                        until false;
                                                        if p[38]==p[4]then
                                                            (p)[20],p[29]=p[29],p[28];
                                                            if p[34]then
                                                                return;
                                                            end;
                                                        end;
                                                        J=(15);
                                                        while true do
                                                            if J~=15.0 then
                                                                W-=A;
                                                                break;
                                                            else
                                                                if p[34]~=p[9]then
                                                                 else
                                                                    return;
                                                                end;
                                                                W=W(A);
                                                                A=(Z[j]);
                                                                J=136+((p[37][9.0]((p[37][20.0](J,J))-e-J>J and J or J))-e);
                                                                continue;
                                                            end;
                                                        end;
                                                        if p[20]==p[34]then
                                                         else
                                                            c=c(W);
                                                            J=48;
                                                            repeat
                                                                if J<100.0 and J>89.0 then
                                                                    W=(e);
                                                                    J=(-105+((p[37][22.0]((p[37][17.0]((p[37][13.0](e,(9)))+J,(31)))>=J and J or e,J,e))+J));
                                                                    continue;elseif J<54.0 and J>29.0 then
                                                                    if p[9]~=p[30]then
                                                                        W=(Z[j]);
                                                                    end;
                                                                    J=79+(p[37][14.0]((p[37][14.0]((p[37][20.0](J,e,J))+J))-J-J));
                                                                    continue;elseif J<89.0 and J>54.0 then
                                                                    c-=W;
                                                                    J=139+(J+J-J-J+e-J-J);
                                                                    continue;elseif J>100.0 then
                                                                    if not c then
                                                                        c=e;
                                                                    end;
                                                                    J=(52+(((p[37][14.0]((p[37][14.0](e<=e and e or J))-e))>J and e or e)-J));elseif J<48.0 then
                                                                    k+=Q;
                                                                    break;
                                                                else
                                                                    if J>98.0 and J<115.0 then
                                                                        if not(c)then
                                                                         else
                                                                            c=(Z[j]);
                                                                        end;
                                                                        J=98+(((p[37][9.0]((e==J and J or J)+J-J,J,e))~=e and e or e)-J);
                                                                    else
                                                                        if J>79.0 and J<98.0 then
                                                                            c=c>W;
                                                                            J=217+((p[37][18.0](J-e+e+e-e))-e);
                                                                            continue;
                                                                        else
                                                                            if J>48.0 and J<79.0 then
                                                                                Q+=c;
                                                                                J=(29+(p[37][9.0](((p[37][20.0](e-e,e,e))-J<e and e or J)<J and e or e,e)));
                                                                            end;
                                                                        end;
                                                                    end;
                                                                end;
                                                            until false;
                                                            J=(115);
                                                        end;
                                                        while true do
                                                            if J>29.0 and J<88.0 then
                                                                k=(V);
                                                                J=(-79+(((p[37][18.0](((p[37][19.0](J,(18)))<J and e or e)-e))~=e and J or J)+J));
                                                                continue;
                                                            else
                                                                if J<115.0 and J>54.0 then
                                                                    c=(s);
                                                                    break;
                                                                else
                                                                    if J<54.0 then
                                                                        Q=Y[j];
                                                                        J=-2147483443+((p[37][15.0]((p[37][19.0]((p[37][5.0]((p[37][13.0](e,(J))))),(J)))+J,(J)))-e);
                                                                    else
                                                                        if not(J>88.0)then
                                                                         else
                                                                            Z[j]=k;
                                                                            J=(-486659018+(p[37][19.0]((p[37][20.0]((p[37][19.0]((e-e>=e and J or e)+J,(21))),e)),(22))));
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        (k)[Q]=c;
                                                    end;
                                                else
                                                    if e==115 then
                                                        if not(not V[s[j]])then
                                                         else
                                                            j=Y[j];
                                                        end;
                                                    else
                                                        V[v[j]]=(d[j]^V[s[j]]);
                                                    end;
                                                end;
                                            else
                                                if not(e>=120)then
                                                    if e~=119 then
                                                        (V)[v[j]]=V[s[j]]==V[Y[j]];
                                                    else
                                                        k=(Y[j]);
                                                        (V[k])(V[k+1.0],V[k+2.0]);
                                                        h=k-1.0;
                                                    end;
                                                else
                                                    if e==121 then
                                                        k=v[j];
                                                        Q=Y[j];
                                                    else
                                                        k();
                                                        k=h;
                                                        Q=(1.0);
                                                    end;
                                                end;
                                            end;
                                        else
                                            if e>=110 then
                                                if p[34]==p[4]then
                                                    if-p[28]then
                                                        return;
                                                    end;
                                                    while-221+-4 do
                                                        return-216;
                                                    end;
                                                else
                                                    if not(e<112)then
                                                        if e~=113 then
                                                            (V)[v[j]]=(O[s[j]][d[j]]);
                                                        else
                                                            V[s[j]]=(V[Y[j]]%m[j]);
                                                        end;
                                                    else
                                                        if p[29]==p[9]then
                                                            repeat
                                                                return 132;
                                                            until false;
                                                            p[38]=(p[36]-p[37]);
                                                        else
                                                            if e==111 then
                                                                c=({});
                                                            else
                                                                V[v[j]]=not V[s[j]];
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if p[38]==p[33]then
                                                    p[28],p[18]=p[20],-(215-154);
                                                    (p)[32]=(p[38]);elseif p[18]==p[37]then
                                                    if-p[38]then
                                                        (p)[20],p[32]=-208 or t,p[28];
                                                    end;
                                                    return;
                                                else
                                                    if e>=108 then
                                                        if e==109 then
                                                            V[s[j]]=(V[Y[j]]<m[j]);
                                                        else
                                                            if not(V[v[j]])then
                                                             else
                                                                j=s[j];
                                                            end;
                                                        end;
                                                    else
                                                        if e~=107 then
                                                            h=(k);
                                                        else
                                                            (V)[s[j]]=(v);
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if not(e<76)then
                                        if not(e>=83)then
                                            if not(e<79)then
                                                if e>=81 then
                                                    if p[33]==p[16]then
                                                        return p[28];
                                                    else
                                                        if e~=82 then
                                                            V[Y[j]]=H[j]>m[j];
                                                        else
                                                            k[Q]=c;
                                                        end;
                                                    end;
                                                else
                                                    if e~=80 then
                                                        if not(D)then
                                                         else
                                                            for N,I,T in D do
                                                                if not(N>=1.0)then
                                                                 else
                                                                    if p[34]~=p[20]then
                                                                     else
                                                                        while-p[30]do
                                                                            p[16],p[9]=-132^108,(9);
                                                                        end;
                                                                    end;
                                                                    if p[38]~=p[28]then
                                                                        I[1]=I;
                                                                        I[2]=V[N];
                                                                    end;
                                                                    (I)[3]=(2);
                                                                    D[N]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                        k=(Y[j]);
                                                        return V[k](V[k+1.0]);
                                                    else
                                                        k=(O[Y[j]]);
                                                        V[s[j]]=k[1][k[3]][V[v[j]]];
                                                    end;
                                                end;
                                            else
                                                if not(e>=77)then
                                                    if V[v[j]]==H[j]then
                                                        j=(Y[j]);
                                                    end;
                                                else
                                                    if e==78 then
                                                        (V)[s[j]]=(V[v[j]]//d[j]);
                                                    else
                                                        if p[34]==p[37]then
                                                         else
                                                            k=V;
                                                        end;
                                                        Q=Y[j];
                                                        c=(V);
                                                    end;
                                                end;
                                            end;
                                        else
                                            if e<87 then
                                                if not(e>=85)then
                                                    if e~=84 then
                                                        if p[35]~=p[9]then
                                                         else
                                                            while p[29]>=-166 do
                                                                t=(-131%t);
                                                            end;
                                                        end;
                                                        k=(v[j]);
                                                        V[k]=V[k](V[k+1.0],V[k+2.0]);
                                                        h=(k);
                                                    else
                                                        if not(V[v[j]]<=V[Y[j]])then
                                                            j=s[j];
                                                        end;
                                                    end;elseif e==86 then
                                                    (V)[s[j]]=(V[Y[j]]*m[j]);
                                                else
                                                    if not(D)then
                                                     else
                                                        for N,I,T in D do
                                                            if p[29]==p[28]then
                                                             else
                                                                if p[20]==p[27]then
                                                                    (p)[19],p[38]=p[38],69;elseif not(N>=1.0)then
                                                                 else
                                                                    (I)[1]=I;
                                                                    (I)[2]=V[N];
                                                                    (I)[3]=(2);
                                                                    D[N]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    k=v[j];
                                                    return p[18](k+Y[j]-2.0,V,k);
                                                end;
                                            else
                                                if e>=89 then
                                                    if e==90 then
                                                        V[v[j]]=V[Y[j]]>V[s[j]];
                                                    else
                                                        if p[16]~=p[28]then
                                                         else
                                                            while p[29]do
                                                                (p)[29],p[19]=33,(p[20]);
                                                                (p)[18],p[20]=p[27],129;
                                                            end;
                                                        end;
                                                        V[Y[j]][H[j]]=(V[v[j]]);
                                                    end;
                                                else
                                                    if e==88 then
                                                        V[Y[j]]=H[j]>V[v[j]];
                                                    else
                                                        Q=(k);
                                                        c=(1);
                                                    end;
                                                end;
                                            end;
                                        end;
                                    else
                                        if not(e<68)then
                                            if e>=72 then
                                                if e>=74 then
                                                    if e==75 then
                                                        (p)[24]=(V[v[j]]);
                                                    else
                                                        k=V;
                                                        Q=(Y[j]);
                                                    end;
                                                else
                                                    if e~=73 then
                                                        (V)[v[j]]=(V[s[j]]*V[Y[j]]);
                                                    else
                                                        k=O[v[j]];
                                                        (V)[Y[j]]=k[1][k[3]];
                                                    end;
                                                end;
                                            else
                                                if e>=70 then
                                                    if e==71 then
                                                        k=(V);
                                                    else
                                                        k=Y[j];
                                                        Q=(s[j]);
                                                        c=(v[j]);
                                                        if Q==0.0 then
                                                         else
                                                            h=(k+Q-1.0);
                                                        end;
                                                        W,J=nil;
                                                        if Q==1.0 then
                                                            W,J=p[38](V[k]());
                                                        else
                                                            W,J=p[38](V[k](p[18](h,V,k+1.0)));
                                                        end;
                                                        if c==1.0 then
                                                            h=(k-1.0);
                                                        else
                                                            if c==0.0 then
                                                                if p[35]~=p[4]then
                                                                    W=(W+k-1.0);
                                                                end;
                                                                h=W;
                                                            else
                                                                W=(k+c-2.0);
                                                                h=W+1.0;
                                                            end;
                                                            Q=0.0;
                                                            for N=k,W,1 do
                                                                Q+=1.0;
                                                                V[N]=J[Q];
                                                            end;
                                                        end;
                                                    end;
                                                else
                                                    if e~=69 then
                                                        (V)[s[j]]=(V[Y[j]]%V[v[j]]);
                                                    else
                                                        k=(Y[j]);
                                                        h=k;
                                                    end;
                                                end;
                                            end;
                                        else
                                            if e>=64 then
                                                if e>=66 then
                                                    if e~=67 then
                                                        (V)[s[j]]=(V[Y[j]]<=V[v[j]]);
                                                    else
                                                        k=s[j];
                                                        Q=Y[j];
                                                        c=(V[k]);
                                                        p[21](V,k+1.0,h,Q+1.0,c);
                                                    end;
                                                else
                                                    if p[34]==p[37]then
                                                        while-p[32]do
                                                            return p[30];
                                                        end;
                                                    else
                                                        if p[29]==p[28]then
                                                            (p)[26]=p[38]*(70<=19);
                                                        else
                                                            if e==65 then
                                                                k=O[s[j]];
                                                                (k[1][k[3]])[V[v[j]]]=V[Y[j]];
                                                            else
                                                                (V)[Y[j]]=V[s[j]]//V[v[j]];
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if not(e>=62)then
                                                    k=(nil);
                                                    Q=nil;
                                                    c=(nil);
                                                    W=nil;
                                                    J=(65);
                                                    repeat
                                                        if not(J>27.0)then
                                                            W=(9.0);
                                                            break;
                                                        else
                                                            if J>=65.0 then
                                                                k=(-2.684354521E9);
                                                                J=(-4294967183+(p[37][5.0](((p[37][14.0]((p[37][15.0](e,v[j]))))-J<J and J or J)+v[j])));
                                                            else
                                                                Q=(0);
                                                                c=4503599627370495;
                                                                Q*=c;
                                                                c=(p[37]);
                                                                J=-1610612790+((p[37][20.0]((p[37][19.0](v[j],v[j]))))-J+e+v[j]+e);
                                                                continue;
                                                            end;
                                                        end;
                                                    until false;
                                                    if p[30]~=p[37]then
                                                        c=c[W];
                                                        W=(p[37]);
                                                        A=nil;
                                                        U=(nil);
                                                        S=(nil);
                                                        J=(61);
                                                    end;
                                                    while true do
                                                        if J<61.0 and J>27.0 then
                                                            U=p[37];
                                                            J=27+(p[37][15.0]((p[37][14.0]((p[37][5.0](J-e+J))-v[j])),v[j]));
                                                            continue;
                                                        else
                                                            if J<44.0 then
                                                                S=18.0;
                                                                J=(-4294966396+((p[37][5.0]((p[37][19.0]((p[37][20.0](J+e>J and J or e,J)),(J)))))+J));
                                                                continue;elseif J>44.0 and J<62.0 then
                                                                A=(22.0);
                                                                J=120+(p[37][18.0]((p[37][13.0]((J>J and e or J)-J+v[j],v[j]))-v[j]));
                                                            else
                                                                if J<65.0 and J>61.0 then
                                                                    if p[9]~=p[36]then
                                                                        U=(U[S]);
                                                                        break;
                                                                    end;elseif J>65.0 and J<119.0 then
                                                                    U=19.0;
                                                                    J=(-3221225181+((p[37][5.0]((p[37][19.0](J,v[j]))+J))-J-e+e));elseif J>119.0 then
                                                                    W=W[A];
                                                                    J=-1610612729+((p[37][20.0]((p[37][19.0]((J<J and J or J)==J and v[j]or v[j],v[j]))-J,J))+J);elseif J>62.0 and J<106.0 then
                                                                    A=A[U];
                                                                    J=(-21+((p[37][19.0]((p[37][18.0]((p[37][9.0](e+J-J,e,J)))),v[j]))+J));
                                                                    continue;
                                                                else
                                                                    if not(J>106.0 and J<120.0)then
                                                                     else
                                                                        A=(p[37]);
                                                                        J=103+(((p[37][9.0](J))+e-v[j]~=v[j]and e or J)+v[j]-e);
                                                                        continue;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    if p[26]~=p[37]then
                                                        J=43;
                                                        repeat
                                                            if J>14.0 and J<43.0 then
                                                                U=U>=S;
                                                                break;elseif J<21.0 then
                                                                U=U(S);
                                                                S=(v[j]);
                                                                J=-54+(((p[37][9.0](J-e,e,e))-v[j]-e<=J and e or e)+J);
                                                                continue;
                                                            else
                                                                if J>21.0 then
                                                                    S=(e);
                                                                    J=-29+((p[37][20.0](((p[37][5.0]((p[37][20.0](J))))<=e and e or v[j])+J,J))<e and J or e);
                                                                end;
                                                            end;
                                                        until false;
                                                    end;
                                                    if not(U)then
                                                     else
                                                        U=(v[j]);
                                                    end;
                                                    J=(15);
                                                    while true do
                                                        if J~=34.0 then
                                                            if p[38]==p[28]then
                                                             else
                                                                if not(not U)then
                                                                 else
                                                                    U=(e);
                                                                end;
                                                            end;
                                                            if p[18]~=p[4]then
                                                             else
                                                                J=-p[9];
                                                            end;
                                                            J=33+(p[37][18.0]((p[37][22.0]((p[37][22.0](J+J+J-v[j],J,J)),v[j]))));
                                                        else
                                                            S=(v[j]);
                                                            break;
                                                        end;
                                                    end;
                                                    A=A(U,S);
                                                    J=(106);
                                                    while true do
                                                        if p[27]==p[37]then
                                                            if p[37]then
                                                                (p)[28]=(p[18]);
                                                                p[19]=(p[29]);
                                                            end;
                                                            return;elseif p[27]==p[20]then
                                                            if p[9]then
                                                                (p)[26],p[30]=-p[36],(p[16]%154);
                                                            end;
                                                            while p[38]do
                                                                return;
                                                            end;
                                                        else
                                                            if J<=44.0 then
                                                                W=W(A);
                                                                break;
                                                            else
                                                                if not(J>=106.0)then
                                                                    A+=U;
                                                                    J=-55+((p[37][14.0]((p[37][9.0](e==e and v[j]or e,J,J))))+J+J-e);
                                                                else
                                                                    if p[4]~=p[30]then
                                                                        U=Z[j];
                                                                        J=55+(p[37][13.0]((p[37][14.0]((p[37][19.0]((p[37][15.0](e,v[j])),v[j]))+J))+e,v[j]));
                                                                    end;
                                                                    continue;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    A=e;
                                                    J=(75);
                                                    while true do
                                                        if J==75.0 then
                                                            W-=A;
                                                            A=(Z[j]);
                                                            c=c(W,A);
                                                            J=46+(p[37][22.0]((p[37][14.0]((p[37][22.0]((p[37][9.0](J<v[j]and e or e)),J,J))+v[j])),v[j],J));
                                                        else
                                                            if p[35]==p[33]then
                                                                if-t then
                                                                    return;
                                                                end;
                                                                return;
                                                            else
                                                                if J==46.0 then
                                                                    W=(e);
                                                                    break;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    if p[30]==p[33]then
                                                        while-p[26]do
                                                            return;
                                                        end;
                                                        while-84 do
                                                            (p)[16],p[32]=p[18],(p[27]);
                                                        end;
                                                    end;
                                                    if p[18]==p[9]then
                                                        return;
                                                    end;
                                                    c+=W;
                                                    J=(61);
                                                    repeat
                                                        if J<120.0 then
                                                            Q+=c;
                                                            k+=Q;
                                                            J=64+(p[37][22.0]((p[37][5.0]((p[37][19.0]((p[37][20.0]((p[37][19.0](e-e,v[j])),v[j],J)),v[j])))),J));
                                                        else
                                                            if not(J>61.0)then
                                                             else
                                                                if p[4]~=p[30]then
                                                                 else
                                                                    (p)[4]=(p[30]);
                                                                    if p[19]then
                                                                        p[9]=(58+p[38]);
                                                                    end;
                                                                end;
                                                                Z[j]=k;
                                                                break;
                                                            end;
                                                        end;
                                                    until false;
                                                    k=V;
                                                    J=70;
                                                    while true do
                                                        if J<109.0 then
                                                            Q=(v[j]);
                                                            J=(249+((p[37][18.0](((J~=J and v[j]or J)==e and J or J)<J and J or v[j]))-J-J));
                                                            continue;
                                                        else
                                                            if J>70.0 then
                                                                c=(V);
                                                                k[Q]=(c);
                                                                break;
                                                            end;
                                                        end;
                                                    end;
                                                else
                                                    if e==63 then
                                                        k=(V);
                                                        Q=s[j];
                                                    else
                                                        c=p[5];
                                                        W=(Y[j]);
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            local N=76;
                            if e>=183 then
                                if not(e>=214)then
                                    if not(e<198)then
                                        if not(e<206)then
                                            if e<210 then
                                                if e>=208 then
                                                    if e~=209 then
                                                        (V)[s[j]]=d[j]..V[v[j]];
                                                    else
                                                        V[s[j]]=(p[37][Y[j]]);
                                                    end;
                                                else
                                                    if e~=207 then
                                                        for I=v[j],Y[j]do
                                                            V[I]=(nil);
                                                        end;
                                                    else
                                                        k=(Y[j]);
                                                        (V)[k]=V[k](p[18](h,V,k+1.0));
                                                        h=(k);
                                                    end;
                                                end;
                                            else
                                                if not(e<212)then
                                                    if N==168 then
                                                        return;elseif N~=76 then
                                                        if-233 then
                                                            return;
                                                        end;
                                                        while 104/177<=N do
                                                            return-(-139);
                                                        end;
                                                    else
                                                        if e~=213 then
                                                            c=(m[j]);
                                                        else
                                                            (V)[s[j]]=(V[v[j]][d[j]]);
                                                        end;
                                                    end;
                                                else
                                                    if e~=211 then
                                                        if V[Y[j]]<=H[j]then
                                                            j=(v[j]);
                                                        end;
                                                    else
                                                        k=(V);
                                                        Q=(h);
                                                    end;
                                                end;
                                            end;
                                        else
                                            if N~=76 then
                                                return;
                                            else
                                                if not(e>=202)then
                                                    if not(e<200)then
                                                        if e==201 then
                                                            k=(O[v[j]]);
                                                            (V)[s[j]]=k[1][k[3]][d[j]];
                                                        else
                                                            a=(M[2]);
                                                            z=M[5];
                                                            y=M[4];
                                                            M=M[3];
                                                        end;
                                                    else
                                                        if e~=199 then
                                                            Q=(v[j]);
                                                        else
                                                            c=c[W];
                                                            W=(H[j]);
                                                        end;
                                                    end;
                                                else
                                                    if e<204 then
                                                        if e==203 then
                                                            k=V;
                                                            Q=(v[j]);
                                                        else
                                                            (V)[s[j]]=(p[3](V[v[j]],d[j]));
                                                        end;
                                                    else
                                                        if e~=205 then
                                                            J=Y[j];
                                                            W=(W[J]);
                                                        else
                                                            if V[s[j]]==V[Y[j]]then
                                                             else
                                                                j=v[j];
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    else
                                        if not(e<190)then
                                            if not(e>=194)then
                                                if N~=76 then
                                                    return p[32]<=p[33];
                                                else
                                                    if p[26]==p[37]then
                                                        while p[19]do
                                                            p[18]=(p[27]);
                                                        end;
                                                        return;
                                                    else
                                                        if not(e>=192)then
                                                            if e~=191 then
                                                                Q=Y[j];
                                                            else
                                                                (V)[s[j]]=(m[j]==d[j]);
                                                            end;
                                                        else
                                                            if e~=193 then
                                                                if not(V[s[j]]<m[j])then
                                                                 else
                                                                    j=Y[j];
                                                                end;
                                                            else
                                                                c=(c[W]);
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if e<196 then
                                                    if e~=195 then
                                                        if not(not(m[j]<=V[Y[j]]))then
                                                         else
                                                            j=s[j];
                                                        end;
                                                    else
                                                        V[Y[j]]=V[s[j]]>=V[v[j]];
                                                    end;
                                                else
                                                    if e==197 then
                                                        W=H[j];
                                                        c=c[W];
                                                    else
                                                        W=s[j];
                                                    end;
                                                end;
                                            end;
                                        else
                                            if N==250 then
                                                return-(41/137);
                                            else
                                                if e<186 then
                                                    if not(e<184)then
                                                        if e==185 then
                                                            (V)[Y[j]]=H[j]%m[j];
                                                        else
                                                            (V)[Y[j]]=m[j]*H[j];
                                                        end;
                                                    else
                                                        W=(d[j]);
                                                        c=(c[W]);
                                                    end;
                                                else
                                                    if N==148 then
                                                        return-(15 and 116);
                                                    else
                                                        if not(e>=188)then
                                                            if e==187 then
                                                                W=H[j];
                                                                c=(c[W]);
                                                                (k)[Q]=c;
                                                            else
                                                                k=(v[j]);
                                                                h=k+s[j]-1.0;
                                                                V[k](p[18](h,V,k+1.0));
                                                                h=k-1.0;
                                                            end;
                                                        else
                                                            if e~=189 then
                                                                c=c[k];
                                                                k=V;
                                                                W=(v[j]);
                                                            else
                                                                if p[32]~=p[33]then
                                                                    k=s[j];
                                                                    Q=V[Y[j]];
                                                                    (V)[k+1.0]=(Q);
                                                                end;
                                                                (V)[k]=(Q[m[j]]);
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if e>=229 then
                                        if e>=237 then
                                            if not(e<241)then
                                                if not(e<243)then
                                                    if N~=125 then
                                                        if e==244 then
                                                            Q=(Q[c]);
                                                        else
                                                            if not(D)then
                                                             else
                                                                for I,T in D do
                                                                    if N~=76 then
                                                                        p[36],p[34]=p[34],N;
                                                                    end;
                                                                    if I>=1.0 then
                                                                        if N==76 then
                                                                            (T)[1]=(T);
                                                                        end;
                                                                        (T)[2]=(V[I]);
                                                                        (T)[3]=2;
                                                                        D[I]=nil;
                                                                    end;
                                                                end;
                                                            end;
                                                            k=(v[j]);
                                                            return V[k](p[18](h,V,k+1.0));
                                                        end;
                                                    end;
                                                else
                                                    if e==242 then
                                                        k=nil;
                                                        Q=(nil);
                                                        c=27;
                                                        while true do
                                                            if c>27.0 then
                                                                Q=0;
                                                                break;
                                                            else
                                                                if c<62.0 then
                                                                    k=(-4.02653232E9);
                                                                    c=(-4294967227+(p[37][5.0]((p[37][18.0]((p[37][19.0](e<e and e or e,(c)))))+c-c)));
                                                                end;
                                                            end;
                                                        end;
                                                        W=4503599627370495;
                                                        Q*=W;
                                                        W=(p[37]);
                                                        J=5.0;
                                                        c=(101);
                                                        while true do
                                                            if c==101.0 then
                                                                W=W[J];
                                                                c=(-32+(p[37][14.0]((p[37][13.0](e+c-c+c>c and c or c,(19))))));
                                                            else
                                                                if c~=0.0 then
                                                                 else
                                                                    J=(p[37]);
                                                                    break;
                                                                end;
                                                            end;
                                                        end;
                                                        if N~=76 then
                                                         else
                                                            A=(17.0);
                                                            J=(J[A]);
                                                            A=p[37];
                                                            U=(nil);
                                                            S=nil;
                                                            c=83;
                                                        end;
                                                        repeat
                                                            if c<=56.0 then
                                                                if p[26]==p[9]then
                                                                    if not(j)then
                                                                     else
                                                                        return;
                                                                    end;elseif not(c<=22.0)then
                                                                    U=U[S];
                                                                    break;
                                                                else
                                                                    A=A[U];
                                                                    U=p[37];
                                                                    c=74+((p[37][9.0]((p[37][14.0]((p[37][14.0]((p[37][17.0](c+c,(c)))))))))+c);
                                                                end;elseif N==76 then
                                                                if c==125.0 then
                                                                    if N==76 then
                                                                        S=13.0;
                                                                        c=33+(p[37][18.0]((p[37][15.0]((p[37][22.0]((p[37][19.0](e,(23)))<c and e or e))-c,(23)))));
                                                                    end;
                                                                else
                                                                    U=(18.0);
                                                                    c=(-227+(((p[37][22.0](e))>c and e or c)+c-e+c+c));
                                                                    continue;
                                                                end;
                                                            end;
                                                        until false;
                                                        local I=89;
                                                        C=nil;
                                                        c=83;
                                                        repeat
                                                            if I==33 then
                                                                return;
                                                            else
                                                                if c~=22.0 then
                                                                    S=Z[j];
                                                                    c=22+(p[37][18.0]((p[37][20.0]((p[37][20.0]((p[37][9.0](e))+c,e,c))))+e));
                                                                    continue;
                                                                else
                                                                    if N==76 then
                                                                        C=e;
                                                                        S-=C;
                                                                        break;
                                                                    end;
                                                                end;
                                                            end;
                                                        until false;
                                                        local T=(74);
                                                        if N==76 then
                                                         else
                                                            p[35]=I;
                                                        end;
                                                        C=(3);
                                                        c=(50);
                                                        repeat
                                                            if p[19]==p[4]then
                                                                return;
                                                            end;
                                                            if c>50.0 and c<105.0 then
                                                                if p[20]==p[33]then
                                                                    while T do
                                                                        return;
                                                                    end;
                                                                end;
                                                                U-=S;
                                                                c=(-61+(p[37][22.0]((p[37][9.0]((p[37][5.0]((p[37][9.0]((c~=e and e or e)-c,e,e)))))),e)));
                                                                continue;elseif c<50.0 then
                                                                A=A(U);
                                                                break;elseif c<52.0 and c>3.0 then
                                                                U=U(S,C);
                                                                c=(-330+((p[37][9.0]((p[37][13.0](c+e,(8)))+c+e,c,e))-c));
                                                                continue;
                                                            else
                                                                if c>52.0 then
                                                                    if N==76 then
                                                                        S=(e);
                                                                        c=(-4294750397+((p[37][20.0]((p[37][17.0]((p[37][9.0](c-c-e,e,c)),(11))),c,e))+e));
                                                                        continue;
                                                                    end;
                                                                end;
                                                            end;
                                                        until false;
                                                        c=26;
                                                        repeat
                                                            if c==26.0 then
                                                                U=(28);
                                                                J=J(A,U);
                                                                c=(28+(p[37][14.0]((p[37][20.0]((p[37][9.0]((p[37][19.0]((p[37][20.0](c))~=e and c or e,(c))))))))));
                                                                continue;
                                                            else
                                                                if c~=49.0 then
                                                                 else
                                                                    A=(Z[j]);
                                                                    break;
                                                                end;
                                                            end;
                                                        until false;
                                                        if I==89 then
                                                         else
                                                            Q=(p[37]and Q);
                                                            return;
                                                        end;
                                                        if p[9]~=t then
                                                         else
                                                            while-(-197)do
                                                                return N and-95;
                                                            end;
                                                            while T do
                                                                (p)[30],p[18]=p[26],(-T);
                                                            end;
                                                        end;
                                                        if N==10 then
                                                         else
                                                            J-=A;
                                                            c=77;
                                                            repeat
                                                                if c>58.0 then
                                                                    if I~=89 then
                                                                        while N do
                                                                            p[16]=(58);
                                                                            P,p[29]=-I,((108==230)-(29~=141));
                                                                        end;
                                                                    else
                                                                        if c<=77.0 then
                                                                            if c>=77.0 then
                                                                                W=W(J);
                                                                                c=148+((p[37][18.0]((p[37][17.0]((p[37][9.0](c-c,c,e)),(14)))~=c and e or e))-c);
                                                                                continue;
                                                                            else
                                                                                if T~=18 then
                                                                                    J=Z[j];
                                                                                    c=(-4294967531+((p[37][9.0]((c<e and c or e)-c-c))+e+c));
                                                                                    continue;
                                                                                end;
                                                                            end;
                                                                        else
                                                                            if c~=124.0 then
                                                                                (Z)[j]=(k);
                                                                                c=-4294967171+(p[37][5.0](((p[37][5.0](e<=e and c or e))-e>e and c or e)-c));
                                                                            else
                                                                                k=V;
                                                                                c=-4293943737+((p[37][9.0]((p[37][15.0]((p[37][5.0](c)),(13)))+c-c,e))+e);
                                                                            end;
                                                                        end;
                                                                    end;
                                                                else
                                                                    if c<=7.0 then
                                                                        W+=J;
                                                                        Q+=W;
                                                                        c=(41+((p[37][22.0](c+c+c-e,c,c))+c+c));
                                                                    else
                                                                        if not(c<58.0)then
                                                                            k+=Q;
                                                                            c=23+((p[37][20.0]((p[37][5.0](c+c+e))+c))<e and e or c);
                                                                        else
                                                                            Q=v[j];
                                                                            break;
                                                                        end;
                                                                    end;
                                                                end;
                                                            until false;
                                                        end;
                                                        c=46;
                                                        repeat
                                                            if c==46.0 then
                                                                if p[33]==p[35]then
                                                                 else
                                                                    W=V;
                                                                    c=(-4293468106+(p[37][17.0]((p[37][17.0]((p[37][15.0]((p[37][13.0](c,(14)))<e and e or c,(29)))-c,(9))),(6))));
                                                                end;
                                                                continue;
                                                            else
                                                                if c==53.0 then
                                                                    J=Y[j];
                                                                    break;
                                                                end;
                                                            end;
                                                        until false;
                                                        W=(W[J]);
                                                        c=56;
                                                        repeat
                                                            if c<56.0 then
                                                                W=W>=J;
                                                                break;
                                                            else
                                                                if c>55.0 then
                                                                    J=H[j];
                                                                    c=108+((p[37][18.0]((p[37][22.0]((p[37][13.0]((p[37][13.0](c,(27))),(20)))-c))))-c);
                                                                end;
                                                            end;
                                                        until false;
                                                        (k)[Q]=(W);
                                                    else
                                                        k=O;
                                                    end;
                                                end;
                                            else
                                                if N==76 then
                                                 else
                                                    return;
                                                end;
                                                if e>=239 then
                                                    if e==240 then
                                                        V[s[j]]=d[j]-V[v[j]];
                                                    else
                                                        k=(s[j]);
                                                        V[k](p[18](h,V,k+1.0));
                                                        h=(k-1.0);
                                                    end;
                                                else
                                                    if e==238 then
                                                        V[v[j]]=V[Y[j]]+V[s[j]];
                                                    else
                                                        if N~=98 then
                                                         else
                                                            p[26],p[27]=N,p[30];
                                                        end;
                                                        k=(nil);
                                                        Q=nil;
                                                        c=nil;
                                                        W=124;
                                                        while true do
                                                            if N~=76 then
                                                                if-88 then
                                                                    p[26],p[26]=p[26]or p[35],(N*(105*184));
                                                                end;
                                                                return;
                                                            end;
                                                            if W==124.0 then
                                                                k=-1730.0;
                                                                W=(-4294966867+(p[37][20.0]((p[37][9.0]((p[37][13.0](W-e-W-e,(0))),W,W)),W)));
                                                            else
                                                                if W==43.0 then
                                                                    Q=0;
                                                                    W=-4294967044+(p[37][5.0]((p[37][15.0]((p[37][19.0](W+W-W,(10))),(12)))+e));
                                                                    continue;
                                                                else
                                                                    if W~=14.0 then
                                                                     else
                                                                        if p[19]==c then
                                                                            if not(C)then
                                                                             else
                                                                                return;
                                                                            end;
                                                                        end;
                                                                        c=(4503599627370495);
                                                                        break;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        if N==76 then
                                                            Q*=c;
                                                            c=(p[37]);
                                                            J=nil;
                                                            W=97;
                                                        end;
                                                        repeat
                                                            if W==97.0 then
                                                                if N==98 then
                                                                    (p)[37]=S;
                                                                    p[19]=(N);
                                                                end;
                                                                J=(17.0);
                                                                W=-3254779905+((p[37][20.0]((p[37][17.0](W,(25)))-e-W,e))+e+W);
                                                                continue;
                                                            else
                                                                if W==76.0 then
                                                                    if N~=123 then
                                                                     else
                                                                        (p)[38],p[19]=-N,-(-236);
                                                                        p[35]=N;
                                                                    end;
                                                                    c=(c[J]);
                                                                    break;
                                                                end;
                                                            end;
                                                        until false;
                                                        J=(p[37]);
                                                        A=(nil);
                                                        W=97;
                                                        while true do
                                                            if W==97.0 then
                                                                A=(20.0);
                                                                W=-64+(((p[37][5.0]((p[37][19.0]((p[37][14.0](W))~=W and e or e,(31)))))<W and W or e)-W);
                                                            else
                                                                if W==76.0 then
                                                                    J=(J[A]);
                                                                    break;
                                                                end;
                                                            end;
                                                        end;
                                                        A=p[37];
                                                        U=(nil);
                                                        S=nil;
                                                        W=60;
                                                        repeat
                                                            if W>60.0 then
                                                                if W<107.0 then
                                                                    if N~=76 then
                                                                     else
                                                                        S=(e);
                                                                    end;
                                                                    U-=S;
                                                                    break;
                                                                else
                                                                    A=(A[U]);
                                                                    U=Z[j];
                                                                    W=(-4294966957+((p[37][5.0]((p[37][14.0]((p[37][9.0]((p[37][14.0](e))+e))))))-e));
                                                                    continue;
                                                                end;
                                                            else
                                                                U=(17.0);
                                                                W=47+(((p[37][9.0]((p[37][9.0](W-e,e))-W,W))>e and W or W)>=W and W or e);
                                                                continue;
                                                            end;
                                                        until false;
                                                        S=Z[j];
                                                        U=(U~=S);
                                                        if U then
                                                            U=(e);
                                                        end;
                                                        W=74;
                                                        repeat
                                                            if W>12.0 and W<74.0 then
                                                                A=A(U,S);
                                                                W=-225+((p[37][17.0]((p[37][15.0](e,(26)))>=e and e or W,(23)))-e-W<=e and W or e);elseif W<33.0 then
                                                                U=e;
                                                                break;
                                                            else
                                                                if W>33.0 then
                                                                    if N~=76 then
                                                                        while-(-8)do
                                                                            return;
                                                                        end;
                                                                    else
                                                                        if N~=76 then
                                                                            while p[38]/-190 do
                                                                                return N;
                                                                            end;
                                                                        else
                                                                            if not(not U)then
                                                                             else
                                                                                U=Z[j];
                                                                            end;
                                                                        end;
                                                                    end;
                                                                    S=(25);
                                                                    W=(24+(p[37][22.0]((p[37][14.0]((W>=e and W or e)-W-e==e and e or W)),e,e)));
                                                                end;
                                                            end;
                                                        until false;
                                                        if N~=172 then
                                                            A-=U;
                                                            U=(Z[j]);
                                                        end;
                                                        J=J(A,U);
                                                        W=(42);
                                                        while true do
                                                            if W~=1.0 then
                                                                A=(e);
                                                                W=(238+((p[37][18.0]((p[37][20.0](W,W,W))-W+W-e))-e));
                                                            else
                                                                J-=A;
                                                                A=e;
                                                                break;
                                                            end;
                                                        end;
                                                        J=J<A;
                                                        W=72;
                                                        repeat
                                                            if W>7.0 then
                                                                if N~=76 then
                                                                    if-230<184*24 then
                                                                        return N;
                                                                    end;
                                                                else
                                                                    if N~=76 then
                                                                        if t then
                                                                            (p)[32]=-N;
                                                                        end;
                                                                        repeat
                                                                            return N;
                                                                        until false;
                                                                    else
                                                                        if not(J)then
                                                                         else
                                                                            if p[38]==p[9]then
                                                                             else
                                                                                J=Z[j];
                                                                            end;
                                                                        end;
                                                                    end;
                                                                end;
                                                                W=7+(p[37][22.0]((p[37][17.0]((p[37][22.0]((p[37][15.0](e,(29)))+e,e))+W,(23))),e,e));
                                                            else
                                                                if W<72.0 then
                                                                    if not J then
                                                                        J=(e);
                                                                    end;
                                                                    if N~=108 then
                                                                     else
                                                                        p[19],p[9]=p[35]-p[34],-p[34];
                                                                    end;
                                                                    A=(3);
                                                                    break;
                                                                end;
                                                            end;
                                                        until false;
                                                        c=c(J,A);
                                                        W=(73);
                                                        repeat
                                                            if W>20.0 and W<99.0 then
                                                                Q+=c;
                                                                W=-4+(p[37][14.0]((p[37][14.0]((p[37][18.0]((p[37][9.0]((p[37][20.0](W,W,e)),e))))))<=W and e or W));
                                                                continue;
                                                            else
                                                                if W>73.0 then
                                                                    Z[j]=k;
                                                                    k=V;
                                                                    break;
                                                                else
                                                                    if W<73.0 then
                                                                        k+=Q;
                                                                        W=(336+((e-e+W-e<=W and W or W)-W-e));
                                                                        continue;
                                                                    end;
                                                                end;
                                                            end;
                                                        until false;
                                                        if N~=92 then
                                                            W=(33);
                                                        end;
                                                        while true do
                                                            if not(W>12.0)then
                                                                if N==96 then
                                                                 else
                                                                    J=Y[j];
                                                                end;
                                                                W=-1048227+(p[37][13.0]((p[37][15.0]((p[37][5.0]((p[37][19.0](W,(W)))==e and e or e))+W,(W))),(W)));
                                                            else
                                                                if W~=33.0 then
                                                                    c=c[J];
                                                                    break;
                                                                else
                                                                    Q=(s[j]);
                                                                    c=V;
                                                                    W=(-4294967144+(p[37][20.0]((p[37][9.0]((p[37][9.0](W>=W and W or e))-e+W,W)))));
                                                                end;
                                                            end;
                                                        end;
                                                        W=59;
                                                        while true do
                                                            if not(W>37.0)then
                                                                c=c<J;
                                                                break;
                                                            else
                                                                if N==234 then
                                                                    return;
                                                                end;
                                                                if W==94.0 then
                                                                    J=(J[A]);
                                                                    W=-57+((p[37][13.0]((p[37][9.0](W-e))<=e and e or e,(17)))+e~=W and W or W);
                                                                else
                                                                    J=(V);
                                                                    A=(v[j]);
                                                                    W=-161+(p[37][20.0]((p[37][20.0]((p[37][18.0]((p[37][18.0](W))-e-e)),W)),e,e));
                                                                    continue;
                                                                end;
                                                            end;
                                                        end;
                                                        (k)[Q]=c;
                                                    end;
                                                end;
                                            end;
                                        else
                                            if not(e<233)then
                                                if N~=76 then
                                                 else
                                                    if e>=235 then
                                                        if e==236 then
                                                            k=(s[j]);
                                                            Q,c,W=a();
                                                            if not(Q)then
                                                             else
                                                                (V)[k+1.0]=c;
                                                                (V)[k+2.0]=W;
                                                                j=Y[j];
                                                            end;
                                                        else
                                                            (V)[s[j]]=d[j]>=V[v[j]];
                                                        end;
                                                    else
                                                        if N~=76 then
                                                            p[35],p[9]=p[9]>=N,N;
                                                        else
                                                            if e~=234 then
                                                                V[Y[j]]=(V[v[j]]/H[j]);
                                                            else
                                                                J=s[j];
                                                                W=W[J];
                                                                c+=W;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if N==144 then
                                                    P=(169^117- -53);
                                                else
                                                    if e>=231 then
                                                        if e~=232 then
                                                            V[v[j]]=(-V[Y[j]]);
                                                        else
                                                            W=(s[j]);
                                                            c=(c[W]);
                                                        end;
                                                    else
                                                        if e~=230 then
                                                            V[s[j]]=(V[Y[j]]~=V[v[j]]);
                                                        else
                                                            if V[s[j]]<V[v[j]]then
                                                                j=(Y[j]);
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    else
                                        if not(e>=221)then
                                            if e<217 then
                                                if e<215 then
                                                    h=v[j];
                                                    (V)[h]=V[h]();
                                                else
                                                    if e~=216 then
                                                        Q=(v[j]);
                                                        c=(V);
                                                        W=(Y[j]);
                                                    else
                                                        if N==176 then
                                                            if 176==p[30]then
                                                             else
                                                                return;
                                                            end;
                                                        end;
                                                        V[s[j]]=(m[j]>=d[j]);
                                                    end;
                                                end;
                                            else
                                                if not(e<219)then
                                                    if N==76 then
                                                     else
                                                        while N do
                                                            return p[4]%N;
                                                        end;
                                                    end;
                                                    if e==220 then
                                                        Q=v[j];
                                                        c=V;
                                                        W=Y[j];
                                                    else
                                                        M={[3]=M,[2]=a,[4]=y,[5]=z};
                                                        k=Y[j];
                                                        y=V[k+2.0]+0.0;
                                                        z=(V[k+1.0]+0.0);
                                                        a=(V[k]-y);
                                                        j=v[j];
                                                    end;
                                                else
                                                    if e~=218 then
                                                        (V)[Y[j]]=V[s[j]]/V[v[j]];
                                                    else
                                                        c=c[W];
                                                        W=d[j];
                                                        c=(c[W]);
                                                    end;
                                                end;
                                            end;
                                        else
                                            if not(e>=225)then
                                                if not(e<223)then
                                                    if e==224 then
                                                        if N~=206 then
                                                            V[Y[j]][V[s[j]]]=V[v[j]];
                                                        end;
                                                    else
                                                        k=(nil);
                                                        Q=nil;
                                                        c=(nil);
                                                        W=(28);
                                                        repeat
                                                            if W==28.0 then
                                                                k=-82.0;
                                                                W=(47+((p[37][18.0]((p[37][20.0](W>W and W or e))))-e+e+W));
                                                            else
                                                                if W==75.0 then
                                                                    Q=(0);
                                                                    W=(119+((p[37][15.0]((p[37][13.0]((p[37][19.0](W,(31)))+e+W,(8))),(1)))-W));
                                                                    continue;
                                                                else
                                                                    if W==46.0 then
                                                                        c=4503599627370495;
                                                                        Q*=c;
                                                                        break;
                                                                    end;
                                                                end;
                                                            end;
                                                        until false;
                                                        c=p[37];
                                                        J=(22.0);
                                                        A=(nil);
                                                        U=nil;
                                                        W=60;
                                                        while true do
                                                            if not(W>78.0)then
                                                                if N~=39 then
                                                                    if W>48.0 then
                                                                        if not(W>60.0)then
                                                                            c=c[J];
                                                                            W=(-116+((p[37][18.0](e+e+e+W<e and W or e))+e));
                                                                            continue;
                                                                        else
                                                                            A=(13.0);
                                                                            W=-4294967210+(p[37][5.0]((p[37][14.0]((p[37][17.0]((p[37][17.0](e+W,(24)))-W,(21)))))));
                                                                            continue;
                                                                        end;
                                                                    else
                                                                        A=p[37];
                                                                        U=20.0;
                                                                        W=-4293132207+((p[37][9.0]((p[37][15.0]((p[37][5.0](e)),(13)))-e,e))-e+e);
                                                                    end;
                                                                end;
                                                            else
                                                                if not(W<=79.0)then
                                                                    if N==206 then
                                                                        return-176;
                                                                    else
                                                                        if N==95 then
                                                                            while-N do
                                                                                (p)[27]=(-(19==200));
                                                                            end;
                                                                            while 163+156>86 do
                                                                                return N-(207+3);
                                                                            end;
                                                                        else
                                                                            if W>=107.0 then
                                                                                if N~=13 then
                                                                                 else
                                                                                    return;
                                                                                end;
                                                                                J=(p[37]);
                                                                                W=-4294967217+(p[37][5.0]((p[37][18.0]((p[37][22.0]((p[37][17.0]((p[37][20.0](e)),(13))),e,W))>e and e or W))));
                                                                            else
                                                                                J=J[A];
                                                                                W=(-4294967247+((p[37][5.0]((p[37][13.0](W+e==e and W or W,(9)))+e))+e));
                                                                            end;
                                                                        end;
                                                                    end;
                                                                else
                                                                    A=(A[U]);
                                                                    break;
                                                                end;
                                                            end;
                                                        end;
                                                        U=p[37];
                                                        S=17.0;
                                                        W=100;
                                                        repeat
                                                            if W~=100.0 then
                                                                S=e;
                                                                break;
                                                            else
                                                                U=(U[S]);
                                                                W=-208+(((p[37][15.0]((p[37][20.0]((p[37][20.0](e,e,W)),e)),(24)))-e>W and W or e)+e);
                                                            end;
                                                        until false;
                                                        if N~=76 then
                                                         else
                                                            C=(2);
                                                            U=U(S,C);
                                                        end;
                                                        S=(Z[j]);
                                                        W=60;
                                                        while true do
                                                            if W==60.0 then
                                                                U-=S;
                                                                W=(-233832401+((p[37][15.0]((p[37][13.0](W+W,(p[37][10.0](">i8","\z \0\u{000}\0\0\0\x00\0\21"))))+e+e,(19)))+W));
                                                            else
                                                                if W==107.0 then
                                                                    A=A(U);
                                                                    W=(-130631+((p[37][19.0]((p[37][20.0]((p[37][19.0]((p[37][14.0](W))~=e and e or e,(1))),e,W)),(23)))-W));
                                                                    continue;elseif W~=78.0 then
                                                                 else
                                                                    if N~=98 then
                                                                        U=(e);
                                                                        break;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        A-=U;
                                                        W=(13);
                                                        while true do
                                                            if not(W<=8.0)then
                                                                if N~=76 then
                                                                    return N;
                                                                else
                                                                    if not(W<=13.0)then
                                                                        if N~=31 then
                                                                         else
                                                                            return p[36];
                                                                        end;
                                                                        U=(13);
                                                                        break;
                                                                    else
                                                                        if N~=130 then
                                                                         else
                                                                            return N;
                                                                        end;
                                                                        U=(Z[j]);
                                                                        W=(-24+(p[37][18.0]((p[37][14.0]((p[37][5.0](W+e))+W-W)))));
                                                                    end;
                                                                end;
                                                            else
                                                                A-=U;
                                                                W=(-57017+(p[37][17.0]((((p[37][9.0](e,W,W))+e<e and e or W)~=W and W or W)>W and W or e,(W))));
                                                            end;
                                                        end;
                                                        if N~=74 then
                                                         else
                                                            if p[37]then
                                                                P=N<P;
                                                            end;
                                                            if 51 then
                                                                return 128;
                                                            end;
                                                        end;
                                                        J=J(A,U);
                                                        W=(62);
                                                        repeat
                                                            if N==182 then
                                                                p[35]=(121);
                                                                while 195+-187 do
                                                                    return;
                                                                end;
                                                            else
                                                                if W>5.0 then
                                                                    A=(e);
                                                                    W=(-83+((p[37][14.0]((e-W~=e and W or e)+e-e))+W));
                                                                    continue;
                                                                else
                                                                    if W<62.0 then
                                                                        c=c(J,A);
                                                                        break;
                                                                    end;
                                                                end;
                                                            end;
                                                        until false;
                                                        J=(Z[j]);
                                                        W=21;
                                                        repeat
                                                            if W>15.0 and W<34.0 then
                                                                c+=J;
                                                                W=(91+(p[37][22.0]((p[37][20.0]((e==e and e or W)+W-W))<e and W or W,e,e)));elseif W<21.0 then
                                                                k+=Q;
                                                                W=19+((p[37][5.0]((p[37][14.0]((p[37][5.0](W))+W+W))))~=W and W or W);
                                                                continue;
                                                            else
                                                                if W>34.0 then
                                                                    if N~=33 then
                                                                        Q+=c;
                                                                        W=(-734003297+(p[37][20.0]((p[37][19.0]((p[37][9.0]((W>W and e or W)-W>=W and W or W,e)),(10))),W)));
                                                                    end;
                                                                    continue;
                                                                else
                                                                    if W>21.0 and W<112.0 then
                                                                        Z[j]=(k);
                                                                        break;
                                                                    end;
                                                                end;
                                                            end;
                                                        until false;
                                                        k=(V);
                                                        Q=(Y[j]);
                                                        c=O;
                                                        J=(s[j]);
                                                        W=(38);
                                                        repeat
                                                            if W==38.0 then
                                                                c=(c[J]);
                                                                W=(-293+((W<=e and W or W)-W-W+e+e-W));
                                                                continue;elseif N==58 then
                                                                while true do
                                                                    t=p[18];
                                                                end;
                                                                C,p[4]=N,N;
                                                            else
                                                                if W==77.0 then
                                                                    (k)[Q]=(c);
                                                                    break;
                                                                end;
                                                            end;
                                                        until false;
                                                    end;
                                                else
                                                    if e~=222 then
                                                        L=(V[v[j]]);
                                                    else
                                                        c=(V);
                                                        W=(v[j]);
                                                        c=c[W];
                                                    end;
                                                end;
                                            else
                                                if not(e>=227)then
                                                    if e==226 then
                                                        (V)[s[j]]=g[B];
                                                    else
                                                        (V)[Y[j]]=V[s[j]]..V[v[j]];
                                                    end;
                                                else
                                                    if e==228 then
                                                        if N==166 then
                                                         else
                                                            j=Y[j];
                                                        end;
                                                    else
                                                        if H[j]==V[v[j]]then
                                                            j=Y[j];
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if e<152 then
                                    if N~=76 then
                                        p[29],p[36]=8,N==(71 and 215);
                                    else
                                        if N==131 then
                                            return;
                                        else
                                            if not(e<137)then
                                                if e<144 then
                                                    if not(e>=140)then
                                                        if e>=138 then
                                                            if e==139 then
                                                                k=s[j];
                                                                h=k+Y[j]-1.0;
                                                                (V)[k]=V[k](p[18](h,V,k+1.0));
                                                                h=(k);
                                                            else
                                                                V[Y[j]]=(V[s[j]]-V[v[j]]);
                                                            end;
                                                        else
                                                            W=(V);
                                                        end;
                                                    else
                                                        if p[35]==p[37]then
                                                         else
                                                            if not(e<142)then
                                                                if e==143 then
                                                                    M=({[3]=M,[2]=a,[4]=y,[5]=z});
                                                                    h=(v[j]);
                                                                    k=p[6](function(...)
                                                                        (p[31])();
                                                                        for B,I in...do
                                                                            (p[31])(true,B,I);
                                                                        end;
                                                                    end);
                                                                    k(V[h],V[h+1.0],V[h+2.0]);
                                                                    a=k;
                                                                    j=Y[j];
                                                                else
                                                                    Q=(v[j]);
                                                                    c=(H[j]);
                                                                    W=(V);
                                                                end;
                                                            else
                                                                if e==141 then
                                                                    V[Y[j]]=(O[s[j]]);
                                                                else
                                                                    if N==76 then
                                                                        k=V;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                else
                                                    if e<148 then
                                                        if N==173 then
                                                            if not(N)then
                                                             else
                                                                return;
                                                            end;
                                                            (p)[20],p[9]=N,173;
                                                        else
                                                            if p[35]==p[37]then
                                                                if-N then
                                                                    return-N;
                                                                end;
                                                                return p[38]<102;
                                                            else
                                                                if e>=146 then
                                                                    if e~=147 then
                                                                        k=V;
                                                                        Q=(Y[j]);
                                                                        c=(V);
                                                                    else
                                                                        V[v[j]][H[j]]=d[j];
                                                                    end;
                                                                else
                                                                    if e==145 then
                                                                        V[Y[j]]=X[H[j]];
                                                                    else
                                                                        if N~=76 then
                                                                            if not(N)then
                                                                             else
                                                                                p[36],p[37]=N%p[34],(-156);
                                                                                p[30],p[35]=N,(t);
                                                                            end;
                                                                            p[36],p[33]=-(-121),p[16];
                                                                        end;
                                                                        k=nil;
                                                                        Q=(nil);
                                                                        c=(nil);
                                                                        W=nil;
                                                                        J=nil;
                                                                        A=(51);
                                                                        repeat
                                                                            if A==51.0 then
                                                                                k=s[j];
                                                                                A=76+(e-A-A+A-e+e-A);
                                                                                continue;
                                                                            else
                                                                                if A==118.0 then
                                                                                    Q=Y[j];
                                                                                    A=-25+(p[37][9.0]((p[37][13.0]((p[37][5.0](A+e))<=A and e or e,(23)))==A and A or e,e,A));elseif A==93.0 then
                                                                                    if N==76 then
                                                                                        c=-77.0;
                                                                                        W=0;
                                                                                        A=-4294723560+(p[37][15.0]((p[37][15.0]((p[37][5.0](e-e<A and A or A))-e,(10))),(p[37][10.0]("\u{003C}i8",'\z\x00\0\0\0\u{00}\u{0}\0\0'))));
                                                                                        continue;
                                                                                    end;
                                                                                else
                                                                                    if A==24.0 then
                                                                                        J=(4503599627370495);
                                                                                        W*=J;
                                                                                        J=(p[37]);
                                                                                        break;
                                                                                    end;
                                                                                end;
                                                                            end;
                                                                        until false;
                                                                        U=nil;
                                                                        S=(nil);
                                                                        A=68;
                                                                        repeat
                                                                            if A==68.0 then
                                                                                if N~=237 then
                                                                                 else
                                                                                    repeat
                                                                                        return p[29];
                                                                                    until false;
                                                                                end;
                                                                                U=20.0;
                                                                                A=(151+((p[37][15.0]((A>A and A or A)-A-e+e,(0)))-A));
                                                                            else
                                                                                if A==83.0 then
                                                                                    J=(J[U]);
                                                                                    A=(-1744830439+(p[37][17.0]((p[37][20.0]((p[37][20.0]((p[37][19.0]((p[37][5.0](A))-A,(14))))),e,e)),(p[37][10.0]("\60i\u{38}","\b\0\0\0\x00\0\x00\0")))));
                                                                                    continue;elseif A==22.0 then
                                                                                    U=(p[37]);
                                                                                    A=(147+((p[37][14.0]((p[37][5.0](A+A-A+e))))-A));elseif A==125.0 then
                                                                                    S=(22.0);
                                                                                    A=306+((p[37][18.0]((p[37][14.0]((p[37][13.0](e,(27)))))+A))-A-A);
                                                                                else
                                                                                    if A==56.0 then
                                                                                        if N~=76 then
                                                                                         else
                                                                                            U=U[S];
                                                                                            A=(-4294967240+(p[37][20.0]((p[37][5.0](A-A+e+A>e and e or e)),e)));
                                                                                        end;
                                                                                    else
                                                                                        if A==55.0 then
                                                                                            S=(p[37]);
                                                                                            break;
                                                                                        end;
                                                                                    end;
                                                                                end;
                                                                            end;
                                                                        until false;
                                                                        C=nil;
                                                                        P=nil;
                                                                        A=38;
                                                                        while true do
                                                                            if A>38.0 and A<77.0 then
                                                                                C-=P;
                                                                                break;
                                                                            else
                                                                                if A<72.0 then
                                                                                    if N~=246 then
                                                                                        C=9.0;
                                                                                        A=-67+((p[37][14.0](A+e+e))-A+e>=A and e or A);
                                                                                    end;
                                                                                    continue;
                                                                                else
                                                                                    if not(A>72.0)then
                                                                                     else
                                                                                        if N~=76 then
                                                                                            while t do
                                                                                                return;
                                                                                            end;
                                                                                            if 28 then
                                                                                                (p)[37]=(p[30]);
                                                                                            end;
                                                                                        end;
                                                                                        S=S[C];
                                                                                        C=Z[j];
                                                                                        P=(e);
                                                                                        A=(-5+((p[37][14.0]((p[37][14.0](e+A))))+e-A>=e and A or A));
                                                                                        continue;
                                                                                    end;
                                                                                end;
                                                                            end;
                                                                        end;
                                                                        A=(34);
                                                                        repeat
                                                                            if A>25.0 and A<36.0 then
                                                                                if N~=97 then
                                                                                 else
                                                                                    if not(N)then
                                                                                     else
                                                                                        (p)[27],p[37]=36,153;
                                                                                    end;
                                                                                end;
                                                                                S=S(C);
                                                                                A=(1+(p[37][14.0]((p[37][22.0]((p[37][19.0]((p[37][22.0](A))<=e and A or e,(11))),e))+e)));
                                                                                continue;elseif A>36.0 then
                                                                                S=S<=C;
                                                                                if N==165 then
                                                                                    (p)[29]=(N);
                                                                                end;
                                                                                break;elseif A<34.0 then
                                                                                if N==7 then
                                                                                    if-(-73)then
                                                                                        return;
                                                                                    end;
                                                                                end;
                                                                                C=e;
                                                                                S+=C;
                                                                                A=(-57+((p[37][5.0]((p[37][9.0](e,e,A))+A-e-A))-A));
                                                                                continue;
                                                                            else
                                                                                if A<51.0 and A>34.0 then
                                                                                    C=Z[j];
                                                                                    A=-241+(p[37][20.0]((p[37][9.0](A+A-A,e))-A+e,A));
                                                                                end;
                                                                            end;
                                                                        until false;
                                                                        if not(S)then
                                                                         else
                                                                            S=(e);
                                                                        end;
                                                                        A=11;
                                                                        if N==76 then
                                                                         else
                                                                            p[34]=(133>=149)/-14;
                                                                        end;
                                                                        if N~=62 then
                                                                         else
                                                                            while N do
                                                                                return;
                                                                            end;
                                                                        end;
                                                                        while true do
                                                                            if A>11.0 then
                                                                                if A<=110.0 then
                                                                                    U=U(S);
                                                                                    A=(93+(p[37][14.0]((p[37][22.0](A+e+e+e,A,A))>e and e or e)));
                                                                                else
                                                                                    J=J(U);
                                                                                    break;
                                                                                end;
                                                                            else
                                                                                if not(not S)then
                                                                                 else
                                                                                    S=(e);
                                                                                end;
                                                                                A=(-4294436609+((p[37][17.0]((p[37][14.0](e<A and e or A))-e-e,(A)))-e));
                                                                                continue;
                                                                            end;
                                                                        end;
                                                                        U=(e);
                                                                        J-=U;
                                                                        A=67;
                                                                        while true do
                                                                            if not(A>70.0)then
                                                                                if not(A<=39.0)then
                                                                                    if A==67.0 then
                                                                                        if N==151 then
                                                                                         else
                                                                                            U=(Z[j]);
                                                                                            A=(-4294958650+(p[37][15.0]((p[37][13.0]((p[37][13.0](A-A==e and A or e,(12))),(31)))-A,(7))));
                                                                                        end;
                                                                                    else
                                                                                        J=(J>=U);
                                                                                        A=-4294966891+((p[37][9.0]((p[37][17.0]((p[37][18.0](A-e)),(2)))-A,e,A))-e);
                                                                                        continue;
                                                                                    end;
                                                                                else
                                                                                    W+=J;
                                                                                    A=(-46+(p[37][9.0]((p[37][14.0](e-A+e-A+A)),e)));
                                                                                end;
                                                                            else
                                                                                if not(A>90.0)then
                                                                                    c+=W;
                                                                                    break;
                                                                                else
                                                                                    if A==104.0 then
                                                                                        if N~=132 then
                                                                                         else
                                                                                            return N;
                                                                                        end;
                                                                                        if not J then
                                                                                            J=(e);
                                                                                        end;
                                                                                        A=-105+(((p[37][14.0]((p[37][5.0]((p[37][22.0](A,e))))))==A and e or e)-e+e);
                                                                                    else
                                                                                        if J then
                                                                                            J=e;
                                                                                        end;
                                                                                        A=-472+(p[37][17.0](((p[37][13.0]((p[37][14.0]((p[37][18.0](A)))),(4)))>=A and A or e)+e,(1)));
                                                                                    end;
                                                                                end;
                                                                            end;
                                                                        end;
                                                                        (Z)[j]=c;
                                                                        c=(V);
                                                                        A=40;
                                                                        repeat
                                                                            if A<103.0 and A>26.0 then
                                                                                if N==76 then
                                                                                 else
                                                                                    while N or N do
                                                                                        return-150^116;
                                                                                    end;
                                                                                    t,p[20]=120,(p[26]);
                                                                                end;
                                                                                W=k;
                                                                                A=(63+((p[37][19.0]((p[37][14.0]((p[37][5.0](A))))-e+e,(22)))==A and A or A));
                                                                            else
                                                                                if A<40.0 then
                                                                                    for B=97,210,113 do
                                                                                        if B==97 then
                                                                                            W=p[21];
                                                                                            continue;
                                                                                        else
                                                                                            if B==210 then
                                                                                                J=V;
                                                                                            end;
                                                                                        end;
                                                                                    end;
                                                                                    U=k;
                                                                                    for B=86,298,32 do
                                                                                        if B<118.0 then
                                                                                            S=1.0;elseif B<214.0 and B>150.0 then
                                                                                            C=(Q);
                                                                                            continue;
                                                                                        else
                                                                                            if B>86.0 and B<150.0 then
                                                                                                U+=S;
                                                                                                continue;elseif B<278.0 and B>214.0 then
                                                                                                if p[32]==p[28]then
                                                                                                    p[20]=N;
                                                                                                    repeat
                                                                                                        (p)[33],p[33]=N,(p[30]);
                                                                                                        t=p[37]==-181;
                                                                                                    until false;
                                                                                                end;
                                                                                                if N==76 then
                                                                                                    C+=P;
                                                                                                    P=(c);
                                                                                                    continue;
                                                                                                end;elseif B<182.0 and B>118.0 then
                                                                                                S=(h);
                                                                                                continue;elseif B>246.0 then
                                                                                                (W)(J,U,S,C,P);
                                                                                                break;
                                                                                            else
                                                                                                if B>182.0 and B<246.0 then
                                                                                                    P=1.0;
                                                                                                end;
                                                                                            end;
                                                                                        end;
                                                                                    end;
                                                                                    break;
                                                                                else
                                                                                    if not(A>40.0)then
                                                                                     else
                                                                                        c=c[W];
                                                                                        A=20+(p[37][13.0]((p[37][9.0]((p[37][9.0]((p[37][17.0]((p[37][22.0](A)),(26)))>=e and e or A,e,A)),A,A)),(4)));
                                                                                        continue;
                                                                                    end;
                                                                                end;
                                                                            end;
                                                                        until false;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    else
                                                        if e<150 then
                                                            if e==149 then
                                                                W=(d[j]);
                                                                c-=W;
                                                                (k)[Q]=c;
                                                            else
                                                                V[v[j]]={};
                                                            end;
                                                        else
                                                            if e==151 then
                                                                (V)[v[j]]=H[j]+V[Y[j]];
                                                            else
                                                                c=(c[W]);
                                                                k[Q]=c;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if N==76 then
                                                    if e>=129 then
                                                        if not(e>=133)then
                                                            if not(e>=131)then
                                                                if p[34]==p[9]then
                                                                    if not(t)then
                                                                     else
                                                                        p[16],p[38]=p[32],p[29];
                                                                        (p)[30],p[33]=-p[28],(-N);
                                                                    end;elseif N==71 then
                                                                    (p)[36],p[36]=N,(p[29]%-197);
                                                                else
                                                                    if e==130 then
                                                                        f,g=p[38](...);
                                                                    else
                                                                        V[s[j]]=V[v[j]]-d[j];
                                                                    end;
                                                                end;
                                                            else
                                                                if e~=132 then
                                                                    c=c[W];
                                                                    W=(H[j]);
                                                                    c+=W;
                                                                else
                                                                    (V)[Y[j]]=(H[j]*V[v[j]]);
                                                                end;
                                                            end;
                                                        else
                                                            if not(e<135)then
                                                                if e==136 then
                                                                    (V)[Y[j]]=(m[j]-H[j]);
                                                                else
                                                                    if p[4]==t then
                                                                        return;
                                                                    end;
                                                                    c%=W;
                                                                    (k)[Q]=(c);
                                                                end;
                                                            else
                                                                if e==134 then
                                                                    local B=(v[j]);
                                                                    if N~=76 then
                                                                        (p)[4],t=N-N,(29);
                                                                        return N;elseif D then
                                                                        for Z,I in D do
                                                                            if not(Z>=B)then
                                                                             else
                                                                                I[1]=I;
                                                                                I[2]=(V[Z]);
                                                                                (I)[3]=(2);
                                                                                D[Z]=nil;
                                                                            end;
                                                                        end;
                                                                    end;
                                                                else
                                                                    (O[Y[j]])[V[s[j]]]=m[j];
                                                                end;
                                                            end;
                                                        end;
                                                    else
                                                        if e>=125 then
                                                            if N~=235 then
                                                             else
                                                                if not(N)then
                                                                 else
                                                                    (p)[37],p[4]=p[38],-(90-9);
                                                                end;
                                                                if not(N)then
                                                                 else
                                                                    return;
                                                                end;
                                                            end;
                                                            if e<127 then
                                                                if p[27]==p[33]then
                                                                 else
                                                                    if e~=126 then
                                                                        k=(V);
                                                                        Q=v[j];
                                                                        c=({});
                                                                    else
                                                                        k=O[v[j]];
                                                                        k[1][k[3]][H[j]]=V[Y[j]];
                                                                    end;
                                                                end;
                                                            else
                                                                if N==79 then
                                                                    (p)[20],p[35]=206,(-N);
                                                                else
                                                                    if N==102 then
                                                                        while true do
                                                                            return;
                                                                        end;
                                                                        while N do
                                                                            return;
                                                                        end;
                                                                    else
                                                                        if e==128 then
                                                                            V[Y[j]]=V[s[j]]..m[j];
                                                                        else
                                                                            c-=W;
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        else
                                                            if not(e<123)then
                                                                if e==124 then
                                                                    if not(V[Y[j]]<=H[j])then
                                                                        j=v[j];
                                                                    end;
                                                                else
                                                                    if D then
                                                                        for B,Z,I in D do
                                                                            if not(B>=1.0)then
                                                                             else
                                                                                if p[28]==p[38]then
                                                                                    p[33]=193;
                                                                                end;
                                                                                (Z)[1]=Z;
                                                                                Z[2]=(V[B]);
                                                                                (Z)[3]=2;
                                                                                D[B]=nil;
                                                                            end;
                                                                        end;
                                                                    end;
                                                                    return p[18](h,V,s[j]);
                                                                end;
                                                            else
                                                                W=(v[j]);
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if not(e<167)then
                                        if not(e>=175)then
                                            if N~=135 then
                                                if e>=171 then
                                                    if not(e<173)then
                                                        if e~=174 then
                                                            c=V;
                                                        else
                                                            c=c(W);
                                                            k[Q]=(c);
                                                        end;
                                                    else
                                                        if e~=172 then
                                                            if N==76 then
                                                             else
                                                                if p[18]then
                                                                    return;
                                                                end;
                                                                return p[19];
                                                            end;
                                                            Q=(H[j]);
                                                            c=d[j];
                                                        else
                                                            c=(d[j]);
                                                            W=V;
                                                        end;
                                                    end;
                                                else
                                                    if not(e>=169)then
                                                        if N~=76 then
                                                            if not(N and p[36])then
                                                             else
                                                                p[18],p[26]=t,N;
                                                                (p)[28]=-1+N;
                                                            end;
                                                            while-p[20]do
                                                                return N;
                                                            end;elseif e~=168 then
                                                            if not(d[j]<V[v[j]])then
                                                                j=(s[j]);
                                                            end;
                                                        else
                                                            if N~=76 then
                                                             else
                                                                (V)[v[j]]=(V[Y[j]]+H[j]);
                                                            end;
                                                        end;
                                                    else
                                                        if p[27]==p[33]then
                                                            while N do
                                                                (p)[27]=(N);
                                                                (p)[26]=(N);
                                                            end;
                                                        end;
                                                        if e~=170 then
                                                            W=(v[j]);
                                                            c=(c[W]);
                                                            (k)[Q]=(c);
                                                        else
                                                            if N~=76 then
                                                                if p[9]then
                                                                    return p[27];
                                                                end;
                                                            end;
                                                            k=(Y[j]);
                                                            (V[k])(V[k+1.0]);
                                                            h=(k-1.0);
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        else
                                            if e>=179 then
                                                if not(e<181)then
                                                    if e~=182 then
                                                        if N~=76 then
                                                         else
                                                            V[Y[j]]=V[s[j]][V[v[j]]];
                                                        end;
                                                    else
                                                        k=({...});
                                                        for B=1.0,v[j]do
                                                            V[B]=(k[B]);
                                                        end;
                                                    end;
                                                else
                                                    if e==180 then
                                                        k=v[j];
                                                    else
                                                        if N~=76 then
                                                            t=(p[16]<160);
                                                            if not(239)then
                                                             else
                                                                (p)[27]=p[29];
                                                            end;
                                                        end;
                                                        k=false;
                                                        a+=y;
                                                        if y<=0.0 then
                                                            k=a>=z;
                                                        else
                                                            k=a<=z;
                                                        end;
                                                        if N==215 then
                                                            if not(35)then
                                                             else
                                                                (p)[36],p[38]=171,(p[35]);
                                                                return;
                                                            end;
                                                        end;
                                                        if not(k)then
                                                         else
                                                            V[v[j]+3.0]=a;
                                                            j=(s[j]);
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if N==131 then
                                                 else
                                                    if e>=177 then
                                                        if p[35]==p[4]then
                                                            return;
                                                        else
                                                            if e==178 then
                                                                Q=s[j];
                                                                k=(k[Q]);
                                                            else
                                                                c=(c[W]);
                                                                W=(m[j]);
                                                            end;
                                                        end;
                                                    else
                                                        if N~=76 then
                                                            while N do
                                                                return p[4];
                                                            end;
                                                        else
                                                            if e==176 then
                                                                k=V;
                                                                Q=Y[j];
                                                            else
                                                                k=V;
                                                                Q=s[j];
                                                                c=(d[j]);
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    else
                                        if not(e<159)then
                                            if not(e<163)then
                                                if not(e<165)then
                                                    if e==166 then
                                                        V[s[j]]=V[Y[j]]<V[v[j]];
                                                    else
                                                        c+=W;
                                                        k[Q]=c;
                                                    end;
                                                else
                                                    if e~=164 then
                                                        (V)[v[j]]=d[j]~=V[s[j]];
                                                    else
                                                        J=(v[j]);
                                                        W=(W[J]);
                                                        c-=W;
                                                    end;
                                                end;
                                            else
                                                if not(e>=161)then
                                                    if e~=160 then
                                                        if not(D)then
                                                         else
                                                            for N,B,h in D do
                                                                if not(N>=1.0)then
                                                                 else
                                                                    (B)[1]=(B);
                                                                    B[2]=(V[N]);
                                                                    B[3]=2;
                                                                    D[N]=(nil);
                                                                end;
                                                            end;
                                                        end;
                                                        return;
                                                    else
                                                        c=(X);
                                                    end;
                                                else
                                                    if e~=162 then
                                                        k=(k[W]);
                                                    else
                                                        (p[37])[v[j]]=V[s[j]];
                                                    end;
                                                end;
                                            end;
                                        else
                                            if e<155 then
                                                if e<153 then
                                                    W=(H[j]);
                                                else
                                                    if e==154 then
                                                        c=(c[W]);
                                                        W=m[j];
                                                        c=(c..W);
                                                    else
                                                        c=(X);
                                                    end;
                                                end;
                                            else
                                                if not(e>=157)then
                                                    if e==156 then
                                                        k=(O[s[j]]);
                                                        k[1][k[3]]=(d[j]);
                                                    else
                                                        c=(V);
                                                        W=v[j];
                                                    end;
                                                else
                                                    if e==158 then
                                                        (V)[v[j]]=V;
                                                    else
                                                        if V[v[j]]==d[j]then
                                                         else
                                                            j=s[j];
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    j+=1.0;
                until false;
            end);
        end;
        return t;
    end;
    if not(not w[24378])then
        E=_:a(w,E);
    else
        E=(-1517+(_.Lu((_.Hu(w[9382]-w[21411]>=_.G[3]and _.G[8]or w[16160]))-w[24731]>=_.G[1]and _.G[1]or _.G[3],(w[9382]))));
        w[24378]=(E);
    end;
    return E;
end,L=function(_,_,p,E)
    _={};
    E[1]=(nil);
    E[2]=(nil);
    (E)[3]=(nil);
    p=101;
    return p,_;
end,i=table,q=function(_,p,E)
    E[29780]=-13+(_.xu((_.yu((_.Lu((_.Hu(E[12076]))+E[9093],(E[24057])))-_.G[3])),E[26730]));
    p=(-2811614119+(_.gu((_.xu(((_.gu(_.G[8],(E[24057])))~=E[26730]and _.G[7]or _.G[2])-E[26623]-E[26623],_.G[2],_.G[2])),(E[24057]))));
    E[29833]=p;
    return p;
end,Fu=bit32.band,yu=bit32.countlz,zg=function(_,p,E,w,N,O,B,h,Z,d,s)
    local Y,v;
    (E)[5.0]=w;
    local H=126;
    repeat
        if not(H>69.0)then
            (E)[7.0]=B;
            break;
        else
            H=_:gg(h,H,E,p);
            continue;
        end;
    until false;
    (E)[3.0]=d;
    for H=16,161,70 do
        if H==156 then
            for m=1.0,Z,1 do
                local Z,t,I,V;
                V,Z,I,t=_:Hg(t,Z,V,I,s);
                local X,W,A,f,y,j;
                y,X,W,f,A,j=_:xg(V,t,y,j,X,A,f,W,s);
                for t=109,238,43 do
                    if t<195.0 and t>109.0 then
                        y=((Z-A)/8);
                    else
                        if t<152.0 then
                            A=Z%8;
                            f=W%8;
                            continue;elseif t<238.0 and t>152.0 then
                            (w)[m]=X;
                        else
                            if not(t>195.0)then
                             else
                                j=(W-f)/8;
                            end;
                        end;
                    end;
                end;
                N[m]=y;
                O[m]=j;
                for Z=64,391,109 do
                    Y,A,f,y,V,X,v=_:jg(V,d,N,p,Z,I,E,X,s,w,f,A,B,O,m,j,y,h);
                    if Y==41353 then
                        continue;
                    else
                        if Y==-1 then
                            return-1;
                        else
                            if Y~=-2 then
                             else
                                return-2,v;
                            end;
                        end;
                    end;
                end;
            end;
            break;
        else
            if H==16 then
                _:Zg(O,E);
            else
                if H==86 then
                    (E)[4.0]=(N);
                end;
            end;
        end;
    end;
    (E)[1]=s[34]();
    return nil;
end,S=function(_,p,E,w)
    (p)[22]=_.X.lshift;
    if not(not E[7486])then
        w=(E[7486]);
    else
        w=(-4050681244+(_.Eu((_.gu((_.xu((_.xu(_.G[3],E[20600],E[12076]))-_.G[5]+E[20600])),(E[24057]))),(E[15421]))));
        E[7486]=(w);
    end;
    return w;
end,j=function(_,_)
    local p,E=_[7]('\<i\u{0038}',L,_[24]);
    _[24]=E;
    return p;
end,Yg=function(_,_,p,E)
    _=E[35]();
    p=43;
    return _,p;
end,t=unpack,o=function(_,p,E,w)
    if p~=40.0 then
        (E)[14]=_.p;
        if not(not w[26730])then
            p=w[26730];
        else
            p=_:V(p,w);
        end;
        return 63350,p;
    else
        _:_(E);
        return 34909,p;
    end;
    return nil,p;
end,Ig=function(_,_,p)
    p=62;
    _=(41);
    return _,p;
end,_u=string.byte,Jg=function(_,_,p,E,w)
    _=117;
    w[E+2.0]=p;
    return _;
end,Pg=function(_,_,p,E)
    _=57;
    E=p[34]();
    return E,_;
end,tu=bit32.bnot,Yu=string.unpack,W=bit32.rshift,z=function(_,p,E,w,N)
    if N==12 then
        p,E=w[7]('\x3CI4',L,w[24]);elseif N==58 then
        return{_:Z(p)},p,E;
    else
        if N~=35 then
         else
            w[24]=(E);
        end;
    end;
    return nil,p,E;
end,hg=function(_,p,E,w)
    if w~=52.0 then
        E=p[36]();
    else
        E=_:dg(p,E);
    end;
    return E;
end,Hg=function(_,p,E,w,N,O)
    local B;
    E=(nil);
    p=(nil);
    N=nil;
    local h=124;
    repeat
        B,p,N,E,h=_:yg(h,O,p,N,E);
        if B==45154 then
            continue;
        else
            if B~=31567 then
             else
                break;
            end;
        end;
    until false;
    w=(p%8);
    return w,E,N,p;
end,h=function(_,p,E)
    p=(-3233132141+((_.Fu((_.xu((_.Eu(_.G[8],(E[15421])))))-E[16160]))-E[24731]+E[25302]));
    (E)[21842]=(p);
    return p;
end,Lg=function(_,_,p,E,w)
    (w[8])[E+1.0]=(p);
    _=(47);
    return _;
end,Wg=function(_,p,E,w)
    E[38]=function(...)
        local N=E[23]('#',...);
        if E[16]==E[4]then
         else
            if N~=0.0 then
             else
                return N,E[28];
            end;
        end;
        return N,{...};
    end;
    if not(not w[18311])then
        p=_:mg(w,p);
    else
        p=_:Gg(p,w);
    end;
    return p;
end,a=function(_,_,p)
    p=_[24378];
    return p;
end,Lu=bit32.rshift,l=string,K=function(_,p,E,w)
    p=(87);
    while true do
        if p>=87.0 then
            (w)[19]=_.Ju;
            if not E[24731]then
                p=(74+((_.su((_.Hu(_.G[7]))+_.G[8]-_.G[6]~=p and E[11923]or E[25302]))==_.G[6]and E[20600]or E[24057]));
                (E)[24731]=(p);
            else
                p=_:C(E,p);
            end;
        else
            (w)[20]=(4503599627370496);
            break;
        end;
    end;
    (w)[21]=_.b;
    (w)[22]=nil;
    w[23]=nil;
    return p;
end,Xu=function(_,_,p)
    p=_[6414];
    return p;
end,Y=math.floor,Vu=string.len,v=string.char,U=function(_,_,p,E,w)
    p,_=E[7]('\<\x64',L,E[24]);
    w=72;
    return _,w,p;
end,dg=function(_,_,p)
    p=_[30]();
    return p;
end,bu=function(_,p)
    (p[37])[8.0]=_.y;
    p[37][20.0]=_.n;
end,V=function(_,p,E)
    p=-3884594000+(_.tu((_.Hu((_.Hu(E[11923]))+E[25302]))+_.G[3]-E[22903]));
    (E)[26730]=p;
    return p;
end,J=function(_,_,p)
    p=_[25302];
    return p;
end,B=function(_)
    local p,E,w=({});
    w,E=_:L(E,w,p);
    local N;
    w,N=_:A(p,N,w,E);
    w=_:w(E,w,p);
    w=_:K(w,E,p);
    w=_:k(N,w,p,E);
    w=_:f(p,E,w);
    w=_:D(E,p,w);
    _:O(p);
    local N,O,B;
    w,N,B,O=_:Pu(O,N,E,p,B,w);
    O=_:pu(p,O);
    w,B=_:Qu(N,w,O,E,p,B);
    return p[39](B,p[33]);
end,gu=bit32.rrotate,Qg=function(_,p,E,w,N,O,B,h,Z,d)
    local s,Y;
    for v=65,216,107 do
        if v>=172.0 then
            N=d[5](E);
            B=d[5](E);
            break;
        else
            Z=d[5](E);
        end;
    end;
    O=d[5](E);
    h=(nil);
    w=nil;
    p=9;
    while true do
        s,p,w,h,Y=_:ng(w,p,d,h,E);
        if s==27291 then
            break;
        else
            if s~=-2 then
             else
                return-2,p,O,N,w,h,Z,B,Y;
            end;
        end;
    end;
    return nil,p,O,N,w,h,Z,B;
end,X=bit32,Eg=function(_,_,p)
    _[p+3.0]=9.0;
end,Kg=function(_)
    return;
end,Ju=string.sub,sg=function(_,p,E,w,N)
    local O,B=(53);
    while true do
        if O==53.0 then
            B=#N[8];
            O=16;
            continue;elseif O==16.0 then
            O=_:Lg(O,E,B,N);
            continue;
        else
            if O==47.0 then
                O=_:rg(N,O,B,p);
                continue;
            else
                if O==66.0 then
                    (N[8])[B+3.0]=(w);
                    break;
                end;
            end;
        end;
    end;
end,y=math.pi,D=function(_,p,E,w)
    E[31]=nil;
    E[32]=nil;
    w=(26);
    repeat
        if not(w>26.0)then
            E[29]=(function()
                local N,O,B;
                for h=12,149,23 do
                    N,O,B=_:z(O,B,E,h);
                    if not(N)then
                     else
                        return _.t(N);
                    end;
                end;
            end);
            if not(not p[16160])then
                w=p[16160];
            else
                w=_:R(p,w);
            end;
            continue;
        else
            if w==49.0 then
                (E)[30]=(function()
                    return _:j(E);
                end);
                if not p[26623]then
                    w=67+(_.yu((_.xu(_.G[8]-p[22903]>=p[11923]and p[16160]or _.G[8],p[7486]))+p[16160]<p[24057]and p[28420]or p[12076]));
                    (p)[26623]=w;
                else
                    w=p[26623];
                end;
                continue;
            else
                (E)[31]=_.Q;
                E[32]=(function()
                    local p,N,O=77;
                    while true do
                        if p==77.0 then
                            O,p,N=_:U(O,N,E,p);
                            continue;
                        else
                            if p~=72.0 then
                             else
                                (E)[24]=(O);
                                return N;
                            end;
                        end;
                    end;
                end);
                break;
            end;
        end;
    until false;
    return w;
end,Rg=function(_,p,E,w,N,O,B,h,Z,d,s)
    local Y,v;
    if N[27]==N[4]then
     else
        Y,v=_:zg(O,h,p,d,E,Z,s,w,B,N);
        if Y==-1 then
            return-1;
        else
            if Y==-2 then
                return-2,v;
            end;
        end;
        return-2,h;
    end;
    return nil;
end,T=function(_,p,E,w)
    (E)[36]=(function()
        local N=E[34]();
        E[24]=(E[24]+N);
        return E[19](L,E[24]-N,E[24]-1.0);
    end);
    if not p[9382]then
        p[29645]=(-23981629+((_.Fu(_.G[4],p[20600],w))+_.G[5]-p[9093]-p[24057]-p[15421]~=_.G[2]and _.G[5]or p[26623]));
        (p)[712]=(216+((_.Hu((_.tu(p[11923]-_.G[5]-_.G[3]))))-p[20600]-p[15421]));
        w=-134217710+(_.Eu((_.Hu((_.yu((p[11923]>=p[9093]and p[26730]or p[24057])+p[26730]))+_.G[4])),(p[29780])));
        (p)[9382]=w;
    else
        w=p[9382];
    end;
    return w;
end,xu=bit32.bxor,gg=function(L,L,_,p,E)
    _=(69);
    (p)[9.0]=(E);
    (p)[8.0]=L;
    return _;
end,I=function(L,_,p)
    _[12076]=(-1702439376+(L.gu(((L.gu((_[25302]==_[15421]and _[26730]or L.G[3])>L.G[8]and L.G[8]or L.G[4],(_[24057])))~=_[22903]and L.G[2]or L.G[2])-_[28420],(_[15421]))));
    p=(-153+(((L.gu((L.su(L.G[8],_[11923],_[20600])),(_[15421])))~=L.G[1]and _[25302]or L.G[2])+_[22903]-_[15421]+_[11923]));
    _[31937]=(p);
    return p;
end,Q=coroutine.yield,e=function(L,L,_)
    L=0.0;
    _=1.0;
    return L,_;
end,pg=function(L,_,p,E,w,N,O,B,h,Z,d)
    local s;
    repeat
        d,h,s,O,w=L:Mg(Z,h,O,w,d);
        if s==34209 then
            break;
        else
            if s~=15562 then
             else
                continue;
            end;
        end;
    until false;
    _=(nil);
    for Y=97,219,122 do
        if Y==219.0 then
            _=Z[34]()-12714;
        else
            for Y=1.0,d do
                s=(nil);
                for v=40,150,110 do
                    if not(v<150.0)then
                        if Z[1][s]then
                            L:vg(Y,w,s,Z);
                        else
                            L:lg(w,Z,s,Y);
                        end;
                    else
                        s=Z[34]();
                        if Z[18]==Z[33]then
                            if 188 then
                                Z[38]=(Z[9]>Z[29]);
                            end;
                        end;
                    end;
                end;
            end;
            continue;
        end;
    end;
    p=Z[5](_);
    E=(nil);
    N=nil;
    B=(nil);
    return w,_,N,p,O,h,B,E,d;
end,lu=function(L,_,p)
    if _<=27.0 then
        _=L:Mu(_,p);
    else
        L:vu(p);
        return 49438,_;
    end;
    return nil,_;
end}):B();