local w=...;
return({s=function(e,E,_,v,p)
    local t;
    v=(24);
    repeat
        t,v=e:i(p,v,E,_);
        if t==49013 then
            break;
        else
            if t==40174 then
                continue;
            end;
        end;
    until false;
    (E)[20]=(nil);
    (E)[21]=(nil);
    v=(88);
    while true do
        t,v=e:F(v,E,_);
        if t==34804 then
            continue;
        else
            if t~=36521 then
             else
                break;
            end;
        end;
    end;
    (E)[22]=e.o;
    (E)[23]=nil;
    E[24]=(nil);
    E[25]=nil;
    return v;
end,RY=function(e,E)
    E[39]=function()
        local _,v;
        _,v=e:hY(E);
        if _==-2 then
            return v;
        end;
    end;
end,G1=bit32.bor,m1=function(e,e,E)
    E=e[29873];
    return E;
end,VY=function(e,e,E)
    E=e[15](w,e[9]);
    return E;
end,v1=function(e,e,E,_)
    _[e+2.0]=E;
end,O=function(e,E,_,v,p)
    _[18]=p.copy;
    if not v[740]then
        (v)[28915]=(93+(e.ne((e.G1(((E~=e.h[6]and v[10319]or e.h[8])<=e.h[4]and e.h[6]or e.h[8])-v[5099]))>=E and e.h[9]or E)));
        E=(-1563408602+((e.Ke((e.Ke((e.G1(e.h[3]))+v[5099]))))-v[5099]+e.h[3]));
        (v)[740]=(E);
    else
        E=v[740];
    end;
    return E;
end,R=function(...)
    (...)[...]=nil;
end,u=function(e)
    local E=e[0];
    local _=e[1];
    return function()
        if Unloaded or not Cfg then
            return;
        end;
        if not(Cfg.Enabled and(Cfg.Box or Cfg.Tracer or Cfg.HeadDot or Cfg.HealthBar or Cfg.HealthText or Cfg.NameESP or Cfg.DistanceESP or Cfg.WeaponESP or Cfg.HotbarESP or Cfg.ArmorESP or Cfg.Skeleton or Cfg.Chams))then
            return;
        end;
        local e=E[1][E[3]].CFrame;
        local v=e.Position;
        local e=_ and _.Character;
        local p=e and e:FindFirstChild('H\u{0075}\u{06D}an\oid\zRoo\u{0074}\80\z  a\114\x74');
        local e=(p and p.Position)or v;
        local v=tick();
        local p=math.clamp(tonumber(Cfg.ESPHertz)or 120,20,120);
        local t=1/p;
        for p,g in pairs(ESPObjects)do
            if p~=_ then
                if g.frameCache and g.nextPrepass and v<g.nextPrepass then
                    continue;
                end;
                g.nextPrepass=v+t+((((p.UserId or 0)%17)/17)*t*0.35);
                local _=p.Character;
                local p=_ and(g.cachedRoot or _:FindFirstChild("\zH\x75\z man\111i\u{64}Ro\111\z \x74Pa\u{72}\116"));
                local t=_ and(g.cachedHumanoid or _:FindFirstChildOfClass('\u{048}\117\x6Da\x6E\111i\u{064}'));
                if _ and p and t and t.Health>0 then
                    local z=p.CFrame;
                    local p=z.Position;
                    local C=(p-e).Magnitude;
                    local e,q=E[1][E[3]]:WorldToViewportPoint(p);
                    local p=e.Z;
                    if q and p>0 and C<=(Cfg.MaxDistance or 2500)then
                        if g.boundsDirty and v>=(g.nextBoundsRefresh or 0)then
                            g.cachedExtents=_:GetExtentsSize();
                            g.boundsDirty=false;
                            g.nextBoundsRefresh=v+0.5;
                        end;
                        local e=g.cachedExtents or Vector3.new(4,6,2);
                        local p=math.clamp(e.Y,4.5,7.5);
                        local e=E[1][E[3]]:WorldToViewportPoint((z*CFrame.new(0,p/2,0)).Position);
                        local q=E[1][E[3]]:WorldToViewportPoint((z*CFrame.new(0,-p/2,0)).Position);
                        local p,m=e.Z,q.Z;
                        if p>0 and m>0 then
                            local p=math.max(math.abs(q.Y-e.Y),2);
                            local m=math.clamp(p*0.55,8,math.max(8,p*0.72));
                            local Y=e.X;
                            local l=math.clamp(t.Health/math.max(t.MaxHealth,1),0,1);
                            if not g._wnCacheTime or v-g._wnCacheTime>0.3 then
                                g._wnCache=hudState.getWeaponName(_);
                                g._wnCacheTime=v;
                            end;
                            local v=g.cachedHead or _:FindFirstChild('H\ze\97d');
                            g.cachedHead=v;
                            local _,t;
                            if v then
                                _,t=E[1][E[3]]:WorldToViewportPoint(v.Position);
                            end;
                            g.frameCache={visible=true,cf=z,dist=C,topSP=e,botSP=q,height=p,width=m,centerX=Y,bPos=Vector2.new(Y-m/2,math.min(e.Y,q.Y)),pct=l,weaponName=g._wnCache,headSP=_,headVis=t};
                        else
                            g.frameCache={visible=false};
                        end;
                    else
                        g.frameCache={visible=false};
                    end;
                else
                    g.frameCache={visible=false};
                end;
            end;
        end;
    end;
end,oY=function(e,e)
    return e;
end,b1=function(e,E,_,v,p,t)
    local g,z,C,q,m;
    for Y=115,241,12 do
        if Y==115 then
            _=(t[43]()-77792);
            continue;
        else
            if Y==139 then
                q=e:tY(q,t,_);elseif Y==127 then
                v,C=e:XY(C,v,_,t);
                continue;
            else
                if Y==151 then
                    m=t[42](_);
                    break;
                end;
            end;
        end;
    end;
    local Y,l,I;
    p=(62);
    repeat
        if not(p>=62.0)then
            I=e:mY(t,I,_);
            break;
        else
            Y=t[42](_);
            p=5;
            l=t[42](_);
        end;
    until false;
    for G=107,555,112 do
        if G>219.0 then
            if not(G>331.0)then
                E[1.0]=(v);
                continue;
            else
                if G>=555.0 then
                    (E)[10.0]=(m);
                else
                    (E)[7.0]=l;
                end;
            end;elseif not(G>107.0)then
            (E)[6.0]=(Y);
        else
            E[3.0]=I;
            continue;
        end;
    end;
    for G=68,203,35 do
        if G>103.0 then
            for c=1.0,_ do
                local S,Q,T,R;
                Q,S,R,T=e:CY(T,S,R,Q,t);
                local b,d,a,B,O,W;
                O,b,a,W,B,d=e:OY(O,c,W,T,R,I,d,a,Q,b,B);
                g,W,z=e:J1(b,t,m,d,I,E,B,Y,W,l,S,v,T,c,a,q,O,C);
                if g==-2 then
                    return-2,v,_,p,z;
                else
                    if g~=-1 then
                     else
                        return-1,v,_,p;
                    end;
                end;
            end;
            break;elseif G>68.0 and G<138.0 then
            E[4.0]=(q);
            continue;
        else
            if G<103.0 then
                (E)[5.0]=C;
            end;
        end;
    end;
    return nil,v,_,p;
end,uY=function(e,e,E)
    e=E[6121];
    return e;
end,xY=function(e,e,E,_)
    _=(#E);
    e=121;
    return e,_;
end,ve=bit32.lshift,fY=function(e,e)
    local E;
    for _=50,73,3 do
        if not(_<53.0)then
            (e)[9]=e[9]+8.0;
            return-2,E;
        else
            E=e[16](w,e[9]);
            continue;
        end;
    end;
    return nil;
end,cY=function(e,e,E,_,v)
    (v)[E]=e;
    _=56;
    return _;
end,bY=function(e,E,_,v,p)
    local t;
    t=(nil);
    local g;
    if not(p<=8.0)then
        t,g=e:JY(_,v,E,p);
        if t==28717 then
            return v,12545,E;
        else
            if t==-2 then
                return v,-2,E,g;
            end;
        end;
    else
        t,v,E,g=e:kY(v,E,_);
        if t==50990 then
            return v,12545,E;
        else
            if t==-2 then
                return v,-2,E,g;
            end;
        end;
    end;
    return v,nil,E;
end,ge=table.create,DY=function(e,E,_,v,p)
    E[39]=nil;
    _=72;
    while true do
        if _>7.0 then
            (E)[38]=function()
                local t,g=(123);
                while true do
                    if t>=123.0 then
                        g,t=e:KY(g,t,E);
                    else
                        return g;
                    end;
                end;
            end;
            if not(not v[6121])then
                _=e:uY(_,v);
            else
                _=e:gY(_,v);
            end;
            continue;
        else
            e:RY(E);
            break;
        end;
    end;
    (E)[40]=(p[e._]);
    E[41]=nil;
    (E)[42]=(nil);
    E[43]=nil;
    _=(33);
    while true do
        if not(_<=12.0)then
            if _>=123.0 then
                e:UY(E);
                break;
            else
                E[41]=(9007199254740992);
                if not(not v[11779])then
                    _=(v[11779]);
                else
                    _=12+(e.c1((e.Ae((e.ve((e.e1(v[6174]))-v[28915]-v[3634],(v[6121]))),v[12888],v[3485])),(v[23808])));
                    v[11779]=_;
                end;
            end;
        else
            (E)[42]=e.ge;
            if not v[31622]then
                _=120+(e.Ze((e.ve((e.Ae((e.Ze((e.e1(e.h[7])),(_))),v[6174])),(v[31074])))+v[11779],(v[16140])));
                v[31622]=(_);
            else
                _=v[31622];
            end;
            continue;
        end;
    end;
    E[44]=e.w;
    (E)[45]=function()
        local v,p,t=(E[43]());
        if E[43]==E[19]then
         else
            local g=(23);
            while true do
                if g<23.0 then
                    return v;
                else
                    if not(g>10.0)then
                     else
                        p,g,t=e:aY(E,v,g);
                        if p==-2 then
                            return t;
                        end;
                    end;
                end;
            end;
        end;
    end;
    E[46]=(function()
        local v;
        for p=82,317,77 do
            if p<=82.0 then
                v=e:VY(E,v);
            else
                if p==236.0 then
                    return v;
                else
                    e:pY(E);
                end;
            end;
        end;
    end);
    E[47]=function()
        local v,p;
        v,p=e:fY(E);
        if v==-2 then
            return p;
        end;
    end;
    (E)[48]=function()
        local v,p;
        v,p=e:zY(E);
        if v==-2 then
            return p;
        end;
    end;
    return _;
end,C1=function(e,...)
    return{(...)()};
end,S=bit32.bxor,R1=function(e,E,_,v)
    v[49]=(select);
    v[50]=(function()
        local p,t,g;
        for z=30,82,52 do
            p,g,t=e:HY(z,g,t,v);
            if p~=51303 then
             else
                continue;
            end;
        end;
        return g;
    end);
    v[51]=(nil);
    v[52]=(nil);
    v[53]=(nil);
    E=39;
    repeat
        if E==39.0 then
            v[51]=function(...)
                local p=v[49]('#',...);
                if v[21]==v[11]then
                    if not(v[39])then
                     else
                        (v)[19],v[27]=v[19]+-41,(v[35]);
                    end;
                    while v[38]-v[23]do
                        return;
                    end;
                end;
                if p==0.0 then
                    return p,v[27];
                end;
                return p,{...};
            end;
            if not(not _[7469])then
                E=_[7469];
            else
                E=e:_Y(E,_);
            end;
        else
            if E==90.0 then
                E=e:wY(E,_,v);
                continue;
            else
                if E==113.0 then
                    e:h1(v);
                    break;
                end;
            end;
        end;
    until false;
    return E;
end,v=function(e)
    local E=e[1];
    local _=e[0];
    return function()
        if not Unloaded and E[1][E[3]]then
            _();
        end;
    end;
end,I1=function(e,e,E,_,v)
    _[24]=({});
    v=_[43]()-77856;
    (_)[31]=_[42](v);
    E=_[33]()~=0.0;
    _[22]=E;
    e=nil;
    return e,v,E;
end,E1=function(e,E,_,v,p,t,g)
    local z;
    while true do
        _,g,z,E=e:d1(E,g,v,p,t,_);
        if z==15410 then
            break;
        else
            if z~=37471 then
             else
                continue;
            end;
        end;
    end;
    _=113;
    repeat
        if _==28.0 then
            _=e:O1(_,v,t);
        else
            if _==75.0 then
                (v[19])[28.0]=(e.N.lshift);
                break;
            else
                if _~=113.0 then
                 else
                    _=e:F1(_,v,t);
                    continue;
                end;
            end;
        end;
    until false;
    v[19][21.0]=(e.N.countlz);
    _=78;
    while true do
        if _>78.0 then
            if _==79.0 then
                v[19][20.0]=(e.N.lrotate);
                break;
            else
                v[19][25.0]=e.z;
                if not(not t[20816])then
                    _=e:s1(t,_);
                else
                    _=(-367269390+((e.x1((e.c1((e.e1(e.h[8]-t[29873])),(t[10319]))),(t[23808])))+t[6174]<t[13338]and t[8821]or e.h[8]));
                    (t)[20816]=(_);
                end;
                continue;
            end;
        else
            z,_=e:r1(_,t,v);
            if z~=26383 then
             else
                continue;
            end;
        end;
    end;
    (v[19])[1]=(p);
    (v[19])[18]=(v[38]);
    return E,g,_;
end,N1=function(e,e,E,_,v,p)
    if v==111.0 then
        v=2;
        if not(_)then
         else
            local _=(95);
            while true do
                if not(_<95.0)then
                    _=50;
                    (p[19])[3]=(p[31]);
                else
                    p[19][16]=(E);
                    break;
                end;
            end;
        end;
        e=(E[p[43]()]);
        return v,32474,e;
    else
        if p[38]~=p[8]then
            for E=93,174,66 do
                if E==159 then
                    (p)[2]=(nil);
                    break;
                else
                    if E~=93 then
                     else
                        p[31]=nil;
                    end;
                end;
            end;
        end;
        p[24]=nil;
        return v,16497,e;
    end;
    return v,nil,e;
end,A=function()
    return function()
        return{};
    end;
end,s1=function(e,e,E)
    E=e[20816];
    return E;
end,W1=function(e,E,_,v,p,t)
    p=function()
        local g;
        g=nil;
        local z,C,q,m;
        m,C,q=e:I1(m,q,E,C);
        local Y,l,I;
        g,m,I,l,Y,z=e:j1(m,l,Y,E,q,I,C);
        if g==-1 then
            return;
        else
            if g~=-2 then
             else
                return z;
            end;
        end;
        I,l,z=e:Q1(E,l,Y,I,q);
        return z;
    end;
    v=nil;
    t=nil;
    _=(122);
    return v,_,p,t;
end,I=setfenv,Ke=bit32.bnot,x=function(e,e)
    local E=e[7](w,e[9]);
    for _=64,264,116 do
        if _==180 then
            return-2,E;
        else
            if _==64 then
                e[9]=(e[9]+2.0);
            end;
        end;
    end;
    return nil;
end,YY=function(e,e,E,_)
    (e)[E]=E-_;
end,K=function(e)
    local E=e[0];
    local _=e[2];
    local v=e[1];
    return function()
        if Unloaded or not Cfg or not Cfg.ThirdPersonEnabled then
            return;
        end;
        if Cfg.AimbotEnabled and((Cfg.AimbotMouse and E:IsMouseButtonPressed(Enum.UserInputType.MouseButton2))or(Cfg.AimbotKey and _(Cfg.AimbotKey))or(Cfg.AimbotMobileSupport and mobileAim.active))then
            return;
        end;
        local e=v.Character;
        if not e then
            return;
        end;
        local E=workspace.CurrentCamera;
        if not E then
            return;
        end;
        local _=(Cfg and Cfg.ThirdPersonDistance)or 10;
        local v=(Cfg and Cfg.ThirdPersonSideOffset)or 0;
        E.CFrame=E.CFrame*CFrame.new(v,0,_);
        for _,_ in ipairs(e:GetDescendants())do
            if _:IsA("B\z  a\z \u{073}e\80\z  \u{61}\114\u{74}")then
                _.LocalTransparencyModifier=0;
            end;
        end;
        for e,e in ipairs(E:GetChildren())do
            if e:IsA('\x4Dode\u{6C}')or e:IsA("\x42as\101Part")then
                for E,E in ipairs(e:GetDescendants())do
                    if E:IsA("\x42a\se\80ar\116")then
                        E.LocalTransparencyModifier=1;
                    end;
                end;
            end;
        end;
    end;
end,f1=function(e,e,E)
    if e==90.0 then
        return-2,e,E[27]-(219>=100);
    else
        if e==39.0 then
            e=90;
            if-E[32]then
                (E)[53]=E[51];
            end;
            return 26873,e;
        end;
    end;
    return nil,e;
end,U1=function(e,E)
    E=e.j;
    return E;
end,C=function(e,E,_,v,p)
    _[9]=(0.0);
    _[10]=(nil);
    (_)[11]=(nil);
    (_)[12]=nil;
    _[13]=(nil);
    E=0;
    while true do
        if E>0.0 then
            _[11]=({});
            (_)[12]=(p.readu16);
            (_)[13]=p[e.V];
            break;
        else
            if not(E<95.0)then
             else
                _[10]=e.a;
                if not v[17237]then
                    E=e:B(E,v);
                else
                    E=v[17237];
                end;
            end;
        end;
    end;
    _[14]=(nil);
    _[15]=nil;
    return E;
end,p1=function(e,e)
    e[8]=(e[30]);
end,LY=function(e,E,_,v,p)
    local t;
    if v==1.0 then
        v=(108);
        repeat
            local g;
            for z=50,123,4 do
                t,_,g,p=e:IY(_,E,g,z,p);
                if t==37913 then
                    continue;
                else
                    if t~=40738 then
                     else
                        break;
                    end;
                end;
            end;
        until g<128.0;
    else
        if v==108.0 then
            return p,-2,_,v,(e:oY(p));
        end;
    end;
    return p,nil,_,v;
end,T=function(e,E,_,v,p,t)
    E=19;
    repeat
        if E==86.0 then
            p[15]=(_[e.p]);
            break;
        else
            if E==19.0 then
                p[14]=(_.readu32);
                if not(not v[15536])then
                    E=(v[15536]);
                else
                    E=-1928459899+(e.Ae((e.x1((e.ve(v[5099],(E))),(v[6222])))+e.h[9]+e.h[5]+e.h[8]));
                    v[15536]=(E);
                end;
                continue;
            end;
        end;
    until false;
    t=e.f;
    p[16]=_[e.q];
    p[17]=(nil);
    p[18]=nil;
    p[19]=(nil);
    return E,t;
end,J1=function(e,E,_,v,p,t,g,z,C,q,m,Y,l,I,G,c,S,Q,T)
    local R,b,d;
    q=(22);
    repeat
        d,R,q,b=e:k1(E,z,Q,v,G,S,c,Y,I,C,m,d,q,_,l,g,p,T,t);
        if R==11492 then
            break;elseif R==4962 then
            continue;
        else
            if R==-2 then
                return-2,q,b;
            else
                if R~=-1 then
                 else
                    return-1,q;
                end;
            end;
        end;
    until false;
    return nil,q;
end,TY=function(e,e,E,_,v,p,t,g,z)
    t=E%8;
    v=(E-t)/8;
    g=(e%8);
    p=121;
    _=(z%8);
    return _,v,p,g,t;
end,tY=function(e,e,E,_)
    e=E[42](_);
    return e;
end,zY=function(e,E)
    local _,v,p,t;
    for g=1,49,24 do
        if g>25.0 then
            _,v=e:SY(E,t,p);
            if _==-2 then
                return-2,v;
            end;elseif g<25.0 then
            p=E[43]();
            continue;
        else
            if not(g<49.0 and g>1.0)then
             else
                t=E[40](w,E[9],p);
            end;
        end;
    end;
    return nil;
end,G=function(e,E,_,v,p)
    local t;
    repeat
        if v<=2.0 then
            for g=0.0,255.0,1 do
                (E[11])[g]=_(g);
            end;
            if not(not p[8421])then
                v=(p[8421]);
            else
                v=(-232+(e.Ze((e.ve((e.x1((e.x1(p[28411],(p[10319])))-e.h[2],(p[10585])))-p[16140],(p[10319]))),(p[10319]))));
                (p)[8421]=v;
            end;
        else
            t,v=e:P(v,E,p);
            if t~=14695 then
             else
                break;
            end;
        end;
    until false;
    (E)[31]=e.o;
    (E)[32]=nil;
    (E)[33]=nil;
    return v;
end,y=function(e,E,_,v)
    (E)[29]=e.D;
    if not(not _[16140])then
        v=(_[16140]);
    else
        (_)[28411]=99+(e.ne(((e.Ke((e.Ke(e.h[2]))+_[3485]))<=e.h[1]and e.h[7]or _[10319])-_[5099]));
        (_)[6174]=-2147483475+(e.P1((e.x1((e.ne(_[3485]))+_[3485],(_[13345])))-_[438]-_[10319]));
        v=(-109+((e.Ze(_[15536]+e.h[9]~=e.h[9]and _[15536]or _[10319],(_[10585])))+_[4567]-_[5099]>=_[1354]and _[28915]or v));
        (_)[16140]=v;
    end;
    return v;
end,d=function(e,E,_)
    (_)[31074]=-644516053+((((e.Ae((e.e1(e.h[9]))-_[15536],_[17237]))<=_[5099]and _[17237]or _[6222])>e.h[7]and e.h[1]or e.h[2])+_[5099]);
    (_)[10585]=(-205+((e.Ze((e.ve(((e.c1(e.h[5],(_[6222])))>=e.h[3]and _[6222]or e.h[3])-e.h[2],(_[6222]))),(E)))+_[6222]));
    E=(23+(e.c1((e.Ae((e.Ae((e.Ae((e.P1(e.h[8],e.h[4]))-e.h[9],_[5099])),e.h[2])),e.h[3])),(E))));
    _[10319]=(E);
    return E;
end,M=function(e,e)
    (e)[30]=(2.147483648E9);
end,Z=function(e)
    local E,_,v=({});
    v,_=e:W(E,v,_);
    local p;
    p=e:m(p,_,E,v);
    p=e:C(p,E,_,v);
    local t;
    p,t=e:T(p,v,_,E,t);
    p=e:s(E,_,p,v);
    p=e:E(E,_,p);
    p=e:G(E,t,p,_);
    p=e:nY(_,p,E);
    p=e:DY(E,p,_,v);
    p=e:R1(p,_,E);
    local v,t,g;
    t,p,v,g=e:W1(E,p,t,v,g);
    t,g,p=e:E1(t,p,E,v,_,g);
    e:y1(E);
    p=e:M1(_,E,p,t);
    E[19][4]=e.R;
    E[19][12]=(E[46]);
    return E[52](g,E[32]);
end,ue=string.unpack,nY=function(e,E,_,v)
    _=(83);
    while true do
        if _>22.0 then
            (v)[32]=({});
            if not(not E[23808])then
                _=(E[23808]);
            else
                _=-132330+(e.Ze((e.c1((e.ve((e.G1(e.h[4]>e.h[1]and E[28411]or E[10585])),(E[16140])))+E[8421],(E[740]))),(E[16140])));
                E[23808]=(_);
            end;
        else
            if not(_<83.0)then
             else
                (v)[33]=(function()
                    local p=v[6](w,v[9]);
                    if v[11]==v[21]then
                     else
                        local t=(99);
                        while true do
                            if t==99.0 then
                                (v)[9]=v[9]+1.0;
                                t=102;
                                continue;
                            else
                                if t~=102.0 then
                                 else
                                    return(e:c(p));
                                end;
                            end;
                        end;
                    end;
                end);
                break;
            end;
        end;
    end;
    v[34]=e.H;
    v[35]=nil;
    (v)[36]=nil;
    _=27;
    while true do
        if _~=27.0 then
            v[36]=(function()
                local p,t;
                p,t=e:x(v);
                if p==-2 then
                    return t;
                end;
            end);
            break;
        else
            v[35]=(function()
                return(e:e(v));
            end);
            if not E[11359]then
                E[3634]=(-1756737368+(e.G1((e.ne(E[8421]-E[10319]+E[23808]))-E[5099]+e.h[7],E[4567],E[12888])));
                _=(62+(e.Ze((e.x1((e.e1((e.G1(e.h[3],_,e.h[7]))+e.h[9])),(_)))+E[6222],(E[10319]))));
                E[11359]=_;
            else
                _=(E[11359]);
            end;
            continue;
        end;
    end;
    (v)[37]=(function()
        return(e:vY(v));
    end);
    (v)[38]=(nil);
    return _;
end,MY=function(e,E,_,v,p,t,g,z)
    if p<=141.0 then
        if E~=v[33]then
            e:EY(t,_,g);
        end;
    else
        e:yY(z,t,_);
        return 3996;
    end;
    return nil;
end,JY=function(e,e,E,_,v)
    if v==180.0 then
        return-2,_*e[8]+E;
    else
        return 28717;
    end;
    return nil;
end,jY=function(e,E,_,v,p)
    _={nil,nil,e.o,e.o,e.o,e.o,e.o,e.o,e.o,nil,e.o};
    (_)[2]=v[43]();
    p=v[43]();
    E=v[42](p);
    return E,_,p;
end,XY=function(e,e,E,_,v)
    E=v[42](_);
    e=v[42](_);
    return E,e;
end,X1=function(e,E,_,v)
    local p,t=48;
    repeat
        t,p=e:t1(p,v,E,_);
        if t==17092 then
            break;
        else
            if t~=53433 then
             else
                continue;
            end;
        end;
    until false;
end,r1=function(e,E,_,v)
    if not(E>48.0)then
        E=e:l1(v,E,_);
    else
        v[19][22.0]=(e.N.countrz);
        if not(not _[8821])then
            E=_[8821];
        else
            E=-1756737338+(e.Ke((e.Ke((e.G1((e.Ke(_[6174])),_[6119],_[19979]))-_[17237]>=_[11779]and e.h[7]or _[28915]))));
            (_)[8821]=E;
        end;
        return 26383,E;
    end;
    return nil,E;
end,NY=function(e,e,E,_)
    e=({[3]=E-E%1.0,[1]=_%4.0});
    return e;
end,iY=function(e,e,E)
    if-e[21]then
        for _=106,263,52 do
            if _<158.0 then
                (e)[11]=(132);
                continue;
            else
                if not(_>106.0)then
                 else
                    return-2,E,-e[47];
                end;
            end;
        end;
    end;
    E=105;
    return 35577,E;
end,t1=function(e,e,E,_,v)
    if e==48.0 then
        v[20],v[33]=v[35]~=-100,215/v[8];
        e=79;
        return 53433,e;
    else
        if e~=79.0 then
         else
            (v)[45],v[48]=E,_;
            return 17092,e;
        end;
    end;
    return nil,e;
end,EY=function(e,e,E,_)
    E[e+1.0]=(_);
end,kY=function(e,e,E,_)
    e,E=_[37](),_[37]();
    if E==0.0 then
        return-2,e,E,e;
    else
        if not(E>=_[30])then
         else
            E-=_[8];
        end;
    end;
    return 50990,e,E;
end,O1=function(e,E,_,v)
    _[19][26.0]=e.a;
    _[19][27.0]=(e.N.rrotate);
    if not v[19438]then
        E=-2429911429+((e.x1((e.ve(v[26204]-v[10319],(v[16140])))+v[10585],(v[11779])))+e.h[9]-v[10319]);
        v[19438]=E;
    else
        E=v[19438];
    end;
    return E;
end,z=bit32.band,SY=function(e,E,_,v)
    local p,t;
    if E[39]==E[8]then
     else
        for g=40,177,40 do
            p,t=e:qY(g,v,E,_);
            if p==16117 then
                continue;
            else
                if p~=-2 then
                 else
                    return-2,t;
                end;
            end;
        end;
    end;
    return nil;
end,a1=function(e,E,_,v)
    local p,t;
    if v<=20.0 then
        p,_,t=e:L1(E,_,v);
        if p==-1 then
            return-1,_;
        else
            if p~=-2 then
             else
                return-2,_,t;
            end;
        end;
    else
        if v<=60.0 then
            _=E[47]();
        else
            if not(v<=71.0)then
                _=e:U1(_);
            else
                local e=89;
                repeat
                    if e==100.0 then
                        _=E[37]();
                        break;
                    else
                        if e==89.0 then
                            e=100;
                            if E[27]~=E[46]then
                             else
                                E[41]=E[35];
                            end;
                        end;
                    end;
                until false;
            end;
        end;
    end;
    return nil,_;
end,AY=function(e,E,_,v)
    if not(_>86.0)then
        v=E[14](w,E[9]);
    else
        e:ZY(E);
        return 45246,v;
    end;
    return nil,v;
end,D=table.move,Ae=bit32.band,V='r\101\x61d\i\z3\50',P1=bit32.bxor,B=function(e,E,_)
    E=-2043102115+(e.x1((e.Ze((e.P1(e.h[1]))>=E and e.h[7]or e.h[2],(E)))+e.h[6]-_[6222],(E)));
    _[17237]=(E);
    return E;
end,b=function(e)
    local E=e[0];
    return function()
        local e=481453;
        local _=E[22];
        e=e*_;
        _=6012359;
        e=e+_;
        _=16777216;
        e=e%_;
        E[22]=e;
    end;
end,_Y=function(e,E,_)
    E=(88+(e.e1((e.P1((e.x1(_[31622]<=_[4567]and _[3485]or _[12888],(_[52])))+_[4567]<_[52]and e.h[8]or _[10585],_[6121],e.h[7])))));
    _[7469]=E;
    return E;
end,T1=function(e,e,E)
    E=e[6119];
    return E;
end,V1=function(e)
    return 132;
end,q1=function(e,e,E,_,v,p)
    if not(e>=125.0)then
        if v==E[11]then
            (E)[23]=(E[19]);
        else
            if _~=107.0 then
                p=E[35]();
            else
                p=E[48]();
            end;
        end;
    else
        return 59811,p;
    end;
    return nil,p;
end,i=function(e,E,_,v,p)
    if _>23.0 then
        (v)[17]=4503599627370496;
        if not(not p[10319])then
            _=(p[10319]);
        else
            _=e:d(_,p);
        end;
        return 40174,_;
    else
        if _<23.0 then
            (v)[19]=({});
            return 49013,_;
        else
            if not(_<24.0 and _>10.0)then
             else
                _=e:O(_,v,p,E);
            end;
        end;
    end;
    return nil,_;
end,FY=function(e,E)
    local _,v,p=(50);
    while true do
        if _==50.0 then
            v,_,p=e:iY(E,_);
            if v==35577 then
                continue;
            else
                if v~=-2 then
                 else
                    return-2,p;
                end;
            end;
        else
            if _==105.0 then
                (E)[38]=(E[38]);
                break;
            end;
        end;
    end;
    return nil;
end,J=function(e)
    local E=e[0];
    return function()
        local e=E[22];
        local _=343691;
        _=_*e;
        e=7119276;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=921427;
        e=E[22];
        _=_*e;
        e=2346902;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=326649;
        e=E[22];
        _=_*e;
        e=6289719;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=873917;
        e=E[22];
        _=_*e;
        e=11130916;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=238243;
        e=E[22];
        _=_*e;
        e=14247886;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=209885;
        e=E[22];
        _=_*e;
        e=10457932;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=581747;
        e=E[22];
        _=_*e;
        e=12962679;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=336349;
        e=E[22];
        _=_*e;
        e=308049;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=767223;
        e=E[22];
        _=_*e;
        e=10015456;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=883615;
        e=E[22];
        _=_*e;
        e=3482599;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=562703;
        e=E[22];
        _=_*e;
        e=16044357;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=292593;
        e=E[22];
        _=_*e;
        e=12108363;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=361145;
        e=E[22];
        _=_*e;
        e=12462621;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=529977;
        e=E[22];
        _=_*e;
        e=669601;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=224005;
        e=E[22];
        _=_*e;
        e=253540;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=120313;
        e=E[22];
        _=_*e;
        e=15518550;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=700895;
        e=E[22];
        _=_*e;
        e=15218327;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=603521;
        e=E[22];
        _=_*e;
        e=14882170;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=830233;
        e=E[22];
        _=_*e;
        e=16542658;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=114999;
        e=E[22];
        _=_*e;
        e=12319051;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=1012177;
        e=E[22];
        _=_*e;
        e=9232174;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=14291;
        e=E[22];
        _=_*e;
        e=14470759;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=267031;
        e=E[22];
        _=_*e;
        e=177042;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=355971;
        e=E[22];
        _=_*e;
        e=3091300;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=330217;
        e=E[22];
        _=_*e;
        e=5161938;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=97221;
        e=E[22];
        _=_*e;
        e=2485945;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=744065;
        e=E[22];
        _=_*e;
        e=16372398;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=475639;
        e=E[22];
        _=_*e;
        e=7011140;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
        _=719601;
        e=E[22];
        _=_*e;
        e=10531834;
        _=_+e;
        e=16777216;
        _=_%e;
        E[22]=_;
    end;
end,n=function(e)
    local E=e[0];
    return function()
        if Unloaded or not Cfg then
            return;
        end;
        local e=math.abs(Cfg.VMOffsetX or 0)+math.abs(Cfg.VMOffsetY or 0)+math.abs(Cfg.VMOffsetZ or 0)>0.001;
        if e then
            E();elseif viewModelOffsetState.model then
            viewModelOffsetState.model=nil;
            viewModelOffsetState.lastApplied=Vector3.zero;
            viewModelOffsetState.lastFinalPivot=nil;
        end;
        if Cfg.GunLooksEnabled then
            local e=os.clock();
            if e-(gunLooksState.lastAutoApply or 0)>0.75 then
                gunLooksState.lastAutoApply=e;
                gunLooksState.apply(false);
            end;
        end;
    end;
end,a=bit32.rshift,lY=function(e,E,_,v,p,t)
    if _[37]==t then
     else
        e:YY(E,v,p);
    end;
end,F=function(e,E,_,v)
    if E<88.0 then
        (_)[21]=(function(p,t,g,z)
            if t>g then
                return;
            end;
            z=g-t+1.0;
            if z>=8.0 then
                if _[8]~=_[11]then
                 else
                    if-244 then
                        return;
                    end;
                end;
                return p[t],p[t+1.0],p[t+2.0],p[t+3.0],p[t+4.0],p[t+5.0],p[t+6.0],p[t+7.0],_[21](p,t+8.0,g);elseif z>=7.0 then
                return p[t],p[t+1.0],p[t+2.0],p[t+3.0],p[t+4.0],p[t+5.0],p[t+6.0],_[21](p,t+7.0,g);elseif z>=6.0 then
                return p[t],p[t+1.0],p[t+2.0],p[t+3.0],p[t+4.0],p[t+5.0],_[21](p,t+6.0,g);
            else
                if z>=5.0 then
                    if _[20]==z then
                        if not(-(-101))then
                         else
                            return _[8];
                        end;
                        while _[17]do
                            _[19],_[17]=-151>=52,_[20]~=90;
                            return _[19];
                        end;
                    end;
                    return p[t],p[t+1.0],p[t+2.0],p[t+3.0],p[t+4.0],_[21](p,t+5.0,g);elseif z>=4.0 then
                    if _[11]==z then
                     else
                        return p[t],p[t+1.0],p[t+2.0],p[t+3.0],_[21](p,t+4.0,g);
                    end;elseif z>=3.0 then
                    if _[20]~=_[11]then
                        return p[t],p[t+1.0],p[t+2.0],_[21](p,t+3.0,g);
                    end;
                else
                    if z>=2.0 then
                        return p[t],p[t+1.0],_[21](p,t+2.0,g);
                    else
                        local z=220;
                        if z==220 then
                            return p[t],_[21](p,t+1.0,g);
                        end;
                    end;
                end;
            end;
        end);
        return 36521,E;
    else
        if E>87.0 then
            _[20]=type;
            if not(not v[438])then
                E=v[438];
            else
                E=87+(e.x1((e.Ae((e.Ke((e.P1(v[10319],v[10585],e.h[4]))-e.h[7]))-e.h[6],E)),(v[10319])));
                (v)[438]=E;
            end;
            return 34804,E;
        end;
    end;
    return nil,E;
end,e1=bit32.countrz,M1=function(e,E,_,v,p)
    v=58;
    while true do
        if v~=81.0 then
            _[19][13]=e;
            if not E[5890]then
                v=81+(e.G1((e.ve((e.Ke(E[23808]-E[15536]-e.h[6]>E[20816]and E[10319]or E[19438])),(E[31074])))));
                E[5890]=v;
            else
                v=E[5890];
            end;
        else
            _[19][14]=(p);
            break;
        end;
    end;
    (_[19])[9]=_[33];
    _[19][8]=_[36];
    _[19][6]=(_[32]);
    return v;
end,wY=function(e,E,_,v)
    (v)[52]=function(p,t)
        local g,z,C,q,m,Y,l,I,G,c=p[11],p[2],p[4.0],p[6.0],p[10.0],p[7.0],p[3.0],p[1.0],(p[5.0]);
        if z>=2 then
            if z>=3 then
                if z~=4 then
                    c=(function(...)
                        local S,Q,T,R,b,d,a,B,O,W,D,J=v[42](g),1.0,1.0,(v[4]());
                        repeat
                            local K=q[T];
                            if not(K<7)then
                                if K<10 then
                                    if K>=8 then
                                        if K~=9 then
                                            if v[35]~=D then
                                             else
                                                while-v[46]do
                                                    (v)[17]=(v[19]);
                                                    return;
                                                end;
                                            end;
                                            T=(I[T]);
                                        else
                                            local s=(249);
                                            if s~=249 then
                                             else
                                                S[8.0]=(R[Y[T]]);
                                                T+=1.0;
                                                S[8.0]=S[8.0][G[T]];
                                                T+=1.0;
                                                (S)[9.0]=R[C[T]];
                                                T+=1.0;
                                                S[9.0]=(S[9.0][Y[T]]);
                                                T+=1.0;
                                                (S)[10.0]=S[3.0];
                                                T+=1.0;
                                                S[11.0]=(C[T]);
                                                T+=1.0;
                                                (S)[9.0]=S[9.0](S[10.0],S[11.0]);
                                                Q=9.0;
                                                T+=1.0;
                                                S[10.0]=(t[I[T]]);
                                                T+=1.0;
                                                b=(S[10.0]);
                                                (S)[11.0]=b;
                                                S[10.0]=(b[Y[T]]);
                                                T+=1.0;
                                            end;
                                            S[12.0]=S[7.0];
                                            if v[41]==v[28]then
                                             else
                                                T+=1.0;
                                                Q=12.0;
                                                d,W=v[51](S[10.0](v[23](Q,11.0,S)));
                                                d+=9.0;
                                                Q=(d);
                                                b=0.0;
                                                for X=10.0,d,1 do
                                                    b+=1.0;
                                                    (S)[X]=(W[b]);
                                                end;
                                            end;
                                            T+=1.0;
                                            if v[28]==Q then
                                                if not(s)then
                                                 else
                                                    (v)[21]=(s>=-191);
                                                end;
                                            end;
                                            S[8.0]=S[8.0](v[23](Q,9.0,S));
                                            Q=8.0;
                                            T+=1.0;
                                            S[3.0]=S[8.0];
                                            T+=1.0;
                                            T=I[T];
                                        end;
                                    else
                                        if S[m[T]]==C[T]then
                                         else
                                            T=I[T];
                                        end;
                                    end;
                                else
                                    if v[47]==v[17]then
                                     else
                                        if not(K>=12)then
                                            local s=83;
                                            if K~=11 then
                                                b=(false);
                                                a+=B;
                                                if B<=0.0 then
                                                    b=a>=J;
                                                else
                                                    if s~=83 then
                                                        if v[46]then
                                                            (v)[8]=(-(89<115));
                                                        end;
                                                    end;
                                                    b=(a<=J);
                                                end;
                                                if b then
                                                    S[m[T]+3.0]=(a);
                                                    T=I[T];
                                                end;
                                            else
                                                if s~=47 then
                                                    S[3.0]=C[T];
                                                    T+=1.0;
                                                    S[4.0]=(C[T]);
                                                    T+=1.0;
                                                    S[5.0]=(t[I[T]]);
                                                    T+=1.0;
                                                    (S)[5.0]=(#S[5.0]);
                                                    T+=1.0;
                                                end;
                                                (S)[6.0]=C[T];
                                                if s~=83 then
                                                 else
                                                    T+=1.0;
                                                    O={[3]=J,[4]=O,[1]=a,[2]=B};
                                                end;
                                                B=S[6.0];
                                                J=(S[5.0]);
                                                a=S[4.0]-B;
                                                T=m[T];
                                            end;
                                        else
                                            if K==13 then
                                                if D==v[32]then
                                                 else
                                                    (S)[10.0]=R[Y[T]];
                                                    T+=1.0;
                                                    (S)[10.0]=S[10.0][G[T]];
                                                    T+=1.0;
                                                    S[11.0]=R[C[T]];
                                                    T+=1.0;
                                                    (S)[11.0]=(S[11.0][Y[T]]);
                                                end;
                                                T+=1.0;
                                                local s,X=19,73;
                                                if s==19 then
                                                 else
                                                    D=X;
                                                end;
                                                if X~=242 then
                                                 else
                                                    v[48]=-207;
                                                end;
                                                if v[50]~=v[32]then
                                                    S[12.0]=S[3.0];
                                                    T+=1.0;
                                                    (S)[13.0]=(C[T]);
                                                    T+=1.0;
                                                    (S)[11.0]=S[11.0](S[12.0],S[13.0]);
                                                    Q=11.0;
                                                    T+=1.0;
                                                    (S)[12.0]=(R[C[T]]);
                                                    T+=1.0;
                                                    (S)[12.0]=(S[12.0][Y[T]]);
                                                    T+=1.0;
                                                    (S)[13.0]=S[3.0];
                                                    T+=1.0;
                                                    S[14.0]=C[T];
                                                    T+=1.0;
                                                    Q=14.0;
                                                    b,d=v[51](S[12.0](v[23](Q,13.0,S)));
                                                    b+=11.0;
                                                    Q=(b);
                                                    W=0.0;
                                                    for s=12.0,b,1 do
                                                        W+=1.0;
                                                        (S)[s]=d[W];
                                                    end;
                                                    T+=1.0;
                                                    (S)[10.0]=S[10.0](v[23](Q,11.0,S));
                                                    Q=10.0;
                                                    T+=1.0;
                                                    S[3.0]=S[10.0];
                                                    T+=1.0;
                                                    (S)[10.0]=(t[I[T]]);
                                                    T+=1.0;
                                                    b=(S[1.0]);
                                                end;
                                                S[12.0]=b;
                                                if v[38]==v[30]then
                                                 else
                                                    (S)[11.0]=(b[Y[T]]);
                                                    T+=1.0;
                                                    (S)[13.0]=(S[9.0]);
                                                    T+=1.0;
                                                    (S)[11.0]=S[11.0](S[12.0],S[13.0]);
                                                    Q=11.0;
                                                    T+=1.0;
                                                    S[12.0]=S[3.0]%C[T];
                                                    T+=1.0;
                                                end;
                                                (S)[10.0]=S[10.0](S[11.0],S[12.0]);
                                                if v[19]==v[47]then
                                                 else
                                                    Q=10.0;
                                                    T+=1.0;
                                                    (S)[11.0]=S[9.0]*C[T];
                                                    T+=1.0;
                                                    (S)[12.0]=S[11.0]-C[T];
                                                    T+=1.0;
                                                    S[13.0]=S[10.0]//G[T];
                                                    T+=1.0;
                                                    S[13.0]=(S[13.0]+C[T]);
                                                    T+=1.0;
                                                    S[13.0]=(S[4.0][S[13.0]]);
                                                    T+=1.0;
                                                    (S[5.0])[S[12.0]]=S[13.0];
                                                    T+=1.0;
                                                    S[12.0]=S[10.0]%Y[T];
                                                    T+=1.0;
                                                    S[12.0]=S[12.0]+Y[T];
                                                    T+=1.0;
                                                    S[12.0]=S[4.0][S[12.0]];
                                                end;
                                                T+=1.0;
                                                S[5.0][S[11.0]]=(S[12.0]);
                                                T+=1.0;
                                                T=(I[T]);
                                            else
                                                if v[21]~=v[17]then
                                                 else
                                                    return;
                                                end;
                                                if v[17]==v[50]then
                                                    while v[46]do
                                                        c=(v[39]);
                                                        return v[27];
                                                    end;
                                                end;
                                                (S)[10.0]=(R[Y[T]]);
                                                T+=1.0;
                                                (S)[10.0]=S[10.0][G[T]];
                                                T+=1.0;
                                                (S)[11.0]=S[5.0];
                                                T+=1.0;
                                                if not(D)then
                                                 else
                                                    for d,s,X in D do
                                                        if d>=1.0 then
                                                            if v[39]~=v[11]then
                                                                (s)[1]=(s);
                                                                s[2]=S[d];
                                                                (s)[3]=2;
                                                                (D)[d]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return S[10.0](S[11.0]);
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                local d=(44);
                                if not(K<3)then
                                    if K<5 then
                                        if K==4 then
                                            b=({...});
                                            for s=1.0,l[T]do
                                                (S)[s]=b[s];
                                            end;
                                        else
                                            S[3.0]=R[Y[T]];
                                            T+=1.0;
                                            S[4.0]=(S[2.0]);
                                            T+=1.0;
                                            S[5.0]=C[T];
                                            T+=1.0;
                                            (S)[3.0]=S[3.0](S[4.0],S[5.0]);
                                            Q=(3.0);
                                            T+=1.0;
                                            if not S[3.0]then
                                                T=(l[T]);
                                            end;
                                        end;
                                    else
                                        if K==6 then
                                            S[3.0]=(R[Y[T]]);
                                            T+=1.0;
                                            (S)[4.0]=(S[2.0]);
                                            T+=1.0;
                                            (S)[3.0]=S[3.0](S[4.0]);
                                            Q=3.0;
                                            T+=1.0;
                                            if S[3.0]==Y[T]then
                                                if d==44 then
                                                 else
                                                    if not(d)then
                                                     else
                                                        return d^c;
                                                    end;
                                                end;
                                                T=I[T];
                                            end;
                                        else
                                            if v[30]~=v[35]then
                                             else
                                                return-v[35];
                                            end;
                                            (S)[3.0]=t[I[T]];
                                            T+=1.0;
                                            S[4.0]=(C[T]);
                                            T+=1.0;
                                            (S[3.0])(S[4.0]);
                                            Q=2.0;
                                            T+=1.0;
                                            (S)[3.0]=R[Y[T]];
                                            T+=1.0;
                                            (S)[3.0]=(S[3.0][G[T]]);
                                            T+=1.0;
                                            S[4.0]=(C[T]);
                                            T+=1.0;
                                            S[3.0](S[4.0]);
                                            Q=2.0;
                                        end;
                                    end;
                                else
                                    if not(K<1)then
                                        if K==2 then
                                            if v[11]==v[30]then
                                                if-166==d then
                                                    W=-v[51];
                                                end;
                                            end;
                                            (S)[6.0]=C[T];
                                            T+=1.0;
                                            (S)[7.0]=(C[T]);
                                            T+=1.0;
                                            S[8.0]=C[T];
                                            T+=1.0;
                                            O=({[3]=J,[4]=O,[1]=a,[2]=B});
                                            B=S[8.0];
                                            J=(S[7.0]);
                                            a=(S[6.0]-B);
                                            T=m[T];
                                        else
                                            local W=(58);
                                            if W~=4 then
                                                a=O[1];
                                                J=O[3];
                                                B=(O[2]);
                                                O=O[4];
                                                T+=1.0;
                                                (S)[4.0]=v[42](16.0);
                                                T+=1.0;
                                                (S)[5.0]=C[T];
                                                T+=1.0;
                                            end;
                                            S[6.0]=(C[T]);
                                            if v[47]~=v[41]then
                                             else
                                                if W then
                                                    v[48]=v[38];
                                                    return;
                                                end;
                                                return D;
                                            end;
                                            W=211;
                                            if d~=10 then
                                             else
                                                if W<=-184 then
                                                    return W;
                                                end;
                                            end;
                                            local D=(119);
                                            if d~=58 then
                                             else
                                                while-v[32]do
                                                    (v)[47],v[28]=b,v[35];
                                                    (v)[23]=-D;
                                                end;
                                            end;
                                            if W~=211 then
                                             else
                                                T+=1.0;
                                                S[7.0]=(C[T]);
                                                T+=1.0;
                                                (S)[8.0]=(C[T]);
                                                T+=1.0;
                                                S[9.0]=C[T];
                                                T+=1.0;
                                                S[10.0]=C[T];
                                                T+=1.0;
                                                (S)[11.0]=(C[T]);
                                                T+=1.0;
                                                (S)[12.0]=C[T];
                                                T+=1.0;
                                                S[13.0]=C[T];
                                                T+=1.0;
                                                S[14.0]=C[T];
                                                T+=1.0;
                                                (S)[15.0]=(C[T]);
                                                T+=1.0;
                                                S[16.0]=(C[T]);
                                                T+=1.0;
                                                (S)[17.0]=C[T];
                                                T+=1.0;
                                                S[18.0]=C[T];
                                                T+=1.0;
                                                S[19.0]=C[T];
                                                T+=1.0;
                                                S[20.0]=(C[T]);
                                                T+=1.0;
                                                b=(S[4.0]);
                                                (v[29])(S,5.0,20.0,1.0,b);
                                                T+=1.0;
                                                (S)[5.0]=(R[Y[T]]);
                                                T+=1.0;
                                                (S)[5.0]=S[5.0][G[T]];
                                                T+=1.0;
                                                S[6.0]=(#S[1.0]);
                                                T+=1.0;
                                                S[6.0]=(S[6.0]*C[T]);
                                                T+=1.0;
                                                S[5.0]=S[5.0](S[6.0]);
                                            end;
                                            Q=(5.0);
                                            if v[48]~=v[32]then
                                             else
                                                (v)[11]=-194;
                                            end;
                                            T+=1.0;
                                            S[6.0]=(C[T]);
                                            T+=1.0;
                                            S[7.0]=#S[1.0];
                                            T+=1.0;
                                            S[8.0]=C[T];
                                            T+=1.0;
                                            O=({[3]=J,[4]=O,[1]=a,[2]=B});
                                            B=S[8.0];
                                            J=S[7.0];
                                            a=S[6.0]-B;
                                            T=m[T];
                                        end;
                                    else
                                        a=O[1];
                                        J=O[3];
                                        B=O[2];
                                        O=O[4];
                                    end;
                                end;
                            end;
                            T+=1.0;
                        until false;
                    end);
                else
                    c=function(...)
                        local S,Q,T,R,b,d=v[42](g),1.0,(v[4]());
                        local a,B,O,W,D,J=1.0;
                        repeat
                            local K=(q[a]);
                            if K<7 then
                                if v[30]~=v[33]then
                                    if K>=3 then
                                        if K>=5 then
                                            if v[51]==v[30]then
                                             else
                                                if K==6 then
                                                    O=({...});
                                                    for s=1.0,I[a],1 do
                                                        S[s]=(O[s]);
                                                    end;
                                                else
                                                    S[10.0]=(T[G[a]]);
                                                    a+=1.0;
                                                    (S)[10.0]=S[10.0][G[a]];
                                                    a+=1.0;
                                                    (S)[11.0]=Y[a];
                                                    a+=1.0;
                                                    S[12.0]=(S[4.0]);
                                                    a+=1.0;
                                                    (S)[13.0]=S[5.0];
                                                    a+=1.0;
                                                    Q=13.0;
                                                    if not(D)then
                                                     else
                                                        for s,X,r in D do
                                                            if v[20]==v[32]then
                                                             else
                                                                if s>=1.0 then
                                                                    (X)[1]=(X);
                                                                    (X)[2]=(S[s]);
                                                                    X[3]=2;
                                                                    (D)[s]=(nil);
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return S[10.0](v[23](Q,11.0,S));
                                                end;
                                            end;
                                        else
                                            if K~=4 then
                                                d=(W[1]);
                                                J=W[3];
                                                b=W[2];
                                                W=W[4];
                                            else
                                                S[4.0]=T[G[a]];
                                                a+=1.0;
                                                S[5.0]=(S[3.0]);
                                                a+=1.0;
                                                S[4.0]=S[4.0](S[5.0]);
                                                Q=(4.0);
                                                a+=1.0;
                                                if v[41]==v[21]then
                                                    if not(v[50])then
                                                     else
                                                        return;
                                                    end;
                                                else
                                                    if v[35]==v[17]then
                                                        v[30]=(-v[51]);
                                                        repeat
                                                            return v[21];
                                                        until false;
                                                    else
                                                        if S[4.0]~=C[a]then
                                                         else
                                                            a=(I[a]);
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    else
                                        if not(K>=1)then
                                            a=(l[a]);
                                        else
                                            if K~=2 then
                                                d=W[1];
                                                J=(W[3]);
                                                b=(W[2]);
                                                W=W[4];
                                                a+=1.0;
                                                S[6.0]=(Y[a]);
                                                a+=1.0;
                                                (S)[7.0]=#S[1.0];
                                                a+=1.0;
                                                (S)[8.0]=(C[a]);
                                                a+=1.0;
                                                W=({[1]=d,[4]=W,[3]=J,[2]=b});
                                                b=(S[8.0]);
                                                J=S[7.0];
                                                d=S[6.0]-b;
                                                a=l[a];
                                            else
                                                if v[45]==D then
                                                 else
                                                    O=S[1.0];
                                                    (S)[11.0]=(O);
                                                end;
                                                S[10.0]=O[C[a]];
                                                if v[48]~=v[41]then
                                                 else
                                                    (v)[50],v[19]=B,v[32];
                                                    return-(35*8);
                                                end;
                                                a+=1.0;
                                                S[12.0]=(S[9.0]);
                                                a+=1.0;
                                                S[10.0]=S[10.0](S[11.0],S[12.0]);
                                                Q=10.0;
                                                a+=1.0;
                                                (S)[11.0]=(t[l[a]]);
                                                a+=1.0;
                                                S[12.0]=t[l[a]];
                                                a+=1.0;
                                                (S)[13.0]=(S[4.0]);
                                                if v[41]==v[27]then
                                                    if not(-17-v[37])then
                                                     else
                                                        v[35],R=3,(a%(241/158));
                                                        v[21]=(v[32]==v[11]);
                                                    end;
                                                    while v[21]do
                                                        return;
                                                    end;
                                                end;
                                                if v[20]~=v[8]then
                                                    a+=1.0;
                                                    (S)[14.0]=Y[a];
                                                    a+=1.0;
                                                    (S)[12.0]=S[12.0](S[13.0],S[14.0]);
                                                    Q=(12.0);
                                                    a+=1.0;
                                                    S[13.0]=(S[10.0]);
                                                end;
                                                a+=1.0;
                                                if v[28]==v[8]then
                                                    return Q;
                                                end;
                                                if v[41]==v[19]then
                                                 else
                                                    (S)[11.0]=S[11.0](S[12.0],S[13.0]);
                                                    Q=(11.0);
                                                    a+=1.0;
                                                    S[4.0]=(S[11.0]);
                                                    a+=1.0;
                                                    S[11.0]=T[G[a]];
                                                    a+=1.0;
                                                    S[11.0]=S[11.0][G[a]];
                                                    a+=1.0;
                                                    (S)[12.0]=T[C[a]];
                                                    a+=1.0;
                                                    (S)[12.0]=(S[12.0][Y[a]]);
                                                    a+=1.0;
                                                    S[13.0]=(S[5.0]);
                                                    a+=1.0;
                                                    (S)[14.0]=(C[a]);
                                                    a+=1.0;
                                                    (S)[12.0]=S[12.0](S[13.0],S[14.0]);
                                                    Q=12.0;
                                                    a+=1.0;
                                                    S[13.0]=T[C[a]];
                                                    a+=1.0;
                                                    S[13.0]=(S[13.0][Y[a]]);
                                                    a+=1.0;
                                                    S[14.0]=(S[4.0]);
                                                    a+=1.0;
                                                    S[15.0]=(S[10.0]);
                                                    a+=1.0;
                                                    Q=(15.0);
                                                    B,R=v[51](S[13.0](v[23](Q,14.0,S)));
                                                end;
                                                B+=12.0;
                                                Q=(B);
                                                O=(0.0);
                                                for s=13.0,B,1 do
                                                    O+=1.0;
                                                    S[s]=R[O];
                                                end;
                                                a+=1.0;
                                                (S)[11.0]=S[11.0](v[23](Q,12.0,S));
                                                Q=(11.0);
                                                a+=1.0;
                                                (S)[5.0]=S[11.0];
                                                a+=1.0;
                                                a=(l[a]);
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if v[23]~=v[17]then
                                    if K<11 then
                                        if K<9 then
                                            if K~=8 then
                                                (S)[6.0]=Y[a];
                                                a+=1.0;
                                                (S)[7.0]=C[a];
                                                a+=1.0;
                                                S[8.0]=C[a];
                                                a+=1.0;
                                                W=({[1]=d,[4]=W,[3]=J,[2]=b});
                                                b=S[8.0];
                                                J=S[7.0];
                                                d=(S[6.0]-b);
                                                a=(l[a]);
                                            else
                                                if v[37]~=v[19]then
                                                 else
                                                    (v)[19]=v[37];
                                                    v[30],v[51]=-v[35],(v[21]);
                                                end;
                                                if v[39]~=v[17]then
                                                 else
                                                    if v[27]then
                                                        return v[36];
                                                    end;
                                                end;
                                                S[4.0]=Y[a];
                                                a+=1.0;
                                                (S)[5.0]=C[a];
                                                a+=1.0;
                                                S[6.0]=(C[a]);
                                                a+=1.0;
                                                (S)[7.0]=#S[2.0];
                                                a+=1.0;
                                                S[8.0]=(C[a]);
                                                a+=1.0;
                                                W=({[1]=d,[4]=W,[3]=J,[2]=b});
                                                b=S[8.0];
                                                J=S[7.0];
                                                d=(S[6.0]-b);
                                                a=l[a];
                                            end;
                                        else
                                            if K~=10 then
                                                O=false;
                                                d+=b;
                                                if b<=0.0 then
                                                    O=d>=J;
                                                else
                                                    if v[36]~=v[8]then
                                                     else
                                                        (v)[28]=21;
                                                    end;
                                                    O=d<=J;
                                                end;
                                                if not(O)then
                                                 else
                                                    (S)[m[a]+3.0]=d;
                                                    a=(l[a]);
                                                end;
                                            else
                                                if v[28]~=D then
                                                 else
                                                    while v[45]do
                                                        return;
                                                    end;
                                                    while true do
                                                        (v)[47],v[27]=v[43],(150 and v[41]);
                                                    end;
                                                end;
                                                if v[36]==v[11]then
                                                    v[23],v[19]=209>=75,v[32]%(96-247);
                                                    (v)[27]=(169^76+88);
                                                end;
                                                (S)[4.0]=T[G[a]];
                                                a+=1.0;
                                                S[5.0]=S[3.0];
                                                a+=1.0;
                                                (S)[6.0]=(Y[a]);
                                                a+=1.0;
                                                S[4.0]=S[4.0](S[5.0],S[6.0]);
                                                Q=(4.0);
                                                a+=1.0;
                                                if v[23]==v[27]then
                                                    while v[20]do
                                                        return 177==56<v[45];
                                                    end;
                                                    return v[33];
                                                else
                                                    if v[19]==v[36]then
                                                        (v)[37],v[28]=v[11]==188,-(-37);
                                                        while v[8]do
                                                            (v)[45]=v[21]<=48;
                                                        end;
                                                    else
                                                        if not(not S[4.0])then
                                                         else
                                                            a=(m[a]);
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    else
                                        if K>=13 then
                                            if K~=14 then
                                                S[4.0]=(t[l[a]]);
                                                a+=1.0;
                                                S[5.0]=(Y[a]);
                                                a+=1.0;
                                                (S[4.0])(S[5.0]);
                                                Q=3.0;
                                                a+=1.0;
                                                S[4.0]=T[G[a]];
                                                a+=1.0;
                                                S[4.0]=S[4.0][G[a]];
                                                a+=1.0;
                                                S[5.0]=C[a];
                                                a+=1.0;
                                                S[4.0](S[5.0]);
                                                Q=(3.0);
                                                a+=1.0;
                                                a=(l[a]);
                                            else
                                                if v[21]==v[41]then
                                                    if not(-(-20))then
                                                     else
                                                        return;
                                                    end;
                                                    v[50],v[50]=v[23],(-(-238));
                                                end;
                                                if v[47]==v[41]then
                                                 else
                                                    (S)[10.0]=(T[G[a]]);
                                                    a+=1.0;
                                                    S[10.0]=S[10.0][G[a]];
                                                    a+=1.0;
                                                    S[11.0]=T[C[a]];
                                                    a+=1.0;
                                                    S[11.0]=(S[11.0][Y[a]]);
                                                    a+=1.0;
                                                    S[12.0]=(S[4.0]);
                                                    a+=1.0;
                                                    (S)[13.0]=Y[a];
                                                    a+=1.0;
                                                end;
                                                (S)[11.0]=S[11.0](S[12.0],S[13.0]);
                                                if v[32]~=v[41]then
                                                    Q=(11.0);
                                                    a+=1.0;
                                                    O=(S[2.0]);
                                                    S[13.0]=O;
                                                    (S)[12.0]=(O[C[a]]);
                                                    a+=1.0;
                                                    (S)[14.0]=S[9.0];
                                                    a+=1.0;
                                                    Q=(14.0);
                                                    B,R=v[51](S[12.0](v[23](Q,13.0,S)));
                                                    B+=11.0;
                                                    Q=B;
                                                    O=(0.0);
                                                    for s=12.0,B,1 do
                                                        O+=1.0;
                                                        S[s]=(R[O]);
                                                    end;
                                                end;
                                                a+=1.0;
                                                if v[41]~=v[43]then
                                                 else
                                                    return;
                                                end;
                                                if v[41]~=v[48]then
                                                    (S)[10.0]=S[10.0](v[23](Q,11.0,S));
                                                    Q=(10.0);
                                                    a+=1.0;
                                                    (S)[4.0]=(S[10.0]);
                                                    a+=1.0;
                                                    S[10.0]=t[l[a]];
                                                    a+=1.0;
                                                    (S)[11.0]=(t[l[a]]);
                                                    a+=1.0;
                                                end;
                                                (S)[12.0]=S[5.0];
                                                if v[19]==v[17]then
                                                    while-(-27)do
                                                        (v)[39]=v[28];
                                                        (v)[27],v[23]=v[46],(v[17]);
                                                    end;
                                                    (v)[23],v[32]=-(-132),247;
                                                end;
                                                a+=1.0;
                                                (S)[13.0]=C[a];
                                                a+=1.0;
                                                (S)[11.0]=S[11.0](S[12.0],S[13.0]);
                                                Q=(11.0);
                                                a+=1.0;
                                                S[12.0]=S[4.0];
                                                a+=1.0;
                                                S[10.0]=S[10.0](S[11.0],S[12.0]);
                                                Q=(10.0);
                                                a+=1.0;
                                                (S)[5.0]=(S[10.0]);
                                                a+=1.0;
                                                a=l[a];
                                            end;
                                        else
                                            if K~=12 then
                                                if v[30]==v[19]then
                                                    if(247==154)%v[46]then
                                                        (v)[30],v[11]=v[37],(-(-149));
                                                        D,D=-(-47),-(-140);
                                                    end;elseif v[23]==v[41]then
                                                    if not(v[45])then
                                                     else
                                                        (v)[51],v[41]=v[41],((94>=173)*v[37]);
                                                        (v)[41]=v[23];
                                                    end;
                                                else
                                                    if S[l[a]]==Y[a]then
                                                     else
                                                        if v[47]~=v[19]then
                                                            a=(I[a]);
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if v[27]~=v[51]then
                                                    d=W[1];
                                                end;
                                                J=W[3];
                                                if v[20]~=v[41]then
                                                 else
                                                    return 21;
                                                end;
                                                if D==v[48]then
                                                 else
                                                    b=W[2];
                                                    W=W[4];
                                                    a+=1.0;
                                                    S[6.0]=T[G[a]];
                                                    a+=1.0;
                                                    S[6.0]=S[6.0][G[a]];
                                                    a+=1.0;
                                                    (S)[7.0]=S[4.0];
                                                    a+=1.0;
                                                    (S)[8.0]=(T[C[a]]);
                                                    a+=1.0;
                                                    (S)[8.0]=(S[8.0][Y[a]]);
                                                    a+=1.0;
                                                    S[9.0]=S[4.0];
                                                    a+=1.0;
                                                    S[10.0]=Y[a];
                                                    a+=1.0;
                                                    Q=10.0;
                                                end;
                                                O,B=v[51](S[8.0](v[23](Q,9.0,S)));
                                                if v[46]==Q then
                                                    while v[30]do
                                                        return;
                                                    end;
                                                end;
                                                if v[19]~=v[39]then
                                                    O+=7.0;
                                                    Q=(O);
                                                    R=0.0;
                                                    for T=8.0,O do
                                                        R+=1.0;
                                                        S[T]=(B[R]);
                                                    end;
                                                    a+=1.0;
                                                    (S)[6.0]=S[6.0](v[23](Q,7.0,S));
                                                    Q=(6.0);
                                                    a+=1.0;
                                                    (S)[4.0]=(S[6.0]);
                                                    a+=1.0;
                                                    S[6.0]=(t[l[a]]);
                                                    a+=1.0;
                                                    (S)[7.0]=(S[5.0]);
                                                    a+=1.0;
                                                    (S)[8.0]=t[l[a]];
                                                    a+=1.0;
                                                    (S)[9.0]=(S[5.0]);
                                                    a+=1.0;
                                                    S[10.0]=C[a];
                                                end;
                                                a+=1.0;
                                                Q=10.0;
                                                O,B=v[51](S[8.0](v[23](Q,9.0,S)));
                                                O+=7.0;
                                                Q=O;
                                                R=0.0;
                                                for T=8.0,O,1 do
                                                    R+=1.0;
                                                    S[T]=(B[R]);
                                                end;
                                                a+=1.0;
                                                S[6.0]=S[6.0](v[23](Q,7.0,S));
                                                Q=6.0;
                                                a+=1.0;
                                                S[5.0]=(S[6.0]);
                                                a+=1.0;
                                                a=(l[a]);
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                            if v[36]~=v[27]then
                                a+=1.0;
                            end;
                        until false;
                    end;
                end;
            else
                c=(function(...)
                    local S,Q,T,R,b=v[42](g),1.0,(v[4]());
                    local d=(1.0);
                    while true do
                        local a=(q[d]);
                        if not(a>=5)then
                            if not(a>=2)then
                                if a~=1 then
                                    d=(m[d]);
                                else
                                    (S)[m[d]]=t[I[d]][C[d]];
                                end;
                            else
                                if v[27]==v[8]then
                                    (v)[32]=(-118);
                                    if not(-65)then
                                     else
                                        return;
                                    end;
                                else
                                    if v[48]==v[32]then
                                        return v[37];
                                    else
                                        if a<3 then
                                            if S[m[d]]~=G[d]then
                                             else
                                                d=(l[d]);
                                            end;
                                        else
                                            if a~=4 then
                                                if not(S[I[d]]<C[d])then
                                                 else
                                                    d=m[d];
                                                end;
                                            else
                                                if v[21]==v[17]then
                                                    return;
                                                end;
                                                if v[37]==v[41]then
                                                 else
                                                    b=t[I[d]];
                                                    (S)[1.0]=b[1][b[3]];
                                                    d+=1.0;
                                                    S[1.0]=(S[1.0]+C[d]);
                                                    d+=1.0;
                                                    b=t[m[d]];
                                                end;
                                                b[1][b[3]]=(S[1.0]);
                                                if v[36]==v[8]then
                                                    return-v[33];
                                                end;
                                                d+=1.0;
                                                b=(t[l[d]]);
                                                (S)[1.0]=(b[1][b[3]]);
                                                d+=1.0;
                                                (S)[1.0]=S[1.0]%G[d];
                                                d+=1.0;
                                                if S[1.0]~=Y[d]then
                                                    d=l[d];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if a>=7 then
                                if not(a>=8)then
                                    if not(R)then
                                     else
                                        for B,O,W in R do
                                            if not(B>=1.0)then
                                             else
                                                O[1]=O;
                                                (O)[2]=(S[B]);
                                                O[3]=(2);
                                                R[B]=(nil);
                                            end;
                                        end;
                                    end;
                                    return;
                                else
                                    if a~=9 then
                                        if v[51]~=v[19]then
                                         else
                                            if v[21]then
                                                (v)[46],v[48]=v[21],(v[41]);
                                                return v[45];
                                            end;
                                            return v[48];
                                        end;
                                        if v[47]~=R then
                                         else
                                            while v[47]-v[21]do
                                                return;
                                            end;
                                            return-v[32];
                                        end;
                                        if v[46]~=Q then
                                         else
                                            v[20],v[51]=48,(v[35]);
                                            while v[46]do
                                                return-(45 or 38);
                                            end;
                                        end;
                                        if v[8]==v[33]then
                                            while v[39]do
                                                return v[36];
                                            end;
                                            if v[48]then
                                                return-R;
                                            end;
                                        end;
                                        if v[50]~=v[30]then
                                            S[1.0]=t[l[d]];
                                            d+=1.0;
                                            S[2.0]=(C[d]);
                                            d+=1.0;
                                            (S[1.0])(S[2.0]);
                                            Q=(0.0);
                                            d+=1.0;
                                            (S)[1.0]=T[G[d]];
                                            d+=1.0;
                                            S[1.0]=(S[1.0][C[d]]);
                                            d+=1.0;
                                            S[2.0]=(C[d]);
                                            d+=1.0;
                                            S[1.0](S[2.0]);
                                            Q=0.0;
                                            d+=1.0;
                                        end;
                                        d=m[d];
                                    else
                                        b=(t[I[d]]);
                                        (S)[l[d]]=b[1][b[3]];
                                    end;
                                end;
                            else
                                if a~=6 then
                                    if not(S[I[d]])then
                                     else
                                        d=m[d];
                                    end;
                                else
                                    if v[43]~=v[11]then
                                        (S)[3.0]=t[l[d]];
                                    end;
                                    d+=1.0;
                                    (S)[4.0]=t[I[d]][C[d]];
                                    d+=1.0;
                                    (S)[5.0]=(C[d]);
                                    d+=1.0;
                                    (S)[6.0]=C[d];
                                    d+=1.0;
                                    Q=(6.0);
                                    (S)[3.0]=S[3.0](v[23](Q,4.0,S));
                                    Q=(3.0);
                                    d+=1.0;
                                    if S[3.0]then
                                        d=m[d];
                                    end;
                                end;
                            end;
                        end;
                        d+=1.0;
                    end;
                end);
            end;
        else
            if z~=1 then
                c=function(...)
                    local z,S,Q,T,R,b,d,a,B,O,W,D,J,K,s=v[42](g),1.0,(v[4]()),1.0;
                    local X,r,k,u,U,Z,h,j,V,P=1.0,(0.0);
                    while true do
                        local L=(q[X]);
                        if L<126 then
                            if not(L>=63)then
                                if L<31 then
                                    if v[51]==v[19]then
                                        if v[51]then
                                            return v[51];
                                        end;
                                    else
                                        if not(L>=15)then
                                            if L<7 then
                                                if v[41]==v[51]then
                                                    return v[36];
                                                else
                                                    if L>=3 then
                                                        if L>=5 then
                                                            if L==6 then
                                                                d=(t);
                                                                u=m[X];
                                                            else
                                                                z[I[X]]=m;
                                                            end;
                                                        else
                                                            if L~=4 then
                                                                if v[19]~=v[36]then
                                                                    b,j=v[51](...);
                                                                end;
                                                            else
                                                                d=t;
                                                            end;
                                                        end;
                                                    else
                                                        if not(L<1)then
                                                            if v[35]==v[32]then
                                                                return v[33];
                                                            else
                                                                if v[11]==v[41]then
                                                                    return v[28];
                                                                else
                                                                    if L~=2 then
                                                                        if v[46]~=v[11]then
                                                                            K=(C[X]);
                                                                            B%=K;
                                                                            (d)[u]=B;
                                                                        end;
                                                                    else
                                                                        d=(m[X]);
                                                                        z[d]=z[d](z[d+1.0]);
                                                                        S=d;
                                                                    end;
                                                                end;
                                                            end;
                                                        else
                                                            d=z;
                                                            u=l[X];
                                                            d=d[u];
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if L>=11 then
                                                    if not(L<13)then
                                                        if L~=14 then
                                                            if not(V)then
                                                             else
                                                                for x,o,f in V do
                                                                    if not(x>=1.0)then
                                                                     else
                                                                        o[1]=(o);
                                                                        o[2]=(z[x]);
                                                                        (o)[3]=(2);
                                                                        V[x]=nil;
                                                                    end;
                                                                end;
                                                            end;
                                                            return z[m[X]];
                                                        else
                                                            K=(K[s]);
                                                        end;
                                                    else
                                                        if v[51]==v[27]then
                                                            while-162==v[27]do
                                                                return v[51];
                                                            end;
                                                            (v)[32]=(v[20]);
                                                        else
                                                            if v[37]==v[17]then
                                                                if not(v[23]%(172 and 13))then
                                                                 else
                                                                    v[33],v[17]=79,(169);
                                                                end;
                                                            else
                                                                if L~=12 then
                                                                    if v[35]==v[32]then
                                                                     else
                                                                        B=z;
                                                                        K=(I[X]);
                                                                    end;
                                                                    B=B[K];
                                                                else
                                                                    B=(B==K);
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                else
                                                    if v[19]==v[45]then
                                                     else
                                                        if v[41]==v[20]then
                                                            if-1%v[19]then
                                                                return;
                                                            end;elseif not(L<9)then
                                                            if L~=10 then
                                                                if v[45]==v[8]then
                                                                 else
                                                                    h=(U[1]);
                                                                end;
                                                                k=U[3];
                                                                J=(U[2]);
                                                                U=U[4];
                                                            else
                                                                d=(l[X]);
                                                                u=(I[X]);
                                                                B=z[d];
                                                                (v[29])(z,d+1.0,d+m[X],u+1.0,B);
                                                            end;
                                                        else
                                                            if v[35]~=v[41]then
                                                                if L~=8 then
                                                                    z[l[X]]=Y[X]*z[I[X]];
                                                                else
                                                                    z[l[X]]=(t[m[X]]);
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        else
                                            if L<23 then
                                                if not(L<19)then
                                                    if not(L>=21)then
                                                        if L==20 then
                                                            if v[30]~=v[45]then
                                                                d=t[m[X]];
                                                            end;
                                                            (z)[I[X]]=d[1][d[3]];
                                                        else
                                                            d=(t[I[X]]);
                                                            d[1][d[3]][z[l[X]]]=(z[m[X]]);
                                                        end;
                                                    else
                                                        if L~=22 then
                                                            (Q)[C[X]]=z[m[X]];
                                                        else
                                                            for x=I[X],l[X]do
                                                                (z)[x]=(nil);
                                                            end;
                                                        end;
                                                    end;
                                                else
                                                    if not(L<17)then
                                                        if v[35]==v[41]then
                                                            return 186;elseif v[38]==v[32]then
                                                            if v[51]then
                                                                v[32]=v[45];
                                                            end;
                                                            if not(v[39])then
                                                             else
                                                                v[48],v[20]=-(55~=82),-(-119);
                                                            end;
                                                        else
                                                            if L~=18 then
                                                                if v[32]~=v[48]then
                                                                    d=m[X];
                                                                    S=(d+I[X]-1.0);
                                                                end;
                                                                z[d](v[23](S,d+1.0,z));
                                                                S=(d-1.0);
                                                            else
                                                                B=(B[K]);
                                                                K=Y[X];
                                                            end;
                                                        end;
                                                    else
                                                        if L==16 then
                                                            u=(l[X]);
                                                            B=z;
                                                            K=I[X];
                                                        else
                                                            B=(z);
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if L>=27 then
                                                    if L>=29 then
                                                        if L==30 then
                                                            if v[32]==v[37]then
                                                                if v[21]then
                                                                    v[27],v[8]=v[41],v[27];
                                                                    return;
                                                                end;
                                                            end;
                                                            B=B[K];
                                                            K=C[X];
                                                            B*=K;
                                                        else
                                                            (z)[m[X]]=(z[I[X]]~=z[l[X]]);
                                                        end;
                                                    else
                                                        if L==28 then
                                                            d=(I[X]);
                                                            z[d](z[d+1.0]);
                                                            S=d-1.0;
                                                        else
                                                            z[l[X]]=(z[I[X]]//Y[X]);
                                                        end;
                                                    end;
                                                else
                                                    if v[36]~=v[32]then
                                                        if L<25 then
                                                            if L==24 then
                                                                u=(u[B]);
                                                                B=z;
                                                                K=l[X];
                                                            else
                                                                z[l[X]]=(w);
                                                            end;
                                                        else
                                                            if L~=26 then
                                                                if z[l[X]]==z[I[X]]then
                                                                    if v[33]~=v[19]then
                                                                     else
                                                                        return v[50];
                                                                    end;
                                                                    X=(m[X]);
                                                                end;
                                                            else
                                                                if z[l[X]]~=Y[X]then
                                                                 else
                                                                    X=I[X];
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if v[36]==v[41]then
                                        if v[39]then
                                            v[21],v[45]=-230,(v[28]);
                                        end;
                                        return;
                                    else
                                        if v[37]==v[17]then
                                            if not(v[50])then
                                             else
                                                return-v[23];
                                            end;
                                            return v[39];
                                        else
                                            if L<47 then
                                                if L>=39 then
                                                    if L>=43 then
                                                        if v[38]~=v[19]then
                                                         else
                                                            v[19]=v[50];
                                                        end;
                                                        if v[47]==v[17]then
                                                            return v[17];
                                                        else
                                                            if v[33]==v[19]then
                                                                v[43],v[30]=v[37],84;
                                                            else
                                                                if not(L>=45)then
                                                                    if L~=44 then
                                                                        if not(z[I[X]])then
                                                                         else
                                                                            X=(l[X]);
                                                                        end;
                                                                    else
                                                                        d=3;
                                                                        B=B[d];
                                                                        d=(C[X]);
                                                                    end;
                                                                else
                                                                    if L==46 then
                                                                        K=(K[s]);
                                                                        u[B]=K;
                                                                    else
                                                                        B=(B[K]);
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    else
                                                        if not(L<41)then
                                                            if L~=42 then
                                                                (z[I[X]])[z[m[X]]]=z[l[X]];
                                                            else
                                                                U=({[4]=U,[2]=J,[3]=k,[1]=h});
                                                                d=(m[X]);
                                                                J=(z[d+2.0]+0.0);
                                                                k=(z[d+1.0]+0.0);
                                                                h=z[d]-J;
                                                                X=(I[X]);
                                                            end;elseif L==40 then
                                                            (z)[m[X]]=(G[X]^z[l[X]]);
                                                        else
                                                            if v[33]~=v[8]then
                                                             else
                                                                if v[28]then
                                                                    (v)[47]=(v[51]);
                                                                end;
                                                            end;
                                                            if v[19]~=v[28]then
                                                                z[I[X]]=(z[m[X]]/z[l[X]]);
                                                            end;
                                                        end;
                                                    end;
                                                else
                                                    if not(L<35)then
                                                        if not(L<37)then
                                                            if L==38 then
                                                                d=(I[X]);
                                                                u=z[m[X]];
                                                                z[d+1.0]=(u);
                                                                z[d]=u[C[X]];
                                                            else
                                                                (t[l[X]])[z[m[X]]]=z[I[X]];
                                                            end;
                                                        else
                                                            if L==36 then
                                                                z[I[X]]=Y[X]~=z[l[X]];
                                                            else
                                                                z[m[X]]=G[X]==z[l[X]];
                                                            end;
                                                        end;
                                                    else
                                                        if not(L>=33)then
                                                            if L~=32 then
                                                                (z[l[X]])[G[X]]=(Y[X]);
                                                            else
                                                                B=(#B);
                                                                (d)[u]=(B);
                                                            end;
                                                        else
                                                            if L==34 then
                                                                if v[21]==v[41]then
                                                                    while(-195)^v[20]do
                                                                        return;
                                                                    end;
                                                                end;
                                                                z[m[X]]=(z[I[X]]<=z[l[X]]);
                                                            else
                                                                d=-2.147483532E9;
                                                                u=(0);
                                                                B=(nil);
                                                                K=(122);
                                                                while true do
                                                                    if not(K>17.0)then
                                                                        if v[20]~=v[27]then
                                                                            u*=B;
                                                                        end;
                                                                        break;
                                                                    else
                                                                        B=(4503599627370495);
                                                                        K=-4294965075+(v[19][19.0]((v[19][20.0]((v[19][20.0]((v[19][22.0](K)),(30))),(13)))+L+K));
                                                                        continue;
                                                                    end;
                                                                end;
                                                                B=v[19];
                                                                s=19.0;
                                                                K=20;
                                                                while true do
                                                                    if K~=20.0 then
                                                                        s=v[19];
                                                                        break;
                                                                    else
                                                                        B=(B[s]);
                                                                        K=(79+((v[19][20.0]((v[19][23.0](K)),(K)))+L+L+K~=K and K or K));
                                                                        continue;
                                                                    end;
                                                                end;
                                                                R=20.0;
                                                                s=s[R];
                                                                R=(v[19]);
                                                                W=(nil);
                                                                a=(nil);
                                                                K=(117);
                                                                while true do
                                                                    if v[33]==v[41]then
                                                                        while v[51]do
                                                                            (v)[17],v[30]=v[36],2%29%v[23];
                                                                            return d;
                                                                        end;
                                                                    end;
                                                                    if not(K>80.0)then
                                                                        if K~=2.0 then
                                                                            R=(R[W]);
                                                                            K=(111+(v[19][25.0]((v[19][26.0]((v[19][27.0]((v[19][24.0](L))-K+K,(21))),(26))),K,L)));
                                                                            continue;
                                                                        else
                                                                            a=(21.0);
                                                                            W=(W[a]);
                                                                            break;
                                                                        end;
                                                                    else
                                                                        if not(K>=117.0)then
                                                                            if v[36]~=v[8]then
                                                                                W=v[19];
                                                                            end;
                                                                            K=-64+(v[19][24.0](K+L+L+L-K-L));
                                                                        else
                                                                            W=20.0;
                                                                            K=80+((((v[19][24.0](L,L))==L and L or L)-K-L>K and K or L)-L);
                                                                            continue;
                                                                        end;
                                                                    end;
                                                                end;
                                                                a=(q[X]);
                                                                D=nil;
                                                                K=(104);
                                                                while true do
                                                                    if K<104.0 then
                                                                        a-=D;
                                                                        D=(q[X]);
                                                                        a+=D;
                                                                        break;
                                                                    else
                                                                        if K>39.0 then
                                                                            D=L;
                                                                            K=(-1073741821+((v[19][27.0]((v[19][25.0]((v[19][22.0](K-K))))<=L and K or K,(5)))+L));
                                                                        end;
                                                                    end;
                                                                end;
                                                                if v[45]~=v[17]then
                                                                 else
                                                                    while true do
                                                                        (v)[32]=(v[11]);
                                                                        v[21]=(-v[51]);
                                                                    end;
                                                                end;
                                                                if v[32]==v[41]then
                                                                 else
                                                                    K=(31);
                                                                    while true do
                                                                        if K<114.0 and K>31.0 then
                                                                            a=(31);
                                                                            R=R(W,a);
                                                                            break;elseif K<41.0 then
                                                                            D=(L);
                                                                            K=(-2147483534+(v[19][28.0]((v[19][24.0](K))+K+L+K<=L and K or K,(K))));
                                                                            continue;
                                                                        else
                                                                            if not(K>41.0)then
                                                                             else
                                                                                if v[41]~=v[39]then
                                                                                 else
                                                                                    (v)[47]=v[46];
                                                                                    if not(-v[19])then
                                                                                     else
                                                                                        (v)[43],d=-v[33],(v[21]);
                                                                                        return v[11];
                                                                                    end;
                                                                                end;
                                                                                a-=D;
                                                                                W=W(a);
                                                                                K=16+(v[19][21.0]((v[19][19.0]((v[19][21.0](K))-K))+L-L));
                                                                                continue;
                                                                            end;
                                                                        end;
                                                                    end;
                                                                    W=q[X];
                                                                end;
                                                                R-=W;
                                                                if v[20]~=v[11]then
                                                                 else
                                                                    (v)[50],v[43]=v[33],(54);
                                                                end;
                                                                if v[11]~=v[45]then
                                                                 else
                                                                    (v)[50]=-(-177);
                                                                end;
                                                                W=(27);
                                                                K=31;
                                                                repeat
                                                                    if K>31.0 and K<114.0 then
                                                                        d+=u;
                                                                        break;
                                                                    else
                                                                        if K>41.0 then
                                                                            B=B(s);
                                                                            u+=B;
                                                                            K=221+(K-L+L-L-K-L-K);
                                                                        else
                                                                            if K<41.0 then
                                                                                if v[17]~=v[19]then
                                                                                    s=s(R,W);
                                                                                end;
                                                                                K=(81+((v[19][25.0]((v[19][23.0](K-K))-K+L))+K));
                                                                            end;
                                                                        end;
                                                                    end;
                                                                until false;
                                                                q[X]=(d);
                                                                K=43;
                                                                while true do
                                                                    if K==14.0 then
                                                                        u=I[X];
                                                                        K=(-4294967274+(v[19][19.0](((v[19][21.0]((L>=L and K or L)<L and L or L))~=L and L or K)-L)));
                                                                    else
                                                                        if K==43.0 then
                                                                            if v[50]~=v[8]then
                                                                                d=(z);
                                                                                K=14+(v[19][21.0](((L-K~=L and K or K)>K and K or K)-K-L));
                                                                            end;elseif K==21.0 then
                                                                            if v[37]==v[19]then
                                                                             else
                                                                                d=(d[u]);
                                                                            end;
                                                                            K=(-4110417808+(v[19][28.0]((v[19][19.0]((v[19][20.0]((v[19][27.0](L,(K))),(K)))+K))-L,(K))));
                                                                        else
                                                                            if K==112.0 then
                                                                                if v[27]==v[50]then
                                                                                    while(243 and 85)<v[21]do
                                                                                        return v[20];
                                                                                    end;
                                                                                    (v)[17]=v[50];
                                                                                end;
                                                                                u=z;
                                                                                B=m[X];
                                                                                K=(-64+((v[19][24.0]((v[19][26.0]((v[19][25.0]((v[19][21.0](L))~=L and K or L,L)),(21))),K))-L));
                                                                            else
                                                                                if K==15.0 then
                                                                                    u=u[B];
                                                                                    break;
                                                                                end;
                                                                            end;
                                                                        end;
                                                                    end;
                                                                end;
                                                                d=d<u;
                                                                K=(46);
                                                                while true do
                                                                    if K>46.0 then
                                                                        if d then
                                                                            for x=0,173,63 do
                                                                                if not(x<63.0)then
                                                                                    X=(d);
                                                                                    break;
                                                                                else
                                                                                    if v[38]~=v[11]then
                                                                                     else
                                                                                        (v)[38]=(98);
                                                                                    end;
                                                                                    d=l[X];
                                                                                end;
                                                                            end;
                                                                        end;
                                                                        break;
                                                                    else
                                                                        if K<53.0 then
                                                                            d=(not d);
                                                                            K=7+(((v[19][19.0]((v[19][23.0]((v[19][25.0](K,K,K)),L,L))))~=L and L or L)+K<L and K or K);
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if v[19]==v[23]then
                                                    return v[8];
                                                else
                                                    if L>=55 then
                                                        if L<59 then
                                                            if L<57 then
                                                                if L==56 then
                                                                    K=l[X];
                                                                    d=(d[K]);
                                                                else
                                                                    if v[11]~=v[8]then
                                                                        if v[30]==v[39]then
                                                                            return 169>-141;
                                                                        else
                                                                            if z[m[X]]<C[X]then
                                                                                X=(I[X]);
                                                                            end;
                                                                        end;
                                                                    end;
                                                                end;
                                                            else
                                                                if L~=58 then
                                                                    if v[47]==v[41]then
                                                                     else
                                                                        d=(I[X]);
                                                                    end;
                                                                    u=l[X];
                                                                    B=m[X];
                                                                    if u~=0.0 then
                                                                        S=d+u-1.0;
                                                                    end;
                                                                    K,s=nil;
                                                                    if u==1.0 then
                                                                        K,s=v[51](z[d]());
                                                                    else
                                                                        K,s=v[51](z[d](v[23](S,d+1.0,z)));
                                                                    end;
                                                                    if B~=1.0 then
                                                                        if v[48]==v[32]then
                                                                         else
                                                                            if B~=0.0 then
                                                                                if v[43]==v[41]then
                                                                                    while v[21]do
                                                                                        return;
                                                                                    end;
                                                                                    v[30]=v[23];
                                                                                end;
                                                                                K=d+B-2.0;
                                                                                S=(K+1.0);
                                                                            else
                                                                                if v[21]~=v[11]then
                                                                                 else
                                                                                    while-201 do
                                                                                        v[43]=v[28]<=196;
                                                                                        return v[35];
                                                                                    end;
                                                                                end;
                                                                                K=(K+d-1.0);
                                                                                S=(K);
                                                                            end;
                                                                        end;
                                                                        if v[51]==v[27]then
                                                                         else
                                                                            u=0.0;
                                                                            for x=d,K do
                                                                                u+=1.0;
                                                                                z[x]=(s[u]);
                                                                            end;
                                                                        end;
                                                                    else
                                                                        S=d-1.0;
                                                                    end;
                                                                else
                                                                    d=m[X];
                                                                    (z)[d]=z[d](v[23](S,d+1.0,z));
                                                                    S=d;
                                                                end;
                                                            end;
                                                        else
                                                            if L<61 then
                                                                if L==60 then
                                                                    if C[X]~=z[I[X]]then
                                                                        X=m[X];
                                                                    end;
                                                                else
                                                                    d=I[X];
                                                                    (z[d])(v[23](S,d+1.0,z));
                                                                    S=d-1.0;
                                                                end;
                                                            else
                                                                if L==62 then
                                                                    if v[46]~=v[8]then
                                                                        K=(z);
                                                                    end;
                                                                else
                                                                    d=(m[X]);
                                                                    u=(I[X]);
                                                                    B=z[d];
                                                                    (v[29])(z,d+1.0,S,u+1.0,B);
                                                                end;
                                                            end;
                                                        end;
                                                    else
                                                        if not(L<51)then
                                                            if L<53 then
                                                                if L~=52 then
                                                                    if v[17]==v[11]then
                                                                        while 252~=169<=v[51]do
                                                                            return v[27];
                                                                        end;
                                                                        return 222;
                                                                    end;
                                                                    d=(z);
                                                                    u=(I[X]);
                                                                else
                                                                    (z)[l[X]]=G[X]~=Y[X];
                                                                end;
                                                            else
                                                                if L==54 then
                                                                    if v[35]==v[19]then
                                                                     else
                                                                        d=(t);
                                                                        u=(I[X]);
                                                                    end;
                                                                else
                                                                    (z)[I[X]]=Y[X]>=C[X];
                                                                end;
                                                            end;
                                                        else
                                                            if v[36]==v[27]then
                                                                return;elseif v[37]==v[30]then
                                                                if not(v[27])then
                                                                 else
                                                                    v[50]=v[32];
                                                                end;
                                                            else
                                                                if not(L>=49)then
                                                                    if L~=48 then
                                                                        d=C[X];
                                                                        u=(d[8]);
                                                                        B=#u;
                                                                        K=(B>0.0 and{});
                                                                        s=v[52](d,K);
                                                                        (v[1])(s,Q);
                                                                        (z)[I[X]]=s;
                                                                        if K then
                                                                            for x=1.0,B do
                                                                                if v[21]~=v[32]then
                                                                                 else
                                                                                    v[38],v[50]=v[28],(-v[19]);
                                                                                end;
                                                                                s=u[x];
                                                                                d=s[1];
                                                                                R=(s[3]);
                                                                                if d==1 then
                                                                                    if not V then
                                                                                        V={};
                                                                                    end;
                                                                                    W=(V[R]);
                                                                                    if not(not W)then
                                                                                     else
                                                                                        W=({[1]=z,[3]=R});
                                                                                        V[R]=(W);
                                                                                    end;
                                                                                    (K)[x-1.0]=(W);elseif d==0 then
                                                                                    (K)[x-1.0]=z[R];
                                                                                else
                                                                                    if d~=3 then
                                                                                     else
                                                                                        (K)[x-1.0]=(t[R]);
                                                                                    end;
                                                                                end;
                                                                            end;
                                                                        end;
                                                                    else
                                                                        z[I[X]]=v[9];
                                                                    end;
                                                                else
                                                                    if L==50 then
                                                                        K=(S);
                                                                        B=(B[K]);
                                                                    else
                                                                        d=(z);
                                                                        u=(I[X]);
                                                                        B=(C[X]);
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
                                if L<94 then
                                    if L<78 then
                                        if L<70 then
                                            if L<66 then
                                                if v[51]~=v[17]then
                                                    if not(L<64)then
                                                        if L==65 then
                                                            if v[11]~=v[46]then
                                                             else
                                                                if not(v[47])then
                                                                 else
                                                                    v[51]=(D);
                                                                    return v[36];
                                                                end;
                                                                return;
                                                            end;
                                                            d=(z);
                                                            u=I[X];
                                                            d=(d[u]);
                                                        else
                                                            if v[11]==v[28]then
                                                             else
                                                                u=(l[X]);
                                                                d=(d[u]);
                                                            end;
                                                            u=(G[X]);
                                                        end;
                                                    else
                                                        K=Y[X];
                                                    end;
                                                end;
                                            else
                                                if not(L>=68)then
                                                    if L==67 then
                                                        z[l[X]]=z[m[X]]..G[X];
                                                    else
                                                        d=nil;
                                                        u=(nil);
                                                        B=(nil);
                                                        K=(115);
                                                        repeat
                                                            if K>29.0 then
                                                                if not(K<=54.0)then
                                                                    d=9.0;
                                                                    K=(-12+(v[19][24.0]((v[19][27.0]((K>=L and K or L)+K+K,(5)))~=K and L or K,L)));
                                                                else
                                                                    u=(0);
                                                                    B=4503599627370495;
                                                                    K=(-4294967202+(v[19][24.0]((v[19][19.0]((v[19][25.0](K+K-L,K))>L and K or L)),K)));
                                                                    continue;
                                                                end;
                                                            else
                                                                u*=B;
                                                                break;
                                                            end;
                                                        until false;
                                                        s=(nil);
                                                        K=22;
                                                        repeat
                                                            if K>56.0 then
                                                                if v[48]==v[27]then
                                                                    return;
                                                                end;
                                                                s=(26.0);
                                                                K=-10+((v[19][24.0]((L<=K and K or K)+K-L+K,K,K))>=L and L or K);
                                                                continue;
                                                            else
                                                                if v[48]==v[17]then
                                                                    (v)[35]=209==(193 and 156);
                                                                else
                                                                    if K<125.0 and K>22.0 then
                                                                        B=(B[s]);
                                                                        break;
                                                                    else
                                                                        if K<56.0 then
                                                                            if v[19]==v[47]then
                                                                             else
                                                                                B=(v[19]);
                                                                            end;
                                                                            K=125+(v[19][27.0]((v[19][26.0]((v[19][21.0]((v[19][20.0](L,(K)))-K-K)),(K))),(K)));
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        until false;
                                                        if v[30]~=v[43]then
                                                         else
                                                            if v[20]then
                                                                v[35],v[21]=P,(P);
                                                                return;
                                                            end;
                                                            v[48]=150;
                                                        end;
                                                        R=(nil);
                                                        W=(nil);
                                                        K=(57);
                                                        repeat
                                                            if K>22.0 and K<68.0 then
                                                                if v[50]~=v[19]then
                                                                 else
                                                                    return O;
                                                                end;
                                                                s=v[19];
                                                                R=(19.0);
                                                                K=52+(v[19][26.0]((v[19][26.0]((v[19][19.0](L))-L+K,(29)))+K,(2)));
                                                                continue;
                                                            else
                                                                if K<83.0 and K>57.0 then
                                                                    s=s[R];
                                                                    K=(17+((v[19][25.0]((v[19][24.0]((v[19][21.0]((v[19][23.0](K,K,L))))+K,L,K)),L))==K and K or L));
                                                                    continue;elseif K>68.0 and K<125.0 then
                                                                    if v[8]==v[46]then
                                                                        if not(v[17])then
                                                                         else
                                                                            return;
                                                                        end;
                                                                    end;
                                                                    R=v[19];
                                                                    K=-61+((v[19][19.0]((v[19][28.0]((v[19][25.0]((v[19][21.0](K)))),(9)))))-K<L and K or K);
                                                                    continue;
                                                                else
                                                                    if K>83.0 then
                                                                        if v[33]~=v[41]then
                                                                            R=R[W];
                                                                        end;
                                                                        break;
                                                                    else
                                                                        if K<57.0 then
                                                                            W=(20.0);
                                                                            K=103+((v[19][20.0]((v[19][28.0](L-L,(K))),(K)))+K+L-L);
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        until false;
                                                        W=(L);
                                                        a=(18);
                                                        K=95;
                                                        repeat
                                                            if K==95.0 then
                                                                R=R(W,a);
                                                                K=50+(v[19][26.0](((v[19][23.0](L-L,K))+K<=K and L or L)+L,(8)));
                                                            else
                                                                if K==50.0 then
                                                                    s=s(R);
                                                                    K=(-7255+(v[19][20.0]((v[19][25.0]((v[19][24.0]((v[19][22.0](L-L<=L and K or L)),L,K)))),(6))));
                                                                else
                                                                    if K==52.0 then
                                                                        s+=R;
                                                                        break;
                                                                    else
                                                                        if K==105.0 then
                                                                            R=(q[X]);
                                                                            K=(38+(v[19][21.0]((v[19][23.0]((v[19][27.0](L+K,(22)))-L))-K)));
                                                                            continue;
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        until false;
                                                        if v[27]==v[33]then
                                                            while v[51]do
                                                                return 124;
                                                            end;
                                                            while true do
                                                                return;
                                                            end;
                                                        end;
                                                        K=(73);
                                                        repeat
                                                            if v[21]~=v[30]then
                                                                if K<=20.0 then
                                                                    B=B(s,R);
                                                                    s=(q[X]);
                                                                    break;
                                                                else
                                                                    R=(16);
                                                                    K=(85+((v[19][22.0]((v[19][19.0](L))+K))-L-K+K));
                                                                    continue;
                                                                end;
                                                            end;
                                                        until false;
                                                        K=(86);
                                                        repeat
                                                            if K==86.0 then
                                                                B-=s;
                                                                K=(-3019898820+(v[19][19.0]((v[19][24.0]((v[19][20.0]((v[19][19.0](K))-L-L,(25))))))));
                                                            else
                                                                if v[50]==v[27]then
                                                                    while-a do
                                                                        return v[30];
                                                                    end;
                                                                end;
                                                                s=(q[X]);
                                                                B+=s;
                                                                break;
                                                            end;
                                                        until false;
                                                        K=110;
                                                        while true do
                                                            if not(K>=117.0)then
                                                                s=(q[X]);
                                                                B=(B~=s);
                                                                K=(7+((((v[19][19.0](L-L))+L>L and K or K)>K and K or K)==L and L or K));
                                                                continue;
                                                            else
                                                                if not(B)then
                                                                 else
                                                                    B=q[X];
                                                                end;
                                                                if not B then
                                                                    B=q[X];
                                                                end;
                                                                break;
                                                            end;
                                                        end;
                                                        s=(L);
                                                        B+=s;
                                                        u+=B;
                                                        d+=u;
                                                        (q)[X]=d;
                                                        K=20;
                                                        repeat
                                                            if not(K>20.0)then
                                                                if v[48]==v[8]then
                                                                 else
                                                                    if v[50]==v[32]then
                                                                        return;
                                                                    else
                                                                        if not(K>=20.0)then
                                                                            u=(z);
                                                                            break;
                                                                        else
                                                                            d=z;
                                                                            K=(97+(v[19][22.0]((L-L>=K and K or K)+K-L-L)));
                                                                            continue;
                                                                        end;
                                                                    end;
                                                                end;
                                                            else
                                                                if v[47]==v[27]then
                                                                    return v[17];elseif v[45]==v[8]then
                                                                    (v)[38]=-165;
                                                                else
                                                                    if K~=102.0 then
                                                                        u=l[X];
                                                                        K=(-228+((v[19][25.0](L+K+K-L+L))+L));
                                                                    else
                                                                        d=d[u];
                                                                        K=-119+((((v[19][26.0]((v[19][26.0](L,(6)))-K,(0)))<K and L or L)<=L and L or L)+L);
                                                                    end;
                                                                end;
                                                            end;
                                                        until false;
                                                        B=(I[X]);
                                                        u=u[B];
                                                        d=(d<=u);
                                                        d=not d;
                                                        if not(d)then
                                                         else
                                                            for x=32,75,1 do
                                                                if x>32.0 then
                                                                    X=d;
                                                                    break;
                                                                else
                                                                    if x<33.0 then
                                                                        d=(m[X]);
                                                                        continue;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                else
                                                    if v[33]==v[11]then elseif L==69 then
                                                        d=(nil);
                                                        u=nil;
                                                        B=nil;
                                                        K=37;
                                                        while true do
                                                            if v[11]~=v[36]then
                                                             else
                                                                return v[41];
                                                            end;
                                                            if K>37.0 then
                                                                B=4503599627370495;
                                                                u*=B;
                                                                B=v[19];
                                                                break;elseif K<64.0 then
                                                                if v[21]==v[32]then
                                                                 else
                                                                    d=(181.0);
                                                                end;
                                                                u=(0);
                                                                K=27+(v[19][24.0]((v[19][25.0]((v[19][24.0](K,L,K))+L,L,L))+K<=L and K or K,K,K));
                                                            end;
                                                        end;
                                                        s=(nil);
                                                        K=(35);
                                                        while true do
                                                            if K==38.0 then
                                                                B=(B[s]);
                                                                s=(v[19]);
                                                                break;
                                                            else
                                                                s=(23.0);
                                                                K=(-2261362+(v[19][27.0]((v[19][23.0]((v[19][28.0]((v[19][19.0](L))>L and L or L,(13)))+K,L)),(30))));
                                                                continue;
                                                            end;
                                                        end;
                                                        if v[46]==v[30]then
                                                            while-v[43]do
                                                                v[45],v[48]=(131>=123)%141,v[39];
                                                                X,v[41]=109~=159==-7,(-229>v[28]);
                                                            end;
                                                            if v[45]then
                                                                return;
                                                            end;
                                                        end;
                                                        if v[50]==v[27]then
                                                         else
                                                            R=21.0;
                                                            s=(s[R]);
                                                            W=nil;
                                                            K=45;
                                                            while true do
                                                                if K==45.0 then
                                                                    R=(v[19]);
                                                                    K=-320+(v[19][20.0](((v[19][25.0](K))-K~=L and K or L)-K+K,(3)));elseif K==40.0 then
                                                                    W=(27.0);
                                                                    break;
                                                                end;
                                                            end;
                                                        end;
                                                        if v[8]~=v[45]then
                                                            R=(R[W]);
                                                            a=nil;
                                                        end;
                                                        K=(34);
                                                        while true do
                                                            if K==36.0 then
                                                                if v[47]~=v[17]then
                                                                 else
                                                                    while 168 do
                                                                        v[46]=-Z;
                                                                        return-232;
                                                                    end;
                                                                end;
                                                                W+=a;
                                                                K=-18+((v[19][23.0]((v[19][22.0](K+L))>K and L or L))+L<K and K or L);
                                                                continue;elseif K==51.0 then
                                                                if v[19]==v[30]then
                                                                 else
                                                                    a=L;
                                                                    W-=a;
                                                                end;
                                                                break;elseif K==34.0 then
                                                                if v[28]==v[27]then
                                                                    while v[20]do
                                                                        return-93;
                                                                    end;
                                                                    if not(120+18+X)then
                                                                     else
                                                                        return v[38];
                                                                    end;
                                                                end;
                                                                W=q[X];
                                                                K=-44+(v[19][24.0]((v[19][24.0]((v[19][25.0]((v[19][19.0]((v[19][24.0](K,L,L)))))),L,K))>K and L or K,L));
                                                                continue;elseif K==25.0 then
                                                                if v[27]==v[46]then
                                                                 else
                                                                    a=q[X];
                                                                    K=(-14+(((v[19][28.0]((v[19][26.0](L+K>=K and K or K,(K))),(K)))<L and K or L)+K));
                                                                end;
                                                            end;
                                                        end;
                                                        if v[50]==v[11]then
                                                            while v[47]do
                                                                return-73/D;
                                                            end;
                                                            while v[32]*1 do
                                                                (v)[33]=(v[47]);
                                                            end;
                                                        end;
                                                        K=100;
                                                        while true do
                                                            if not(K<=54.0)then
                                                                if not(K<=88.0)then
                                                                    if v[28]==v[32]then
                                                                        v[21]=v[33];
                                                                        while v[11]do
                                                                            return;
                                                                        end;elseif K==115.0 then
                                                                        if v[19]~=v[51]then
                                                                            W+=a;
                                                                            K=(-15+((v[19][25.0]((v[19][25.0]((v[19][22.0](L))+K,L,K))>K and L or K,L,K))>L and K or L));
                                                                        end;
                                                                    else
                                                                        a=(L);
                                                                        if v[38]~=v[11]then
                                                                         else
                                                                            return v[23]and v[28];
                                                                        end;
                                                                        K=(46+(((v[19][21.0](L))-L+K==K and K or L)+K-K));
                                                                        continue;
                                                                    end;
                                                                else
                                                                    if v[30]~=v[21]then
                                                                     else
                                                                        (v)[32]=-(224<=233);
                                                                    end;
                                                                    R=R(W,a);
                                                                    break;
                                                                end;
                                                            else
                                                                if K~=29.0 then
                                                                    a=(q[X]);
                                                                    W+=a;
                                                                    K=-1073741795+(v[19][28.0]((v[19][19.0]((v[19][25.0](K-L,L,L))+L>K and K or K)),(30)));
                                                                    continue;
                                                                else
                                                                    a=(4);
                                                                    K=(-10+(((v[19][24.0]((v[19][27.0](L,(K))),L))-L+K<L and K or K)+L));
                                                                    continue;
                                                                end;
                                                            end;
                                                        end;
                                                        s=s(R);
                                                        K=(79);
                                                        while true do
                                                            if K>79.0 then
                                                                if K>89.0 then
                                                                    B-=s;
                                                                    K=(-25097+((v[19][20.0]((v[19][20.0]((v[19][23.0](K+L))-L,(3))),(5)))+K));
                                                                    continue;
                                                                else
                                                                    u+=B;
                                                                    break;
                                                                end;
                                                            else
                                                                B=B(s);
                                                                s=(L);
                                                                K=(-3154116430+((v[19][27.0]((v[19][22.0]((v[19][26.0](L-K,(2)))))-L,(8)))-K));
                                                            end;
                                                        end;
                                                        d+=u;
                                                        K=116;
                                                        while true do
                                                            if not(K>70.0)then
                                                                if not(K<=39.0)then
                                                                    if v[21]==v[8]then
                                                                        v[28]=v[51];elseif K>67.0 then
                                                                        u=(l[X]);
                                                                        K=(40+((v[19][19.0]((v[19][19.0]((v[19][26.0](L,(18)))))))+K+L-K));
                                                                    else
                                                                        d=t;
                                                                        K=(-3959422904+(v[19][20.0]((v[19][19.0]((v[19][22.0](K-K-L))+L)),(26))));
                                                                        continue;
                                                                    end;
                                                                else
                                                                    if v[51]~=v[17]then
                                                                     else
                                                                        return;
                                                                    end;
                                                                    s=(3);
                                                                    K=90+(v[19][27.0]((v[19][23.0]((v[19][21.0]((v[19][26.0](K,(12)))))<=L and L or K))-L,(29)));
                                                                end;
                                                            else
                                                                if v[28]==v[11]then
                                                                    while 250 do
                                                                        v[47]=v[37];
                                                                        return;
                                                                    end;elseif v[27]==v[45]then
                                                                    if not(-v[50])then
                                                                     else
                                                                        O=190<153;
                                                                        return;
                                                                    end;
                                                                    if v[51]then
                                                                        P,v[37]=174,(103);
                                                                    end;elseif K>104.0 then
                                                                    if K==109.0 then
                                                                        if v[41]~=v[50]then
                                                                         else
                                                                            if Z then
                                                                                v[33],v[33]=v[37],6;
                                                                            end;
                                                                            if-v[21]then
                                                                                return-(192>134);
                                                                            end;
                                                                        end;
                                                                        d=d[u];
                                                                        K=(-4293836655+(v[19][19.0]((v[19][27.0]((v[19][23.0]((v[19][22.0](K)),L)),(18)))-L+K)));
                                                                        continue;
                                                                    else
                                                                        q[X]=d;
                                                                        K=-2+((v[19][25.0]((v[19][27.0]((v[19][25.0](L+K+L,L)),(29))),K))~=K and L or K);
                                                                        continue;
                                                                    end;
                                                                else
                                                                    if K>90.0 then
                                                                        if v[51]~=v[30]then
                                                                         else
                                                                            (v)[45],v[50]=-40 or 195*211,(v[28]);
                                                                            while v[47]do
                                                                                v[46]=233;
                                                                            end;
                                                                        end;
                                                                        u=d;
                                                                        B=(1);
                                                                        u=(u[B]);
                                                                        B=(d);
                                                                        K=39+((v[19][27.0](L+L-L-L,(20)))-L+L);
                                                                    else
                                                                        B=(B[s]);
                                                                        u=u[B];
                                                                        break;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        B=(G[X]);
                                                        s=Y[X];
                                                        u[B]=s;
                                                    else
                                                        d=(z);
                                                        u=l[X];
                                                    end;
                                                end;
                                            end;
                                        else
                                            if L>=74 then
                                                if not(L>=76)then
                                                    if L~=75 then
                                                        d=(t[m[X]]);
                                                        (z)[l[X]]=d[1][d[3]][G[X]];
                                                    else
                                                        d=(t[l[X]]);
                                                        (d[1][d[3]])[G[X]]=z[m[X]];
                                                    end;
                                                else
                                                    if L~=77 then
                                                        if v[28]~=v[27]then
                                                            U=({[4]=U,[2]=J,[3]=k,[1]=h});
                                                            S=l[X];
                                                            d=v[34](function(...)
                                                                v[44]();
                                                                for U,x,o in...do
                                                                    v[44](true,U,x);
                                                                end;
                                                            end);
                                                            d(z[S],z[S+1.0],z[S+2.0]);
                                                            h=(d);
                                                        end;
                                                        X=(I[X]);
                                                    else
                                                        d=(3);
                                                        s=s[d];
                                                    end;
                                                end;
                                            else
                                                if not(L<72)then
                                                    if v[17]==v[45]then
                                                        return v[33];
                                                    end;
                                                    if L==73 then
                                                        u=d;
                                                    else
                                                        z[m[X]]=z[l[X]]==z[I[X]];
                                                    end;
                                                else
                                                    if L==71 then
                                                        d=d[u];
                                                    else
                                                    end;
                                                end;
                                            end;
                                        end;
                                    else
                                        if L<86 then
                                            if L>=82 then
                                                if L<84 then
                                                    if L==83 then
                                                        d=I[X];
                                                    else
                                                        (z)[l[X]]=(z[I[X]][Y[X]]);
                                                    end;
                                                else
                                                    if L~=85 then
                                                        z[l[X]]=z[m[X]]..z[I[X]];
                                                    else
                                                        d-=u;
                                                        S=d;
                                                    end;
                                                end;
                                            else
                                                if v[47]==v[11]then elseif v[45]==v[8]then
                                                    if v[32]then
                                                        return;
                                                    end;elseif not(L>=80)then
                                                    if v[38]==v[8]then
                                                        v[45]=(-(28+85));
                                                        while 41/v[8]do
                                                            return 104;
                                                        end;elseif v[19]==v[45]then
                                                        return-(50 and 185);elseif L==79 then
                                                        z[I[X]]=(v[10](z[m[X]],C[X]));
                                                    else
                                                        t[I[X]][z[m[X]]]=(C[X]);
                                                    end;
                                                else
                                                    if L==81 then
                                                        B=(1);
                                                    else
                                                        B=t;
                                                        K=m[X];
                                                    end;
                                                end;
                                            end;
                                        else
                                            if v[47]==v[30]then
                                                return;
                                            end;
                                            if not(L>=90)then
                                                if not(L>=88)then
                                                    if L~=87 then
                                                        z[I[X]]=(t[m[X]][C[X]]);
                                                    else
                                                        (z)[m[X]]=z[l[X]]<G[X];
                                                    end;
                                                else
                                                    if v[51]==v[8]then
                                                        while 35%(189~=205)do
                                                            (v)[46]=(v[47]);
                                                        end;
                                                    end;
                                                    if L~=89 then
                                                        B={};
                                                        (d)[u]=(B);
                                                    else
                                                        d=(t[m[X]]);
                                                        z[l[X]]=d[1][d[3]][z[I[X]]];
                                                    end;
                                                end;
                                            else
                                                if L<92 then
                                                    if L==91 then
                                                        z[I[X]]=(t[m[X]][z[l[X]]]);
                                                    else
                                                        K=Y[X];
                                                        B=(B[K]);
                                                    end;
                                                else
                                                    if v[33]==v[17]then
                                                        return;
                                                    end;
                                                    if L~=93 then
                                                        d=m[X];
                                                        u=(b);
                                                        B=(nil);
                                                        K=nil;
                                                        s=(117);
                                                        while true do
                                                            if not(s<=80.0)then
                                                                if s>111.0 then
                                                                    if s==117.0 then
                                                                        B=r;
                                                                        s=-1879048064+(v[19][23.0]((v[19][27.0](s+s+L==s and L or L,(6)))-s,L));
                                                                    else
                                                                        if v[21]~=v[8]then
                                                                         else
                                                                            while-(-90)do
                                                                                v[11]=v[51]or v[30];
                                                                                (v)[33]=(-v[50]);
                                                                            end;
                                                                            v[38],v[33]=143 or-157,(v[33]);
                                                                        end;
                                                                        B=u;
                                                                        K=0.0;
                                                                        B=B<K;
                                                                        if B then
                                                                            for U=0,139,116 do
                                                                                if U~=116.0 then
                                                                                    B=(1.0);
                                                                                    if v[33]~=v[30]then
                                                                                     else
                                                                                        return v[32];
                                                                                    end;
                                                                                    B=(-B);
                                                                                else
                                                                                    u=B;
                                                                                    break;
                                                                                end;
                                                                            end;
                                                                        end;
                                                                        break;
                                                                    end;
                                                                else
                                                                    B=(1.0);
                                                                    s=(-62+(v[19][25.0]((v[19][20.0](s-L+L+s-L,(v[19][29.0]("\x3E\x698","\x00\x00\u{000}\0\x00\0\0\31")))),L)));
                                                                end;elseif s==2.0 then
                                                                u-=B;
                                                                s=(31+((v[19][25.0]((v[19][21.0](s+s>=s and s or s))>s and L or L))-s));
                                                                continue;
                                                            else
                                                                if v[39]~=v[30]then
                                                                    u-=B;
                                                                end;
                                                                s=19+(v[19][24.0]((v[19][28.0]((v[19][20.0]((v[19][24.0](L,L,s)),(1)))<=L and s or L,(21)))>s and L or L));
                                                            end;
                                                        end;
                                                        s=(64);
                                                        repeat
                                                            if v[38]==v[19]then
                                                                (v)[39]=(v[35]^v[32]);
                                                            end;
                                                            if s==64.0 then
                                                                B=0.0;
                                                                s=-33+((v[19][24.0]((v[19][23.0]((L>=s and s or L)+s,s)),s,s))-s-s);elseif v[35]==v[32]then
                                                                while v[46]do
                                                                    return v[37];
                                                                end;elseif v[21]==v[30]then
                                                                if not(-162)then
                                                                 else
                                                                    Z=v[19];
                                                                    return;
                                                                end;
                                                                if not(v[8])then
                                                                 else
                                                                    return v[50];
                                                                end;
                                                            else
                                                                if s==31.0 then
                                                                    K=(d);
                                                                    break;
                                                                end;
                                                            end;
                                                        until false;
                                                        if v[30]~=v[51]then
                                                         else
                                                            D,v[21]=239-244,v[30]*(181-179);
                                                            (v)[41]=(213);
                                                        end;
                                                        R=d;
                                                        W=(u);
                                                        a=nil;
                                                        s=115;
                                                        repeat
                                                            if v[11]==v[46]then
                                                                if v[17]then
                                                                    return v[38];
                                                                end;elseif s<=29.0 then
                                                                a=(0);
                                                                break;
                                                            else
                                                                if s>=115.0 then
                                                                    a=R+W;
                                                                    s=(-3087007689+(v[19][19.0]((v[19][28.0]((v[19][24.0](L-s))+L-L,(27))))));
                                                                    continue;
                                                                else
                                                                    for U=K,a do
                                                                        D=(nil);
                                                                        O=nil;
                                                                        P=(nil);
                                                                        for x=13,393,106 do
                                                                            if x>119.0 then
                                                                                if v[35]==v[32]then
                                                                                    while v[43]-(110>111)do
                                                                                        return;
                                                                                    end;elseif not(x>225.0)then
                                                                                    D=j;
                                                                                    O=T;
                                                                                else
                                                                                    P=B;
                                                                                    break;
                                                                                end;
                                                                            else
                                                                                if x~=13.0 then
                                                                                    W=(U);
                                                                                    continue;
                                                                                else
                                                                                    R=(z);
                                                                                end;
                                                                            end;
                                                                        end;
                                                                        U=71;
                                                                        while true do
                                                                            if U<122.0 then
                                                                                U=122;
                                                                                O+=P;
                                                                            else
                                                                                if U>71.0 then
                                                                                    D=D[O];
                                                                                    break;
                                                                                end;
                                                                            end;
                                                                        end;
                                                                        R[W]=D;
                                                                        R=(B);
                                                                        W=(1.0);
                                                                        R+=W;
                                                                        B=(R);
                                                                    end;
                                                                    K=(-4.29496711E9);
                                                                    s=-26+((v[19][22.0](L+L-L-s+L))+s);
                                                                    continue;
                                                                end;
                                                            end;
                                                        until false;
                                                        B=4503599627370495;
                                                        s=(74);
                                                        repeat
                                                            if s<74.0 and s>12.0 then
                                                                B=(v[19]);
                                                                s=(-21+((v[19][24.0]((v[19][21.0]((v[19][28.0]((v[19][26.0](s-s,(25))),(19))))),L))>L and s or s));elseif s<123.0 and s>33.0 then
                                                                a*=B;
                                                                s=8+(v[19][21.0](((v[19][19.0]((v[19][20.0](s,(v[19][29.0]('\60\u{0069}8',"\25\0\0\0\0\0\0\0"))))))~=L and L or s)-L+L));
                                                                continue;elseif s>74.0 then
                                                                B=B[R];
                                                                break;
                                                            else
                                                                if not(s<33.0)then
                                                                 else
                                                                    R=19.0;
                                                                    s=(19+((v[19][23.0](L))+L+L+s-L-L));
                                                                    continue;
                                                                end;
                                                            end;
                                                        until false;
                                                        R=v[19];
                                                        s=97;
                                                        while true do
                                                            if s>76.0 then
                                                                W=19.0;
                                                                R=R[W];
                                                                s=(12+(v[19][25.0]((v[19][28.0]((v[19][27.0](s,(21)))-L-s,(25)))+s,s,L)));
                                                                continue;
                                                            else
                                                                if s<97.0 then
                                                                    W=(v[19]);
                                                                    break;
                                                                end;
                                                            end;
                                                        end;
                                                        if v[41]==v[38]then
                                                            while v[35]do
                                                                v[36]=(78);
                                                            end;
                                                        end;
                                                        D=(nil);
                                                        O=nil;
                                                        s=45;
                                                        repeat
                                                            if s<=40.0 then
                                                                D=(v[19]);
                                                                s=-192938065+((v[19][23.0]((v[19][28.0]((v[19][27.0](s>=s and L or s,(22))),(11)))))+L+L);
                                                                continue;elseif s==45.0 then
                                                                D=28.0;
                                                                W=(W[D]);
                                                                s=-52+(v[19][25.0](((v[19][25.0]((v[19][20.0]((v[19][26.0](s,(26))),(5))),L))==s and s or s)>=L and s or L));
                                                                continue;
                                                            else
                                                                O=(19.0);
                                                                break;
                                                            end;
                                                        until false;
                                                        if v[37]~=v[19]then
                                                            P=(nil);
                                                        end;
                                                        s=(40);
                                                        while true do
                                                            if s<40.0 then
                                                                if v[23]~=v[17]then
                                                                    P=(23.0);
                                                                    break;
                                                                end;elseif s>40.0 then
                                                                if v[38]==v[30]then
                                                                 else
                                                                    O=v[19];
                                                                    s=(-1879048055+((v[19][27.0]((v[19][25.0](L-s,L))-s-s,(4)))-s));
                                                                end;
                                                                continue;
                                                            else
                                                                if not(s>26.0 and s<103.0)then
                                                                 else
                                                                    D=D[O];
                                                                    s=(103+(v[19][26.0]((v[19][23.0](((v[19][20.0](s<=s and s or s,(22)))>=L and s or L)-s)),(18))));
                                                                end;
                                                            end;
                                                        end;
                                                        Z=nil;
                                                        s=(101);
                                                        repeat
                                                            if s==50.0 then
                                                                P=(P[Z]);
                                                                s=(55+((v[19][25.0]((v[19][22.0]((v[19][27.0](s-s,(30)))+s)),L))>s and s or s));elseif s==105.0 then
                                                                Z=(L);
                                                                break;elseif s==101.0 then
                                                                O=(O[P]);
                                                                s=(v[19][22.0]((v[19][25.0](((L==s and L or s)>L and s or s)+s,s,L))==L and s or s));elseif s==0.0 then
                                                                P=v[19];
                                                                s=70+((v[19][21.0]((v[19][20.0]((v[19][21.0](L-s)),(s)))>=L and s or L))-s);
                                                                continue;elseif s~=95.0 then elseif v[20]~=v[30]then
                                                                Z=19.0;
                                                                s=(53+(((v[19][28.0]((s-s<L and s or L)-L,(23)))<=L and s or L)-s));
                                                            end;
                                                        until false;
                                                        if v[11]~=v[28]then
                                                         else
                                                            while true do
                                                                (v)[37]=(106==177);
                                                                return v[20];
                                                            end;
                                                        end;
                                                        P=P(Z);
                                                        s=42;
                                                        repeat
                                                            if s<69.0 and s>1.0 then
                                                                Z=(L);
                                                                P+=Z;
                                                                Z=q[X];
                                                                O=O(P,Z);
                                                                s=(-4294967286+((v[19][19.0]((s<s and L or s)-s+L-s))+s));
                                                                continue;elseif s<91.0 and s>42.0 then
                                                                R=(R<W);
                                                                s=(4+((v[19][20.0]((v[19][22.0]((v[19][27.0]((v[19][20.0](L,(25)))+s,(29))))),(14)))<=L and L or L));
                                                                continue;elseif s>108.0 then
                                                                W=L;
                                                                s=-4294967067+((v[19][25.0]((v[19][25.0](s-s<L and L or s,s,L))-s))-s);elseif s<96.0 and s>69.0 then
                                                                R=R(W);
                                                                s=-4294967078+(v[19][19.0]((v[19][25.0]((v[19][22.0]((v[19][25.0](s-s,L,L)))),s))+s));elseif s<126.0 and s>96.0 then
                                                                W=W(D,O);
                                                                s=(-41+((v[19][25.0]((v[19][20.0]((v[19][28.0](L<s and s or s,(6))),(22)))-s,L))+s));
                                                                continue;
                                                            else
                                                                if s<42.0 then
                                                                    D=D(O);
                                                                    O=(6);
                                                                    s=-168+((v[19][28.0]((v[19][23.0]((v[19][28.0](L-L,(s)))+L,L,L)),(s)))+L);
                                                                else
                                                                    if not(s<108.0 and s>91.0)then
                                                                     else
                                                                        if not(R)then
                                                                         else
                                                                            R=(q[X]);
                                                                        end;
                                                                        if not R then
                                                                            R=(L);
                                                                        end;
                                                                        if v[47]==v[32]then
                                                                            return v[47];
                                                                        end;
                                                                        B=B(R);
                                                                        a+=B;
                                                                        break;
                                                                    end;
                                                                end;
                                                            end;
                                                        until false;
                                                        K+=a;
                                                        q[X]=K;
                                                        K=d;
                                                        a=(u);
                                                        K+=a;
                                                        S=K;
                                                    else
                                                        d=m[X];
                                                        u=b-r-1.0;
                                                        if u<0.0 then
                                                            u=(-1.0);
                                                        end;
                                                        if v[35]~=v[27]then
                                                         else
                                                            return;
                                                        end;
                                                        B=0.0;
                                                        for O=d,d+u do
                                                            z[O]=(j[T+B]);
                                                            B+=1.0;
                                                        end;
                                                        S=(d+u);
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if v[45]==v[32]then
                                        v[51]=v[45];
                                        while true do
                                            return;
                                        end;
                                    else
                                        if not(L<110)then
                                            if L>=118 then
                                                if L>=122 then
                                                    if not(L>=124)then
                                                        if L==123 then
                                                            d=(z);
                                                            u=S;
                                                            d=(d[u]);
                                                        else
                                                            if v[32]~=v[20]then
                                                                d=nil;
                                                                u=(nil);
                                                            end;
                                                            B=(nil);
                                                            K=nil;
                                                            s=(120);
                                                            repeat
                                                                if s<119.0 and s>65.0 then
                                                                    B=4503599627370495;
                                                                    s=-179+((((v[19][21.0]((v[19][28.0](L,(17)))))-L~=L and L or s)<=L and L or s)+L);
                                                                    continue;elseif s<62.0 and s>27.0 then
                                                                    if v[43]==v[41]then
                                                                        while true do
                                                                            v[37],v[20]=-v[51],v[8]==154;
                                                                            return-v[41];
                                                                        end;
                                                                        return v[21];
                                                                    end;
                                                                    B=v[19];
                                                                    s=-97+((v[19][23.0]((v[19][23.0]((v[19][28.0](s<L and s or L,(2))),s)),L,s))-L+s);
                                                                    continue;elseif s<65.0 and s>44.0 then
                                                                    B=(B[K]);
                                                                    break;elseif s>106.0 and s<120.0 then
                                                                    u=(0);
                                                                    s=-16+(((v[19][21.0]((v[19][26.0](L+s,(23)))-L))~=L and s or L)>L and s or L);
                                                                    continue;elseif s>119.0 then
                                                                    d=105.0;
                                                                    s=(-3+((v[19][24.0]((v[19][27.0]((v[19][24.0](L<s and s or L,s,L)),(7))),L))-L>=L and L or L));
                                                                else
                                                                    if s<44.0 then
                                                                        K=(28.0);
                                                                        s=(61+(v[19][22.0]((v[19][24.0]((v[19][26.0](s,(s)))-s,s))-s+L)));
                                                                    else
                                                                        if not(s>62.0 and s<106.0)then
                                                                         else
                                                                            if v[21]==v[8]then
                                                                             else
                                                                                u*=B;
                                                                            end;
                                                                            s=(36+(v[19][26.0]((v[19][23.0](((v[19][20.0](L,(18)))>=L and s or s)<=L and L or s,L))+s,(3))));
                                                                            continue;
                                                                        end;
                                                                    end;
                                                                end;
                                                            until false;
                                                            if v[51]==v[30]then
                                                                v[39]=(-v[32]);
                                                            end;
                                                            if v[21]==v[30]then
                                                             else
                                                                K=v[19];
                                                                R=nil;
                                                                s=91;
                                                                repeat
                                                                    if s==91.0 then
                                                                        R=(19.0);
                                                                        s=-4294967169+(v[19][19.0]((v[19][22.0]((v[19][23.0](s+s,s))))+L-L));
                                                                    else
                                                                        if s~=126.0 then
                                                                         else
                                                                            K=K[R];
                                                                            break;
                                                                        end;
                                                                    end;
                                                                until false;
                                                                R=v[19];
                                                            end;
                                                            W=nil;
                                                            a=(nil);
                                                            s=80;
                                                            while true do
                                                                if s==111.0 then
                                                                    W=W<a;
                                                                    break;
                                                                else
                                                                    if v[37]~=v[30]then
                                                                     else
                                                                        if not(v[48]+v[20])then
                                                                         else
                                                                            v[45],v[47]=v[36],(v[41]);
                                                                        end;
                                                                        (v)[46]=(v[30]);
                                                                    end;
                                                                    W=(27.0);
                                                                    R=(R[W]);
                                                                    W=(L);
                                                                    a=L;
                                                                    s=(-3145697+((v[19][20.0]((v[19][21.0](((v[19][21.0](s))>=s and L or L)+s)),(17)))+s));
                                                                    continue;
                                                                end;
                                                            end;
                                                            if W then
                                                                W=L;
                                                            end;
                                                            s=111;
                                                            while true do
                                                                if v[30]~=v[37]then
                                                                 else
                                                                    while v[41]do
                                                                        return;
                                                                    end;
                                                                end;
                                                                if s==111.0 then
                                                                    if not(not W)then elseif v[35]==v[41]then
                                                                     else
                                                                        W=L;
                                                                    end;
                                                                    s=(-109+((v[19][19.0]((v[19][19.0](s-L))-s-s))==s and s or s));
                                                                    continue;
                                                                else
                                                                    if s==2.0 then
                                                                        if v[38]~=v[19]then
                                                                         else
                                                                            while v[38]do
                                                                                (v)[50],v[38]=v[43],(139%220~=-150);
                                                                            end;
                                                                            while v[30]do
                                                                                return v[17];
                                                                            end;
                                                                        end;
                                                                        a=(5);
                                                                        break;
                                                                    end;
                                                                end;
                                                            end;
                                                            if v[39]==v[41]then
                                                                while v[20]do
                                                                    (v)[30],v[21]=(173>251)+-116,-125;
                                                                end;
                                                                if not(v[32])then
                                                                 else
                                                                    v[50],v[32]=v[23],(v[39]);
                                                                end;
                                                            end;
                                                            R=R(W,a);
                                                            s=81;
                                                            while true do
                                                                if s>43.0 and s<124.0 then
                                                                    K=K(R);
                                                                    s=(2+(v[19][24.0]((s+L+s-L~=L and L or L)>=L and L or L)));
                                                                    continue;elseif s<43.0 then
                                                                    if not K then
                                                                        K=q[X];
                                                                    end;
                                                                    break;
                                                                else
                                                                    if s>81.0 then
                                                                        R=(q[X]);
                                                                        s=43+(v[19][26.0](((v[19][20.0](s+s,(29)))-s<=s and L or L)-L,(13)));
                                                                        continue;
                                                                    else
                                                                        if not(s>14.0 and s<81.0)then
                                                                         else
                                                                            if v[11]~=v[43]then
                                                                             else
                                                                                v[28],v[36]=v[32],-201;
                                                                            end;
                                                                            K=(K<=R);
                                                                            if not(K)then
                                                                             else
                                                                                if v[11]==v[21]then
                                                                                    while v[30]do
                                                                                        (v)[35],v[41]=v[46],v[19];
                                                                                        return;
                                                                                    end;
                                                                                end;
                                                                                K=(L);
                                                                            end;
                                                                            s=-108+((v[19][22.0]((v[19][19.0]((v[19][28.0]((v[19][21.0](s)),(29)))==s and s or L))))+L);
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                            R=(31);
                                                            s=(0);
                                                            while true do
                                                                if s==0.0 then
                                                                    B=B(K,R);
                                                                    s=(-27+((v[19][20.0](((v[19][24.0](s))+L<=s and s or L)==s and s or s,(s)))<L and L or s));
                                                                    continue;
                                                                else
                                                                    if s~=95.0 then
                                                                     else
                                                                        K=(q[X]);
                                                                        break;
                                                                    end;
                                                                end;
                                                            end;
                                                            B+=K;
                                                            K=q[X];
                                                            B+=K;
                                                            s=(61);
                                                            repeat
                                                                if s>61.0 then
                                                                    B=(B>K);
                                                                    if B then
                                                                        B=(q[X]);
                                                                    end;
                                                                    break;
                                                                else
                                                                    if s<120.0 then
                                                                        K=q[X];
                                                                        s=-124+((v[19][24.0](((v[19][20.0]((v[19][22.0](s)),(6)))>s and s or s)+L))+s);
                                                                        continue;
                                                                    end;
                                                                end;
                                                            until false;
                                                            if v[37]==v[17]then
                                                             else
                                                                s=16;
                                                            end;
                                                            while true do
                                                                if s==47.0 then
                                                                    u+=B;
                                                                    s=19+((v[19][21.0]((v[19][24.0]((s~=s and s or s)-s,L))))-s>=s and L or s);
                                                                else
                                                                    if s==16.0 then
                                                                        if not(not B)then
                                                                         else
                                                                            B=(q[X]);
                                                                        end;
                                                                        s=47+(v[19][21.0]((v[19][26.0](((v[19][22.0](L))>=L and L or L)-L,(s)))-L));
                                                                        continue;elseif s==66.0 then
                                                                        if v[43]~=v[30]then
                                                                            d+=u;
                                                                            s=(179+((v[19][22.0]((v[19][19.0](L+L+s+s))))-L));
                                                                        end;
                                                                        continue;elseif v[47]==v[11]then
                                                                        if not(v[20])then
                                                                         else
                                                                            return;
                                                                        end;
                                                                    else
                                                                        if s~=57.0 then
                                                                         else
                                                                            q[X]=d;
                                                                            break;
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                            s=29;
                                                            while true do
                                                                if s==29.0 then
                                                                    d=z;
                                                                    u=(l[X]);
                                                                    s=64+(v[19][25.0]((v[19][24.0](((v[19][20.0](L-L,(s)))>=L and L or L)-L,L)),s,s));
                                                                else
                                                                    if s~=88.0 then
                                                                     else
                                                                        B=(Y[X]);
                                                                        break;
                                                                    end;
                                                                end;
                                                            end;
                                                            s=16;
                                                            while true do
                                                                if s==47.0 then
                                                                    R=I[X];
                                                                    K=K[R];
                                                                    break;elseif v[43]==v[27]then
                                                                    while v[37]do
                                                                        return;
                                                                    end;
                                                                    return v[51];
                                                                else
                                                                    if s~=16.0 then
                                                                     else
                                                                        if v[21]~=v[8]then
                                                                         else
                                                                            (v)[48]=(v[43]);
                                                                            v[19]=(v[46]);
                                                                        end;
                                                                        K=(z);
                                                                        s=(-91+(v[19][27.0]((v[19][20.0]((v[19][25.0](L,L,s))+L,(s)))+L-L,(s))));
                                                                        continue;
                                                                    end;
                                                                end;
                                                            end;
                                                            B+=K;
                                                            (d)[u]=(B);
                                                        end;
                                                    else
                                                        if L~=125 then
                                                            d=(z);
                                                            u=(l[X]);
                                                        else
                                                            K=(Y[X]);
                                                            B+=K;
                                                            d[u]=(B);
                                                        end;
                                                    end;
                                                else
                                                    if not(L<120)then
                                                        if L~=121 then
                                                            d=(m[X]);
                                                            S=(d);
                                                        else
                                                            (z)[I[X]]=(q);
                                                        end;
                                                    else
                                                        if L~=119 then
                                                            (v[19])[m[X]]=(z[I[X]]);
                                                        else
                                                            S=m[X];
                                                            (z)[S]=z[S]();
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if v[23]==v[17]then
                                                    (v)[45],v[48]=162,(-v[17]);
                                                    if not(-v[33])then
                                                     else
                                                        return v[30];
                                                    end;
                                                else
                                                    if L>=114 then
                                                        if not(L>=116)then
                                                            if v[50]==v[17]then elseif L==115 then
                                                                z[I[X]]=(C[X]<=z[m[X]]);
                                                            else
                                                                t[m[X]][G[X]]=(z[l[X]]);
                                                            end;
                                                        else
                                                            if L==117 then
                                                                if not(z[l[X]]<=Y[X])then
                                                                    X=I[X];
                                                                end;
                                                            else
                                                                if v[36]==v[19]then
                                                                 else
                                                                    if not(not(z[I[X]]<z[m[X]]))then
                                                                     else
                                                                        X=(l[X]);
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    else
                                                        if L<112 then
                                                            if L~=111 then
                                                                (d)[u]=B;
                                                            else
                                                                if V then
                                                                    for O,U in V do
                                                                        if O>=1.0 then
                                                                            (U)[1]=(U);
                                                                            (U)[2]=z[O];
                                                                            U[3]=(2);
                                                                            (V)[O]=(nil);
                                                                        end;
                                                                    end;
                                                                end;
                                                                d=l[X];
                                                                return z[d](v[23](S,d+1.0,z));
                                                            end;
                                                        else
                                                            if v[45]==v[32]then
                                                                repeat
                                                                    v[33]=-(160==117);
                                                                    (v)[43],v[35]=106,-(199%188);
                                                                until false;
                                                                if not(-v[47])then
                                                                 else
                                                                    v[30],v[23]=25+-225,v[27];
                                                                    (v)[33],v[45]=v[28]%v[37],(v[48]);
                                                                end;elseif v[39]==v[8]then
                                                                if v[45]then
                                                                    return 167;
                                                                end;
                                                                if not(147)then
                                                                 else
                                                                    return;
                                                                end;
                                                            else
                                                                if L==113 then
                                                                    if v[27]==v[43]then
                                                                     else
                                                                        r=(m[X]);
                                                                        b,j=v[51](...);
                                                                    end;
                                                                    for b=1.0,r,1 do
                                                                        z[b]=j[b];
                                                                    end;
                                                                    T=(r+1.0);
                                                                else
                                                                    if v[37]==v[19]then
                                                                        if not(v[46])then
                                                                         else
                                                                            return;
                                                                        end;
                                                                        while-(82 and 22)do
                                                                            (v)[20]=v[43];
                                                                        end;
                                                                    end;
                                                                    if v[32]==v[36]then
                                                                     else
                                                                        d=(t[l[X]]);
                                                                        (d[1][d[3]])[G[X]]=(Y[X]);
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        else
                                            if L>=102 then
                                                if not(L>=106)then
                                                    if not(L>=104)then
                                                        if L~=103 then
                                                            if v[19]==v[33]then
                                                                while v[36]-v[37]do
                                                                    v[43],v[50]=v[8]/-105,v[41];
                                                                end;
                                                            end;
                                                            B=(B~=K);
                                                            (d)[u]=B;
                                                        else
                                                            z[l[X]]=(z[m[X]]^z[I[X]]);
                                                        end;
                                                    else
                                                        if L==105 then
                                                            u=(m[X]);
                                                            B=(Q);
                                                        else
                                                            z[I[X]]=(z[l[X]]+z[m[X]]);
                                                        end;
                                                    end;
                                                else
                                                    if not(L>=108)then
                                                        if L~=107 then
                                                            (z)[m[X]]=z[I[X]]-z[l[X]];
                                                        else
                                                            K=(I[X]);
                                                            B=(B[K]);
                                                        end;
                                                    else
                                                        if v[41]==v[48]then
                                                            while v[23]do
                                                                return;
                                                            end;
                                                        else
                                                            if v[35]==v[19]then
                                                                if v[32]then
                                                                    v[33]=v[39];
                                                                end;
                                                            else
                                                                if L~=109 then
                                                                    if v[37]==v[27]then
                                                                        (v)[33]=v[51]and v[35];
                                                                    end;
                                                                    if v[21]==v[32]then
                                                                        if not(v[28])then
                                                                         else
                                                                            return;
                                                                        end;
                                                                        return 73;
                                                                    end;
                                                                    K=(C[X]);
                                                                    B*=K;
                                                                    d[u]=B;
                                                                else
                                                                    if not z[l[X]]then
                                                                        X=(I[X]);
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if L<98 then
                                                    if not(L>=96)then
                                                        if L~=95 then
                                                            d=z;
                                                            u=(S);
                                                        else
                                                            if v[8]==v[50]then
                                                                v[27]=v[35];
                                                                return 9;
                                                            end;
                                                            if v[17]~=v[45]then
                                                                (z)[l[X]]=(v[25](z[m[X]],z[I[X]]));
                                                            end;
                                                        end;
                                                    else
                                                        if v[36]~=v[17]then
                                                            if L==97 then
                                                                z[m[X]]=(p);elseif v[37]==v[8]then
                                                             else
                                                                d=(t[I[X]]);
                                                                d[1][d[3]]=(z[l[X]]);
                                                            end;
                                                        end;
                                                    end;
                                                else
                                                    if L>=100 then
                                                        if L~=101 then
                                                            u=l[X];
                                                            for p=d,u do
                                                                if v[8]~=v[46]then
                                                                 else
                                                                    v[46]=-(-186);
                                                                    if 244 then
                                                                        return;
                                                                    end;
                                                                end;
                                                                B=(z);
                                                                K=(p);
                                                                p=(nil);
                                                                (B)[K]=p;
                                                            end;
                                                        else
                                                            if not(V)then
                                                             else
                                                                for p,b,O in V do
                                                                    if not(p>=1.0)then
                                                                     else
                                                                        (b)[1]=b;
                                                                        (b)[2]=(z[p]);
                                                                        b[3]=(2);
                                                                        (V)[p]=nil;
                                                                    end;
                                                                end;
                                                            end;
                                                            return z[m[X]]();
                                                        end;
                                                    else
                                                        if L~=99 then
                                                            B-=K;
                                                            d[u]=B;
                                                        else
                                                            B=(d);
                                                            d=(3);
                                                            B=(B[d]);
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if not(L<189)then
                                if v[11]~=v[51]then
                                    if L<220 then
                                        if v[46]==v[30]then
                                            if v[41]then
                                                v[50],v[27]=139,-(210-3);
                                                v[32],v[43]=v[48]~=-217,-(-169);
                                            end;
                                        end;
                                        if L<204 then
                                            if v[33]==v[32]then
                                                while v[47]do
                                                    (v)[17],v[39]=142 and 58,69;
                                                    v[20],v[28]=v[36],v[41];
                                                end;
                                            else
                                                if L>=196 then
                                                    if v[23]==v[17]then
                                                        while-(215+95)do
                                                            (v)[30],v[11]=-v[8],(v[35]);
                                                            v[33]=(46);
                                                        end;
                                                        return;
                                                    else
                                                        if not(L<200)then
                                                            if not(L>=202)then
                                                                if L~=201 then
                                                                    d=nil;
                                                                    u=(nil);
                                                                    B=(nil);
                                                                    K=52;
                                                                    repeat
                                                                        if K==6.0 then
                                                                            if B==v[47]then
                                                                             else
                                                                                B=(4503599627370495);
                                                                            end;
                                                                            break;elseif K==3.0 then
                                                                            if v[11]==v[51]then
                                                                             else
                                                                                u=0;
                                                                            end;
                                                                            K=-1539+(v[19][23.0]((v[19][26.0](I[X]-K+I[X]+K,(K)))+I[X],K,K));
                                                                        else
                                                                            if K==52.0 then
                                                                                d=(344.0);
                                                                                K=(1+(v[19][22.0]((v[19][25.0]((v[19][21.0](I[X]+L+K-K)),K)))));
                                                                                continue;
                                                                            end;
                                                                        end;
                                                                    until false;
                                                                    u*=B;
                                                                    s=nil;
                                                                    K=68;
                                                                    repeat
                                                                        if K<68.0 then
                                                                            s=I[X];
                                                                            break;
                                                                        else
                                                                            if K<83.0 and K>22.0 then
                                                                                B=v[19];
                                                                                K=(-117+(K+K-K-K+I[X]+L-I[X]));
                                                                                continue;
                                                                            else
                                                                                if K>68.0 then
                                                                                    s=(23.0);
                                                                                    if v[41]==v[37]then
                                                                                        (v)[48],v[11]=-v[27],(v[20]);
                                                                                    end;
                                                                                    B=B[s];
                                                                                    K=-280+((v[19][24.0]((v[19][22.0](K+K+L))+L,K,K))+K);
                                                                                end;
                                                                            end;
                                                                        end;
                                                                    until false;
                                                                    if v[37]==v[11]then
                                                                        return v[45];
                                                                    end;
                                                                    R=nil;
                                                                    K=(92);
                                                                    repeat
                                                                        if K==92.0 then
                                                                            R=(L);
                                                                            K=-1233+(v[19][24.0]((v[19][19.0](I[X]+I[X]))+L+I[X]<=I[X]and K or K,I[X],K));elseif K==110.0 then
                                                                            if not(s)then
                                                                             else
                                                                                s=q[X];
                                                                            end;
                                                                            K=(117+(v[19][26.0]((v[19][23.0]((v[19][26.0](K-K-K,(27))),I[X],L))-L,(v[19][29.0]("\60i8",'\28\0\0\u{000}\0\0\0\0')))));elseif K==11.0 then
                                                                            s=s<=R;
                                                                            K=(-4294968432+((v[19][23.0]((v[19][19.0](K-K))-K,K))+I[X]+K));
                                                                        else
                                                                            if K~=117.0 then
                                                                             else
                                                                                if not(not s)then
                                                                                 else
                                                                                    s=(q[X]);
                                                                                end;
                                                                                break;
                                                                            end;
                                                                        end;
                                                                    until false;
                                                                    if v[48]~=v[41]then
                                                                     else
                                                                        return v[21];
                                                                    end;
                                                                    R=I[X];
                                                                    K=(96);
                                                                    repeat
                                                                        if K==63.0 then
                                                                            if not(not s)then
                                                                             else
                                                                                s=(L);
                                                                            end;
                                                                            break;
                                                                        else
                                                                            if K==96.0 then
                                                                                s=s~=R;
                                                                                if s then
                                                                                    s=(q[X]);
                                                                                end;
                                                                                K=(167+(((v[19][22.0]((v[19][20.0](K,(27)))+K))+K==I[X]and L or K)-L));
                                                                            end;
                                                                        end;
                                                                    until false;
                                                                    if v[27]~=v[51]then
                                                                     else
                                                                        while-(240~=71)do
                                                                            (v)[37],v[36]=v[32],80;
                                                                        end;
                                                                        return;
                                                                    end;
                                                                    R=L;
                                                                    s-=R;
                                                                    K=22;
                                                                    while true do
                                                                        if K>=125.0 then
                                                                            if v[20]~=v[17]then
                                                                                R=q[X];
                                                                            end;
                                                                            break;
                                                                        else
                                                                            R=(L);
                                                                            s+=R;
                                                                            K=(-1121+(v[19][23.0]((v[19][24.0]((v[19][23.0](K-K+L==K and L or I[X])),K,L)))));
                                                                        end;
                                                                    end;
                                                                    B=B(s,R);
                                                                    s=L;
                                                                    B+=s;
                                                                    K=35;
                                                                    repeat
                                                                        if K==35.0 then
                                                                            s=L;
                                                                            K=3+(((v[19][22.0]((v[19][27.0](I[X]-K,(9)))-K))~=I[X]and I[X]or I[X])==K and K or K);elseif K==77.0 then
                                                                            s=(q[X]);
                                                                            break;elseif v[47]==v[30]then
                                                                            while v[45]do
                                                                                (v)[19],v[23]=v[37],(v[46]);
                                                                                v[36],v[45]=-(103+221),(168<=v[46]);
                                                                            end;
                                                                            while v[38]/v[33]do
                                                                                (v)[38]=(v[35]);
                                                                            end;
                                                                        else
                                                                            if v[37]==v[32]then
                                                                                return v[11];
                                                                            else
                                                                                if K==38.0 then
                                                                                    B-=s;
                                                                                    K=53+(v[19][21.0](((v[19][23.0](I[X],I[X]))<=I[X]and L or L)-K-K+K));
                                                                                end;
                                                                            end;
                                                                        end;
                                                                    until false;
                                                                    K=(122);
                                                                    while true do
                                                                        if v[27]==v[37]then
                                                                         else
                                                                            if K==107.0 then
                                                                                if v[21]==v[8]then
                                                                                    while v[38]do
                                                                                        return v[8];
                                                                                    end;
                                                                                    return;
                                                                                end;
                                                                                (q)[X]=d;
                                                                                break;elseif v[38]==v[32]then
                                                                                return v[41];elseif K==17.0 then
                                                                                u+=B;
                                                                                K=-164233156+(v[19][28.0](((v[19][24.0](K,K))+K+L~=K and I[X]or I[X])+K,(K)));elseif K==60.0 then
                                                                                d+=u;
                                                                                K=-25753+((v[19][20.0]((v[19][20.0](L,(7))),(0)))-I[X]+K+I[X]+L);elseif v[45]==v[19]then
                                                                                while v[37]-v[38]do
                                                                                    v[19],v[50]=v[41],(-v[43]);
                                                                                end;
                                                                            else
                                                                                if K==122.0 then
                                                                                    B-=s;
                                                                                    K=(-1261+((v[19][24.0](I[X]+K+L>=L and L or K,K,I[X]))-L+L));
                                                                                    continue;
                                                                                end;
                                                                            end;
                                                                        end;
                                                                    end;
                                                                    K=48;
                                                                    while true do
                                                                        if K==98.0 then
                                                                            s=l[X];
                                                                            break;elseif K==48.0 then
                                                                            d=(z);
                                                                            u=I[X];
                                                                            K=-4294966029+(v[19][23.0](((v[19][24.0]((v[19][23.0](L)),K))+K<K and L or K)-I[X],K,K));
                                                                        else
                                                                            if K~=79.0 then
                                                                             else
                                                                                B=v[19];
                                                                                K=(-4294475677+(v[19][23.0]((v[19][20.0]((v[19][25.0](K-L)),(12)))-K+K)));
                                                                                continue;
                                                                            end;
                                                                        end;
                                                                    end;
                                                                    B=B[s];
                                                                    (d)[u]=B;
                                                                else
                                                                    (d)();
                                                                    d=(S);
                                                                end;
                                                            else
                                                                if L==203 then
                                                                    z[I[X]]=v[42](l[X]);
                                                                else
                                                                    d=false;
                                                                    h+=J;
                                                                    if not(J<=0.0)then
                                                                        d=(h<=k);
                                                                    else
                                                                        d=(h>=k);
                                                                    end;
                                                                    if d then
                                                                        (z)[I[X]+3.0]=h;
                                                                        X=(m[X]);
                                                                    end;
                                                                end;
                                                            end;
                                                        else
                                                            if L<198 then
                                                                if L~=197 then
                                                                    if not(z[m[X]]<C[X])then
                                                                        if v[28]~=v[30]then
                                                                         else
                                                                            return;
                                                                        end;
                                                                        X=I[X];
                                                                    end;
                                                                else
                                                                    u=(l[X]);
                                                                end;
                                                            else
                                                                if L==199 then
                                                                    z[m[X]]=(Q[C[X]]);
                                                                else
                                                                    u=(m[X]);
                                                                    B=(z);
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                else
                                                    if v[47]~=v[30]then
                                                     else
                                                        return 80*-25;
                                                    end;
                                                    if v[32]~=v[39]then
                                                        if not(L>=192)then
                                                            if L<190 then
                                                                z[l[X]]=z[I[X]]<z[m[X]];
                                                            else
                                                                if L~=191 then
                                                                    z[m[X]]=z[I[X]]-C[X];
                                                                else
                                                                    (z)[m[X]]=z[I[X]]>=C[X];
                                                                end;
                                                            end;
                                                        else
                                                            if L<194 then
                                                                if v[50]==v[32]then
                                                                    v[43],v[39]=24,-187<v[36];
                                                                end;
                                                                if v[33]~=v[11]then
                                                                    if L==193 then
                                                                        z[m[X]][z[l[X]]]=(G[X]);
                                                                    else
                                                                        s=d;
                                                                    end;
                                                                end;
                                                            else
                                                                if L==195 then
                                                                    d=(I[X]);
                                                                    (z)[d]=z[d](z[d+1.0],z[d+2.0]);
                                                                    S=d;
                                                                else
                                                                    z[m[X]]=(nil);
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        else
                                            if L>=212 then
                                                if L>=216 then
                                                    if not(L<218)then
                                                        if L==219 then
                                                            (z)[I[X]]=z[m[X]]//z[l[X]];
                                                        else
                                                            B=B[K];
                                                        end;
                                                    else
                                                        if L~=217 then
                                                            z[I[X]]=z;
                                                        else
                                                            z[m[X]]=(z[I[X]]%C[X]);
                                                        end;
                                                    end;
                                                else
                                                    if L>=214 then
                                                        if L==215 then
                                                            d=(z);
                                                            u=(l[X]);
                                                            B=(z);
                                                        else
                                                            if v[36]~=v[8]then
                                                                u=l[X];
                                                            end;
                                                        end;
                                                    else
                                                        if L==213 then
                                                            if not(V)then
                                                             else
                                                                for p,b in V do
                                                                    if p>=1.0 then
                                                                        if v[51]==v[19]then
                                                                         else
                                                                            (b)[1]=(b);
                                                                        end;
                                                                        (b)[2]=z[p];
                                                                        (b)[3]=(2);
                                                                        (V)[p]=nil;
                                                                    end;
                                                                end;
                                                            end;
                                                            return;
                                                        else
                                                            if v[45]==v[41]then
                                                                v[33]=v[19]/36;
                                                                v[50],v[51]=39,-v[48];
                                                            end;
                                                            d=(I[X]);
                                                            S=d;
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if L>=208 then
                                                    if L>=210 then
                                                        if L~=211 then
                                                            if v[36]==v[41]then
                                                                v[28],v[46]=-(94-59),(v[17]);
                                                                return-(-244);
                                                            end;
                                                            if not(V)then
                                                             else
                                                                for p,b in V do
                                                                    if not(p>=1.0)then
                                                                     else
                                                                        (b)[1]=(b);
                                                                        b[2]=(z[p]);
                                                                        b[3]=2;
                                                                        V[p]=(nil);
                                                                    end;
                                                                end;
                                                            end;
                                                            return v[23](S,m[X],z);
                                                        else
                                                            d=nil;
                                                            u=(nil);
                                                            B=nil;
                                                            K=(14);
                                                            while true do
                                                                if K>14.0 then
                                                                    if not(K>=112.0)then
                                                                        u=(0);
                                                                        B=4503599627370495;
                                                                        K=(-486539350+(v[19][23.0]((v[19][28.0](((K>L and K or K)-K>K and K or K)+L,(K))),L,K)));
                                                                        continue;
                                                                    else
                                                                        if v[36]~=v[11]then
                                                                            u*=B;
                                                                        end;
                                                                        break;
                                                                    end;
                                                                else
                                                                    d=13.0;
                                                                    K=-218+(((v[19][27.0]((v[19][24.0](L,L))>=L and K or K,(K)))==L and L or K)+L+K);
                                                                    continue;
                                                                end;
                                                            end;
                                                            B=v[19];
                                                            s=nil;
                                                            K=(86);
                                                            repeat
                                                                if K<=61.0 then
                                                                    B=B[s];
                                                                    break;
                                                                else
                                                                    s=(20.0);
                                                                    K=146+((v[19][21.0]((v[19][20.0]((v[19][24.0](L+K,L))+K,(30)))))-K);
                                                                end;
                                                            until false;
                                                            s=(v[19]);
                                                            R=19.0;
                                                            s=s[R];
                                                            R=v[19];
                                                            W=20.0;
                                                            a=(nil);
                                                            D=(nil);
                                                            K=(102);
                                                            while true do
                                                                if K>8.0 and K<71.0 then
                                                                    W=(v[19]);
                                                                    K=8+(v[19][20.0]((v[19][21.0]((v[19][28.0]((v[19][20.0]((v[19][20.0](K,(K))),(K))),(K)))-L)),(K)));elseif K>102.0 then
                                                                    D=q[X];
                                                                    a+=D;
                                                                    break;elseif K>13.0 and K<102.0 then
                                                                    if v[8]~=v[28]then
                                                                        a=q[X];
                                                                        K=-60294+(v[19][28.0]((v[19][21.0](((v[19][20.0](K,(v[19][29.0]('>\x69\56',"\0\u{00}\0\0\z\0\z \0\0\3"))))<=L and K or K)~=K and K or K))+L,(8)));
                                                                        continue;
                                                                    end;
                                                                else
                                                                    if K<13.0 then
                                                                        if v[45]~=v[41]then
                                                                         else
                                                                            v[51]=v[47];
                                                                            (v)[33],v[20]=v[32],(v[45]);
                                                                        end;
                                                                        if v[8]==v[37]then
                                                                         else
                                                                            a=(28.0);
                                                                            W=W[a];
                                                                            K=(63+(((v[19][27.0](L,(K)))+K-K>=L and K or K)+K>L and K or K));
                                                                            continue;
                                                                        end;
                                                                    else
                                                                        if K<122.0 and K>71.0 then
                                                                            if v[19]~=v[39]then
                                                                             else
                                                                                while v[20]do
                                                                                    v[28]=(-(102<178));
                                                                                    return 57;
                                                                                end;
                                                                            end;
                                                                            R=(R[W]);
                                                                            K=(122+(((v[19][25.0](L-L))+K+K<=K and K or K)-L));
                                                                            continue;
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                            K=(117);
                                                            while true do
                                                                if K<=80.0 then
                                                                    if not(K<80.0)then
                                                                        if v[8]~=v[11]then
                                                                            W=W(a,D);
                                                                            K=111+(v[19][26.0]((v[19][24.0]((v[19][22.0]((L>=K and L or L)-L+L)),L,L)),(20)));
                                                                        end;
                                                                        continue;
                                                                    else
                                                                        R=R(W,a);
                                                                        W=(q[X]);
                                                                        break;
                                                                    end;elseif K<=111.0 then
                                                                    a=(26);
                                                                    K=(-953+(v[19][19.0]((v[19][19.0](L+L+L+K))-L)));
                                                                    continue;
                                                                else
                                                                    D=(25);
                                                                    K=(-16+(v[19][27.0]((v[19][21.0]((v[19][28.0](K,(29)))+L+L<=K and K or L)),(30))));
                                                                    continue;
                                                                end;
                                                            end;
                                                            R=(R>=W);
                                                            K=29;
                                                            repeat
                                                                if K<=29.0 then
                                                                    if R then
                                                                        R=(L);
                                                                    end;
                                                                    K=(-123+(v[19][23.0](L-L-K-K+L<K and L or K,L,K)));elseif v[28]==v[8]then
                                                                    while(185<193)/(140>165)do
                                                                        return v[28];
                                                                    end;
                                                                else
                                                                    if v[28]==v[8]then
                                                                        return v[11]*(83>221);elseif K==87.0 then
                                                                        if v[38]~=v[8]then
                                                                            s=s(R);
                                                                            break;
                                                                        end;
                                                                    else
                                                                        if not(not R)then
                                                                         else
                                                                            R=q[X];
                                                                        end;
                                                                        K=-125+((v[19][22.0]((v[19][23.0](L,K,K))+L+L-L))+L);
                                                                    end;
                                                                end;
                                                            until false;
                                                            R=L;
                                                            K=(32);
                                                            repeat
                                                                if K==82.0 then
                                                                    R=v[19];
                                                                    break;
                                                                else
                                                                    if K==32.0 then
                                                                        s+=R;
                                                                        K=-129+((v[19][19.0]((v[19][22.0]((v[19][20.0](K,(K)))-L>L and L or K))))~=L and L or K);
                                                                        continue;
                                                                    end;
                                                                end;
                                                            until false;
                                                            W=(29.0);
                                                            R=R[W];
                                                            W='<i8';
                                                            a="\u{1C}\0\z\0\0\0\0\u{0}\0";
                                                            R=R(W,a);
                                                            K=36;
                                                            while true do
                                                                if K==24.0 then
                                                                    if not(not B)then
                                                                     else
                                                                        B=q[X];
                                                                    end;
                                                                    K=(23+(((v[19][28.0]((v[19][19.0](K==L and K or L))-L,(K)))~=L and K or K)-K));elseif K==23.0 then
                                                                    if v[19]~=v[20]then
                                                                     else
                                                                        (v)[32],v[46]=v[35],(v[43]);
                                                                        (v)[27],W=-5/v[23],-(-95);
                                                                    end;
                                                                    u+=B;
                                                                    break;elseif K==93.0 then
                                                                    if not(B)then
                                                                     else
                                                                        B=(L);
                                                                    end;
                                                                    K=-69+((v[19][23.0]((v[19][25.0]((v[19][26.0]((v[19][24.0](L+K,L)),(19)))))))>K and L or K);
                                                                else
                                                                    if K==118.0 then
                                                                        B=(B<s);
                                                                        K=-751+(v[19][20.0]((v[19][22.0]((v[19][28.0](K+K,(9)))-L))>=K and K or L,(2)));
                                                                    else
                                                                        if K==36.0 then
                                                                            if v[39]==v[19]then
                                                                                return;
                                                                            end;
                                                                            B=B(s,R);
                                                                            K=(-160+(((v[19][19.0](K+K-K))<K and K or L)-L+L));
                                                                            continue;
                                                                        else
                                                                            if K==51.0 then
                                                                                s=(q[X]);
                                                                                K=(-389+(v[19][24.0](((v[19][25.0](L>=K and L or L))==K and L or L)+L+K,K)));
                                                                                continue;
                                                                            end;
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                            d+=u;
                                                            (q)[X]=d;
                                                            d=z;
                                                            K=31;
                                                            repeat
                                                                if K>114.0 then
                                                                    B=B[s];
                                                                    break;
                                                                else
                                                                    if K<116.0 and K>41.0 then
                                                                        B=z;
                                                                        K=(-4294967254+(v[19][27.0]((v[19][20.0]((v[19][19.0]((v[19][27.0]((v[19][25.0]((v[19][22.0](L)),K,L)),(21))))),(13))),(27))));elseif K<41.0 then
                                                                        if v[17]==v[51]then
                                                                            while true do
                                                                                v[8],v[51]=-v[43],(v[38]);
                                                                            end;
                                                                            (v)[45],W=v[28],(v[19]);
                                                                        end;
                                                                        u=(l[X]);
                                                                        K=121+((v[19][21.0]((K+L<=L and K or K)+L-K))-K);
                                                                    else
                                                                        if not(K<114.0 and K>31.0)then
                                                                         else
                                                                            s=(I[X]);
                                                                            K=75+((((v[19][25.0](K+L,L,K))==K and L or K)<=L and L or L)-L+K);
                                                                        end;
                                                                    end;
                                                                end;
                                                            until false;
                                                            K=125;
                                                            while true do
                                                                if not(K>55.0)then
                                                                    if v[19]~=v[17]then
                                                                        d[u]=B;
                                                                        break;
                                                                    end;
                                                                else
                                                                    if K<=56.0 then
                                                                        B=B~=s;
                                                                        K=(-884998089+(v[19][23.0]((v[19][27.0]((v[19][21.0](K+L))+K>=K and L or K,(10))))));
                                                                        continue;
                                                                    else
                                                                        s=(Y[X]);
                                                                        K=(-1275068363+(v[19][20.0]((v[19][23.0]((v[19][28.0]((v[19][23.0]((K>=L and K or L)-L,L)),(0))))),(26))));
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    else
                                                        if L~=209 then
                                                            (z)[I[X]]=(C[X]..z[m[X]]);
                                                        else
                                                            if v[27]==v[30]then
                                                             else
                                                                (z)[l[X]]=z[I[X]]+Y[X];
                                                            end;
                                                        end;
                                                    end;
                                                else
                                                    if L>=206 then
                                                        if L==207 then
                                                            (z)[l[X]]=z[I[X]]%z[m[X]];
                                                        else
                                                            (z)[l[X]]=(v[25](z[m[X]],G[X]));
                                                        end;
                                                    else
                                                        if L~=205 then
                                                            (z)[l[X]]=(z[I[X]]);
                                                        else
                                                            K=(l[X]);
                                                            B=B[K];
                                                            K=G[X];
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    else
                                        if not(L>=236)then
                                            if not(L>=228)then
                                                if L<224 then
                                                    if not(L>=222)then
                                                        if L==221 then
                                                            (z)[I[X]]=-z[l[X]];
                                                        else
                                                            if z[l[X]]==z[m[X]]then
                                                             else
                                                                X=I[X];
                                                            end;
                                                        end;
                                                    else
                                                        if L==223 then
                                                            (z)[m[X]]=(v[26](z[I[X]],C[X]));
                                                        else
                                                            K=(d);
                                                            s=1;
                                                        end;
                                                    end;
                                                else
                                                    if L>=226 then
                                                        if L~=227 then
                                                            if V then
                                                                for p,b,O in V do
                                                                    if not(p>=1.0)then
                                                                     else
                                                                        if v[47]==v[41]then
                                                                            return 247;
                                                                        end;
                                                                        b[1]=b;
                                                                        (b)[2]=z[p];
                                                                        b[3]=2;
                                                                        V[p]=(nil);
                                                                    end;
                                                                end;
                                                            end;
                                                            d=I[X];
                                                            return v[23](d+m[X]-2.0,d,z);
                                                        else
                                                            z[l[X]]=Y[X]+z[I[X]];
                                                        end;
                                                    else
                                                        if L~=225 then
                                                            z[l[X]]=(z[I[X]]~=Y[X]);
                                                        else
                                                            (z)[l[X]]=(z[I[X]]>Y[X]);
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if not(L<232)then
                                                    if L<234 then
                                                        if v[20]==v[30]then
                                                            if not(-84)then
                                                             else
                                                                (v)[50]=v[39];
                                                                return;
                                                            end;
                                                        else
                                                            if L==233 then
                                                                z[m[X]]=C[X]>=z[I[X]];
                                                            else
                                                                K=K[s];
                                                                B=B[K];
                                                            end;
                                                        end;
                                                    else
                                                        if L==235 then
                                                            K=I[X];
                                                            B=B[K];
                                                            K=C[X];
                                                        else
                                                            d=(z);
                                                        end;
                                                    end;
                                                else
                                                    if L<230 then
                                                        if L~=229 then
                                                            if v[43]~=v[27]then
                                                                d=(z);
                                                            end;
                                                            u=(m[X]);
                                                            B=nil;
                                                        else
                                                            Q[G[X]]=(Y[X]);
                                                        end;
                                                    else
                                                        if L==231 then
                                                            (z)[m[X]]=(z[l[X]]>=z[I[X]]);elseif v[47]==v[41]then
                                                         else
                                                            d=d[u];
                                                            u=(d);
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        else
                                            if L>=244 then
                                                if not(L<248)then
                                                    if not(L<250)then
                                                        if v[30]==v[28]then
                                                            while v[43]==v[45]do
                                                                (v)[43]=(v[41]/-44);
                                                            end;elseif v[27]==v[23]then
                                                            if v[17]then
                                                                v[21],v[45]=v[46],(v[28]);
                                                                v[51],v[33]=v[46],v[45];
                                                            end;
                                                            v[38]=v[41];elseif L==251 then
                                                            z[m[X]]=z[l[X]]==G[X];
                                                        else
                                                            (z)[I[X]]=Y[X]==C[X];
                                                        end;
                                                    else
                                                        if L==249 then
                                                            z[l[X]]=not z[m[X]];
                                                        else
                                                            z[m[X]]=z[l[X]]/G[X];
                                                        end;
                                                    end;
                                                else
                                                    if not(L<246)then
                                                        if L==247 then
                                                            K=m[X];
                                                            B=B[K];
                                                            (d)[u]=B;
                                                        else
                                                            B=(nil);
                                                        end;
                                                    else
                                                        if L~=245 then
                                                            z[l[X]][G[X]]=(z[m[X]]);
                                                        else
                                                            u=z;
                                                            B=(m[X]);
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if L<240 then
                                                    if not(L<238)then
                                                        if L==239 then
                                                            if v[46]==v[17]then
                                                                while v[51]do
                                                                    return;
                                                                end;
                                                            else
                                                                if v[23]==v[17]then
                                                                    (v)[45],v[43]=-(237~=163),164;
                                                                    if v[27]/v[38]then
                                                                        return v[37];
                                                                    end;
                                                                else
                                                                    if z[I[X]]<=Y[X]then
                                                                        X=(l[X]);
                                                                    end;
                                                                end;
                                                            end;
                                                        else
                                                            if v[19]~=v[20]then
                                                                d=z;
                                                            end;
                                                        end;
                                                    else
                                                        if L~=237 then
                                                            z[m[X]]=l;
                                                        else
                                                            (z)[I[X]]=(C[X]/z[m[X]]);
                                                        end;
                                                    end;
                                                else
                                                    if not(L<242)then
                                                        if L~=243 then
                                                            z[l[X]]=(z[I[X]]^Y[X]);
                                                        else
                                                            if v[20]==v[19]then
                                                                if not(v[36])then
                                                                 else
                                                                    v[23]=v[51];
                                                                end;
                                                            end;
                                                            d=C[X];
                                                            u=d[8];
                                                            d=(#u);
                                                            B=d>0.0 and{};
                                                            if v[28]==v[30]then
                                                                while v[21]<=v[47]do
                                                                    (v)[21],v[45]=165,(v[38]);
                                                                    v[35]=(-v[38]);
                                                                end;
                                                            else
                                                                if B then
                                                                    if v[27]==v[39]then
                                                                        if v[8]then
                                                                            return;
                                                                        end;
                                                                        while v[30]do
                                                                            return;
                                                                        end;
                                                                    end;
                                                                    for p=1.0,d do
                                                                        K=u[p];
                                                                        s=K[1];
                                                                        R=K[3];
                                                                        if s==3 then
                                                                            (B)[p-1.0]=(t[R]);elseif v[36]==v[11]then
                                                                            repeat
                                                                                v[20],v[27]=v[41],(v[21]);
                                                                                return;
                                                                            until false;elseif s==1 then
                                                                            if not(not V)then
                                                                             else
                                                                                V=({});
                                                                            end;
                                                                            K=V[R];
                                                                            if not K then
                                                                                K={[3]=R,[1]=z};
                                                                                V[R]=K;
                                                                            end;
                                                                            (B)[p-1.0]=(K);elseif v[23]==v[17]then
                                                                            return v[37];
                                                                        else
                                                                            if s~=0 then
                                                                             else
                                                                                B[p-1.0]=(z[R]);
                                                                            end;
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                            u=e[G[X]](B);
                                                            (v[1])(u,Q);
                                                            z[m[X]]=(u);
                                                        end;
                                                    else
                                                        if L==241 then
                                                            d[u]=(B);
                                                        else
                                                            if not(z[m[X]]<=z[l[X]])then
                                                             else
                                                                X=I[X];
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if not(L<157)then
                                    if L<173 then
                                        if L>=165 then
                                            if not(L>=169)then
                                                if not(L>=167)then
                                                    if L==166 then
                                                        u=(I[X]);
                                                        B=z;
                                                        K=(m[X]);
                                                    else
                                                        if v[38]==v[19]then
                                                         else
                                                            d=t[I[X]];
                                                        end;
                                                        d[1][d[3]][z[l[X]]]=(Y[X]);
                                                    end;
                                                else
                                                    if L~=168 then
                                                        d=d[u];
                                                        u=z;
                                                        B=(I[X]);
                                                    else
                                                        (z)[m[X]]=(C[X]-z[I[X]]);
                                                    end;
                                                end;
                                            else
                                                if L<171 then
                                                    if L==170 then
                                                        z[I[X]]=I;
                                                    else
                                                        S=I[X];
                                                        (z[S])();
                                                        S-=1.0;
                                                    end;
                                                else
                                                    if L==172 then
                                                        d=I[X];
                                                        u,B,K=h();
                                                        if not(u)then
                                                         else
                                                            z[d+1.0]=B;
                                                            z[d+2.0]=K;
                                                            X=m[X];
                                                        end;
                                                    else
                                                        X=I[X];
                                                    end;
                                                end;
                                            end;
                                        else
                                            if v[43]==v[41]then
                                                if v[35]then
                                                    v[32],v[19]=223,240;
                                                    v[41]=-79;
                                                end;
                                            end;
                                            if v[20]==v[19]then
                                                if v[38]then
                                                    return v[43]or 23~=65;
                                                end;
                                                (v)[45],v[8]=-(165*13),(v[21]);elseif v[47]==v[19]then
                                                (v)[21]=(v[23]);
                                            else
                                                if not(L>=161)then
                                                    if not(L<159)then
                                                        if v[27]==v[41]then
                                                         else
                                                            if L~=160 then
                                                                if z[l[X]]==Y[X]then
                                                                 else
                                                                    X=I[X];
                                                                end;
                                                            else
                                                                if not(z[m[X]]<z[l[X]])then
                                                                 else
                                                                    X=I[X];
                                                                end;
                                                            end;
                                                        end;
                                                    else
                                                        if v[21]==v[41]then
                                                            v[8]=(v[37]);elseif v[45]==v[27]then
                                                            while v[11]%(229>146)do
                                                                return v[23];
                                                            end;
                                                            if not(v[32])then
                                                             else
                                                                return-247;
                                                            end;
                                                        else
                                                            if L==158 then
                                                                d=(t[m[X]]);
                                                                (d[1])[d[3]]=C[X];
                                                            else
                                                                u=(G[X]);
                                                                B=(Y[X]);
                                                            end;
                                                        end;
                                                    end;
                                                else
                                                    if v[37]==v[19]then
                                                        return v[51]<v[38];
                                                    end;
                                                    if v[36]==v[11]then
                                                        return;
                                                    else
                                                        if not(L<163)then
                                                            if L~=164 then
                                                                if v[37]~=v[8]then
                                                                    B=B();
                                                                end;
                                                            else
                                                                B=(d);
                                                            end;
                                                        else
                                                            if v[43]==v[30]then
                                                             else
                                                                if L~=162 then
                                                                    if v[43]~=v[17]then
                                                                        (z)[m[X]]=C[X]-G[X];
                                                                    end;
                                                                else
                                                                    if not(not(Y[X]<z[l[X]]))then
                                                                     else
                                                                        X=I[X];
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    else
                                        if not(L>=181)then
                                            if not(L<177)then
                                                if not(L>=179)then
                                                    if L~=178 then
                                                        (z)[m[X]]=C[X]>G[X];
                                                    else
                                                        u=1.0;
                                                    end;
                                                else
                                                    if L==180 then
                                                     else
                                                        (z)[m[X]]=(C[X]>z[I[X]]);
                                                    end;
                                                end;
                                            else
                                                if L>=175 then
                                                    if L~=176 then
                                                        local p=m[X];
                                                        if not(V)then
                                                         else
                                                            for Q,b,O in V do
                                                                if Q>=p then
                                                                    if v[33]~=v[30]then
                                                                        (b)[1]=(b);
                                                                        b[2]=z[Q];
                                                                        (b)[3]=2;
                                                                        (V)[Q]=(nil);
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    else
                                                        (t[I[X]])[C[X]]=(Y[X]);
                                                    end;
                                                else
                                                    if L~=174 then
                                                        (z)[l[X]]=({});
                                                    else
                                                        d=z;
                                                        u=I[X];
                                                        B=C[X];
                                                    end;
                                                end;
                                            end;
                                        else
                                            if L<185 then
                                                if L>=183 then
                                                    if L==184 then
                                                        if G[X]<=z[m[X]]then
                                                            X=(l[X]);
                                                        end;
                                                    else
                                                        z[I[X]]=Y[X]<=C[X];
                                                    end;
                                                else
                                                    if L~=182 then
                                                        (z)[I[X]]=(Y[X]<C[X]);
                                                    else
                                                        (z)[l[X]]=(j[T]);
                                                    end;
                                                end;
                                            else
                                                if L<187 then
                                                    if v[50]~=v[30]then
                                                     else
                                                        while v[47]do
                                                            (v)[32],v[41]=v[20],v[46];
                                                        end;
                                                    end;
                                                    if L~=186 then
                                                        if v[47]==v[27]then
                                                            while-138>v[51]do
                                                                return;
                                                            end;
                                                        end;
                                                        d=l[X];
                                                        u=I[X];
                                                        S=(d+u-1.0);
                                                        if V then
                                                            for p,Q in V do
                                                                if v[45]==v[32]then
                                                                    while v[21]do
                                                                        return;
                                                                    end;
                                                                    if not(147)then
                                                                     else
                                                                        v[30]=178;
                                                                    end;
                                                                end;
                                                                if not(p>=1.0)then
                                                                 else
                                                                    (Q)[1]=Q;
                                                                    Q[2]=z[p];
                                                                    (Q)[3]=2;
                                                                    V[p]=(nil);
                                                                end;
                                                            end;
                                                        end;
                                                        return z[d](v[23](S,d+1.0,z));
                                                    else
                                                        z[I[X]]=C[X];
                                                    end;
                                                else
                                                    if v[21]==v[8]then
                                                        while v[37]do
                                                            return;
                                                        end;
                                                        v[28]=v[32];elseif L==188 then
                                                        if V then
                                                            for p,Q in V do
                                                                if v[21]==v[11]then
                                                                 else
                                                                    if v[50]==v[17]then
                                                                        (v)[17]=(v[51]);
                                                                        return;elseif not(p>=1.0)then
                                                                     else
                                                                        Q[1]=Q;
                                                                        Q[2]=(z[p]);
                                                                        Q[3]=(2);
                                                                        (V)[p]=(nil);
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        d=(I[X]);
                                                        return z[d](z[d+1.0]);
                                                    else
                                                        if v[32]==v[21]then
                                                            while v[28]do
                                                                v[28],v[47]=v[11],v[30];
                                                            end;
                                                            v[27]=125;
                                                        end;
                                                        s=(I[X]);
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if L<141 then
                                        if L<133 then
                                            if L>=129 then
                                                if not(L<131)then
                                                    if L==132 then
                                                        d=z;
                                                        u=m[X];
                                                    else
                                                        d=I[X];
                                                        S=(d+l[X]-1.0);
                                                        (z)[d]=z[d](v[23](S,d+1.0,z));
                                                        S=(d);
                                                    end;
                                                else
                                                    if L~=130 then
                                                        (z)[l[X]]=#z[I[X]];
                                                    else
                                                        if v[48]~=v[8]then
                                                         else
                                                            return;
                                                        end;
                                                        if v[28]==v[19]then
                                                            if not(v[45])then
                                                             else
                                                                return;
                                                            end;
                                                            return;
                                                        else
                                                            if v[33]==v[32]then
                                                                (v)[32]=v[48];
                                                                if not(55)then
                                                                 else
                                                                    return v[37];
                                                                end;
                                                            else
                                                                if not(Y[X]<z[I[X]])then
                                                                 else
                                                                    X=(l[X]);
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if not(L>=127)then
                                                    K=m[X];
                                                    B=(B[K]);
                                                    K=(z);
                                                else
                                                    if L~=128 then
                                                        B=(z);
                                                        K=(m[X]);
                                                    else
                                                        (u)[B]=(d);
                                                    end;
                                                end;
                                            end;
                                        else
                                            if not(L>=137)then
                                                if L>=135 then
                                                    if v[32]==v[45]then
                                                        return;
                                                    end;
                                                    if L==136 then
                                                        K=(K[s]);
                                                    else
                                                        if v[41]==v[48]then
                                                         else
                                                            d=(-4.290543441E9);
                                                            u=(nil);
                                                            B=nil;
                                                        end;
                                                        K=(74);
                                                        while true do
                                                            if K==74.0 then
                                                                u=0;
                                                                K=(33+((((v[19][19.0]((v[19][25.0](K))+L))<L and K or L)>K and L or L)-L));
                                                                continue;elseif K==12.0 then
                                                                u*=B;
                                                                break;
                                                            else
                                                                if K~=33.0 then
                                                                 else
                                                                    B=4503599627370495;
                                                                    K=-270291+((v[19][20.0]((v[19][28.0](L+K,(0)))+K==K and K or K,(13)))-K);
                                                                end;
                                                            end;
                                                        end;
                                                        B=v[19];
                                                        s=(nil);
                                                        R=nil;
                                                        K=71;
                                                        while true do
                                                            if not(K<=60.0)then
                                                                if K~=71.0 then
                                                                    B=(B[s]);
                                                                    K=(-509+((v[19][28.0]((v[19][20.0](L-L+L,(28))),(5)))+L+L));
                                                                else
                                                                    s=(19.0);
                                                                    K=(37+((v[19][23.0]((L==K and L or K)+L-L+L,L,K))+K));
                                                                end;
                                                            else
                                                                if K<60.0 then
                                                                    s=v[19];
                                                                    K=(53+(v[19][21.0]((v[19][24.0]((v[19][23.0]((v[19][20.0](L,(K))),L))-K+K,L)))));
                                                                else
                                                                    R=26.0;
                                                                    break;
                                                                end;
                                                            end;
                                                        end;
                                                        W=(nil);
                                                        K=(31);
                                                        repeat
                                                            if v[19]==v[20]then
                                                                d=(45);elseif K>114.0 then
                                                                W=q[X];
                                                                break;elseif K<116.0 and K>41.0 then
                                                                if v[33]~=v[17]then
                                                                    W=27.0;
                                                                    K=(-4294967229+(v[19][19.0]((v[19][21.0]((v[19][27.0]((v[19][25.0]((v[19][26.0](L,(4))),L)),(15)))>=K and K or K)))));
                                                                end;elseif v[45]==v[32]then
                                                                while-27*v[8]do
                                                                    (v)[51]=(-(209~=110));
                                                                end;elseif K<41.0 then
                                                                s=s[R];
                                                                R=v[19];
                                                                K=(-83+(v[19][23.0]((v[19][23.0](((v[19][21.0](L))<L and K or L)+L))+K)));
                                                                continue;
                                                            else
                                                                if K<114.0 and K>31.0 then
                                                                    R=(R[W]);
                                                                    K=(115+(v[19][25.0]((v[19][23.0](K~=L and K or L,K))-L+K+K,L,K)));
                                                                    continue;
                                                                end;
                                                            end;
                                                        until false;
                                                        a=(14);
                                                        K=33;
                                                        while true do
                                                            if v[39]==v[30]then
                                                                while d-v[21]do
                                                                    v[51],a=v[32],243;
                                                                    return;
                                                                end;
                                                            end;
                                                            if K<123.0 and K>12.0 then
                                                                if v[47]~=v[30]then
                                                                    R=R(W,a);
                                                                    K=(-4261412851+(v[19][27.0]((v[19][26.0]((v[19][26.0](K+K-K,(3))),(31)))-K,(12))));
                                                                    continue;
                                                                end;
                                                            else
                                                                if K<33.0 then
                                                                    if v[19]~=v[20]then
                                                                     else
                                                                        if not(v[36])then
                                                                         else
                                                                            return;
                                                                        end;
                                                                        v[23],v[8]=-157,(-(90-61));
                                                                    end;
                                                                    W=L;
                                                                    K=(119+(v[19][25.0]((v[19][19.0](L))+L-L-L-K,L,K)));
                                                                else
                                                                    if K>33.0 then
                                                                        R-=W;
                                                                        break;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        W=(q[X]);
                                                        if v[21]==v[41]then
                                                            v[17]=(v[35]);
                                                            return v[17];
                                                        end;
                                                        R-=W;
                                                        W=L;
                                                        R+=W;
                                                        K=(41);
                                                        repeat
                                                            if K==67.0 then
                                                                s=s(R,W);
                                                                break;
                                                            else
                                                                if K==116.0 then
                                                                    if v[48]~=v[30]then
                                                                     else
                                                                        return;
                                                                    end;
                                                                    R+=W;
                                                                    W=(3);
                                                                    K=42+(v[19][21.0]((v[19][26.0]((v[19][28.0](K,(30)))+L,(1)))+K-K));
                                                                    continue;
                                                                else
                                                                    if K==41.0 then
                                                                        if v[17]~=v[23]then
                                                                            W=(L);
                                                                            K=116+(((v[19][24.0](L+K,L))+L-K>K and L or L)-L);
                                                                        end;
                                                                        continue;
                                                                    end;
                                                                end;
                                                            end;
                                                        until false;
                                                        K=(24);
                                                        repeat
                                                            if K<23.0 then
                                                                B-=s;
                                                                K=-38+((v[19][26.0]((v[19][21.0]((v[19][20.0](L-L+K,(K))))),(K)))>=L and K or L);elseif K<24.0 and K>10.0 then
                                                                s=q[X];
                                                                K=-4102406156+((v[19][20.0]((v[19][28.0](L+L<=K and K or K,(K)))-K,(K)))+K);
                                                            else
                                                                if K>24.0 then
                                                                    u+=B;
                                                                    d+=u;
                                                                    q[X]=d;
                                                                    break;
                                                                else
                                                                    if not(K<97.0 and K>23.0)then
                                                                     else
                                                                        B=B(s);
                                                                        K=134+((L-L-K<L and K or L)-L-L+L);
                                                                    end;
                                                                end;
                                                            end;
                                                        until false;
                                                        d=z;
                                                        K=113;
                                                        while true do
                                                            if K~=113.0 then
                                                                B=z;
                                                                break;
                                                            else
                                                                u=I[X];
                                                                K=(28+(v[19][26.0]((v[19][23.0]((v[19][22.0]((v[19][20.0](K,(14)))))+K,L))+K,(23))));
                                                            end;
                                                        end;
                                                        if v[28]==v[17]then
                                                         else
                                                            s=(m[X]);
                                                        end;
                                                        B=B[s];
                                                        K=(48);
                                                        repeat
                                                            if K<=48.0 then
                                                                s=z;
                                                                R=(l[X]);
                                                                s=s[R];
                                                                B/=s;
                                                                K=161+((v[19][22.0](K-L+K+L))+K-L);
                                                            else
                                                                (d)[u]=(B);
                                                                break;
                                                            end;
                                                        until false;
                                                    end;
                                                else
                                                    if v[20]==v[17]then elseif L~=134 then
                                                        B=(B[K]);
                                                        (d)[u]=B;
                                                    else
                                                        if v[50]~=v[41]then
                                                         else
                                                            return;
                                                        end;
                                                        (z)[I[X]]=(Y[X]<z[l[X]]);
                                                    end;
                                                end;
                                            else
                                                if v[36]==v[32]then
                                                    return v[33];
                                                else
                                                    if not(L<139)then
                                                        if L~=140 then
                                                            if v[30]==v[35]then
                                                                return;
                                                            end;
                                                            u=(l[X]);
                                                            B=(z);
                                                            K=I[X];
                                                        else
                                                            B=z;
                                                            K=(m[X]);
                                                            B=B[K];
                                                        end;
                                                    else
                                                        if L==138 then
                                                            (z)[l[X]]=z[m[X]][z[I[X]]];
                                                        else
                                                            if v[51]~=v[27]then elseif not(v[20])then
                                                             else
                                                                (v)[28]=(v[37]);
                                                            end;
                                                            if Y[X]==z[l[X]]then
                                                                X=I[X];
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    else
                                        if not(L<149)then
                                            if not(L<153)then
                                                if L>=155 then
                                                    if L~=156 then
                                                        z[I[X]]=Y[X]*C[X];
                                                    else
                                                        z[I[X]]=(z[m[X]]*C[X]);
                                                    end;
                                                else
                                                    if L~=154 then
                                                        if v[32]==v[28]then
                                                            return;
                                                        end;
                                                        d=(z);
                                                        u=m[X];
                                                        B=z;
                                                    else
                                                        s=(I[X]);
                                                    end;
                                                end;
                                            else
                                                if v[27]==v[23]then
                                                    if not(v[45])then
                                                     else
                                                        return;
                                                    end;
                                                else
                                                    if L<151 then
                                                        if L~=150 then
                                                            z[m[X]]=(C[X]+G[X]);
                                                        else
                                                            d=({...});
                                                            for p=1.0,I[X]do
                                                                (z)[p]=(d[p]);
                                                            end;
                                                        end;
                                                    else
                                                        if L==152 then
                                                            z[l[X]]=z[m[X]]*z[I[X]];
                                                        else
                                                            if not(G[X]<=z[m[X]])then
                                                                X=l[X];
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        else
                                            if not(L<145)then
                                                if v[43]==v[41]then
                                                    return v[36];
                                                else
                                                    if v[21]==v[17]then
                                                        v[47],v[27]=v[38]^(247==20),(v[30]);
                                                    else
                                                        if not(L<147)then
                                                            if L~=148 then
                                                                if v[48]==v[19]then
                                                                 else
                                                                    z[m[X]]=z[l[X]]>z[I[X]];
                                                                end;
                                                            else
                                                                u=(u[B]);
                                                            end;
                                                        else
                                                            if L==146 then
                                                                d=m[X];
                                                                (z[d])(z[d+1.0],z[d+2.0]);
                                                                S=(d-1.0);
                                                            else
                                                                u=(m[X]);
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            else
                                                if not(L>=143)then
                                                    if L~=142 then
                                                        if not(not(z[l[X]]<=z[I[X]]))then
                                                         else
                                                            X=(m[X]);
                                                        end;
                                                    else
                                                        (z)[m[X]]=(z[l[X]]<=G[X]);
                                                    end;
                                                else
                                                    if L==144 then
                                                        (z)[I[X]]=(v[19][l[X]]);
                                                    else
                                                        K=C[X];
                                                        B=(B[K]);
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                        X+=1.0;
                    end;
                end;
            else
                c=(function(...)
                    local p,z,S,Q,T,R,b,d,a,B=v[42](g),1.0,1.0,(v[4]());
                    repeat
                        local g=q[z];
                        if not(g<6)then
                            if not(g<9)then
                                if g<10 then
                                    if B~=v[20]then
                                     else
                                        return v[41];
                                    end;
                                    if v[17]==v[33]then
                                     else
                                        (p)[8.0]=Q[C[z]];
                                        z+=1.0;
                                        p[8.0]=(p[8.0][G[z]]);
                                        z+=1.0;
                                        (p)[9.0]=(p[3.0]);
                                    end;
                                    z+=1.0;
                                    if B then
                                        for q,O,W in B do
                                            if not(q>=1.0)then
                                             else
                                                (O)[1]=O;
                                                O[2]=(p[q]);
                                                O[3]=2;
                                                (B)[q]=(nil);
                                            end;
                                        end;
                                    end;
                                    return p[8.0](p[9.0]);
                                else
                                    if v[51]==v[30]then
                                        while true do
                                            (v)[36]=(v[8]);
                                        end;
                                    else
                                        if v[21]==v[32]then
                                            return;
                                        else
                                            if g==11 then
                                                b=false;
                                                R+=d;
                                                if v[50]==v[17]then
                                                    while v[21]do
                                                        v[23]=v[46];
                                                    end;
                                                    while v[32]do
                                                        return;
                                                    end;elseif v[21]==v[8]then
                                                    v[51]=v[30]<=(109==8);
                                                    if not(v[50])then
                                                     else
                                                        v[33],v[37]=v[38],v[30]>v[45];
                                                    end;
                                                else
                                                    if not(d<=0.0)then
                                                        b=(R<=T);
                                                    else
                                                        if v[35]~=v[11]then
                                                         else
                                                            v[23],v[32]=-(130<=178),(v[19]);
                                                        end;
                                                        b=(R>=T);
                                                    end;
                                                end;
                                                if b then
                                                    p[I[z]+3.0]=R;
                                                    z=(l[z]);
                                                end;
                                            else
                                                z=m[z];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if not(g<7)then
                                    if g~=8 then
                                        (p)[2.0]=(Q[C[z]]);
                                        z+=1.0;
                                        (p)[3.0]=(p[1.0]);
                                        z+=1.0;
                                        p[2.0]=p[2.0](p[3.0]);
                                        S=(2.0);
                                        z+=1.0;
                                        if p[2.0]~=G[z]then
                                         else
                                            z=(l[z]);
                                        end;
                                    else
                                        if v[51]==v[27]then
                                         else
                                            p[2.0]=(t[I[z]]);
                                            z+=1.0;
                                            (p)[3.0]=(C[z]);
                                            z+=1.0;
                                            (p[2.0])(p[3.0]);
                                            S=(1.0);
                                            z+=1.0;
                                            (p)[2.0]=Q[C[z]];
                                            z+=1.0;
                                        end;
                                        (p)[2.0]=(p[2.0][G[z]]);
                                        z+=1.0;
                                        (p)[3.0]=(C[z]);
                                        z+=1.0;
                                        (p[2.0])(p[3.0]);
                                        S=(1.0);
                                        z+=1.0;
                                        z=(m[z]);
                                    end;
                                else
                                    if v[33]~=B then
                                     else
                                        if v[47]^v[30]then
                                            return-219;
                                        end;
                                    end;
                                    if v[32]~=v[41]then
                                        (p)[2.0]=t[I[z]];
                                        z+=1.0;
                                        (p)[2.0]=(#p[2.0]);
                                        z+=1.0;
                                        (p)[3.0]=Q[C[z]];
                                    end;
                                    z+=1.0;
                                    if v[30]~=v[23]then
                                        p[3.0]=p[3.0][G[z]];
                                        z+=1.0;
                                        p[4.0]=t[l[z]];
                                    end;
                                    z+=1.0;
                                    if v[46]~=v[41]then
                                     else
                                        return v[46];
                                    end;
                                    if v[50]==v[19]then
                                     else
                                        (p)[4.0]=(#p[4.0]);
                                        z+=1.0;
                                        p[3.0]=p[3.0](p[4.0]);
                                        S=(3.0);
                                        z+=1.0;
                                        (p)[4.0]=(C[z]);
                                        z+=1.0;
                                        (p)[5.0]=(t[l[z]]);
                                        z+=1.0;
                                        p[5.0]=#p[5.0];
                                        z+=1.0;
                                        (p)[6.0]=C[z];
                                        z+=1.0;
                                    end;
                                    a=({[4]=a,[2]=d,[3]=T,[1]=R});
                                    d=(p[6.0]);
                                    T=(p[5.0]);
                                    R=(p[4.0]-d);
                                    z=m[z];
                                end;
                            end;
                        else
                            if not(g<3)then
                                if g>=4 then
                                    if g==5 then
                                        if v[45]~=v[19]then
                                            R=a[1];
                                            T=a[3];
                                            d=(a[2]);
                                            a=a[4];
                                        end;
                                    else
                                        if v[20]==B then
                                         else
                                            p[8.0]=(Q[C[z]]);
                                            z+=1.0;
                                            (p)[8.0]=p[8.0][G[z]];
                                            z+=1.0;
                                            (p)[9.0]=t[I[z]];
                                            z+=1.0;
                                        end;
                                        b=p[9.0];
                                        if v[51]==v[19]then
                                            return;
                                        end;
                                        if v[33]==v[17]then
                                            if not(50)then
                                             else
                                                z=(v[33]);
                                                (v)[20]=(v[36]);
                                            end;
                                            B=(12);
                                        end;
                                        if v[50]==v[17]then
                                         else
                                            p[10.0]=(b);
                                            (p)[9.0]=(b[C[z]]);
                                            z+=1.0;
                                            (p)[11.0]=(p[7.0]);
                                            z+=1.0;
                                            (p)[9.0]=p[9.0](p[10.0],p[11.0]);
                                            S=9.0;
                                            z+=1.0;
                                            p[10.0]=(t[l[z]]);
                                            z+=1.0;
                                            b=(p[10.0]);
                                            (p)[11.0]=b;
                                            (p)[10.0]=(b[Y[z]]);
                                            z+=1.0;
                                        end;
                                        p[12.0]=p[7.0]-Y[z];
                                        z+=1.0;
                                        (p)[12.0]=p[12.0]%p[2.0];
                                        z+=1.0;
                                        (p)[12.0]=p[12.0]+Y[z];
                                        z+=1.0;
                                        p[10.0]=p[10.0](p[11.0],p[12.0]);
                                        S=(10.0);
                                        z+=1.0;
                                        (p)[9.0]=p[9.0]+p[10.0];
                                        z+=1.0;
                                        p[9.0]=p[9.0]%C[z];
                                        z+=1.0;
                                        (p)[8.0]=p[8.0](p[9.0]);
                                        S=(8.0);
                                        z+=1.0;
                                        (p[3.0])[p[7.0]]=p[8.0];
                                        z+=1.0;
                                        z=(m[z]);
                                    end;
                                else
                                    p[2.0]=(Q[C[z]]);
                                    z+=1.0;
                                    p[3.0]=p[1.0];
                                    z+=1.0;
                                    (p)[4.0]=(C[z]);
                                    z+=1.0;
                                    (p)[2.0]=p[2.0](p[3.0],p[4.0]);
                                    S=(2.0);
                                    z+=1.0;
                                    if not p[2.0]then
                                        z=(l[z]);
                                    end;
                                end;
                            else
                                if g<1 then
                                    p[4.0]=C[z];
                                    z+=1.0;
                                    p[5.0]=(C[z]);
                                    z+=1.0;
                                    (p)[6.0]=C[z];
                                    z+=1.0;
                                    a=({[4]=a,[2]=d,[3]=T,[1]=R});
                                    d=(p[6.0]);
                                    T=p[5.0];
                                    R=p[4.0]-d;
                                    z=(m[z]);
                                else
                                    if v[11]==v[41]then
                                        if not(59+v[39])then
                                         else
                                            return;
                                        end;
                                        while v[38]do
                                            return v[37];
                                        end;
                                    else
                                        if g~=2 then
                                            b=({...});
                                            for v=1.0,m[z],1 do
                                                p[v]=(b[v]);
                                            end;
                                        else
                                            if p[I[z]]==Y[z]then
                                             else
                                                z=(l[z]);
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                        z+=1.0;
                    until false;
                end);
            end;
        end;
        return c;
    end;
    if not(not _[23720])then
        E=_[23720];
    else
        E=-1635966414+((e.P1((e.P1((e.e1((e.P1(_[28411],_[438],_[31622]))))+_[1354],e.h[4],e.h[7])),_[10585]))-_[10319]);
        (_)[23720]=E;
    end;
    return E;
end,y1=function(e,E)
    (E[19])[7]=E[28];
    (E[19])[15]=(E[47]);
    (E[19])[17]=e.h;
    (E[19])[10]=E[52];
end,OY=function(e,E,_,v,p,t,g,z,C,q,m,Y)
    m=(nil);
    z=nil;
    C=(nil);
    Y=(nil);
    E=(nil);
    v=(2);
    while true do
        if v==2.0 then
            Y,z,v,C,m=e:TY(p,q,Y,z,v,m,C,t);
            continue;
        else
            if v==121.0 then
                E=e:dY(E,Y,t);
                break;
            end;
        end;
    end;
    (g)[_]=(E);
    return E,m,C,v,Y,z;
end,k=function(e)
    local E=e[0];
    return function(e)
        if Unloaded or not Cfg then
            return;
        end;
        local _=tick();
        if Cfg.ThemeRainbow and(_-themeRainbowState.lastUpdate)>=themeRainbowState.interval then
            themeRainbowState.lastUpdate=_;
            local v=(_*themeRainbowState.speed)%1;
            if themeRainbowState.lastHue==nil or math.abs(v-themeRainbowState.lastHue)>=0.01 then
                themeRainbowState.lastHue=v;
                local p=Color3.fromHSV(v,0.9,1);
                Cfg.ThemeColor=p;
                applyThemeCore(p);
            end;
        end;
        local v=hudState.runtime;
        hudState.updateRuntimeMaintenance(_,v);
        hudState.updateRuntimeFps(v,e);
        hudState.updateEspCadence(_,v);
        hudState.updateTeammateOverlayCadence(_,v);
        hudState.updateInventoryViewerCadence(_,v);
        hudState.updateVisibilityHudCadence(_,v);
        hudState.updateCrosshairAndAimFrame(_);
        hudState.enforceLighting();
        local e,p=hudState.updateMovementFrame();
        local t=hudState.updateHealthEffects(_,v,p);
        hudState.updateMainHudFrame(_,v,e,p,t);
        hudState.updateMapFrame(_,v,e);
        if _-(chestEspLastFrameCall or 0)>=0.05 then
            chestEspLastFrameCall=_;
            pcall(E[1][E[3]]);
        end;
        hudState.updateSystemBarFrame(_,v);
    end;
end,h={57234,644515982,781704306,154628483,3734003372,286364787,1756737423,367269438,2069201383},A1=function(e,e,E,_)
    _=(E[31][e]);
    return _;
end,n1=function(e,E,_,v,p,t,g,z)
    if z<211.0 then
        p=e:A1(g,t,p);elseif z>211.0 then
        e:v1(E,_,p);
        return E,46166,p;
    else
        if not(z<302.0 and z>120.0)then
         else
            E=(#p);
            (p)[E+1.0]=(v);
        end;
    end;
    return E,nil,p;
end,Y=function(e,E,_)
    _=(-644515925+(e.G1((e.e1(E[6222]+E[31074]-e.h[4]))+E[31074]<=E[10585]and _ or e.h[2],E[740],_)));
    (E)[3485]=(_);
    return _;
end,l1=function(e,E,_,v)
    (E[19])[24.0]=e.G1;
    E[19][19.0]=e.Ke;
    if not(not v[29807])then
        _=(v[29807]);
    else
        _=e:Y1(_,v);
    end;
    return _;
end,dY=function(e,e,E,_)
    e=((_-E)/8);
    return e;
end,r=function(e,e,E)
    e=(E[12888]);
    return e;
end,pY=function(e,e)
    e[9]=(e[9]+4.0);
end,mY=function(e,e,E,_)
    E=e[42](_);
    return E;
end,GY=function(e,e,E)
    (e)[E+3.0]=(5.0);
end,X=function(e,E,_,v,p)
    (_)[5]=(E.create);
    if not(not v[5099])then
        p=(v[5099]);
    else
        p=e:t(p,v);
    end;
    return p;
end,g=function()
    return function(e)
        if Unloaded or not Cfg then
            return;
        end;
        hudState.updateFreeCam(e);
    end;
end,PY=function(e,e,E)
    e=#E;
    return e;
end,x1=bit32.rrotate,t=function(e,E,_)
    E=(-5990351187+((e.P1((e.G1((e.G1((e.c1(e.h[1],(E))),e.h[4]))-E,e.h[7])),E))+e.h[9]));
    (_)[5099]=E;
    return E;
end,w1=function(e,E,_)
    for v=1.0,#_[2],3.0 do
        e:_1(_,E,v);
    end;
end,L="rea\100\z \x758",e=function(e,e)
    local E;
    for _=12,128,116 do
        if _==12 then
            E=e[12](w,e[9]);
        else
            if _==128 then
                (e)[9]=e[9]+2.0;
            end;
        end;
    end;
    return E;
end,_1=function(e,e,E,_)
    (e[2][_])[e[2][_+1.0]]=(E[e[2][_+2.0]]);
end,q='r\ze\u{0061}d\u{0066}\x364',z1=function(e)
end,UY=function(e,E)
    (E)[43]=(function()
        local _,v,p,t,g=0.0,1.0,1;
        repeat
            _,t,v,p,g=e:LY(E,v,p,_);
            if t~=-2 then
             else
                return g;
            end;
        until false;
    end);
end,f=string.char,W=function(e,E,_,v)
    v={};
    E[1]=e.I;
    E[2]=e.o;
    E[3]=unpack;
    E[4]=(getfenv);
    _=buffer;
    E[5]=(nil);
    return _,v;
end,Y1=function(e,E,_)
    E=154628653+(E-_[19979]-_[12888]+_[438]-_[4567]-e.h[4]+_[6121]);
    _[29807]=E;
    return E;
end,ZY=function(e,e)
    e[9]=e[9]+4.0;
end,l=function(e,E,_)
    E=-1995695270+((e.x1((e.x1((e.c1(e.h[8],(_[6222])))-_[31074],(_[740])))+_[5099],(_[6222])))-e.h[6]);
    (_)[12888]=(E);
    return E;
end,c1=bit32.lrotate,i1=function(e,e,E)
    E=e[19979];
    return E;
end,yY=function(e,e,E,_)
    (_)[E+2.0]=(e);
end,BY=function(e,e,E,_)
    _=e[45]();
    E=e[45]();
    return _,E;
end,rY=function(e,e)
    for E=49,127,42 do
        if E<91.0 then
            (e)[32]=168~=178<=98/9;
            continue;
        else
            if not(E>49.0)then
             else
                return-2,8<154 and 201*53;
            end;
        end;
    end;
    return nil;
end,KY=function(e,e,E,_)
    e=_[13](w,_[9]);
    _[9]=(_[9]+4.0);
    E=(30);
    return e,E;
end,Z1=function(e,e,E,_)
    (_)[E]=(e);
end,aY=function(e,e,E,_)
    _=10;
    if not(E>=e[17])then
     else
        return-2,_,E-e[41];
    end;
    return nil,_;
end,S1=function(e,E,_,v,p)
    local t,g;
    if v[30]==v[38]then
        v[23],v[28]=246,E;elseif v[17]==v[37]then
        local z=39;
        repeat
            t,z,g=e:f1(z,v);
            if t==26873 then
                continue;
            else
                if t~=-2 then
                 else
                    return-2,p,g;
                end;
            end;
        until false;
    else
        if not(_<=99.0)then
            for g=14,191,111 do
                t,p=e:q1(g,v,_,E,p);
                if t==59811 then
                    break;
                end;
            end;
        else
            p=-v[33]();
        end;
    end;
    return nil,p;
end,H1=function(e,e,E,_,v)
    if not(v)then
        (_[31])[E]=(e);
    else
        _[31][E]={e,(_[20](e))};
    end;
end,hY=function(e,E)
    local _,v,p,t;
    for g=8,303,86 do
        p,_,t,v=e:bY(t,E,p,g);
        if _==12545 then
            continue;
        else
            if _~=-2 then
             else
                return-2,v;
            end;
        end;
    end;
    return nil;
end,gY=function(e,E,_)
    _[52]=(-57245+(e.P1((e.ne((e.G1(_[6222]))-_[1354]<_[13345]and _[438]or _[31074]))+e.h[1],_[5099],_[8421])));
    E=-4294967056+(e.P1((e.G1(_[16140]~=E and _[4567]or _[12888]))-_[5099]-_[5099]-_[11359],_[28411]));
    (_)[6121]=E;
    return E;
end,w=coroutine.yield,o1=function(e)
    return;
end,u1=function(e,e,E,_,v)
    (v)[E]=_;
    e=55;
    return e;
end,o=nil,k1=function(e,E,_,v,p,t,g,z,C,q,m,Y,l,I,G,c,S,Q,T,R)
    local b;
    b=nil;
    local d;
    if I==22.0 then
        l=(q-z)/8;
        I=(125);
        return l,4962,I;
    else
        if I==42.0 then
            if E==1 then
                b,d=e:sY(T,Q,t,G);
                if b~=-2 then
                 else
                    return l,-2,I,d;
                end;elseif E==4 then
                c[t]=t+Q;elseif G[52]==_ then
                return l,-1,I;elseif E==3 then
                e:lY(c,G,t,Q,E);
            else
                if E==2 then
                    (c)[t]=(Q);
                else
                    if G[39]==l then
                        b,d=e:rY(G);
                        if b==-2 then
                            return l,-2,I,d;
                        end;
                    else
                        if E==7 then
                            if G[22]then
                                local E,q=(G[31][Q]);
                                for d=29,375,112 do
                                    if d>29.0 then
                                        b=e:MY(_,E,G,d,q,S,t);
                                        if b~=3996 then
                                         else
                                            break;
                                        end;
                                    else
                                        q=e:PY(q,E);
                                        continue;
                                    end;
                                end;
                                if G[27]~=G[33]then
                                    e:GY(E,q);
                                end;
                            else
                                (T)[t]=G[31][Q];
                            end;
                        end;
                    end;
                end;
            end;
            return l,11492,I;
        else
            if I==125.0 then
                I=e:cY(Q,t,I,c);
                return l,4962,I;
            else
                if I==55.0 then
                    (m)[t]=C;
                    if _==3 then
                        local E=88;
                        while true do
                            if not(E<=87.0)then
                                if G[51]~=G[41]then
                                 else
                                    e:eY();
                                    return l,-1,I;
                                end;
                                E=87;
                            else
                                R[t]=(t-v);
                                break;
                            end;
                        end;
                    else
                        if _==4 then
                            R[t]=(t+v);
                        else
                            if _==7 then
                                if not(G[22])then
                                    if Q==G[27]then
                                     else
                                        (g)[t]=G[31][v];
                                    end;
                                else
                                    local E,C,q=111;
                                    while true do
                                        if E==4.0 then
                                            C[q+2.0]=(t);
                                            C[q+3.0]=(4.0);
                                            break;elseif E==111.0 then
                                            C=G[31][v];
                                            E=2;
                                            continue;elseif E==2.0 then
                                            E,q=e:xY(E,C,q);
                                            continue;
                                        else
                                            if E~=121.0 then
                                             else
                                                E=4;
                                                C[q+1.0]=(S);
                                                continue;
                                            end;
                                        end;
                                    end;
                                end;elseif _==2 then
                                e:Z1(v,t,R);
                            else
                                if _~=1 then
                                 else
                                    local E;
                                    for _=3,49,4 do
                                        if _<=7.0 then
                                            if _~=3.0 then
                                                G[2][E+1.0]=(g);
                                            else
                                                E=(#G[2]);
                                                continue;
                                            end;
                                        else
                                            if _~=11.0 then
                                                (G[2])[E+3.0]=v;
                                                break;
                                            else
                                                G[2][E+2.0]=(t);
                                                continue;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    if z==4 then
                        p[t]=(t+l);elseif z==7 then
                        if not(G[22])then
                            (Y)[t]=(G[31][l]);
                        else
                            local E,_;
                            for v=120,395,91 do
                                _,b,E=e:n1(_,t,S,E,G,l,v);
                                if b~=46166 then
                                 else
                                    break;
                                end;
                            end;
                            E[_+3.0]=(7.0);
                        end;elseif z==1 then
                        local E;
                        for _=41,392,122 do
                            if _<163.0 then
                                E=(#G[2]);elseif _>163.0 then
                                (G[2])[E+3.0]=l;
                                break;
                            else
                                if not(_<285.0 and _>41.0)then
                                 else
                                    e:K1(t,E,G,Y);
                                    continue;
                                end;
                            end;
                        end;elseif z==3 then
                        e:g1(p,l,t);
                    else
                        if z==2 then
                            p[t]=(l);
                        end;
                    end;
                    I=(42);
                else
                    if I~=56.0 then
                     else
                        I=e:u1(I,t,l,p);
                    end;
                end;
            end;
        end;
    end;
    return l,nil,I;
end,F1=function(e,E,_,v)
    _[19][23.0]=e.P1;
    if not(not v[19979])then
        E=e:i1(v,E);
    else
        E=21+(e.Ae((e.P1((e.G1(v[15536]-v[26204]-v[740])),e.h[1],E))>=v[23808]and v[438]or v[6119],v[3634]));
        v[19979]=(E);
    end;
    return E;
end,WY=function(e,E,_,v,p,t,g)
    (v)[8]=p;
    for z=1.0,E,1 do
        v=_[43]();
        if not(_[24][v])then
            local E,C=v/4.0;
            for q=80,158,39 do
                C=e:QY(_,C,p,q,z,v,E);
            end;
        else
            if _[52]==_[32]then
             else
                (p)[z]=(_[24][v]);
            end;
        end;
    end;
    t=nil;
    g=nil;
    return t,g;
end,IY=function(e,e,E,_,v,p)
    if not(v>50.0)then
        _=E[33]();
        return 37913,e,_,p;
    else
        if v==58.0 then
            e*=128.0;
            return 40738,e,_,p;
        else
            p+=((_>127.0 and _-128.0 or _)*e);
            return 37913,e,_,p;
        end;
    end;
    return nil,e,_,p;
end,D1=function(e,E,_,v,p,t)
    local g,z;
    if t>31.0 then
     else
        if not(t<77.0)then
         else
            if _[45]==_[8]then
                while _[53]do
                    return-2,v,(e:V1());
                end;elseif _[41]==_[19]then
                e:p1(_);
            else
                if not(E>107.0)then
                    for t=17,125,108 do
                        if t~=125.0 then
                            g,v,z=e:S1(p,E,_,v);
                            if g==-2 then
                                return-2,v,z;
                            end;
                        else
                            e:z1();
                        end;
                    end;
                else
                    if not(E>136.0)then
                        v=_[38]();
                    else
                        if E~=141.0 then
                            v=_[39]();
                        else
                            v=_[36]();
                        end;
                    end;
                end;
            end;
            return 37066,v;
        end;
    end;
    return nil,v;
end,g1=function(e,e,E,_)
    (e)[_]=(_-E);
end,H=coroutine.wrap,Q=unpack,qY=function(e,e,E,_,v)
    if e==40 then
        _[9]=(_[9]+E);
        return 16117;
    else
        if e==80 then
            return-2,v;
        end;
    end;
    return nil;
end,B1=function(e,E,_)
    _=-25165764+(e.c1((e.e1(((E[23808]+E[6222]>e.h[2]and E[28915]or E[6119])>E[23808]and E[4567]or E[6121])-E[17237])),(E[10319])));
    E[13338]=(_);
    return _;
end,HY=function(e,e,E,_,v)
    if e>30.0 then
        E=v[5](_);
        v[18](E,0.0,w,v[9],_);
        v[9]=v[9]+_;
    else
        if e<82.0 then
            _=v[43]();
            return 51303,E,_;
        end;
    end;
    return nil,E,_;
end,K1=function(w,w,e,E,_)
    (E[2])[e+1.0]=(_);
    (E[2])[e+2.0]=w;
end,Q1=function(w,e,E,_,v,p)
    local t;
    E=111;
    while true do
        E,t,v=w:N1(v,_,p,E,e);
        if t==16497 then
            break;
        else
            if t~=32474 then
             else
                continue;
            end;
        end;
    end;
    return E,v,v;
end,P=function(w,e,E,_)
    if not(e<121.0)then
        w:M(E);
        return 14695,e;
    else
        e=w:y(E,_,e);
    end;
    return nil,e;
end,CY=function(w,e,E,_,v,p)
    E=(nil);
    v=(nil);
    e=nil;
    _=(nil);
    for t=105,195,8 do
        if t==105 then
            E=p[45]();
            continue;elseif t==121 then
            e,_=w:BY(p,_,e);
            break;
        else
            if t==113 then
                v=p[45]();
                continue;
            end;
        end;
    end;
    return v,E,_,e;
end,U='r\x65a\100\105\049\54',m=function(w,e,E,_,v)
    (_)[6]=(nil);
    (_)[7]=(nil);
    _[8]=nil;
    e=30;
    repeat
        if e>0.0 and e<101.0 then
            e=w:X(v,_,E,e);
            continue;elseif e<30.0 then
            (_)[7]=(v[w.U]);
            (_)[8]=(4.294967296E9);
            break;
        else
            if not(e>30.0)then
             else
                (_)[6]=v[w.L];
                if not E[6222]then
                    e=(-1+(w.e1(w.h[4]+w.h[6]-w.h[5]-w.h[7]-w.h[7]>=w.h[4]and E[5099]or w.h[2])));
                    E[6222]=(e);
                else
                    e=E[6222];
                end;
            end;
        end;
    until false;
    return e;
end,c=function(w,w)
    return w;
end,p="readf\051\z2",j1=function(w,e,E,_,v,p,t,g)
    local z;
    z=nil;
    local C;
    _=nil;
    E=(123);
    repeat
        if E>0.0 and E<95.0 then
            e=v[43]()-38888;
            E=(101);elseif E>95.0 and E<123.0 then
            _=v[42](e);
            E=(0);
            continue;elseif E>101.0 then
            for q=1.0,g,1 do
                local m,Y,l=126;
                repeat
                    if m>18.0 and m<69.0 then
                        m=18;elseif m<126.0 and m>69.0 then
                        m=(63);
                        if l<=73.0 then
                            z,Y,C=w:a1(v,Y,l);
                            if z==-1 then
                                return-1,e,t,E,_;
                            else
                                if z~=-2 then
                                 else
                                    return-2,e,t,E,_,C;
                                end;
                            end;
                        else
                            for I=31,77,46 do
                                z,Y,C=w:D1(l,v,Y,g,I);
                                if z==37066 then
                                    continue;
                                else
                                    if z==-2 then
                                        return-2,e,t,E,_,C;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if m<63.0 then
                            w:H1(Y,q,v,p);
                            break;elseif m>96.0 then
                            m=(69);
                            Y=w.o;
                            continue;
                        else
                            if m<96.0 and m>63.0 then
                                l=v[33]();
                                m=(96);
                                continue;
                            end;
                        end;
                    end;
                until false;
            end;
            E=(30);
        else
            if E<30.0 then
                v[2]=v[42](e*3.0);
                E=95;
                for p=1.0,e do
                    (_)[p]=v[53]();
                end;
            else
                if E<101.0 and E>30.0 then
                    w:w1(_,v);
                    break;
                end;
            end;
        end;
    until false;
    t=(nil);
    return nil,e,t,E,_;
end,eY=function(w)
    return;
end,_='rea\100\115t\u{0072}i\u{6E}g',vY=function(w,e)
    local E,_;
    for v=86,100,13 do
        E,_=w:AY(e,v,_);
        if E~=45246 then
         else
            break;
        end;
    end;
    return _;
end,d1=function(w,e,E,_,v,p,t)
    if t<=60.0 then
        if not(t>17.0)then
            E=v();
            if not(not p[13338])then
                t=(p[13338]);
            else
                t=w:B1(p,t);
            end;
            return t,E,37471,e;
        else
            if _[41]==_[19]then
                if not(-_[45])then
                 else
                    w:X1(e,_,v);
                end;
            end;
            if not(not p[29873])then
                t=w:m1(p,t);
            else
                p[26204]=-3734003228+(w.Ze((w.P1((w.e1(p[11779]-p[8421]))+p[12888]+w.h[5],p[31622])),(p[6222])));
                t=(-4294967100+(w.Ke((w.P1((w.e1((w.ve(p[3485]-w.h[2],(p[52])))))~=p[10319]and p[5099]or w.h[6],p[52],p[3634])))));
                (p)[29873]=t;
            end;
            return t,E,37471,e;
        end;
    else
        if not(t>107.0)then
            _[19][29.0]=w.ue;
            return t,E,15410,e;
        else
            e=function(...)
                local v;
                if _[37]~=_[41]then
                    v=w:C1(...);
                    return w.Q(v);
                end;
            end;
            if not p[6119]then
                t=(-781761613+((w.G1((w.P1((w.G1(p[10585],p[28915],w.h[3])),p[17237],p[17237]))))-p[10585]+p[7469]+w.h[1]));
                (p)[6119]=(t);
            else
                t=w:T1(p,t);
            end;
            return t,E,37471,e;
        end;
    end;
    return t,E,nil,e;
end,ne=bit32.countlz,Ze=bit32.rshift,N=bit32,E=function(w,e,E,_)
    e[26]=(nil);
    _=7;
    while true do
        if _==81.0 then
            e[25]=w.S;
            if not(not E[4567])then
                _=E[4567];
            else
                (E)[1354]=(86+(w.e1(((w.Ae(w.h[2]+E[3485],w.h[6]))<=w.h[4]and E[15536]or E[15536])+w.h[2]+w.h[7])));
                (E)[13345]=(2124006864+((w.G1((w.x1((w.ve(E[6222],(E[31074]))),(E[31074])))))-w.h[8]-E[6222]-w.h[7]));
                _=(-286364582+(w.P1((w.G1((w.ne(w.h[8]+E[17237]))-E[740],w.h[8],E[3485]))==_ and w.h[8]or w.h[6],_)));
                (E)[4567]=_;
            end;
            continue;elseif _==7.0 then
            (e)[23]=function(v,p,t)
                if e[20]==e[11]then
                    e[17],e[17]=157,e[8];
                    while e[21]do
                        return 109;
                    end;
                end;
                p=p or 1.0;
                v=v or#t;
                if(v-p+1.0)>7997.0 then
                    return e[21](t,p,v);
                else
                    return e[3](t,p,v);
                end;
            end;
            if not(not E[3485])then
                _=E[3485];
            else
                _=w:Y(E,_);
            end;
            continue;elseif _==124.0 then
            (e)[26]=w.z;
            break;
        else
            if _==58.0 then
                (e)[24]=(nil);
                if not E[12888]then
                    _=w:l(_,E);
                else
                    _=w:r(_,E);
                end;
                continue;
            end;
        end;
    end;
    (e)[27]=({});
    (e)[28]=(function(...)
        return(...)[...];
    end);
    (e)[29]=(nil);
    (e)[30]=nil;
    _=(111);
    return _;
end,j=false,h1=function(w,e)
    e[53]=function()
        local E,_,v,p,t;
        t,v,p=w:jY(t,v,e,p);
        local g,z;
        g,z=w:WY(p,e,v,t,g,z);
        p=nil;
        E,z,g,p,_=w:b1(v,g,z,p,e);
        if E==-2 then
            return _;
        else
            if E~=-1 then
             else
                return;
            end;
        end;
        p=124;
        repeat
            if p~=43.0 then
                (v)[11]=e[43]();
                p=43;
            else
                return v;
            end;
        until false;
    end;
end,QY=function(w,e,E,_,v,p,t,g)
    if v==80 then
        E=w:NY(E,g,t);elseif v==119 then
        if e[27]==e[38]then
         else
            e[24][t]=(E);
        end;
    else
        if v==158 then
            _[p]=(E);
        end;
    end;
    return E;
end,sY=function(w,e,E,_,v)
    local p,t,g=(#v[2]);
    if v[17]==v[21]then
        t,g=w:FY(v);
        if t==-2 then
            return-2,g;
        end;
    end;
    for w=123,281,120 do
        if w~=123.0 then
            (v[2])[p+2.0]=(_);
            (v[2])[p+3.0]=(E);
            break;
        else
            (v[2])[p+1.0]=(e);
        end;
    end;
    return nil;
end,L1=function(w,e,E,_)
    local v=(102);
    while true do
        if v>13.0 then
            v=(13);
            if not(_>17.0)then
                E=e[46]();
            else
                if e[39]==e[32]then
                    w:o1();
                    return-1,E;elseif e[36]==e[17]then
                    return-2,E,e[47];
                else
                    if _==18.0 then
                        E=(true);
                    else
                        E=e[33]();
                    end;
                end;
            end;
        else
            if v<102.0 then
                break;
            end;
        end;
    end;
    return nil,E;
end}):Z();