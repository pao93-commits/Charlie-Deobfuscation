return setmetatable({UI=function(Q,a,x,z)
    local E,F,N,u,Z,o,_,h,O,R,j,M=Q:J();
    local k,L,P,W,C,y,q,d,f,t,g,i,G,J=F,N,a,x,z,u,Z,o,_,h,O,R,j,M;
    while E do
        if k<=14 then
            if k<=6 then
                if k<=2 then
                    k,C,f,t=Q:m(i,t,f,k,q,g,y,C);
                else
                    k,L,P,W,C,d,f=Q:Q(d,y,P,W,G,f,k,g,t,q,L,C);
                end;elseif k<=10 then
                k,L,W,f,t,g,i,G=Q:nf(g,L,W,y,d,C,J,G,f,i,q,t,k);
            else
                k,C,d,f=Q:Zf(C,k,g,q,d,y,f);
            end;elseif k<=22 then
            if k<=18 then
                _,O,Z,o,R=Q:Gf(g,C,k,L,i);
                if _==2 then
                    k,L,C,i=O,Z,o,R;elseif _==1 then
                    return P,W;
                end;
            else
                k,C,q,d,f=Q:Hf(t,i,y,q,C,k,d,f);
            end;elseif k<=26 then
            k,C,y,q,d=Q:Wf(t,d,P,g,q,W,y,f,k,C);
        else
            k,q,d,f,J=Q:af(q,J,C,k,L,f,d,g);
        end;
    end;
end,[77]=typeof,[58]=buffer.readi32,Ff=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O,R)
    if a<=25 then
        local j=Q[66](h,2+o);
        return 128>j and 46 or 168,z,j,F;elseif a<=26 then
        local a=Q[66](h,2+o);
        return 128>a and 10 or 59,z,E,a;
    else
        x(u,R,(Z(_,O,N)));
        local a,x=1,(h+O*z)%256;
        Q[64](Q.oI,a,(Q[70](Q[66](F,a+o),N,x)));
        return 45,Q[72](Q.oI,E),E,F;
    end;
end,[53]=buffer.fromstring,TI=function(Q,a,x,z,E,F,N,u,...)
    if x<=11 then
        local x=N[1];
        Q.n=...;
        local Z,o=Q.n,Q[124];
        local _=Q[66](Z,o);
        return 128>_ and 23 or 12,x,Z,o,{},_,u;
    else
        local x=Q[66](E,F+1);
        return 128>x and 27 or 6,N,E,F,a,z,x;
    end;
end,Y=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O,R,j,M,k,L,P)
    if O<=107 then
        if O<=106 then
            E[F]=P;
            return 61,E,z,j,F;
        else
            return 128>F and 5 or 38,E,z,j,F;
        end;elseif O<=108 then
        local W,C=128*(j-128),F-128;
        local y=16384*k+(W+C);
        return 72,E,3+z,y,F;elseif O<=109 then
        if z then
            return 133,E,j,j,F;
        else
            return 145,E,z,j,F;
        end;
    else
        local O={};
        P[-2]=F;
        o[-2]=M;
        j[-2]=E;
        Z[-2]=u;
        P[-1]=O;
        o[-1]=O;
        j[-1]=O;
        Z[-1]=O;
        Q[127](P,k);
        Q[127](o,k);
        Q[127](j,k);
        Q[127](Z,k);
        return 133,x,z,j,(Q[N](Q,R,o,M,_,nil,L,P,a,E,h,F,u,j,Z));
    end;
end,SI=function(Q,a,x,z)
    local E=Q[18];
    E();
    for Q,F in a,x,z do
        E(true,Q,F);
    end;
end,[51]=bit32.band,CI=function(Q,a,x,z,E,F,N,u,Z)
    if F<=9 then
        local F=Q[66](N,3+z);
        local Q,N,o,_=(u-128)*16384,2097152*(Z-128),a-128,128*(F%128);
        local a=(F-F%128)*2097152+(o+N)+(_+Q);
        return 33,z+4,E,a;
    else
        local Q,a,F=x[3],x[4],x[5];
        local N,Z=Q+a,a<=0;
        a,Q=N>=F,N<=F;
        F=Z and a or not Z and Q;
        x[3]=N;
        if F then
            return 3,z,N,u;
        else
            return 11,z,E,u;
        end;
    end;
end,ef=function(Q,a,x,z,E,F,N,u,Z,o,_)
    if z<=70 then
        local h,O=(x-128)*128+(F-128+16384*N),3+Z;
        return 110,o,E,h,x;elseif z<=71 then
        local z,h=Q[22],Q[81](F,u+o);
        z(a,u,(Q[70](_,Q.OI[x],h)));
        return 194,o,E,N,Q.KI[x];
    else
        local Q,a=(E-128)*128,Z-128;
        local z=x*16384+(a+Q);
        return 117,o+3,z,N,x;
    end;
end,[90]=xpcall,v={},df=function(Q,a,x,z,E,F,N,u,Z,o)
    if z<=35 then
        if z<=34 then
            local _=Q[66](x,a+3);
            local h,O,R,j=16384*(E-128),2097152*(N-128),u-128,_%128*128;
            local E,u=2097152*(_-_%128)+(R+h+j+O),4+a;
            return 110,o,F,Z,a,E;
        else
            return 23,o[5],F,Z,a,x;
        end;elseif z<=36 then
        return 45,o[4],F,Z,Z,x;
    else
        local z=1+Z;
        local E=Q[66](N,z);
        return 128>E and 115 or 164,o,z,E,a,x;
    end;
end,[67]=bit32.bor,[15]=coroutine.running,[102]=UDim2.new,[25]=coroutine.create,rI=function(Q,Q,a,x,z,E,F,N,u)
    if E<=190 then
        if E<=189 then
            local Z=N+(z-128)*128;
            return 195,2+u,Z,F;
        else
            local N=128*(z-128);
            local Z=a-128+(16384*x+N);
            return 122,3+u,Z,F;
        end;elseif E<=191 then
        local a,E,N=Q[4],Q[1],Q[5];
        local Z,o=a+E,E<=0;
        E,a=Z>=N,Z<=N;
        N=o and E or not o and a;
        Q[4]=Z;
        if N then
            return 78,u,z,Z;
        else
            return 138,u,z,F;
        end;
    else
        return x>170 and 136 or 14,u,z,F;
    end;
end,t=function(Q,a,x,z,E,F,N,u)
    if F<=60 then
        local F=Q[66](x,E+3);
        local Q,x,Z,o=16384*(z-128),(u-128)*2097152,N-128,F%128*128;
        local N=2097152*(F-F%128)+(Z+Q)+(x+o);
        return 9,4+E,N;
    else
        local Q,x,F=a[2],a[1],a[4];
        local N,u=Q+x,x<=0;
        x,Q=N>=F,N<=F;
        F=u and x or not u and Q;
        a[2]=N;
        if F then
            return 102,E,N;
        else
            return 78,E,z;
        end;
    end;
end,[18]=coroutine.yield,[83]=buffer.writei8,lf=function(Q,a,x,z,E,F,N,u,Z,o)
    if u<=117 then
        if u<=115 then
            return 116,F,1+N,o,E;elseif u<=116 then
            return 45,F,N,o,(Q[122](o,Q[66](Z,N),1+N));
        else
            local Z,_,_=Q[66](x,N),1+N,Q[62](o);
            Q[28](_,0,Z);
            return 45,F,N,o,_;
        end;elseif u<=118 then
        local Z=F[1];
        o[E]=a;
        return 141,Z,N,o,E;elseif u<=119 then
        local u;
        E[x],u=Q[81](z,a),a+4;
        return 97,F,N,u,E;
    else
        return 31,F,N,1,E;
    end;
end,[107]=string.rep,[104]=rawget,H=function(Q,...)
    (...)[...]=nil;
end,jf=function(Q,a,x,z,E,F,N,u,Z,o)
    if Z<=31 then
        local _,h=Q[122](F),1+0;
        return 97,{o,1-h,F+0,h,nil},F,_,a,u;elseif Z<=32 then
        local Z,_,h=o[5],z(N),F+E;
        local z=Q[66](a,h);
        if 128<=z then
            return 91,Z,_,h,a,z;
        else
            return 133,Z,_,h,z,u;
        end;
    else
        return 81,o,F,x,a,u+1;
    end;
end,cf=function(Q,a,x,z,E,F,N,u,Z,o,_,h)
    if _<=111 then
        if _<=109 then
            local O=z+128*(Z-128);
            return 142,F,N,o,2+x,O;elseif _<=110 then
            local z=1+0;
            return 16,{nil,F,1-z,h+0,z},N,0,x,Z;
        else
            return 45,F[2],N,o,x,Z;
        end;elseif _<=112 then
        local z=Q[66](E,2);
        return 128<=z and 198 or 162,F,N,z,x,Z;elseif _<=113 then
        return 200,F,1+N,o,x,Z;
    else
        local z,E,_,_,h=1+u,(231+o)%256,0,Q[22],Q.oI;
        local u=Q[81](a,0+z);
        _(h,0,(Q[70](3890735079,Q.OI[E],u)));
        z=Q.KI[E];
        return 45,F,N,Q[58](Q.oI,x),x,Z;
    end;
end,Sf=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O,R)
    if E<=67 then
        local j=Q[66](Z,2+F);
        return j>=128 and 175 or 17,h,o,R,N,F,x,u,z,Z,_,O,j;elseif E<=68 then
        local E,F=0,h[5];
        local j,M=Q[66](F,o),o+1;
        if j<=125 then
            return 94,E,o,R,F,j,x,u,z,Z,_,O,a;
        else
            return 18,h,o,R,N,E,F,j,z,Z,_,O,a;
        end;
    else
        local a,x,z=o+1,253,155;
        local E,F=0,((41+R)%256*x+z)%256;
        return 105,h,a,41,N,x,z,E,F,Q[64],Q.oI,Q[66](N,a+E),Q[70];
    end;
end,ff=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O,R)
    if z<=103 then
        local j=Q[66](o,1+O);
        return j>=128 and 58 or 151,N,O,_,j;elseif z<=104 then
        local z=1+O;
        local j=Q[66](o,z);
        return j<128 and 148 or 89,z,j,_,R;
    else
        u(F,x,(h(_,Z,a)));
        local x,z=1,(E+a*R)%256;
        Q[64](Q.oI,x,(Q[70](Q[66](o,x+O),_,z)));
        return 45,N,O,Q[7](Q.oI,N),R;
    end;
end,Jf=function(Q,a,x,z,E,F,N,u)
    if E<=138 then
        if E<=137 then
            local Z,o=Q[122](3*u),1+0;
            local _=1-o;
            return 87,{o,u+0,nil,_,x},Z,a;
        else
            return 16,x[2],u,a;
        end;elseif E<=139 then
        local E,Z=u-1,1+0;
        return 21,{x,nil,Z,F-Z,E+0},u,a;
    else
        local a=Q[66](N,z+2);
        return a>=128 and 165 or 108,x,u,a;
    end;
end,D=function(Q,a,x,z,E,F,N,u,Z)
    if a<=26 then
        if a<=25 then
            local o=Q[66](F,2+N);
            return 128<=o and 130 or 6,N,z,E,o,u;
        else
            local o=Q[66](F,N+1);
            return o>=128 and 86 or 103,N,z,E,x,o;
        end;elseif a<=27 then
        local o=128*(x-128)+Z;
        return 22,N+2,z,E,o,u;elseif a<=28 then
        local a=Q[66](F,z+2);
        return 128>a and 159 or 123,N,z,a,x,u;
    else
        local a=Q[66](F,1);
        return a<128 and 104 or 141,N,a,E,x,u;
    end;
end,tI=function(Q,a,x,z,E,F,N,u,Z,o)
    if z<=14 then
        if z<=13 then
            o[E]=x;
            return 1,7,u,a,Z;
        else
            return 1,15,u,a,Z+1;
        end;elseif z<=15 then
        local x=Q[62](E);
        Q[75](x,0,a,Z,E);
        local a=E+Z;
        F[o]=x;
        Q[124]=a;
        return 1,16,u,Q:UI(F,N,198)(3832696890,Q.v,3394738213),Z;elseif z<=16 then
        return 2;
    else
        local Q=1+0;
        return 1,10,{u,nil,0-Q,Q,255+0},253,155;
    end;
end,[99]=Rect.new,e=function(Q,a,x,z,E,F,N,u,Z,o,_)
    if _<=93 then
        local h=Q[66](o,N+2);
        return h>=128 and 73 or 90,Z,z,h,u,a;elseif _<=94 then
        local N=u-30928;
        local _,h,O=Q[122](N),Q[122](N),1+0;
        local R=1-O;
        return 136,{N+0,O,R,Z,nil},z,x,_,h;
    else
        local N=Q[66](o,3+z);
        local Q,o,_,h=16384*(x-128),(F-128)*2097152,E-128,128*(N%128);
        local x=2097152*(N-N%128)+(_+Q+o)+h;
        return 115,Z,z+4,x,u,a;
    end;
end,[66]=buffer.readu8,[75]=buffer.copy,[31]=buffer.writei16,ZI=function(Q,a,x,z,E,F,N,u,Z,o)
    if a<=151 then
        if a<=150 then
            local _=Q[66](Z,z);
            return _>=128 and 90 or 147,N,u,x,_;
        else
            local Z=128*(u-128)+z;
            return 144,N+2,Z,x,E;
        end;elseif a<=152 then
        return 79==z and 80 or 104,N,u,x,E;
    else
        local a=Q[66](F,2+o);
        return a<128 and 158 or 86,N,u,a,E;
    end;
end,V=function(Q)
    return true,1,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,aI=function(Q,a,x,z,E,F,N,u,Z)
    if a<=167 then
        local o=Q[66](Z,E+2);
        return o>=128 and 48 or 190,E,u,o;elseif a<=168 then
        local a,Z,o,_=Q[66](z,E+3),16384*(u-128),2097152*(F-128),x-128;
        local Q=a%128*128+2097152*(a-a%128)+_+(o+Z);
        return 166,4+E,Q,N;
    else
        return x==96 and 50 or 4,E,u,N;
    end;
end,N=function(Q,a,x,z,E,F,N,u,Z,o,_)
    if E<=82 then
        if E<=81 then
            local h=Q[66](u,1+a);
            return 128<=h and 19 or 18,a,o,h,Z;
        else
            local h,O=(Z-128)*128,N-128;
            local N=z*16384+h+O;
            return 137,3+a,o,_,N;
        end;elseif E<=83 then
        local z=x+(o-128)*128;
        return 9,2+a,z,_,Z;elseif E<=84 then
        local x=Q[66](u,a);
        return x<128 and 8 or 125,a,o,x,Z;
    else
        return 58,1+F,o,_,Z;
    end;
end,k=function(Q,a,x,z,E,F,N,u)
    if a<=160 then
        local Z=u+128*(E-128);
        return 94,2+x,z,Z;elseif a<=161 then
        local a=Q[66](N,x);
        return 128<=a and 99 or 37,x,a,E;
    else
        return 0,1+F,z,E;
    end;
end,[14]=coroutine.close,E=function(Q,a,x,z,E,F,N)
    if N<=45 then
        local N=Q[66](a,1+x);
        return 128>N and 154 or 34,x,N,z;
    else
        local Q=E+(z-128)*128;
        return 23,x+2,F,Q;
    end;
end,Pf=function(Q,a,x,z,E,F,N,u)
    if E<=64 then
        local Z,o,o=u+1,0,(253*((216+z)%256)+155)%256;
        Q[64](Q.oI,0,(Q[70](o,216,(Q[66](F,0+Z)))));
        return 45,u,Q[66](Q.oI,N),a;elseif E<=65 then
        local Q,E,F=x[4],x[1],x[3];
        local N,Z=Q+E,E<=0;
        E,Q=N>=F,N<=F;
        F=Z and E or not Z and Q;
        x[4]=N;
        if F then
            return 187,u,z,N;
        else
            return 51,u,z,a;
        end;
    else
        local Q,E,F=x[3],x[2],x[1];
        local N,Z=Q+E,E<=0;
        Q,E=N>=F,N<=F;
        F=Z and Q or not Z and E;
        x[3]=N;
        if F then
            return 127,N,z,a;
        else
            return 197,u,z,a;
        end;
    end;
end,pI=function(Q,a,x,z)
    local E,F,N=1,x,z;
    while true do
        if E<=0 then
            return 1,F;
        else
            x=F[-2][N];
            z=Q:YI(a[2][x],a[1],x,F[-1]);
            F[N]=z;
            E,F=0,z;
        end;
    end;
    return 0;
end,[38]=bit32.countlz,[23]=buffer.writestring,P=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O)
    if E<=87 then
        if E<=86 then
            local R=Q[66](_,a+2);
            return R<128 and 16 or 92,Z,_,h,a,o,R;
        else
            local R=Q[66](_,3+a);
            local j,M,k,L=(F-128)*16384,2097152*(x-128),O-128,R%128*128;
            return 110,Z,(R-R%128)*2097152+k+L+M+j,h,a+4,o,N;
        end;elseif E<=88 then
        return 97,Z[5],_,h,a,o,N;elseif E<=89 then
        local x=Q[66](_,a+1);
        return x>=128 and 21 or 27,Z,_,h,a,x,N;
    else
        local Q,x=128*(h-128),a-128;
        return 0,Z,_,Q+z*16384+x,3+u,o,N;
    end;
end,[91]=string.match,tf=function(Q,a,x,z,E,F,N,u,Z)
    if a<=47 then
        local a=x[1];
        E[-2]=F;
        return 45,a,F,u;
    else
        local a=Q[66](N,3+F);
        local Q,E,N,o,_=(u-128)*16384,2097152*(Z-128),z-128,128*(a%128),a%128;
        local z=(a-_)*2097152;
        _=Q+E+(z+o+N);
        return 122,x,4+F,_;
    end;
end,Wf=function(Q,a,x,z,E,F,N,u,Z,o,_)
    if o<=24 then
        if o<=23 then
            local h,O=(x-128)*128,Z-128;
            local R=h+a*16384+O;
            return 7,_,u,F+3,R;
        else
            local h=Q[66](E,3+_);
            local E,O,R,j=(x-128)*16384,(Z-128)*2097152,a-128,h%128*128;
            local a=R+(h-h%128)*2097152+j+(E+O);
            return 12,4+_,u,F,a;
        end;elseif o<=25 then
        return 12,_+1,u,F,x;
    else
        local a,x=z[6][N],z[5];
        local z=a+1;
        a=Q[66](x,z);
        return a<128 and 19 or 8,_,x,z,a;
    end;
end,rf=function(Q,a,x,z,E,F,N,u)
    if u<=12 then
        local Z=Q[66](x,F+1);
        return Z>=128 and 2 or 56,N,a,Z;elseif u<=13 then
        return 195,1+N,a,E;
    else
        local x,u,Z=1+z,(98+a)%256,0;
        Q[22](Q.oI,0,(Q[70](Q[81](E,x+0),1650614882,Q.OI[u])));
        x=Q.KI[u];
        return 45,N,Q[81](Q.oI,F),E;
    end;
end,hf=function(Q,Q,a,x,z,E,F,N,u)
    if a<=15 then
        local Z=z+128*(x-128);
        return 177,F+2,Z,Q;elseif a<=16 then
        local a,z,Z=E[3],E[5],E[4];
        local o,_=a+z,z<=0;
        a,z=o>=Z,o<=Z;
        Z=_ and a or not _ and z;
        E[3]=o;
        if Z then
            return 173,o,x,Q;
        else
            return 111,F,x,Q;
        end;
    else
        local a,z,E=(Q-128)*128,u-128,N*16384;
        local Q=z+a+E;
        return 142,3+F,x,Q;
    end;
end,Tf=function(Q,a,x,z,E,F,N,u,Z)
    if z<=44 then
        local o,_=3*(E-1),Q[66](x,a);
        return 2,_<128 and 178 or 93,u,N,o,_;elseif z<=45 then
        return 1;
    else
        local Q=(N-128)*128;
        local x=Z-128+16384*a+Q;
        return 2,166,3+u,x,E,F;
    end;
end,[125]=buffer.writef32,w=function(Q,Q,a,x,z,E,F,N)
    if z<=133 then
        if z<=132 then
            return 2,79,1+Q,E;
        else
            return 1;
        end;elseif z<=134 then
        F[x]=a;
        return 2,96,Q,E;elseif z<=135 then
        return 2,106,1+Q,E;
    else
        local a,x,z=N[3],N[2],N[1];
        local F,u=a+x,x<=0;
        x,a=F>=z,F<=z;
        z=u and x or not u and a;
        N[3]=F;
        if z then
            return 2,152,Q,F;
        else
            return 2,144,Q,E;
        end;
    end;
end,[7]=buffer.readu16,[93]=unpack,x=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O)
    if x<=153 then
        if x<=152 then
            local R=Q[66](N,u);
            return R<128 and 80 or 138,F,u,a,O,R;
        else
            return 0,(F-128)*128+u,2+h,a,O,Z;
        end;elseif x<=154 then
        local Q=(O-128)*128+o;
        return 112,F,2+u,a,Q,Z;elseif x<=155 then
        local Q=128*(a-128)+O;
        return 106,F,u+2,Q,O,Z;
    else
        _[z]=E-E%1;
        return 100,F,u,a,O,Z;
    end;
end,Zf=function(Q,a,x,z,E,F,N,u)
    if x<=12 then
        if x<=11 then
            local Z,o=Q[66](z,a),1+a;
            Q[28](N,F+E,Z,u);
            return 17,a,F,u;
        else
            local E=Q[66](z,a);
            return E>=128 and 9 or 16,a,F,E;
        end;elseif x<=13 then
        local Q=u+128*(F-128);
        return 12,a+2,Q,u;
    else
        return 12,3+a,F,u;
    end;
end,gI=function(Q,a,x,z,E,F,N,u,Z,o)
    if F<=186 then
        local _,h,O,O,R=1+a,(80+N)%256,0,Q[22],Q.oI;
        local a=Q[81](x,_+0);
        O(R,0,(Q[70](1347440720,Q.OI[h],a)));
        O=Q.KI[h];
        return 45,(Q[57](Q.oI,Z));elseif F<=187 then
        local a,F=Q[22],Q[81](x,Z+z);
        a(o,z,(Q[70](Q.OI[N],F,u)));
        return 65,Q.KI[N];
    else
        local a,x=Q[22],Q[81](E,z+Z);
        a(o,z,(Q[70](u,Q.OI[N],x)));
        return 149,Q.KI[N];
    end;
end,Gf=function(Q,a,x,z,E,F)
    if z<=16 then
        if z<=15 then
            local N=Q[66](a,x+2);
            return 2,128>N and 21 or 1,E,x,N;
        else
            return 2,11,E,1+x,F;
        end;elseif z<=17 then
        return 1;
    else
        return 2,6,E[4],x,F;
    end;
end,[20]=Color3.new,m=function(Q,a,x,z,E,F,N,u,Z)
    if E<=0 then
        local o=Q[66](u,2+F);
        return o>=128 and 20 or 23,Z,z,o;elseif E<=1 then
        local E=Q[66](N,Z+3);
        local F,u,o,_,h=16384*(z-128),(x-128)*2097152,a-128,128*(E%128),E%128;
        local a=(E-h)*2097152;
        h=F+(u+(o+_))+a;
        return 11,Z+4,h,x;
    else
        local a=Q[66](N,2+Z);
        return a<128 and 22 or 24,Z,z,a;
    end;
end,AI=function(Q,a,x,z,E,F,N,u,Z)
    if z<=28 then
        if z<=27 then
            local o=E+128*(Z-128);
            return 20,2+N,o,u,x,F;
        else
            return 33,N+1,Z,u,x,F;
        end;elseif z<=29 then
        local E,o=(u-128)*128,x-128;
        local _=E+F*16384+o;
        return 15,N+3,Z,_,x,F;elseif z<=30 then
        local z=Q[66](a,N+1);
        return 128<=z and 31 or 8,N,Z,u,z,F;
    else
        local z=Q[66](a,N+2);
        return 128<=z and 4 or 29,N,Z,u,x,z;
    end;
end,[79]=ipairs,[98]=function(Q,a,a,a)
    return function(a,x,x)
        local x=a[1];
        local z=a[2];
        return function(a,E,F)
            local N,u=6;
            local Z,o,_,h,O,R,j,M,k,L,P,W=a,E,F;
            while true do
                E=nil;
                if N<=14 then
                    if N<=6 then
                        if N<=2 then
                            if N<=0 then
                                N,_=28,_+1;elseif N<=1 then
                                F,a=97,147;
                                E=(_+o)%256;
                                local C,y,q=Q[62](R),_*16843009,R-R%4;
                                local d,f=q-1,4+0;
                                local t={0-f,u,d+0,f,nil};
                                N,u,o,j,M,k,L,P=8,t,E,F,a,C,y,q;
                            else
                                local a=Q[66](k,_);
                                N,j=a<128 and 0 or 19,a;
                            end;elseif N<=4 then
                            if N<=3 then
                                local a=Q[66](k,_+2);
                                N,M=a<128 and 18 or 23,a;
                            else
                                N,R,O=1,(R-128)*128+(j-128)+M*16384,O+3;
                            end;elseif N<=5 then
                            N,O=1,O+1;
                        else
                            local a,F=Z[6][o],Z[5];
                            local C=a+1;
                            a=Q[66](F,C);
                            N,h,O,R=a<128 and 5 or 16,F,C,a;
                        end;elseif N<=10 then
                        if N<=8 then
                            if N<=7 then
                                E=(j*o+M)%256;
                                Q[64](k,R,(Q[70](Q[66](h,O+R),_,E)));
                                N,o=25,E;
                            else
                                local a,F,C=u[1],u[4],u[3];
                                local y,q=a+F,F<=0;
                                F,a=y>=C,y<=C;
                                C=q and F or not q and a;
                                u[1]=y;
                                if C then
                                    N,W=27,y;
                                else
                                    N=13;
                                end;
                            end;elseif N<=9 then
                            N,j=17,(j-128)*128+M;
                        else
                            N,R,_=2,(R-128)*128+j,_+2;
                        end;elseif N<=12 then
                        if N<=11 then
                            return Z,o;
                        else
                            local a=Q[66](h,O+2);
                            N,M=a<128 and 4 or 21,a;
                        end;elseif N<=13 then
                        local a=u[2];
                        N,u=24,a;
                    else
                        N,R,O=1,(R-128)*128+j,O+2;
                    end;elseif N<=22 then
                    if N<=18 then
                        if N<=16 then
                            if N<=15 then
                                local a=u[3];
                                Z[7]=Q[112](Z);
                                local F,C,y=Q:NI(Z,k);
                                local q=Q[66](k,y);
                                N,u,Z,o,_,R=q<128 and 26 or 22,a,F,C,y,q;
                            else
                                local a=Q[66](h,O+1);
                                N,j=a<128 and 14 or 12,a;
                            end;elseif N<=17 then
                            N,_=28,_+2;
                        else
                            N,R,_=2,(R-128)*128+(j-128)+M*16384,_+3;
                        end;elseif N<=20 then
                        if N<=19 then
                            local a=Q[66](k,_+1);
                            N,M=a<128 and 9 or 30,a;
                        else
                            local a=Q[66](k,_+3);
                            N,j,_=28,(j-128)*16384+(M-128)*2097152+(L-128)+a%128*128+(a-a%128)*2097152,_+4;
                        end;elseif N<=21 then
                        local a=Q[66](h,O+3);
                        N,R,O=1,(R-128)*16384+(j-128)*2097152+(M-128)+a%128*128+(a-a%128)*2097152,O+4;
                    else
                        local a=Q[66](k,_+1);
                        N,j=a<128 and 10 or 3,a;
                    end;elseif N<=26 then
                    if N<=24 then
                        if N<=23 then
                            local a=Q[66](k,_+3);
                            N,R,_=2,(R-128)*16384+(j-128)*2097152+(M-128)+a%128*128+(a-a%128)*2097152,_+4;
                        else
                            local a,F=R-1,1+0;
                            local Z=P-F;
                            local P={a+0,nil,u,Z,F};
                            N,u=25,P;
                        end;elseif N<=25 then
                        local a,F,Z=u[4],u[5],u[1];
                        local P,C=a+F,F<=0;
                        a,F=P>=Z,P<=Z;
                        Z=C and a or not C and F;
                        u[4]=P;
                        if Z then
                            N,R=7,P;
                        else
                            N=15;
                        end;
                    else
                        N,_=2,_+1;
                    end;elseif N<=28 then
                    if N<=27 then
                        local a,F,u=Q[22],Q[81](h,O+W),x[4][x[6]][o];
                        a(k,W,(Q[70](F,u,L)));
                        E=z[4][z[6]][o];
                        N,o=8,E;
                    else
                        local a,x=Q[66](k,_),_+1;
                        Q[28](h,O+R,a,j);
                        N=11;
                    end;elseif N<=29 then
                    N,j,_=28,(j-128)*128+(M-128)+L*16384,_+3;
                else
                    local a=Q[66](k,_+2);
                    N,L=a<128 and 29 or 20,a;
                end;
            end;
        end;
    end;
end,K=function(Q,a,x,z,E,F,N,u,Z)
    if x<=102 then
        if x<=101 then
            local o=Q[66](Z,1+F);
            return o<128 and 91 or 28,o,F,a,N,z;
        else
            local o=Q[66](Z,E);
            return 128>o and 135 or 68,E,F,o,N,z;
        end;elseif x<=103 then
        local o=128*(z-128)+u;
        return 36,2+E,F,a,N,o;elseif x<=104 then
        return 11,128*(E-128)+F,2,a,N,z;
    else
        local x=Q[66](Z,2+E);
        return 128<=x and 7 or 12,E,F,a,x,z;
    end;
end,oI=buffer.create(16),[72]=buffer.readi16,MI=function(Q,a,x,z,E,F,N,u,Z)
    if x<=170 then
        local o;
        F[Z],o=Q[81](N,u),u+4;
        return 97,o,F;elseif x<=171 then
        return 197>=E and 135 or 201,u,F;
    else
        local Q,x=128*(F-128),a-128;
        local a=16384*z+x+Q;
        return 144,3+u,a;
    end;
end,vf=function(Q)
    return true,68,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,Q=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O)
    if u<=4 then
        if u<=3 then
            local R=(o+N*E)%256;
            Q[64](Z,a,(Q[70](Q[66](x,_+a),O,R)));
            return 29,h,z,R,O,a,N;
        else
            local x=(N-128)*128+o;
            return 11,h,z,E,2+O,a,x;
        end;elseif u<=5 then
        local x=h[3];
        z[7]=Q:eI(z);
        local u,o,_=Q:NI(z,Z);
        local R=Q[66](Z,_);
        return 128>R and 25 or 27,x,u,o,_,R,N;
    else
        local Q,x=a-1,1+0;
        return 29,{F-x,nil,h,Q+0,x},z,E,O,a,N;
    end;
end,Uf=function(Q,a,x,z,E,F,N,u,Z,o)
    if a<=93 then
        local _=Q[66](u,1+Z);
        return _>=128 and 140 or 15,N,F,_;elseif a<=94 then
        return 79>=Z and 102 or 203,N,F,x;
    else
        local a,u,Z,_=Q[66](o,N+3),16384*(F-128),2097152*(z-128),E-128;
        local Q=128*(a%128)+(u+(a-a%128)*2097152+(Z+_));
        return 116,N+4,Q,x;
    end;
end,z=function(Q,a,x,z,E,F,N,u,Z,o,_)
    if Z<=66 then
        if Z<=65 then
            local h=128*(_-128)+(z-128+16384*N);
            return 9,o,E+3,a,h,N,u,x;
        else
            return 100,o[2],x,a,_,N,E,x;
        end;elseif Z<=67 then
        local z=_+128*(a-128);
        return 72,o,2+E,z,_,N,u,x;elseif Z<=68 then
        local z=Q[66](F,E+1);
        return 128<=z and 146 or 155,o,E,a,_,z,u,x;
    else
        local x,z=Q[81](F,E),4+E;
        local E,Z,h,O=Q[81](F,z),4+z,u-u%1,1+0;
        return 96,{nil,o,h-O,O,x+0},x,a,_,N,E,Z;
    end;
end,[30]=Vector2.new,DI=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O,R)
    if N<=199 then
        local j=Q[66](R,F+2);
        if 128<=j then
            return 34,h,R,z,j,x,Z,O,E,o,a;
        else
            return 70,h,j,z,u,x,Z,O,E,o,a;
        end;elseif N<=200 then
        local N,j,M,k=Q[46],(78+F)%256,Q[62](_),_-_%4;
        local Q,F=k-1,4+0;
        return 194,{0-F,nil,F,Q+0,h},R,j,78,N,253,155,M,1313754702,k;
    else
        return u<=211 and 64 or 98,h,R,z,u,x,Z,O,E,o,a;
    end;
end,[21]=type,Vf=function(Q,a,x,z,E,F,N)
    if E<=3 then
        local u,Z=F-1,1+0;
        local o=a-Z;
        return 53,{u+0,nil,Z,o,N},z,F;elseif E<=4 then
        local a=F+1;
        local E=Q[66](x,a);
        return 128<=E and 145 or 154,N,a,E;
    else
        return 144,N,z,1+F;
    end;
end,[55]=buffer.readbits,b=function(Q,a,x,z,E,F,N,u)
    if E<=62 then
        return 112,x+1,u,a;elseif E<=63 then
        local E=Q[66](N,x+2);
        return E>=128 and 47 or 53,x,u,E;
    else
        local E=Q[66](N,x+3);
        local Q,N,Z,o,_=16384*(u-128),(F-128)*2097152,z-128,E%128*128,E%128;
        local z=(E-_)*2097152;
        _=Q+Z+(o+z+N);
        return 112,x+4,_,a;
    end;
end,_f=function(Q,a,x,z,E,F,N)
    if a<=57 then
        return 122,1+E,z,N;elseif a<=58 then
        local a=Q[66](F,2+z);
        return a<128 and 172 or 107,E,z,a;
    else
        local a,u,Z,o=Q[66](F,3+E),16384*(z-128),(x-128)*2097152,N-128;
        local Q=128*(a%128)+(2097152*(a-a%128)+Z+(u+o));
        return 195,4+E,Q,N;
    end;
end,[54]=function(Q,Q,Q,Q,Q,Q)
    return function(Q,Q,Q,a,a,a)
        local a=Q[1];
        local x=Q[2];
        return function()
            local Q=0;
            while true do
                if Q<=0 then
                    a[4][a[6]](x[4][x[6]]);
                    Q=1;
                else
                    return;
                end;
            end;
        end;
    end;
end,[114]=buffer.writeu16,[10]=bit32.countrz,uf=function(Q,a,x,z,E,F,N,u,Z,o,_)
    if x<=125 then
        if x<=124 then
            local h,O,O=N+1,0,(155+253*((110+_)%256))%256;
            Q[64](Q.oI,0,(Q[70](O,Q[66](u,h+0),110)));
            return 45,Z,N,225~=Q[66](Q.oI,Z);
        else
            local h,O=(N-128)*128,a-128;
            local a=E*16384+(h+O);
            return 184,Z+3,a,_;
        end;elseif x<=126 then
        local a,x,h,O=1+N,(206+_)%256,3469659854,0;
        local R,j,M=Q[22],Q.oI,Q[81](E,a+O);
        R(j,O,(Q[70](Q.OI[x],M,h)));
        return 49,a,x,h;
    else
        local a=(_*z+F)%256;
        Q[64](o,N,(Q[70](a,Q[66](E,Z+N),u)));
        return 66,Z,N,a;
    end;
end,If=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O,R)
    if R<=121 then
        Q[22](o,F,(Q[70](Q[81](u,F+h),Q.OI[a],Z)));
        return 8,z,Q.KI[a],u,_,x,o,Z,N;elseif R<=122 then
        local F,R,j=(242+a)%256,Q[62](O),O-O%4;
        local O,M=j-1,4+0;
        return 149,{M,0-M,nil,z,O+0},F,242,253,155,R,4076008178,j;
    else
        local F=(a*_+x)%256;
        Q[64](o,Z,(Q[70](E,F,(Q[66](u,h+Z)))));
        return 53,z,F,u,_,x,o,Z,N;
    end;
end,FI=function(Q,a,x,z,E,F,N,u)
    if N<=203 then
        if N<=202 then
            local Z=x[E];
            if Z then
                return 45,u,F,Z;
            else
                return 129,u,F,E;
            end;
        else
            return a>96 and 41 or 169,u,F,E;
        end;elseif N<=204 then
        local a,N,Z=z[4],z[2],z[1];
        local o,_=a+N,N<=0;
        a,N=o>=Z,o<=Z;
        Z=_ and a or not _ and N;
        z[4]=o;
        if Z then
            return 30,u,o,E;
        else
            return 156,u,F,E;
        end;
    else
        local a=1+F;
        local z=Q[66](x,a);
        return z>=128 and 11 or 76,a,z,E;
    end;
end,Of=function(Q,a,x,z,E,F,N)
    if x<=74 then
        if x<=73 then
            local u=Q[66](z,1+F);
            return 128<=u and 153 or 128,F,E,u,z;
        else
            local u=E+1;
            local Z=Q[66](z,u);
            return Z<128 and 57 or 77,u,Z,a,z;
        end;elseif x<=75 then
        local x=Q[66](N,F+2);
        return x>=128 and 20 or 125,F,E,a,x;
    else
        return 166,1+F,E,a,z;
    end;
end,l=function(Q,a,x,z,E,F,N,u,Z,o)
    if x<=143 then
        if x<=142 then
            local _=z+(a-128)*128;
            return 115,F,u,E+2,_,Z;
        else
            local z=Q[66](o,E);
            return z<128 and 20 or 49,F,u,E,z,Z;
        end;elseif x<=144 then
        return 117,F[4],u,E,a,Z;elseif x<=145 then
        local x=Q[66](o,N);
        return 128<=x and 17 or 162,F,x,E,a,Z;
    else
        local x=Q[66](o,2+E);
        return x>=128 and 31 or 57,F,u,E,a,x;
    end;
end,yI=function(Q,...)
    local a,x,z,E,F,N,u,Z,o,_,h,O=Q:RI();
    local R,j,M,k,L,P,W,C,y,q,d,f=x,z,Q[78](...),E,F,N,u,Z,o,_,h,O;
    while a do
        if R<=17 then
            if R<=8 then
                if R<=3 then
                    R,L,C,q,f=Q:jI(q,f,C,k,P,y,R,L);elseif R<=5 then
                    R,L,W,y=Q:dI(k,y,C,R,L,d,W,q);
                else
                    R,L,y=Q:EI(y,j,k,q,R,L);
                end;elseif R<=12 then
                if R<=10 then
                    R,L,P,C=Q:CI(q,j,L,P,R,k,C,y);
                else
                    Z=Q[78](Q:TI(P,R,W,k,L,j,C,Q:iI(M)));
                    _,F,z,h,E,o,x=Q:iI(Z);
                    R,j,k,L,P,W,C=_,F,z,h,E,o,x;
                end;
            else
                local a,x,z,E,F=Q:tI(k,q,R,y,P,C,j,L,W);
                if a==1 then
                    R,j,k,L=x,z,E,F;elseif a==2 then
                    return k;
                end;
            end;elseif R<=26 then
            if R<=21 then
                R,L,W,C,q=Q:bI(C,W,d,L,f,y,q,R,k);
            else
                R,L,W,C,y,q,d=Q:zI(k,C,y,L,f,W,R,P,d,q);
            end;elseif R<=31 then
            R,L,W,y,q,d=Q:AI(k,q,R,C,d,L,y,W);
        else
            R,j,L,W,y,q=Q:_I(R,W,k,P,j,L,y,q);
        end;
    end;
end,qf=function(Q,Q,a,x,z,E,F,N)
    if a<=131 then
        local u,Z=(F-128)*128,N-128;
        local o=16384*E+u+Z;
        return 116,x,3+Q,o;elseif a<=132 then
        local a,E=F-1,1+0;
        local u=z-E;
        return 204,{a+0,E,x,u,nil},Q,F;
    else
        local a=1+N;
        return 110,x,Q,F;
    end;
end,OI={},zI=function(Q,a,x,z,E,F,N,u,Z,o,_)
    if u<=23 then
        if u<=22 then
            local h,O=Q[66](a,E),1+E;
            Z[4]=h~=0;
            h=Q[66](a,O);
            return 128>h and 14 or 30,O,5,x,h,_,o;
        else
            return 20,1+E,N,x,z,_,o;
        end;elseif u<=24 then
        local Z=Q[66](a,E+1);
        return 128<=Z and 0 or 18,E,N,x,z,_,Z;elseif u<=25 then
        local u=Q[66](a,3+E);
        local Q,a,Z,h,O=(_-128)*16384,(o-128)*2097152,F-128,128*(u%128),u%128;
        local F=(u-O)*2097152;
        u=a+h+(Q+Z+F);
        return 13,E+4,N,x,z,u,o;
    else
        local Q=(x-128)*128+z;
        return 33,2+E,N,Q,z,_,o;
    end;
end,I=function(Q,a,x,z,E,F,N,u,Z)
    if x<=147 then
        local x=Q[66](N,E+3);
        local Q,N,o,_=16384*(Z-128),(F-128)*2097152,a-128,x%128*128;
        local a=2097152*(x-x%128)+(N+(Q+o))+_;
        return 94,E+4,u,a;
    else
        local Q=128*(u-128)+z;
        return 56,E+2,Q,Z;
    end;
end,[84]=bit32.rrotate,bI=function(Q,a,x,z,E,F,N,u,Z,o)
    if Z<=19 then
        if Z<=18 then
            local _=z+128*(u-128);
            return 13,E+2,x,a,_;
        else
            local _=(u-128)*128+(z-128+F*16384);
            return 13,3+E,x,a,_;
        end;elseif Z<=20 then
        local z,F=x-59536,Q[66](o,E);
        return 128<=F and 36 or 28,E,z,F,u;
    else
        local z=Q[66](o,E+3);
        local Q,F,Z,o=(x-128)*16384,(a-128)*2097152,N-128,128*(z%128);
        local x=Q+((z-z%128)*2097152+o+F)+Z;
        return 20,4+E,x,a,u;
    end;
end,pf=function(Q,a,x,z,E,F,N,u,Z,o)
    if F<=87 then
        if F<=86 then
            local _=Q[66](N,E+3);
            local h,O,R,j,M=(z-128)*16384,(x-128)*2097152,o-128,_%128*128,_%128;
            local o=2097152*(_-M);
            _=R+O+j+(h+o);
            return 200,4+E,_,Z,u,x,N;
        else
            local o,_,h=a[4],a[1],a[2];
            local O,R=o+_,_<=0;
            o,_=O>=h,O<=h;
            h=R and o or not R and _;
            a[4]=O;
            if h then
                return 44,E,z,Z,u,x,O;
            else
                return 35,E,z,Z,u,x,N;
            end;
        end;elseif F<=88 then
        local a=128*(x-128)+u;
        return 174,E,z,Z+2,a,x,N;
    else
        local a=Q[66](u,E+1);
        return a<128 and 28 or 75,E,z,Z,u,a,N;
    end;
end,_I=function(Q,a,x,z,E,F,N,u,Z)
    if a<=33 then
        if a<=32 then
            local o=Q[66](z,N);
            return o<128 and 34 or 24,F,N,x,u,o;
        else
            local o=Q[122](x);
            E[6]=o;
            local E=1+0;
            return 7,{nil,F,1-E,E,x+0},N,o,u,Z;
        end;elseif a<=34 then
        return 13,F,N+1,x,u,Z;elseif a<=35 then
        return 22,F[2],N,x,u,Z;
    else
        local a=Q[66](z,N+1);
        return 128>a and 26 or 1,F,N,x,a,Z;
    end;
end,u=function(Q,a,x,z,E,F,N,u)
    if u<=149 then
        local Z,o,_=N[3],N[4],N[1];
        local h,O=Z+o,o<=0;
        Z,o=h>=_,h<=_;
        _=O and Z or not O and o;
        N[3]=h;
        if _ then
            return 124,a,h,F;
        else
            return 43,a,x,F;
        end;elseif u<=150 then
        local u=Q[66](E,1+z);
        return 128>u and 160 or 50,a,x,u;
    else
        local Q,z,E=N[5],N[4],N[2];
        local u,Z=Q+z,z<=0;
        z,Q=u>=E,u<=E;
        E=Z and z or not Z and Q;
        N[5]=u;
        if E then
            return 14,u,x,F;
        else
            return 35,a,x,F;
        end;
    end;
end,h=function(Q,a,x,z,E,F,N,u,Z,o,_)
    if u<=16 then
        if u<=15 then
            return 94,z+1,o,a,N;
        else
            local h,O=128*(N-128),E-128;
            local E=h+(16384*Z+O);
            return 36,z+3,o,a,E;
        end;elseif u<=17 then
        local E=Q[66](F,1+_);
        return 128>E and 153 or 93,E,o,a,N;elseif u<=18 then
        local E=128*(o-128)+x;
        return 113,z+2,E,a,N;
    else
        local a=Q[66](F,z+2);
        return a<128 and 32 or 40,z,o,a,N;
    end;
end,[57]=buffer.readf32,Cf=function(Q,Q,a,x,z,E,F)
    if Q<=41 then
        return 98>=F and 101 or 7,a,x,z;elseif Q<=42 then
        local Q,N=(F-128)*128,E-128;
        local E=16384*z+Q+N;
        return 174,a,3+x,E;
    else
        return 176,a[4],x,z;
    end;
end,[47]=buffer.readi8,nI=function(Q,Q,a,x,z,E)
    if x<=147 then
        return 142,E,1+a,z;elseif x<=148 then
        return 184,1+E,a,z;
    else
        local x,F,N=Q[2],Q[1],Q[5];
        local u,Z=x+F,F<=0;
        x,F=u>=N,u<=N;
        N=Z and x or not Z and F;
        Q[2]=u;
        if N then
            return 188,E,a,u;
        else
            return 43,E,a,z;
        end;
    end;
end,KI={},[59]=table.concat,[46]=buffer.tostring,[13]=UDim.new,[24]=coroutine.resume,Nf=function(Q,a,x,z,E,F,N,u,Z,o)
    if u<=61 then
        if u<=60 then
            local _,h,O,R=Z[1],N(a),Q[107],z+x;
            local a=Q[66](F,R);
            if 128<=a then
                return 183,_,h,O,R,F,a;
            else
                return 96,_,h,O,R,a,o;
            end;
        else
            local a=Q[66](F,2+z);
            return 128>a and 72 or 130,Z,z,x,E,F,a;
        end;elseif u<=62 then
        return 45,Z,z,x,Q:UI(z,E,198),F,o;
    else
        local a,N=Q[122](F),1+0;
        local Q=1-N;
        return 39,{Z,F+0,N,Q,nil},z,x,E,F,a;
    end;
end,EI=function(Q,a,x,z,E,F,N)
    if F<=6 then
        local u=Q[66](z,2+N);
        return u<128 and 5 or 21,N,u;elseif F<=7 then
        local Q,z,F=x[3],x[4],x[5];
        local u,Z=Q+z,z<=0;
        Q,z=u>=F,u<=F;
        F=Z and Q or not Z and z;
        x[3]=u;
        if F then
            return 32,N,u;
        else
            return 35,N,a;
        end;
    else
        local Q=(a-128)*128+E;
        return 15,2+N,Q;
    end;
end,iI=function(Q,a)
    return Q[93](a,1,a.n);
end,J=function(Q)
    return true,26,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,Bf=function(Q,a,x,z,E,F,N,u,Z,o)
    if F<=0 then
        local _=(N-128)*128;
        return 81,a,Z-128+(u*16384+_),x,z,E+3,u;elseif F<=1 then
        local F,_,h,O=1+N,(x+231)%256,3890735079,0;
        local R,j,M=Q[22],Q.oI,Q[81](Z,F+O);
        R(j,O,(Q[70](Q.OI[_],h,M)));
        return 55,F,h,Q.KI[_],4,E,u;
    else
        local F=Q[66](o,2+E);
        return 128>F and 0 or 143,a,N,x,z,E,F;
    end;
end,p=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O,R,j)
    if E<=112 then
        if E<=111 then
            local M=Q[66](o,_+3);
            local k,L,P,W=16384*(x-128),(j-128)*2097152,N-128,M%128*128;
            local N=k+(2097152*(M-M%128)+L+(P+W));
            return 137,R,F,4+_,z,O,Z,N;
        else
            local N=Q[66](o,_);
            return 128>N and 71 or 24,R,F,_,z,O,N,x;
        end;elseif E<=113 then
        z[a]=h;
        return 151,R,F,_,z,O,Z,x;elseif E<=114 then
        local a=Q[66](o,u);
        return 128<=a and 101 or 85,R,a,_,z,O,Z,x;
    else
        local a,E,N=Q[122](z),Q[122](z),1+0;
        local Q=1-N;
        return 151,{R,z+0,nil,N,Q},F,_,a,E,Z,x;
    end;
end,[12]=function(Q,a,a,x,z,E,E,F,N,u,Z,o,_,h,O,R)
    local R,j,M,k,L,P,W,C,y,q,d,f,t,g,i,G,J,s=Q[122],Q[67],Q[70],Q[51],Q[36],Q[17],Q[66],Q[22],Q[81],Q[64],Q[78],Q[93],Q[116],Q[39],Q[42],Q[73],Q.SI,Q[118];
    return function(H,A,p,v)
        local v,b,r,X,D,S,U,l,B,w,K,n,Y,I,V,m,e,c=R,j,M,k,L,P,W,C,y,q,d,f,t,g,i,G,J,s;
        return function(...)
            local R,j,M,k,L,P,W,C,y,q,d,f;
            local t=v(Z);
            local Z,g,i,G,J,s,T,Q_;
            if E==106 then
                J,s,T,Q_=z,E,p,H;
                while true do
                    local a_=u[J];
                    if a_<39 then
                        if a_>=19 then
                            if a_>=29 then
                                if a_>=34 then
                                    if a_>=36 then
                                        if a_>=37 then
                                            if a_==38 then
                                                J=if x[J]<t[o[J]]then J else _[J];
                                            else
                                                t[o[J]]=A[x[J]];
                                            end;
                                        else
                                            f=_[J];
                                            t[f],t[f+1]=t[o[J]],t[x[J]];
                                        end;
                                    else
                                        if a_==35 then
                                            t[_[J]]=o[J]+t[x[J]];
                                        else
                                            t[o[J]]=t[x[J]][O[J]];
                                        end;
                                    end;
                                else
                                    if a_>=31 then
                                        if a_>=32 then
                                            if a_==33 then
                                                t[o[J]]=b(t[_[J]],t[x[J]]);
                                            else
                                                t[x[J]]=t[_[J]]%o[J];
                                            end;
                                        else
                                            t[x[J]]=r(t[o[J]],t[_[J]]);
                                        end;elseif a_==30 then
                                        t[_[J]]=r(F[J],a[J]);
                                    else
                                        t[x[J]](t[o[J]]);
                                    end;
                                end;
                            else
                                if a_<24 then
                                    if a_>=21 then
                                        if a_>=22 then
                                            if a_~=23 then
                                                t[x[J]]=X(t[_[J]],o[J]);
                                            else
                                                J=if t[o[J]]then _[J]else x[J];
                                            end;
                                        else
                                            t[o[J]]=A[x[J]][t[_[J]]];
                                        end;
                                    else
                                        if a_==20 then
                                            t[_[J]]=t[x[J]]~=o[J];
                                        else
                                            J=t[_[J]];
                                        end;
                                    end;
                                else
                                    if a_>=26 then
                                        if a_>=27 then
                                            if a_~=28 then
                                                s=_[J];
                                                J=o[J]+1;
                                                break;
                                            else
                                                f,M,R,L=r(T,X(D(T,14),262143),(X(D(T,28),15))),o[J],_[J],x[J];
                                                g=L<16384 and 7 or(L<2097152 and 14 or 21);
                                                Z,i=X(L,S(1,g)-1),D(L,g);
                                                x[J]=r(Z,53,(X(D(f,7),127)));
                                                o[J]=r(M,77,(X(f,127)));
                                                u[J]=r(i,81,(X(D(f,21),127)));
                                                _[J]=r(R,117,(X(D(f,14),127)));
                                                J-=1;
                                            end;
                                        else
                                            Q_=t[_[J]];
                                        end;
                                    else
                                        if a_==25 then
                                            local x_,z_,E_=o[J],r(x[J],(X(r(Q_,(X(D(Q_,29),7))),536870911))),N[6];
                                            local F_=r(E_[x_],99715046);
                                            E_[x_]=F_;
                                            x_,E_=N[5],F_+1;
                                            F_=U(x_,E_);
                                            local N_,u_;
                                            if F_<128 then
                                                N_,u_=F_,E_+1;
                                            else
                                                local Z_=U(x_,E_+1);
                                                if Z_<128 then
                                                    N_,u_=(F_-128)*128+Z_,E_+2;
                                                else
                                                    local o_=U(x_,E_+2);
                                                    if o_<128 then
                                                        N_,u_=(F_-128)*128+(Z_-128)+o_*16384,E_+3;
                                                    else
                                                        local __=U(x_,E_+3);
                                                        N_,u_=(F_-128)*16384+(Z_-128)*2097152+(o_-128)+__%128*128+(__-__%128)*2097152,E_+4;
                                                    end;
                                                end;
                                            end;
                                            F_,E_=z_*16843009,u_+N_;
                                            local Z_=E_-N_%4;
                                            for N_=u_,Z_-1,4 do
                                                l(x_,N_,(r(B(x_,N_),F_)));
                                            end;
                                            for F_=Z_,E_-1,1 do
                                                w(x_,F_,(r(U(x_,F_),z_)));
                                            end;
                                            o[J]=237;
                                            x[J]=11;
                                            _[J]=189;
                                            u[J]=44;
                                        else
                                            t[x[J]]=t[_[J]](t[o[J]]);
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if a_>=9 then
                                if a_<14 then
                                    if a_<11 then
                                        if a_==10 then
                                            t[o[J]]=t[_[J]]==x[J];
                                        else
                                            local x_,z_,E_=o[J],_[J],N[6];
                                            local F_=r(E_[x_],99715046);
                                            E_[x_]=F_;
                                            x_,E_=N[5],F_+1;
                                            F_=U(x_,E_);
                                            local N_,u_;
                                            if F_<128 then
                                                N_,u_=F_,E_+1;
                                            else
                                                local Z_=U(x_,E_+1);
                                                if Z_<128 then
                                                    N_,u_=(F_-128)*128+Z_,E_+2;
                                                else
                                                    local o_=U(x_,E_+2);
                                                    if o_<128 then
                                                        N_,u_=(F_-128)*128+(Z_-128)+o_*16384,E_+3;
                                                    else
                                                        local __=U(x_,E_+3);
                                                        N_,u_=(F_-128)*16384+(Z_-128)*2097152+(o_-128)+__%128*128+(__-__%128)*2097152,E_+4;
                                                    end;
                                                end;
                                            end;
                                            E_,F_=z_*16843009,u_+N_;
                                            local Z_=F_-N_%4;
                                            for N_=u_,Z_-1,4 do
                                                l(x_,N_,(r(B(x_,N_),E_)));
                                            end;
                                            for E_=Z_,F_-1,1 do
                                                w(x_,E_,(r(U(x_,E_),z_)));
                                            end;
                                            o[J]=17;
                                            _[J]=85;
                                            x[J]=190;
                                            u[J]=44;
                                        end;
                                    else
                                        if a_<12 then
                                            t[_[J]]=t[x[J]]//o[J];
                                        else
                                            if a_~=13 then
                                                t[o[J]]=t[x[J]]+t[_[J]];
                                            else
                                                f,M,R=x[J],_[J],o[J];
                                                L,g,Z=f+R-1,f+M,K(t[f](n(t,f+1,f+M)));
                                                Y(Z,1,R,f,t);
                                            end;
                                        end;
                                    end;
                                else
                                    if a_>=16 then
                                        if a_<17 then
                                            t[x[J]]=t[o[J]]-t[_[J]];
                                        else
                                            if a_==18 then
                                                M,f=(r(x[J],(X(r(Q_,(X(D(Q_,29),7))),536870911)))),o[J]+1;
                                                for x_=1,_[J],1 do
                                                    M=X(r(M,(S(M,13))),536870911);
                                                    M=r(M,(D(M,13)));
                                                    M=X(r(M,(S(M,14))),536870911);
                                                    o[f]=r(o[f],(X(D(M,0),127)));
                                                    x[f]=r(x[f],(X(D(M,7),127)));
                                                    _[f]=r(_[f],(X(D(M,14),127)));
                                                    u[f]=r(u[f],(X(D(M,21),127)));
                                                    f=f+1;
                                                end;
                                                u[J]=44;
                                            else
                                                t[_[J]]=S(t[o[J]],x[J]);
                                            end;
                                        end;
                                    else
                                        if a_~=15 then
                                            J=if t[_[J]]<x[J]then J else o[J];
                                        else
                                            f=o[J];
                                            t[f],t[f+1]=_[J],t[x[J]];
                                        end;
                                    end;
                                end;
                            else
                                if a_>=4 then
                                    if a_>=6 then
                                        if a_<7 then
                                            local x_,z_,E_=o[J],r(x[J],(X(r(T,(X(D(T,29),7))),536870911))),N[6];
                                            local F_=r(E_[x_],99715046);
                                            E_[x_]=F_;
                                            x_,E_=N[5],F_+1;
                                            F_=U(x_,E_);
                                            local N_,u_;
                                            if F_<128 then
                                                N_,u_=F_,E_+1;
                                            else
                                                local Z_=U(x_,E_+1);
                                                if Z_<128 then
                                                    N_,u_=(F_-128)*128+Z_,E_+2;
                                                else
                                                    local o_=U(x_,E_+2);
                                                    if o_<128 then
                                                        N_,u_=(F_-128)*128+(Z_-128)+o_*16384,E_+3;
                                                    else
                                                        local __=U(x_,E_+3);
                                                        N_,u_=(F_-128)*16384+(Z_-128)*2097152+(o_-128)+__%128*128+(__-__%128)*2097152,E_+4;
                                                    end;
                                                end;
                                            end;
                                            F_,E_=z_*16843009,u_+N_;
                                            local Z_=E_-N_%4;
                                            for N_=u_,Z_-1,4 do
                                                l(x_,N_,(r(B(x_,N_),F_)));
                                            end;
                                            for F_=Z_,E_-1,1 do
                                                w(x_,F_,(r(U(x_,F_),z_)));
                                            end;
                                            o[J]=215;
                                            x[J]=198;
                                            _[J]=182;
                                            u[J]=44;
                                        else
                                            if a_==8 then
                                                t[_[J]]=X(t[x[J]],F[J]);
                                            else
                                                J=if t[x[J]]then o[J]else _[J];
                                            end;
                                        end;
                                    else
                                        if a_==5 then
                                            f=A[o[J]];
                                            f[4][f[6]]=t[x[J]];
                                        else
                                            t[o[J]]=T;
                                        end;
                                    end;
                                else
                                    if a_>=2 then
                                        if a_==3 then
                                            local x_,z_,E_=x[J],t[o[J]],t[_[J]];
                                            local F_,N_=X(z_,4294967295),X(E_,4294967295);
                                            local E_,u_,Z_,o_=X(F_,65535),D(F_,16),X(N_,65535),D(N_,16);
                                            z_=X(E_*Z_+S(X(E_*o_+u_*Z_,65535),16),4294967295);
                                            F_=nil;
                                            repeat
                                                N_=z_%4294967296;
                                                if N_~=N_ then
                                                    F_=0;
                                                    break;
                                                end;
                                                F_=N_-N_%1;
                                            until true;
                                            t[x_]=F_;
                                        else
                                            t[o[J]]=t[x[J]][_[J]];
                                        end;
                                    else
                                        if a_~=1 then
                                            f,M,R=_[J],{...},x[J];
                                            Y(M,1,f-1,R,t);
                                            t[R+f-1]=K(I(f,...));
                                        else
                                            return;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if a_<58 then
                            if a_>=48 then
                                if a_<53 then
                                    if a_<50 then
                                        if a_==49 then
                                            T=t[x[J]];
                                        else
                                            t[_[J]]=t[o[J]]-x[J];
                                        end;
                                    else
                                        if a_>=51 then
                                            if a_~=52 then
                                                t[_[J]]=X(t[o[J]],t[x[J]]);
                                            else
                                                J=if t[x[J]]~=t[o[J]]then _[J]else J;
                                            end;
                                        else
                                            local I,x_,z_=_[J],t[x[J]];
                                            repeat
                                                local E_=x_%4294967296;
                                                if E_~=E_ then
                                                    z_=0;
                                                    break;
                                                end;
                                                z_=E_-E_%1;
                                            until true;
                                            t[I]=z_;
                                        end;
                                    end;
                                else
                                    if a_>=55 then
                                        if a_>=56 then
                                            if a_~=57 then
                                                t[x[J]]=t[_[J]]+o[J];
                                            else
                                                return F[J];
                                            end;
                                        else
                                            y,q,C,G=k[7],k[6],k[9],k[8];
                                            k=k[5];
                                        end;
                                    else
                                        if a_==54 then
                                            f=A[x[J]];
                                            t[_[J]]=f[4][f[6]];
                                        else
                                            J=o[J];
                                        end;
                                    end;
                                end;
                            else
                                if a_>=43 then
                                    if a_<45 then
                                        if a_==44 then
                                         else
                                            f,M={...},x[J];
                                            Y(f,1,_[J],M,t);
                                        end;
                                    else
                                        if a_<46 then
                                            t[x[J]]=t[_[J]];
                                        else
                                            if a_==47 then
                                                y+=C;
                                                f=if C<=0 then y>=q else y<=q;
                                                if f then
                                                    t[_[J]]=y;
                                                    J=x[J];
                                                else
                                                    J=o[J];
                                                end;
                                            else
                                                t[x[J]]=t[o[J]][t[_[J]]];
                                            end;
                                        end;
                                    end;
                                else
                                    if a_<41 then
                                        if a_==40 then
                                            f=x[J];
                                            M,R,L=t[f],t[f+1],t[f+2];
                                            t[f]=M(R,L);
                                        else
                                            J=if t[x[J]]<=_[J]then J else o[J];
                                        end;
                                    else
                                        if a_~=42 then
                                            J=if t[x[J]]~=o[J]then _[J]else J;
                                        else
                                            t[x[J]]=t[_[J]]%t[o[J]];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if a_>=68 then
                                if a_>=73 then
                                    if a_>=75 then
                                        if a_>=76 then
                                            if a_==77 then
                                                t[x[J]]=t[_[J]]//t[o[J]];
                                            else
                                                t[_[J]]=Q[x[J]];
                                            end;
                                        else
                                            f=A[o[J]];
                                            t[x[J]]=f[4][f[6]][t[_[J]]];
                                        end;
                                    else
                                        if a_==74 then
                                            k,f={[7]=y,[5]=k,[8]=G,[6]=q,[9]=C},_[J];
                                            C,q=t[f+2]+0,t[f+1]+0;
                                            y=t[f]-C;
                                            J=o[J];
                                        else
                                            t[_[J]]=b(t[o[J]],a[J]);
                                        end;
                                    end;
                                else
                                    if a_<70 then
                                        if a_~=69 then
                                            M,f=(r(x[J],(X(r(T,(X(D(T,29),7))),536870911)))),o[J]+1;
                                            for I=1,_[J],1 do
                                                M=X(r(M,(S(M,13))),536870911);
                                                M=r(M,(D(M,13)));
                                                M=X(r(M,(S(M,14))),536870911);
                                                o[f]=r(o[f],(X(D(M,0),127)));
                                                x[f]=r(x[f],(X(D(M,7),127)));
                                                _[f]=r(_[f],(X(D(M,14),127)));
                                                u[f]=r(u[f],(X(D(M,21),127)));
                                                f=f+1;
                                            end;
                                            u[J]=44;
                                        else
                                            t[_[J]]=x[J];
                                        end;
                                    else
                                        if a_>=71 then
                                            if a_~=72 then
                                                t[o[J]]=r(t[_[J]],a[J]);
                                            else
                                                M,f=o[J],_[J]+1;
                                                for I=1,x[J],1 do
                                                    M=X(r(M,(S(M,13))),536870911);
                                                    M=r(M,(D(M,13)));
                                                    M=X(r(M,(S(M,14))),536870911);
                                                    o[f]=r(o[f],(X(D(M,0),127)));
                                                    x[f]=r(x[f],(X(D(M,7),127)));
                                                    _[f]=r(_[f],(X(D(M,14),127)));
                                                    u[f]=r(u[f],(X(D(M,21),127)));
                                                    f=f+1;
                                                end;
                                                u[J]=44;
                                            end;
                                        else
                                            t[o[J]]=t[_[J]]*x[J];
                                        end;
                                    end;
                                end;
                            else
                                if a_<63 then
                                    if a_>=60 then
                                        if a_<61 then
                                            t[_[J]]=x[J]*t[o[J]];elseif a_~=62 then
                                            t[_[J]]();
                                        else
                                            t[x[J]]=t[o[J]]<_[J];
                                        end;elseif a_==59 then
                                        t[_[J]][t[o[J]]]=t[x[J]];
                                    else
                                        t[x[J]]=r(t[_[J]],o[J]);
                                    end;
                                else
                                    if a_>=65 then
                                        if a_<66 then
                                            f,M,R,L=o[J],r(T,X(D(T,14),262143),(X(D(T,28),15))),_[J],x[J];
                                            g=R<2097152 and 7 or 14;
                                            Z,i=X(R,S(1,g)-1),D(R,g);
                                            x[J]=r(L,90,(X(D(M,7),127)));
                                            _[J]=r(Z,17,(X(D(M,14),127)));
                                            u[J]=r(i,89,(X(D(M,21),127)));
                                            o[J]=r(f,116,(X(M,127)));
                                            J=J-1;
                                        else
                                            if a_~=67 then
                                                f,M=x[J],o[J];
                                                R={n=M-f+1};
                                                Y(t,f,M,1,R);
                                                t[_[J]]=R;
                                            else
                                                J=t[_[J]];
                                            end;
                                        end;
                                    else
                                        if a_~=64 then
                                            t[o[J]]=Q_;
                                        else
                                            t[_[J]]=t[o[J]]+a[J];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    J=J+1;
                end;
            else
                Q_,T,J,s=H,p,z,E;
            end;
            if s==111 then
                while true do
                    local z=_[J];
                    if z>=41 then
                        if z<62 then
                            if z<51 then
                                if z<46 then
                                    if z>=43 then
                                        if z>=44 then
                                            if z==45 then
                                                t[x[J]]=t[u[J]];
                                            else
                                                k,f={[7]=y,[5]=k,[8]=G,[6]=q,[9]=C},x[J];
                                                C,q=t[f+2]+0,t[f+1]+0;
                                                y=t[f]-C;
                                                J=u[J];
                                            end;
                                        else
                                            t[o[J]]=u;
                                        end;
                                    else
                                        if z~=42 then
                                            if j then
                                                for E in V,j,nil do
                                                    local H=j[E];
                                                    if H then
                                                        H[4]=H;
                                                        H[5]=t[E];
                                                        H[6]=5;
                                                        j[E]=nil;
                                                    end;
                                                end;
                                            end;
                                            if d then
                                                for E,H in V,d,nil do
                                                    local p=H[5];
                                                    if d then
                                                        H=d[E];
                                                        if H then
                                                            local I,a_=E+p-1,v(p);
                                                            Y(t,E,I,1,a_);
                                                            H[4]=a_;
                                                            H[6]=1;
                                                            d[E]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return t[o[J]];
                                        else
                                            f,M,R,L=o[J],r(T,X(D(T,14),262143),(X(D(T,28),15))),x[J],u[J];
                                            g=L<2097152 and 7 or 14;
                                            Z,i=D(L,g),X(L,S(1,g)-1);
                                            _[J]=r(Z,121,(X(D(M,21),127)));
                                            u[J]=r(i,63,(X(M,127)));
                                            o[J]=r(f,32,(X(D(M,14),127)));
                                            x[J]=r(R,103,(X(D(M,7),127)));
                                            J-=1;
                                        end;
                                    end;
                                else
                                    if z>=48 then
                                        if z<49 then
                                            t[u[J]]=t[o[J]]+a[J];elseif z~=50 then
                                            if j then
                                                for E in V,j,nil do
                                                    local H=j[E];
                                                    if H then
                                                        H[4]=H;
                                                        H[5]=t[E];
                                                        H[6]=5;
                                                        j[E]=nil;
                                                    end;
                                                end;
                                            end;
                                            if d then
                                                for E,H in V,d,nil do
                                                    local p=H[5];
                                                    if d then
                                                        H=d[E];
                                                        if H then
                                                            local I,a_=E+p-1,v(p);
                                                            Y(t,E,I,1,a_);
                                                            H[4]=a_;
                                                            H[6]=1;
                                                            d[E]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return h[J];
                                        else
                                            t[x[J]]=_;
                                        end;
                                    else
                                        if z~=47 then
                                         else
                                            f=A[x[J]];
                                            f[4][f[6]]=h[J];
                                        end;
                                    end;
                                end;
                            else
                                if z<56 then
                                    if z>=53 then
                                        if z>=54 then
                                            if z==55 then
                                                local E,H,p=o[J],t[x[J]],t[u[J]];
                                                local I,a_=X(H,4294967295),X(p,4294967295);
                                                local p,x_,z_,E_=X(I,65535),D(I,16),X(a_,65535),D(a_,16);
                                                H=X(p*z_+S(X(p*E_+x_*z_,65535),16),4294967295);
                                                I=nil;
                                                repeat
                                                    E_=H%4294967296;
                                                    if E_~=E_ then
                                                        I=0;
                                                        break;
                                                    end;
                                                    I=E_-E_%1;
                                                until true;
                                                t[E]=I;elseif j then
                                                local E=u[J];
                                                local H=j[E];
                                                if H then
                                                    H[4]=H;
                                                    H[5]=t[E];
                                                    H[6]=5;
                                                    j[E]=nil;
                                                end;
                                            end;
                                        else
                                            t[x[J]]=t[u[J]]*o[J];
                                        end;elseif z~=52 then
                                        t[u[J]]=r(t[o[J]],x[J]);
                                    else
                                        t[x[J]]=r(t[o[J]],h[J]);
                                    end;
                                else
                                    if z<59 then
                                        if z>=57 then
                                            if z~=58 then
                                                if j then
                                                    for E in V,j,nil do
                                                        local H=j[E];
                                                        if H then
                                                            H[4]=H;
                                                            H[5]=t[E];
                                                            H[6]=5;
                                                            j[E]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if d then
                                                    for E,H in V,d,nil do
                                                        local p=H[5];
                                                        if d then
                                                            H=d[E];
                                                            if H then
                                                                local I,a_=E+p-1,v(p);
                                                                Y(t,E,I,1,a_);
                                                                H[4]=a_;
                                                                H[6]=1;
                                                                d[E]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return;
                                            else
                                                Q_=t[o[J]];
                                            end;
                                        else
                                            t[x[J]]=t[u[J]]-t[o[J]];
                                        end;
                                    else
                                        if z<60 then
                                            local E,H,p=u[J],r(x[J],(X(r(T,(X(D(T,29),7))),536870911))),N[6];
                                            local I=r(p[E],99715046);
                                            p[E]=I;
                                            p,E=N[5],I+1;
                                            I=U(p,E);
                                            local a_,x_;
                                            if I<128 then
                                                a_,x_=I,E+1;
                                            else
                                                local z_=U(p,E+1);
                                                if z_<128 then
                                                    a_,x_=(I-128)*128+z_,E+2;
                                                else
                                                    local E_=U(p,E+2);
                                                    if E_<128 then
                                                        a_,x_=(I-128)*128+(z_-128)+E_*16384,E+3;
                                                    else
                                                        local F_=U(p,E+3);
                                                        a_,x_=(I-128)*16384+(z_-128)*2097152+(E_-128)+F_%128*128+(F_-F_%128)*2097152,E+4;
                                                    end;
                                                end;
                                            end;
                                            I,E=H*16843009,x_+a_;
                                            local z_=E-a_%4;
                                            for a_=x_,z_-1,4 do
                                                l(p,a_,(r(B(p,a_),I)));
                                            end;
                                            for I=z_,E-1,1 do
                                                w(p,I,(r(U(p,I),H)));
                                            end;
                                            u[J]=229;
                                            x[J]=60;
                                            o[J]=187;
                                            _[J]=46;
                                        else
                                            if z~=61 then
                                                J=if u[J]<t[x[J]]then J else o[J];
                                            else
                                                t[o[J]]=t[u[J]]==t[x[J]];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if z<72 then
                                if z>=67 then
                                    if z>=69 then
                                        if z>=70 then
                                            if z==71 then
                                                t[x[J]]=-t[u[J]];
                                            else
                                                t[u[J]]=t[o[J]]+x[J];
                                            end;
                                        else
                                            y,q,C,G=k[7],k[6],k[9],k[8];
                                            k=k[5];
                                        end;
                                    else
                                        if z==68 then
                                            t[u[J]]();
                                        else
                                            t[x[J]]=t[u[J]]//o[J];
                                        end;
                                    end;
                                else
                                    if z>=64 then
                                        if z<65 then
                                            t[u[J]]=Q_;elseif z==66 then
                                            t[x[J]]=t[u[J]]+t[o[J]];
                                        else
                                            t[o[J]]=t[x[J]]*t[u[J]];
                                        end;
                                    else
                                        if z~=63 then
                                            t[u[J]]=t[o[J]]<x[J];
                                        else
                                            T=t[x[J]];
                                        end;
                                    end;
                                end;
                            else
                                if z>=77 then
                                    if z<80 then
                                        local E=J;
                                        if z>=78 then
                                            if z~=79 then
                                                t[o[E]]=N;
                                            else
                                                s=x[E];
                                                J=u[E]+1;
                                                break;
                                            end;
                                        else
                                            t[u[E]]=Q[x[E]];
                                        end;
                                        J=E;
                                    else
                                        if z<81 then
                                            t[u[J]]=t[x[J]]==o[J];
                                        else
                                            if z~=82 then
                                                J=if t[x[J]]then u[J]else o[J];
                                            else
                                                t[x[J]]=t[u[J]]~=o[J];
                                            end;
                                        end;
                                    end;
                                else
                                    if z>=74 then
                                        if z>=75 then
                                            if z~=76 then
                                                t[u[J]](F[J],a[J]);
                                            else
                                                t[o[J]]=X(t[u[J]],a[J]);
                                            end;
                                        else
                                            J=u[J];
                                        end;
                                    else
                                        if z~=73 then
                                            local E,H,p=o[J],t[u[J]];
                                            repeat
                                                local I=H%4294967296;
                                                if I~=I then
                                                    p=0;
                                                    break;
                                                end;
                                                p=I-I%1;
                                            until true;
                                            t[E]=p;
                                        else
                                            t[o[J]]=t[x[J]][t[u[J]]];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if z<20 then
                            if z>=10 then
                                if z>=15 then
                                    if z<17 then
                                        if z==16 then
                                            y+=C;
                                            f=if C<=0 then y>=q else y<=q;
                                            if f then
                                                t[x[J]]=y;
                                                J=o[J];
                                            else
                                                J=u[J];
                                            end;
                                        else
                                            t[x[J]](t[u[J]]);
                                        end;
                                    else
                                        if z>=18 then
                                            if z==19 then
                                                f=A[x[J]];
                                                t[o[J]]=f[4][f[6]];
                                            else
                                                t[u[J]]=not t[x[J]];
                                            end;
                                        else
                                            t[x[J]]=r(t[o[J]],t[u[J]]);
                                        end;
                                    end;
                                else
                                    if z<12 then
                                        if z==11 then
                                            local E,H,p=u[J],r(x[J],(X(r(Q_,(X(D(Q_,29),7))),536870911))),N[6];
                                            local I=r(p[E],99715046);
                                            p[E]=I;
                                            p,E=N[5],I+1;
                                            I=U(p,E);
                                            local a_,x_;
                                            if I<128 then
                                                a_,x_=I,E+1;
                                            else
                                                local z_=U(p,E+1);
                                                if z_<128 then
                                                    a_,x_=(I-128)*128+z_,E+2;
                                                else
                                                    local E_=U(p,E+2);
                                                    if E_<128 then
                                                        a_,x_=(I-128)*128+(z_-128)+E_*16384,E+3;
                                                    else
                                                        local F_=U(p,E+3);
                                                        a_,x_=(I-128)*16384+(z_-128)*2097152+(E_-128)+F_%128*128+(F_-F_%128)*2097152,E+4;
                                                    end;
                                                end;
                                            end;
                                            E,I=H*16843009,x_+a_;
                                            local z_=I-a_%4;
                                            for a_=x_,z_-1,4 do
                                                l(p,a_,(r(B(p,a_),E)));
                                            end;
                                            for E=z_,I-1,1 do
                                                w(p,E,(r(U(p,E),H)));
                                            end;
                                            u[J]=5;
                                            x[J]=108;
                                            o[J]=63;
                                            _[J]=46;
                                        else
                                            f=A[x[J]];
                                            t[u[J]]=f[4][f[6]][t[o[J]]];
                                        end;
                                    else
                                        if z<13 then
                                            t[u[J]]=t[o[J]]-x[J];
                                        else
                                            if z==14 then
                                                M,f=(r(x[J],(X(r(T,(X(D(T,29),7))),536870911)))),u[J]+1;
                                                for E=1,o[J],1 do
                                                    M=X(r(M,(S(M,13))),536870911);
                                                    M=r(M,(D(M,13)));
                                                    M=X(r(M,(S(M,14))),536870911);
                                                    u[f]=r(u[f],(X(D(M,0),127)));
                                                    x[f]=r(x[f],(X(D(M,7),127)));
                                                    o[f]=r(o[f],(X(D(M,14),127)));
                                                    _[f]=r(_[f],(X(D(M,21),127)));
                                                    f=f+1;
                                                end;
                                                _[J]=46;
                                            else
                                                t[x[J]]=o[J]*t[u[J]];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if z>=5 then
                                    if z>=7 then
                                        if z<8 then
                                            t[o[J]]=S(t[x[J]],u[J]);
                                        else
                                            if z~=9 then
                                                t[o[J]]={};
                                            else
                                                f=A[x[J]];
                                                f[4][f[6]][F[J]]=t[u[J]];
                                            end;
                                        end;
                                    else
                                        if z==6 then
                                            f=A[u[J]];
                                            f[4][f[6]][t[x[J]]]=F[J];
                                        else
                                            J=if t[x[J]]<o[J]then J else u[J];
                                        end;
                                    end;
                                else
                                    if z>=2 then
                                        if z<3 then
                                            t[u[J]]=A[o[J]];
                                        else
                                            if z~=4 then
                                                f=u[J];
                                                t[f],t[f+1]=t[o[J]],t[x[J]];
                                            else
                                                f,M,R=x[J],u[J],o[J];
                                                L,g,Z=f+R-1,f+M,K(t[f](n(t,f+1,f+M)));
                                                Y(Z,1,R,f,t);
                                            end;
                                        end;
                                    else
                                        if z~=1 then
                                            local E;
                                            local H,p,I=x[J],h[J],F[J];
                                            local h=I[-1];
                                            if h then
                                                local a_=#h/3;
                                                if a_>0 then
                                                    E={};
                                                    local x_,z_=j,d;
                                                    for E_=1,a_,1 do
                                                        local a_=(E_-1)*3;
                                                        local F_,N_=h[a_+3],h[a_+2];
                                                        if F_==2 then
                                                            x_=x_ or{};
                                                            local u_=x_[N_];
                                                            if u_ then
                                                             else
                                                                u_={[6]=N_,[4]=t};
                                                                x_[N_]=u_;
                                                            end;
                                                            E[E_]=u_;
                                                        else
                                                            if F_==1 then
                                                                E[E_]=t[N_];
                                                            else
                                                                if F_==0 then
                                                                    E[E_]=A[N_];
                                                                else
                                                                    if F_==3 then
                                                                        z_=z_ or{};
                                                                        local F_=z_[N_];
                                                                        if F_ then
                                                                         else
                                                                            F_={[5]=h[a_+1],[6]=N_,[4]=t};
                                                                            z_[N_]=F_;
                                                                        end;
                                                                        E[E_]=F_;
                                                                    else
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    j,d=x_,z_;
                                                else
                                                end;
                                            else
                                            end;
                                            h=I[0];
                                            I[h]=E;
                                            local E=p(n(I,1,I[-2]));
                                            I[h]=nil;
                                            t[H]=E;
                                        else
                                            t[u[J]]=t[x[J]]%o[J];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if z<30 then
                                if z<25 then
                                    if z>=22 then
                                        if z<23 then
                                            t[o[J]]=t[u[J]](t[x[J]]);
                                        else
                                            if z~=24 then
                                                J=if t[o[J]]<=x[J]then J else u[J];
                                            else
                                                t[o[J]]=o;
                                            end;
                                        end;
                                    else
                                        if z~=21 then
                                            J=if t[o[J]]then x[J]else u[J];
                                        else
                                            t[x[J]][F[J]]=t[u[J]];
                                        end;
                                    end;
                                else
                                    if z<27 then
                                        if z~=26 then
                                            f=A[o[J]];
                                            f[4][f[6]][t[x[J]]]=t[u[J]];
                                        else
                                            M,f=o[J],u[J]+1;
                                            for E=1,x[J],1 do
                                                M=X(r(M,(S(M,13))),536870911);
                                                M=r(M,(D(M,13)));
                                                M=X(r(M,(S(M,14))),536870911);
                                                u[f]=r(u[f],(X(D(M,0),127)));
                                                x[f]=r(x[f],(X(D(M,7),127)));
                                                o[f]=r(o[f],(X(D(M,14),127)));
                                                _[f]=r(_[f],(X(D(M,21),127)));
                                                f=f+1;
                                            end;
                                            _[J]=46;
                                        end;
                                    else
                                        if z<28 then
                                            t[x[J]][t[o[J]]]=t[u[J]];elseif z==29 then
                                            t[u[J]]=T;
                                        else
                                            t[o[J]]=t[x[J]]//t[u[J]];
                                        end;
                                    end;
                                end;
                            else
                                if z>=35 then
                                    if z>=38 then
                                        if z<39 then
                                            t[o[J]]=x[J];
                                        else
                                            if z~=40 then
                                                f,M,R,L=u[J],r(T,X(D(T,14),262143),(X(D(T,28),15))),x[J],o[J];
                                                g=f<16384 and 7 or(f<2097152 and 14 or 21);
                                                Z,i=D(f,g),X(f,S(1,g)-1);
                                                u[J]=r(i,54,(X(M,127)));
                                                _[J]=r(Z,108,(X(D(M,21),127)));
                                                x[J]=r(R,18,(X(D(M,7),127)));
                                                o[J]=r(L,91,(X(D(M,14),127)));
                                                J=J-1;
                                            else
                                                t[o[J]]=u[J]+t[x[J]];
                                            end;
                                        end;
                                    else
                                        if z>=36 then
                                            if z==37 then
                                                J=t[o[J]];
                                            else
                                                f=A[o[J]];
                                                f[4][f[6]]=t[x[J]];
                                            end;
                                        else
                                            t[x[J]]=t[u[J]][o[J]];
                                        end;
                                    end;
                                else
                                    if z>=32 then
                                        if z>=33 then
                                            if z==34 then
                                                t[o[J]]=t[u[J]]-a[J];
                                            else
                                                M,f=(r(x[J],(X(r(Q_,(X(D(Q_,29),7))),536870911)))),u[J]+1;
                                                for E=1,o[J],1 do
                                                    M=X(r(M,(S(M,13))),536870911);
                                                    M=r(M,(D(M,13)));
                                                    M=X(r(M,(S(M,14))),536870911);
                                                    u[f]=r(u[f],(X(D(M,0),127)));
                                                    x[f]=r(x[f],(X(D(M,7),127)));
                                                    o[f]=r(o[f],(X(D(M,14),127)));
                                                    _[f]=r(_[f],(X(D(M,21),127)));
                                                    f=f+1;
                                                end;
                                                _[J]=46;
                                            end;
                                        else
                                            t[u[J]]=x;
                                        end;
                                    else
                                        if z~=31 then
                                            J=if t[x[J]]~=u[J]then o[J]else J;
                                        else
                                            t[o[J]][x[J]]=t[u[J]];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    J=J+1;
                end;
            else
            end;
            if s==94 then
                while true do
                    local z=u[J];
                    if z>=88 then
                        local E;
                        if z<132 then
                            if z<110 then
                                if z<99 then
                                    if z>=93 then
                                        if z>=96 then
                                            if not(z<97)then
                                                if z~=98 then
                                                    t[_[J]]=t[x[J]]<=t[o[J]];
                                                else
                                                    t[x[J]]=o[J]%t[_[J]];
                                                end;
                                            end;
                                        else
                                            if z<94 then
                                                t[x[J]]=t[_[J]]%t[o[J]];
                                            else
                                                if z==95 then
                                                    f,M,R,L=_[J],r(Q_,X(D(Q_,14),262143),(X(D(Q_,28),15))),x[J],o[J];
                                                    g=R<16384 and 7 or(R<2097152 and 14 or 21);
                                                    Z,i=D(R,g),X(R,S(1,g)-1);
                                                    _[J]=r(f,19,(X(D(M,7),127)));
                                                    u[J]=r(Z,82,(X(D(M,21),127)));
                                                    o[J]=r(L,52,(X(D(M,14),127)));
                                                    x[J]=r(i,72,(X(M,127)));
                                                    J=J-1;
                                                else
                                                    t[x[J]]=O[J];
                                                end;
                                            end;
                                        end;
                                    else
                                        if z<90 then
                                            if z==89 then
                                                t[x[J]]=D(t[o[J]],_[J]);
                                            else
                                                J=if t[x[J]]<t[o[J]]then J else _[J];
                                            end;
                                        else
                                            if z>=91 then
                                                if z~=92 then
                                                    t[o[J]](O[J],a[J]);
                                                else
                                                    f=o[J];
                                                    t[f],t[f+1]=_[J],a[J];
                                                end;
                                            else
                                                J=if _[J]<t[o[J]]then J else x[J];
                                            end;
                                        end;
                                    end;
                                else
                                    if z>=104 then
                                        if z<107 then
                                            if z>=105 then
                                                if z~=106 then
                                                    t[o[J]]=t[_[J]]/t[x[J]];
                                                else
                                                    t[_[J]]=t[o[J]]==a[J];
                                                end;
                                            else
                                                f=x[J];
                                                t[f],t[f+1]=t[o[J]],t[_[J]];
                                            end;
                                        else
                                            if z<108 then
                                                t[_[J]]=b(t[o[J]],x[J]);
                                            else
                                                if z~=109 then
                                                    E=k;
                                                    k,f,M={[7]=y,[5]=E,[8]=G,[6]=q,[9]=C},_[J],m(e);
                                                    M(Q,t[f],t[f+1],t[f+2]);
                                                    G=x[J];
                                                    J,y=o[J],M;
                                                else
                                                    f=A[o[J]];
                                                    f[4][f[6]]=a[J];
                                                end;
                                            end;
                                        end;
                                    else
                                        if z>=101 then
                                            if z<102 then
                                                t[x[J]]=t[o[J]]+O[J];
                                            else
                                                if z~=103 then
                                                    t[x[J]]=t[o[J]];
                                                    f=o[J+1];
                                                    M,R,L=t[f],t[f+1],t[f+2];
                                                    t[f]=M(R,L);
                                                    J=J+1;
                                                else
                                                    t[o[J]]=r(t[x[J]],_[J]);
                                                end;
                                            end;
                                        else
                                            if z~=100 then
                                                t[x[J]]=t[_[J]]~=F[J];
                                            else
                                                f,M,R,L=o[J],_[J],r(Q_,X(D(Q_,14),262143),(X(D(Q_,28),15))),x[J];
                                                g=f<2097152 and 7 or 14;
                                                Z,i=X(f,S(1,g)-1),D(f,g);
                                                x[J]=r(L,43,(X(R,127)));
                                                o[J]=r(Z,97,(X(D(R,14),127)));
                                                u[J]=r(i,85,(X(D(R,21),127)));
                                                _[J]=r(M,109,(X(D(R,7),127)));
                                                J=J-1;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if z<121 then
                                    if z<115 then
                                        if z<112 then
                                            if z~=111 then
                                                t[x[J]]=loadstring;
                                            else
                                                t[o[J]]=A[_[J]];
                                            end;
                                        else
                                            if z>=113 then
                                                if z~=114 then
                                                    t[x[J]]=X(t[_[J]],o[J]);
                                                else
                                                    T=t[_[J]];
                                                end;
                                            else
                                                f,M=x[J],t[_[J]];
                                                t[f+1]=M;
                                                t[f]=M[F[J]];
                                            end;
                                        end;
                                    else
                                        if z<118 then
                                            if z<116 then
                                                if j then
                                                    for h in V,j,nil do
                                                        local H=j[h];
                                                        if H then
                                                            H[4]=H;
                                                            H[5]=t[h];
                                                            H[6]=5;
                                                            j[h]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if d then
                                                    for h,H in V,d,nil do
                                                        local p=H[5];
                                                        if d then
                                                            H=d[h];
                                                            if H then
                                                                local I,m=h+p-1,v(p);
                                                                Y(t,h,I,1,m);
                                                                H[4]=m;
                                                                H[6]=1;
                                                                d[h]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return;elseif z==117 then
                                                t[o[J]]=game;
                                            else
                                                t[_[J]]=x[J];
                                            end;
                                        else
                                            if z<119 then
                                                t[x[J]]=Q[F[J]];
                                            else
                                                if z~=120 then
                                                    f,M,R=x[J],_[J],o[J];
                                                    L,g=t[f],f+M;
                                                    Z=t[g];
                                                    Y(t,f+1,g-1,R+1,L);
                                                    Y(Z,1,Z.n,R+M,L);
                                                else
                                                    t[x[J]]=Vector2;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if z>=126 then
                                        if z<129 then
                                            if z>=127 then
                                                if z~=128 then
                                                    t[o[J]]=t[_[J]]-t[x[J]];
                                                else
                                                    f=A[_[J]];
                                                    f[4][f[6]]=t[o[J]];
                                                end;
                                            else
                                                t[_[J]]=t[x[J]]+o[J];
                                            end;
                                        else
                                            if z>=130 then
                                                if z~=131 then
                                                    local h,H,p=o[J],x[J],t[_[J]];
                                                    local I,m=X(H,4294967295),X(p,4294967295);
                                                    local H,p,e,a_=X(I,65535),D(I,16),X(m,65535),D(m,16);
                                                    m=X(H*e+S(X(H*a_+p*e,65535),16),4294967295);
                                                    H=nil;
                                                    repeat
                                                        p=m%4294967296;
                                                        if p~=p then
                                                            H=0;
                                                            break;
                                                        end;
                                                        H=p-p%1;
                                                    until true;
                                                    t[h]=H;
                                                else
                                                    t[o[J]]=S(t[x[J]],_[J]);
                                                end;
                                            else
                                                t[x[J]]=Path2DControlPoint;
                                            end;
                                        end;
                                    else
                                        if z>=123 then
                                            if z>=124 then
                                                if z==125 then
                                                    t[_[J]](n(t[x[J]],1,t[x[J]].n));
                                                else
                                                    t[_[J]]=#t[o[J]];
                                                end;
                                            else
                                                t[x[J]]=debug;
                                            end;elseif z==122 then
                                            t[x[J]]=O[J]+t[o[J]];
                                        else
                                            local h,H,p=o[J],t[_[J]],t[x[J]];
                                            local I,m=X(H,4294967295),X(p,4294967295);
                                            local p,e,a_,x_=X(I,65535),D(I,16),X(m,65535),D(m,16);
                                            H=X(p*a_+S(X(p*x_+e*a_,65535),16),4294967295);
                                            a_=nil;
                                            repeat
                                                I=H%4294967296;
                                                if I~=I then
                                                    a_=0;
                                                    break;
                                                end;
                                                a_=I-I%1;
                                            until true;
                                            t[h]=a_;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if z<154 then
                                if z<143 then
                                    if z>=137 then
                                        if z>=140 then
                                            if z>=141 then
                                                if z==142 then
                                                    Q_=t[o[J]];
                                                else
                                                    f=x[J];
                                                    M,R,L,g=t[f],t[f+1],t[f+2],t[f+3];
                                                    t[f]=M(R,L,g);
                                                end;
                                            else
                                                t[o[J]]=t[x[J]]>=t[_[J]];
                                            end;
                                        else
                                            if z<138 then
                                                t[x[J]]=F[J]+O[J];elseif z~=139 then
                                                t[x[J]]=t[_[J]]-F[J];
                                            else
                                                t[o[J]]=Instance;
                                            end;
                                        end;
                                    else
                                        if z<134 then
                                            if z~=133 then
                                                t[o[J]]=rawlen;
                                            else
                                                t[_[J]][a[J]]=t[o[J]];
                                            end;
                                        else
                                            if z<135 then
                                                f=A[o[J]];
                                                f[4][f[6]][t[x[J]]]=t[_[J]];
                                            else
                                                if z==136 then
                                                    t[x[J]]=t[o[J]]//_[J];
                                                else
                                                    t[o[J]]=b(t[_[J]],t[x[J]]);
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if z>=148 then
                                        if z<151 then
                                            if z<149 then
                                                t[_[J]]=t[o[J]]%x[J];
                                            else
                                                if z==150 then
                                                    t[o[J]]=t[_[J]]*x[J];
                                                else
                                                    t[x[J]]=Q[_[J]];
                                                    t[x[J+1]](t[o[J+1]],O[J+1]);
                                                    t[x[J+2]]=Q[_[J+2]];
                                                    J+=2;
                                                end;
                                            end;
                                        else
                                            if z<152 then
                                                f=_[J];
                                                t[f],t[f+1]=a[J],o[J];
                                            else
                                                if z~=153 then
                                                    f=x[J];
                                                    t[f],t[f+1]=t[o[J]],_[J];
                                                else
                                                    f=A[o[J]];
                                                    t[_[J]]=f[4][f[6]];
                                                    t[o[J+1]](O[J+1],a[J+1]);
                                                    f=A[o[J+2]];
                                                    f[4][f[6]]=a[J+2];
                                                    f=A[o[J+3]];
                                                    t[_[J+3]]=f[4][f[6]];
                                                    t[x[J+4]]();
                                                    J=J+4;
                                                end;
                                            end;
                                        end;
                                    else
                                        if z>=145 then
                                            if z<146 then
                                                t[_[J]]=t[x[J]]%F[J];elseif z~=147 then
                                                t[o[J]][x[J]]=t[_[J]];
                                            else
                                                local h,H,p=x[J],r(_[J],(X(r(Q_,(X(D(Q_,29),7))),536870911))),N[6];
                                                local I=r(p[h],99715046);
                                                p[h]=I;
                                                h,p=N[5],I+1;
                                                I=U(h,p);
                                                local m,e;
                                                if I<128 then
                                                    m,e=I,p+1;
                                                else
                                                    local a_=U(h,p+1);
                                                    if a_<128 then
                                                        m,e=(I-128)*128+a_,p+2;
                                                    else
                                                        local x_=U(h,p+2);
                                                        if x_<128 then
                                                            m,e=(I-128)*128+(a_-128)+x_*16384,p+3;
                                                        else
                                                            local z_=U(h,p+3);
                                                            m,e=(I-128)*16384+(a_-128)*2097152+(x_-128)+z_%128*128+(z_-z_%128)*2097152,p+4;
                                                        end;
                                                    end;
                                                end;
                                                p,I=H*16843009,e+m;
                                                local a_=I-m%4;
                                                for m=e,a_-1,4 do
                                                    l(h,m,(r(B(h,m),p)));
                                                end;
                                                for p=a_,I-1,1 do
                                                    w(h,p,(r(U(h,p),H)));
                                                end;
                                                x[J]=32;
                                                _[J]=191;
                                                o[J]=76;
                                                u[J]=96;
                                            end;
                                        else
                                            if z==144 then
                                                local h,H,p=_[J],t[x[J]],o[J];
                                                local I,m=X(H,4294967295),X(p,4294967295);
                                                local p,e,a_,x_=X(I,65535),D(I,16),X(m,65535),D(m,16);
                                                H=X(p*a_+S(X(p*x_+e*a_,65535),16),4294967295);
                                                a_=nil;
                                                repeat
                                                    e=H%4294967296;
                                                    if e~=e then
                                                        a_=0;
                                                        break;
                                                    end;
                                                    a_=e-e%1;
                                                until true;
                                                t[h]=a_;
                                            else
                                                t[x[J]]=Q[_[J]];
                                                t[x[J+1]](t[o[J+1]],O[J+1]);
                                                t[x[J+2]]=Q[_[J+2]];
                                                t[x[J+3]](t[o[J+3]],O[J+3]);
                                                J+=3;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if z<165 then
                                    if z>=159 then
                                        if z>=162 then
                                            if z>=163 then
                                                if z~=164 then
                                                    t[x[J]]=Q_;
                                                else
                                                    t[_[J]]=b(o[J],t[x[J]]);
                                                end;
                                            else
                                                t[x[J]]=t[_[J]]-o[J];
                                            end;elseif z>=160 then
                                            if z~=161 then
                                                t[_[J]]=t[x[J]](n(t[o[J]],1,t[o[J]].n));
                                            else
                                                t[o[J]]=Enum;
                                            end;
                                        else
                                            t[x[J]]=T;
                                        end;
                                    else
                                        if z>=156 then
                                            if z>=157 then
                                                if z~=158 then
                                                    y+=C;
                                                    f=if C<=0 then y>=q else y<=q;
                                                    if f then
                                                        t[o[J]]=y;
                                                        J=_[J];
                                                    else
                                                        J=x[J];
                                                    end;
                                                else
                                                    t[_[J]]=X(F[J],t[x[J]]);
                                                end;
                                            else
                                                t[x[J]][o[J]]=_[J];
                                            end;
                                        else
                                            if z~=155 then
                                                f=o[J];
                                                t[f],t[f+1]=x[J],t[_[J]];
                                            else
                                                local h,H,p=x[J],o[J],N[6];
                                                local I=r(p[h],99715046);
                                                p[h]=I;
                                                p,h=N[5],I+1;
                                                I=U(p,h);
                                                local m,e;
                                                if I<128 then
                                                    m,e=I,h+1;
                                                else
                                                    local a_=U(p,h+1);
                                                    if a_<128 then
                                                        m,e=(I-128)*128+a_,h+2;
                                                    else
                                                        local x_=U(p,h+2);
                                                        if x_<128 then
                                                            m,e=(I-128)*128+(a_-128)+x_*16384,h+3;
                                                        else
                                                            local z_=U(p,h+3);
                                                            m,e=(I-128)*16384+(a_-128)*2097152+(x_-128)+z_%128*128+(z_-z_%128)*2097152,h+4;
                                                        end;
                                                    end;
                                                end;
                                                h,I=H*16843009,e+m;
                                                local a_=I-m%4;
                                                for m=e,a_-1,4 do
                                                    l(p,m,(r(B(p,m),h)));
                                                end;
                                                for h=a_,I-1,1 do
                                                    w(p,h,(r(U(p,h),H)));
                                                end;
                                                x[J]=156;
                                                o[J]=74;
                                                _[J]=126;
                                                u[J]=96;
                                            end;
                                        end;
                                    end;
                                else
                                    if z>=170 then
                                        if z<173 then
                                            if z<171 then
                                                f=o[J];
                                                t[f],t[f+1]=x[J],_[J];
                                            else
                                                if z~=172 then
                                                    t[o[J]]=t[_[J]]<x[J];
                                                else
                                                    t[_[J]]=r(t[x[J]],F[J]);
                                                end;
                                            end;
                                        else
                                            if z>=174 then
                                                if z==175 then
                                                    E=k;
                                                    k,f={[7]=y,[5]=E,[8]=G,[6]=q,[9]=C},o[J];
                                                    C,q=t[f+2]+0,t[f+1]+0;
                                                    y=t[f]-C;
                                                    J=x[J];
                                                else
                                                    t[x[J]]=t[o[J]]==t[_[J]];
                                                end;
                                            else
                                                t[x[J]]=r(t[_[J]],t[o[J]]);
                                            end;
                                        end;
                                    else
                                        if z<167 then
                                            if z==166 then
                                                t[_[J]]=t[o[J]][a[J]];
                                            else
                                                t[_[J]]=utf8;
                                            end;
                                        else
                                            if z>=168 then
                                                if z~=169 then
                                                    t[o[J]]=t[_[J]]/x[J];elseif j then
                                                    local E=x[J];
                                                    local h=j[E];
                                                    if h then
                                                        h[4]=h;
                                                        h[5]=t[E];
                                                        h[6]=5;
                                                        j[E]=nil;
                                                    end;
                                                end;
                                            else
                                                J=if t[x[J]]<_[J]then J else o[J];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if z>=44 then
                            if z<66 then
                                if z>=55 then
                                    if z<60 then
                                        if z>=57 then
                                            if z>=58 then
                                                if z==59 then
                                                    t[x[J]]=Vector3;
                                                else
                                                    t[_[J]]=v(x[J]);
                                                end;
                                            else
                                                t[x[J]]();
                                            end;
                                        else
                                            if z~=56 then
                                                t[_[J]]=x[J]*t[o[J]];
                                            else
                                                local E;
                                                local h,H,p=_[J],F[J],a[J];
                                                local I=p[-1];
                                                if I then
                                                    local m=#I/3;
                                                    if m>0 then
                                                        E={};
                                                        local e,a_=j,d;
                                                        for x_=1,m,1 do
                                                            local m=(x_-1)*3;
                                                            local z_,E_=I[m+3],I[m+2];
                                                            if z_==2 then
                                                                e=e or{};
                                                                local F_=e[E_];
                                                                if F_ then
                                                                 else
                                                                    F_={[6]=E_,[4]=t};
                                                                    e[E_]=F_;
                                                                end;
                                                                E[x_]=F_;
                                                            else
                                                                if z_==1 then
                                                                    E[x_]=t[E_];
                                                                else
                                                                    if z_==0 then
                                                                        E[x_]=A[E_];
                                                                    else
                                                                        if z_==3 then
                                                                            a_=a_ or{};
                                                                            local z_=a_[E_];
                                                                            if z_ then
                                                                             else
                                                                                z_={[5]=I[m+1],[6]=E_,[4]=t};
                                                                                a_[E_]=z_;
                                                                            end;
                                                                            E[x_]=z_;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        j,d=e,a_;
                                                    else
                                                    end;
                                                else
                                                end;
                                                I=p[0];
                                                p[I]=E;
                                                local E=H(n(p,1,p[-2]));
                                                p[I]=nil;
                                                t[h]=E;
                                            end;
                                        end;
                                    else
                                        if z>=63 then
                                            if z<64 then
                                                t[x[J]]=X(t[_[J]],F[J]);elseif z==65 then
                                                t[x[J]]=t[_[J]][o[J]];elseif j then
                                                local E=_[J];
                                                local h=j[E];
                                                if h then
                                                    h[4]=h;
                                                    h[5]=t[E];
                                                    h[6]=5;
                                                    j[E]=nil;
                                                end;
                                                E=x[J];
                                                h=j[E];
                                                if h then
                                                    h[4]=h;
                                                    h[5]=t[E];
                                                    h[6]=5;
                                                    j[E]=nil;
                                                end;
                                                E=o[J];
                                                h=j[E];
                                                if h then
                                                    h[4]=h;
                                                    h[5]=t[E];
                                                    h[6]=5;
                                                    j[E]=nil;
                                                end;
                                            end;
                                        else
                                            if z<61 then
                                                t[x[J]](t[_[J]],n(t[o[J]],1,t[o[J]].n));
                                            else
                                                if z==62 then
                                                    t[x[J]]=X(t[o[J]],t[_[J]]);
                                                else
                                                    J=if t[x[J]]~=o[J]then _[J]else J;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if z>=49 then
                                        if z>=52 then
                                            if z<53 then
                                                t[x[J]]=t[_[J]]+t[o[J]];
                                            else
                                                if z~=54 then
                                                    f,M,R=_[J],o[J],x[J];
                                                    L=f+M;
                                                    t[f]=K(t[f](n(t,f+1,L)));
                                                else
                                                    t[x[J]]=Random;
                                                end;
                                            end;
                                        else
                                            if z<50 then
                                                f=x[J];
                                                t[f],t[f+1]=F[J],O[J];
                                            else
                                                if z~=51 then
                                                    t[_[J]]={};
                                                else
                                                    f,M,R=o[J],x[J],_[J];
                                                    L=t[f];
                                                    Y(t,f+1,f+M,R+1,L);
                                                end;
                                            end;
                                        end;
                                    else
                                        if z<46 then
                                            if z==45 then
                                                t[_[J]]=not t[o[J]];
                                            else
                                                t[_[J]][t[x[J]]]=o[J];
                                            end;
                                        else
                                            if z<47 then
                                                J=t[x[J]];
                                            else
                                                if z~=48 then
                                                    t[o[J]]=rawequal;
                                                else
                                                    t[o[J]]=identifyexecutor;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if z>=77 then
                                    if z>=82 then
                                        if z>=85 then
                                            if z>=86 then
                                                if z~=87 then
                                                    t[x[J]]=-t[o[J]];
                                                else
                                                    local E,h,H=x[J],F[J],t[_[J]];
                                                    local p,I=X(h,4294967295),X(H,4294967295);
                                                    local h,m,e,a_=X(p,65535),D(p,16),X(I,65535),D(I,16);
                                                    H=X(h*e+S(X(h*a_+m*e,65535),16),4294967295);
                                                    m=nil;
                                                    repeat
                                                        h=H%4294967296;
                                                        if h~=h then
                                                            m=0;
                                                            break;
                                                        end;
                                                        m=h-h%1;
                                                    until true;
                                                    t[E]=m;
                                                end;
                                            else
                                                t[_[J]][a[J]]=o[J];
                                            end;
                                        else
                                            if z<83 then
                                                f,M,R=_[J],x[J],o[J];
                                                L,g=f+R-1,f+M;
                                                Z=t[g];
                                                i=Z.n;
                                                W=M+i-1;
                                                Z.n=W;
                                                Y(Z,1,i,M,Z);
                                                Y(t,f+1,g-1,1,Z);
                                                P=K(t[f](n(Z,1,Z.n)));
                                                Y(P,1,R,f,t);
                                            else
                                                if z==84 then
                                                    M,f=(r(_[J],(X(r(Q_,(X(D(Q_,29),7))),536870911)))),x[J]+1;
                                                    for E=1,o[J],1 do
                                                        M=X(r(M,(S(M,13))),536870911);
                                                        M=r(M,(D(M,13)));
                                                        M=X(r(M,(S(M,14))),536870911);
                                                        x[f]=r(x[f],(X(D(M,0),127)));
                                                        _[f]=r(_[f],(X(D(M,7),127)));
                                                        o[f]=r(o[f],(X(D(M,14),127)));
                                                        u[f]=r(u[f],(X(D(M,21),127)));
                                                        f=f+1;
                                                    end;
                                                    u[J]=96;
                                                else
                                                    f=A[x[J]];
                                                    t[o[J]]=f[4][f[6]][t[_[J]]];
                                                end;
                                            end;
                                        end;
                                    else
                                        if z<79 then
                                            if z==78 then
                                                t[_[J]]=t[x[J]][t[o[J]]];
                                            else
                                                t[o[J]]=t[x[J]](t[_[J]]);
                                            end;
                                        else
                                            if z<80 then
                                                f=A[x[J]];
                                                f[4][f[6]][t[_[J]]]=o[J];
                                            else
                                                if z==81 then
                                                    t[o[J]]=scratch;
                                                else
                                                    t[o[J]]=workspace;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if z<71 then
                                        if z>=68 then
                                            if z>=69 then
                                                if z==70 then
                                                    J=t[o[J]];
                                                else
                                                    t[o[J]](O[J],a[J]);
                                                    t[_[J+1]]=x[J+1];
                                                    t[x[J+2]]();
                                                    t[_[J+3]]=x[J+3];
                                                    J+=3;
                                                end;
                                            else
                                                Q[F[J]]=a[J];
                                            end;
                                        else
                                            local E=J;
                                            if z==67 then
                                                s=x[E];
                                                J=o[E]+1;
                                                break;
                                            else
                                                t[x[E]](t[o[E]],O[E]);
                                            end;
                                            J=E;
                                        end;
                                    else
                                        if z>=74 then
                                            if z<75 then
                                                if j then
                                                    local E=o[J];
                                                    local h=j[E];
                                                    if h then
                                                        h[4]=h;
                                                        h[5]=t[E];
                                                        h[6]=5;
                                                        j[E]=nil;
                                                    end;
                                                    h=_[J];
                                                    E=j[h];
                                                    if E then
                                                        E[4]=E;
                                                        E[5]=t[h];
                                                        E[6]=5;
                                                        j[h]=nil;
                                                    end;
                                                end;elseif z==76 then
                                                t[o[J]]=math;
                                            else
                                                t[_[J]]=CFrame;
                                            end;
                                        else
                                            if z>=72 then
                                                if z==73 then
                                                    f=o[J];
                                                    M,R,L=t[f],t[f+1],t[f+2];
                                                    t[f]=M(R,L);
                                                else
                                                    J=if t[o[J]]then _[J]else x[J];
                                                end;
                                            else
                                                for E=x[J],_[J],1 do
                                                    t[E]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if z>=22 then
                                if z>=33 then
                                    if z<38 then
                                        if z<35 then
                                            if z~=34 then
                                                t[x[J]](O[J]);
                                            else
                                                J=if t[_[J]]<=o[J]then J else x[J];
                                            end;
                                        else
                                            if z<36 then
                                                t[_[J]]=o[J]+t[x[J]];elseif z==37 then
                                                t[x[J]]=task;
                                            else
                                                t[x[J]][t[o[J]]]=t[_[J]];
                                            end;
                                        end;
                                    else
                                        if z>=41 then
                                            if z>=42 then
                                                if z~=43 then
                                                    M,f=x[J],o[J]+1;
                                                    for E=1,_[J],1 do
                                                        M=X(r(M,(S(M,13))),536870911);
                                                        M=r(M,(D(M,13)));
                                                        M=X(r(M,(S(M,14))),536870911);
                                                        x[f]=r(x[f],(X(D(M,0),127)));
                                                        _[f]=r(_[f],(X(D(M,7),127)));
                                                        o[f]=r(o[f],(X(D(M,14),127)));
                                                        u[f]=r(u[f],(X(D(M,21),127)));
                                                        f=f+1;
                                                    end;
                                                    u[J]=96;
                                                else
                                                    t[x[J]]=t[o[J]]*O[J];
                                                end;
                                            else
                                                t[o[J]]=t[_[J]](a[J]);
                                            end;
                                        else
                                            if z<39 then
                                                t[x[J]]=r(O[J],F[J]);elseif z~=40 then
                                                Q[x[J]]=t[_[J]];
                                            else
                                                t[x[J]]=b(O[J],t[o[J]]);
                                            end;
                                        end;
                                    end;
                                else
                                    if z<27 then
                                        if z<24 then
                                            if z==23 then
                                                t[x[J]]=b(t[o[J]],O[J]);
                                            else
                                                t[x[J]]=c(t[o[J]]);
                                            end;
                                        else
                                            if z>=25 then
                                                if z~=26 then
                                                    f=A[o[J]];
                                                    t[_[J]]=f[4][f[6]];
                                                    t[o[J+1]](O[J+1],a[J+1]);
                                                    f=A[o[J+2]];
                                                    f[4][f[6]]=a[J+2];
                                                    f=A[o[J+3]];
                                                    t[_[J+3]]=f[4][f[6]];
                                                    J=J+3;
                                                else
                                                    t[x[J]](t[o[J]],t[_[J]]);
                                                end;
                                            else
                                                J=o[J];
                                            end;
                                        end;
                                    else
                                        if z>=30 then
                                            if z<31 then
                                                t[x[J]][O[J]]=F[J];
                                            else
                                                if z==32 then
                                                    f=_[J];
                                                    local E,h=y();
                                                    if E then
                                                        t[f]=h;
                                                        J=o[J];
                                                    else
                                                        J=x[J];
                                                    end;
                                                    M,R=E,h;
                                                else
                                                    f=_[J];
                                                    local E,h,H=y();
                                                    if E then
                                                        t[f]=h;
                                                        t[f+1]=H;
                                                        J=x[J];
                                                    else
                                                        J=o[J];
                                                    end;
                                                    M,R,L=E,h,H;
                                                end;
                                            end;
                                        else
                                            if z<28 then
                                                t[x[J]]=r(F[J],t[_[J]]);
                                            else
                                                if z~=29 then
                                                    t[x[J]]=Q[_[J]];
                                                else
                                                    f,M,R=o[J],x[J],_[J];
                                                    L=f+M;
                                                    g=t[L];
                                                    Z=g.n;
                                                    i=M+Z-1;
                                                    g.n=i;
                                                    Y(g,1,Z,M,g);
                                                    Y(t,f+1,L-1,1,g);
                                                    t[f]=K(t[f](n(g,1,g.n)));
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if z>=11 then
                                    if z>=16 then
                                        if z<19 then
                                            if z<17 then
                                                f=A[o[J]];
                                                t[_[J]]=f[4][f[6]];
                                            else
                                                if z==18 then
                                                    t[x[J]]=t[_[J]][o[J]];
                                                    t[x[J+1]]=t[_[J+1]][o[J+1]];
                                                    t[x[J+2]]=t[_[J+2]][o[J+2]];
                                                    t[x[J+3]]=t[_[J+3]]+t[o[J+3]];
                                                    t[x[J+4]]=t[o[J+4]]<=_[J+4];
                                                    J+=4;
                                                else
                                                    if j then
                                                        for E in V,j,nil do
                                                            local h=j[E];
                                                            if h then
                                                                h[4]=h;
                                                                h[5]=t[E];
                                                                h[6]=5;
                                                                j[E]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if d then
                                                        for E,h in V,d,nil do
                                                            local H=h[5];
                                                            if d then
                                                                h=d[E];
                                                                if h then
                                                                    local p=v(H);
                                                                    Y(t,E,E+H-1,1,p);
                                                                    h[4]=p;
                                                                    h[6]=1;
                                                                    d[E]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return t[x[J]];
                                                end;
                                            end;
                                        else
                                            if z>=20 then
                                                if z==21 then
                                                    t[o[J]]=t[_[J]]//t[x[J]];
                                                else
                                                    t[_[J]]=t[x[J]]==o[J];
                                                end;
                                            else
                                                t[o[J]]=t[x[J]]*t[_[J]];
                                            end;
                                        end;
                                    else
                                        if z<13 then
                                            if z~=12 then
                                                J=if t[_[J]]then o[J]else x[J];
                                            else
                                                f=A[x[J]];
                                                t[o[J]]=f[4][f[6]][O[J]];
                                            end;
                                        else
                                            if z<14 then
                                                t[o[J]]=Q;
                                            else
                                                if z~=15 then
                                                    M,f=(r(_[J],(X(r(T,(X(D(T,29),7))),536870911)))),x[J]+1;
                                                    for E=1,o[J],1 do
                                                        M=X(r(M,(S(M,13))),536870911);
                                                        M=r(M,(D(M,13)));
                                                        M=X(r(M,(S(M,14))),536870911);
                                                        x[f]=r(x[f],(X(D(M,0),127)));
                                                        _[f]=r(_[f],(X(D(M,7),127)));
                                                        o[f]=r(o[f],(X(D(M,14),127)));
                                                        u[f]=r(u[f],(X(D(M,21),127)));
                                                        f=f+1;
                                                    end;
                                                    u[J]=96;
                                                else
                                                    t[x[J]]=t[_[J]]~=o[J];
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if z<5 then
                                        if z>=2 then
                                            if z>=3 then
                                                if z==4 then
                                                    t[_[J]]=t[o[J]]();
                                                else
                                                    t[_[J]]=x[J];
                                                    t[x[J+1]]=t[o[J+1]];
                                                    J+=1;
                                                end;
                                            else
                                                f,M,R=_[J],o[J],x[J];
                                                L,g,Z=f+R-1,f+M,K(t[f](n(t,f+1,f+M)));
                                                Y(Z,1,R,f,t);
                                            end;
                                        else
                                            if z~=1 then
                                                t[o[J]](t[_[J]]);
                                            else
                                                y,q,C,G=k[7],k[6],k[9],k[8];
                                                k=k[5];
                                            end;
                                        end;
                                    else
                                        if z<8 then
                                            if z>=6 then
                                                if z~=7 then
                                                    t[o[J]]=_[J]-t[x[J]];
                                                else
                                                    local E,h,k=x[J],F[J],O[J];
                                                    local C,y=X(h,4294967295),X(k,4294967295);
                                                    local h,q,G,H=X(C,65535),D(C,16),X(y,65535),D(y,16);
                                                    k=X(h*G+S(X(h*H+q*G,65535),16),4294967295);
                                                    C=nil;
                                                    repeat
                                                        h=k%4294967296;
                                                        if h~=h then
                                                            C=0;
                                                            break;
                                                        end;
                                                        C=h-h%1;
                                                    until true;
                                                    t[E]=C;
                                                end;
                                            else
                                                t[x[J]]=t;
                                            end;elseif z<9 then
                                            t[x[J]]=t[o[J]];elseif z==10 then
                                            local z,E,h=_[J],t[o[J]];
                                            repeat
                                                local k=E%4294967296;
                                                if k~=k then
                                                    h=0;
                                                    break;
                                                end;
                                                h=k-k%1;
                                            until true;
                                            t[z]=h;
                                        else
                                            t[x[J]]=t[o[J]]<=_[J];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    J=J+1;
                end;
            else
            end;
            if s==62 then
                while true do
                    P=u[J];
                    if P>=35 then
                        if P>=52 then
                            if P<61 then
                                if P<56 then
                                    if P>=54 then
                                        if P==55 then
                                            local z,E,h=x[J],t[_[J]],t[o[J]];
                                            local k,C=X(E,4294967295),X(h,4294967295);
                                            local y,q,G,s=X(k,65535),D(k,16),X(C,65535),D(C,16);
                                            k=X(y*G+S(X(y*s+q*G,65535),16),4294967295);
                                            h=nil;
                                            repeat
                                                E=k%4294967296;
                                                if E~=E then
                                                    h=0;
                                                    break;
                                                end;
                                                h=E-E%1;
                                            until true;
                                            t[z]=h;
                                        else
                                            if j then
                                                for z in V,j,nil do
                                                    W=j[z];
                                                    if W then
                                                        W[4]=W;
                                                        W[5]=t[z];
                                                        W[6]=5;
                                                        j[z]=nil;
                                                    end;
                                                end;
                                            end;
                                            if d then
                                                for z,E in V,d,nil do
                                                    local h=E[5];
                                                    if d then
                                                        E=d[z];
                                                        if E then
                                                            local k=v(h);
                                                            Y(t,z,z+h-1,1,k);
                                                            E[4]=k;
                                                            E[6]=1;
                                                            d[z]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return;
                                        end;
                                    else
                                        if P~=53 then
                                            J=x[J];
                                        else
                                            t[_[J]]=t[o[J]]+a[J];
                                        end;
                                    end;
                                else
                                    if P>=58 then
                                        if P>=59 then
                                            if P==60 then
                                                t[x[J]](O[J],F[J]);
                                            else
                                                t[_[J]]=t[o[J]]%x[J];
                                            end;
                                        else
                                            J=if t[_[J]]<x[J]then J else o[J];
                                        end;
                                    else
                                        if P==57 then
                                            if j then
                                                for z in V,j,nil do
                                                    local E=j[z];
                                                    if E then
                                                        E[4]=E;
                                                        E[5]=t[z];
                                                        E[6]=5;
                                                        j[z]=nil;
                                                    end;
                                                end;
                                            end;
                                            if d then
                                                for z,E in V,d,nil do
                                                    local h=E[5];
                                                    if d then
                                                        E=d[z];
                                                        if E then
                                                            local k=v(h);
                                                            Y(t,z,z+h-1,1,k);
                                                            E[4]=k;
                                                            E[6]=1;
                                                            d[z]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return t[x[J]](n(t[_[J]],1,t[_[J]].n));
                                        else
                                            t[_[J]]=t[x[J]]*F[J];
                                        end;
                                    end;
                                end;
                            else
                                if P>=65 then
                                    if P>=67 then
                                        if P<68 then
                                            t[o[J]]=t[x[J]]+t[_[J]];
                                        else
                                            if P~=69 then
                                                M,f=o[J],x[J]+1;
                                                for z=1,_[J],1 do
                                                    M=X(r(M,(S(M,13))),536870911);
                                                    M=r(M,(D(M,13)));
                                                    M=X(r(M,(S(M,14))),536870911);
                                                    x[f]=r(x[f],(X(D(M,0),127)));
                                                    _[f]=r(_[f],(X(D(M,7),127)));
                                                    o[f]=r(o[f],(X(D(M,14),127)));
                                                    u[f]=r(u[f],(X(D(M,21),127)));
                                                    f=f+1;
                                                end;
                                                u[J]=8;
                                            else
                                                f=A[_[J]];
                                                f[4][f[6]]=t[o[J]];
                                            end;
                                        end;
                                    else
                                        if P==66 then
                                            J=if x[J]<t[_[J]]then J else o[J];
                                        else
                                            t[o[J]]();
                                        end;
                                    end;
                                else
                                    if P<63 then
                                        if P==62 then
                                            if j then
                                                for z in V,j,nil do
                                                    local E=j[z];
                                                    if E then
                                                        E[4]=E;
                                                        E[5]=t[z];
                                                        E[6]=5;
                                                        j[z]=nil;
                                                    end;
                                                end;
                                            end;
                                            if d then
                                                for z,E in V,d,nil do
                                                    local h=E[5];
                                                    if d then
                                                        E=d[z];
                                                        if E then
                                                            local k,W=z+h-1,v(h);
                                                            Y(t,z,k,1,W);
                                                            E[4]=W;
                                                            E[6]=1;
                                                            d[z]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return t[o[J]];
                                        else
                                            t[o[J]]=X(t[x[J]],O[J]);
                                        end;elseif P==64 then
                                        t[o[J]]=t[_[J]]+x[J];
                                    else
                                        t[x[J]]=t[_[J]]==o[J];
                                    end;
                                end;
                            end;
                        else
                            if P<43 then
                                if P>=39 then
                                    if P<41 then
                                        if P~=40 then
                                            f=x[J];
                                            t[f],t[f+1]=t[_[J]],t[o[J]];
                                        else
                                            local z,E,h=o[J],_[J],N[6];
                                            local k=r(h[z],99715046);
                                            h[z]=k;
                                            h,z=N[5],k+1;
                                            k=U(h,z);
                                            local N,W;
                                            if k<128 then
                                                N,W=k,z+1;
                                            else
                                                local C=U(h,z+1);
                                                if C<128 then
                                                    N,W=(k-128)*128+C,z+2;
                                                else
                                                    local y=U(h,z+2);
                                                    if y<128 then
                                                        N,W=(k-128)*128+(C-128)+y*16384,z+3;
                                                    else
                                                        local q=U(h,z+3);
                                                        N,W=(k-128)*16384+(C-128)*2097152+(y-128)+q%128*128+(q-q%128)*2097152,z+4;
                                                    end;
                                                end;
                                            end;
                                            k,z=E*16843009,W+N;
                                            local C=z-N%4;
                                            for N=W,C-1,4 do
                                                l(h,N,(r(B(h,N),k)));
                                            end;
                                            for N=C,z-1,1 do
                                                w(h,N,(r(U(h,N),E)));
                                            end;
                                            o[J]=168;
                                            _[J]=177;
                                            x[J]=229;
                                            u[J]=8;
                                        end;
                                    else
                                        if P==42 then
                                            f=A[_[J]];
                                            f[4][f[6]]=F[J];
                                        else
                                            f=A[o[J]];
                                            t[x[J]]=f[4][f[6]];
                                        end;
                                    end;
                                else
                                    if P>=37 then
                                        if P~=38 then
                                            t[_[J]]=t[x[J]]-t[o[J]];
                                        else
                                            M,f=(r(_[J],(X(r(T,(X(D(T,29),7))),536870911)))),x[J]+1;
                                            for z=1,o[J],1 do
                                                M=X(r(M,(S(M,13))),536870911);
                                                M=r(M,(D(M,13)));
                                                M=X(r(M,(S(M,14))),536870911);
                                                x[f]=r(x[f],(X(D(M,0),127)));
                                                _[f]=r(_[f],(X(D(M,7),127)));
                                                o[f]=r(o[f],(X(D(M,14),127)));
                                                u[f]=r(u[f],(X(D(M,21),127)));
                                                f=f+1;
                                            end;
                                            u[J]=8;
                                        end;
                                    else
                                        if P~=36 then
                                            Q_=t[o[J]];
                                        else
                                            t[_[J]]=Q[a[J]];
                                        end;
                                    end;
                                end;
                            else
                                if P<47 then
                                    if P<45 then
                                        if P~=44 then
                                            f,M,R,L=_[J],x[J],o[J],r(Q_,X(D(Q_,14),262143),(X(D(Q_,28),15)));
                                            g=f<2097152 and 7 or 14;
                                            Z,i=X(f,S(1,g)-1),D(f,g);
                                            _[J]=r(Z,62,(X(D(L,7),127)));
                                            u[J]=r(i,67,(X(D(L,21),127)));
                                            x[J]=r(M,96,(X(L,127)));
                                            o[J]=r(R,97,(X(D(L,14),127)));
                                            J-=1;
                                        else
                                            if j then
                                                for z in V,j,nil do
                                                    local E=j[z];
                                                    if E then
                                                        E[4]=E;
                                                        E[5]=t[z];
                                                        E[6]=5;
                                                        j[z]=nil;
                                                    end;
                                                end;
                                            end;
                                            if d then
                                                for z,E in V,d,nil do
                                                    local N=E[5];
                                                    if d then
                                                        E=d[z];
                                                        if E then
                                                            local h,k=z+N,v(N);
                                                            Y(t,z,h-1,1,k);
                                                            E[4]=k;
                                                            E[6]=1;
                                                            d[z]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return t[_[J]],t[o[J]],t[x[J]];
                                        end;
                                    else
                                        if P~=46 then
                                            Q[o[J]]=t[x[J]];
                                        else
                                            local z,E,N=_[J],a[J],t[o[J]];
                                            local h,k=X(E,4294967295),X(N,4294967295);
                                            local E,N,W,C=X(h,65535),D(h,16),X(k,65535),D(k,16);
                                            h=X(E*W+S(X(E*C+N*W,65535),16),4294967295);
                                            C=nil;
                                            repeat
                                                W=h%4294967296;
                                                if W~=W then
                                                    C=0;
                                                    break;
                                                end;
                                                C=W-W%1;
                                            until true;
                                            t[z]=C;
                                        end;
                                    end;
                                else
                                    if P<49 then
                                        if P==48 then
                                            T=t[_[J]];
                                        else
                                            J=if t[x[J]]~=o[J]then _[J]else J;
                                        end;
                                    else
                                        if P<50 then
                                            f=A[o[J]];
                                            t[_[J]]=f[4][f[6]][t[x[J]]];
                                        else
                                            if P==51 then
                                                M,f=(r(_[J],(X(r(Q_,(X(D(Q_,29),7))),536870911)))),x[J]+1;
                                                for z=1,o[J],1 do
                                                    M=X(r(M,(S(M,13))),536870911);
                                                    M=r(M,(D(M,13)));
                                                    M=X(r(M,(S(M,14))),536870911);
                                                    x[f]=r(x[f],(X(D(M,0),127)));
                                                    _[f]=r(_[f],(X(D(M,7),127)));
                                                    o[f]=r(o[f],(X(D(M,14),127)));
                                                    u[f]=r(u[f],(X(D(M,21),127)));
                                                    f=f+1;
                                                end;
                                                u[J]=8;
                                            else
                                                t[_[J]]=Q[o[J]];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if P<17 then
                            if P>=8 then
                                if P>=12 then
                                    if P>=14 then
                                        if P<15 then
                                            J=if t[_[J]]<=x[J]then J else o[J];
                                        else
                                            if P~=16 then
                                                t[x[J]]=o[J]*t[_[J]];
                                            else
                                                f,M,R=_[J],o[J],x[J];
                                                L,g,Z=f+R-1,f+M,K(t[f](n(t,f+1,f+M)));
                                                Y(Z,1,R,f,t);
                                            end;
                                        end;
                                    else
                                        if P==13 then
                                            t[x[J]]=T;
                                        else
                                            t[_[J]]=r(t[x[J]],o[J]);
                                        end;
                                    end;
                                else
                                    if P<10 then
                                        if not(P~=9)then
                                            if j then
                                                for z in V,j,nil do
                                                    local E=j[z];
                                                    if E then
                                                        E[4]=E;
                                                        E[5]=t[z];
                                                        E[6]=5;
                                                        j[z]=nil;
                                                    end;
                                                end;
                                            end;
                                            if d then
                                                for z,E in V,d,nil do
                                                    local N=E[5];
                                                    if d then
                                                        E=d[z];
                                                        if E then
                                                            local h=v(N);
                                                            Y(t,z,z+N-1,1,h);
                                                            E[4]=h;
                                                            E[6]=1;
                                                            d[z]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return t[x[J]],t[o[J]];
                                        end;elseif P==11 then
                                        t[o[J]]=t[x[J]]~=_[J];
                                    else
                                        t[o[J]]=t[_[J]]*x[J];
                                    end;
                                end;
                            else
                                if P<4 then
                                    if P<2 then
                                        if P==1 then
                                            t[x[J]]=t[o[J]]-_[J];
                                        else
                                            local z,E,N=_[J],t[o[J]];
                                            repeat
                                                local h=E%4294967296;
                                                if h~=h then
                                                    N=0;
                                                    break;
                                                end;
                                                N=h-h%1;
                                            until true;
                                            t[z]=N;
                                        end;elseif P==3 then
                                        t[_[J]]=X(t[x[J]],t[o[J]]);
                                    else
                                        Q[F[J]]=t[_[J]];
                                    end;
                                else
                                    if P>=6 then
                                        if P==7 then
                                            f,M,R,L=x[J],_[J],r(Q_,X(D(Q_,14),262143),(X(D(Q_,28),15))),o[J];
                                            g=f<16384 and 7 or(f<2097152 and 14 or 21);
                                            Z,i=X(f,S(1,g)-1),D(f,g);
                                            o[J]=r(L,75,(X(D(R,14),127)));
                                            _[J]=r(M,125,(X(D(R,7),127)));
                                            x[J]=r(Z,21,(X(R,127)));
                                            u[J]=r(i,72,(X(D(R,21),127)));
                                            J-=1;
                                        else
                                            if j then
                                                for z in V,j,nil do
                                                    local E=j[z];
                                                    if E then
                                                        E[4]=E;
                                                        E[5]=t[z];
                                                        E[6]=5;
                                                        j[z]=nil;
                                                    end;
                                                end;
                                            end;
                                            if d then
                                                for z,E in V,d,nil do
                                                    local N=E[5];
                                                    if d then
                                                        E=d[z];
                                                        if E then
                                                            local u=v(N);
                                                            Y(t,z,z+N-1,1,u);
                                                            E[4]=u;
                                                            E[6]=1;
                                                            d[z]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return F[J];
                                        end;
                                    else
                                        if P==5 then
                                            t[x[J]]=t[o[J]];
                                        else
                                            t[_[J]]=x[J];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if P<26 then
                                if P<21 then
                                    if P>=19 then
                                        if P==20 then
                                            J=if a[J]<=t[_[J]]then J else o[J];
                                        else
                                            t[o[J]]=b(t[x[J]],O[J]);
                                        end;
                                    else
                                        if P==18 then
                                            t[_[J]]=t[o[J]]-a[J];
                                        else
                                            t[x[J]]=Q_;
                                        end;
                                    end;
                                else
                                    if P<23 then
                                        if P==22 then
                                            t[_[J]]=Q;
                                        else
                                            f=_[J];
                                            M,R,L,g=t[f],t[f+1],t[f+2],t[f+3];
                                            t[f]=M(R,L,g);
                                        end;
                                    else
                                        if P>=24 then
                                            if P~=25 then
                                                t[x[J]][t[_[J]]]=t[o[J]];
                                            else
                                                t[_[J]]=D(t[o[J]],x[J]);
                                            end;
                                        else
                                            J=if t[_[J]]then x[J]else o[J];
                                        end;
                                    end;
                                end;
                            else
                                if P>=30 then
                                    if P<32 then
                                        if P~=31 then
                                            t[o[J]]=t[x[J]](t[_[J]]);
                                        else
                                            t[o[J]]=t[_[J]]//x[J];
                                        end;
                                    else
                                        if P<33 then
                                            t[o[J]]=r(t[_[J]],t[x[J]]);
                                        else
                                            if P~=34 then
                                                t[x[J]]=r(t[_[J]],F[J]);
                                            else
                                                J=t[o[J]];
                                            end;
                                        end;
                                    end;
                                else
                                    if P<28 then
                                        if P~=27 then
                                            t[_[J]]=x[J]+t[o[J]];
                                        else
                                            f=_[J];
                                            M,R,L=t[f],t[f+1],t[f+2];
                                            t[f]=M(R,L);
                                        end;
                                    else
                                        if P==29 then
                                            t[o[J]]=b(t[x[J]],t[_[J]]);
                                        else
                                            J=if x[J]<=t[o[J]]then J else _[J];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    J=J+1;
                end;
            end;
        end;
    end;
end,NI=function(Q,a,x)
    local z,E,F,N,u,Z,o,_,h,O,R,j,M,k,L,P,W,C,y,q,d,f=Q:V();
    local t,g,i,G,J,s,H,A,p,v,b,r,X,D,S,U,l,B,w,K,n,Y,I=E,F,x,a,N,u,Z,o,_,h,O,R,j,M,k,L,P,W,C,y,q,d,f;
    while z do
        if t<=80 then
            if t<=39 then
                if t<=19 then
                    if t<=9 then
                        if t<=4 then
                            E=t<=1;
                            d,L,o,f,O,R=Q:s(t,H,g,p,A,E,J,i,v,s);
                            t,g,J,s,H,v=d,L,o,f,O,R;
                        else
                            t,g,s,H,A,v,r=Q:g(X,D,r,s,i,g,v,t,A,H);
                        end;elseif t<=14 then
                        t,G,s,A,p,b,r,B=Q:r(B,K,X,t,G,p,b,i,D,A,w,r,s);
                    else
                        t,s,b,X,l=Q:h(X,r,s,B,i,l,t,w,b,H);
                    end;elseif t<=29 then
                    if t<=24 then
                        t,g,s,X,D,U,l=Q:L(i,B,D,n,t,s,l,X,U,K,g);
                    else
                        t,s,H,A,D,B=Q:D(t,D,H,A,i,s,B,U);
                    end;elseif t<=34 then
                    if t<=31 then
                        t,s,v,b=Q:F(t,b,g,v,s,r,i);
                    else
                        t,s,b,X=Q:R(t,X,b,s,i,r,D);
                    end;
                else
                    t,g,i,s,H,B,n=Q:j(B,H,n,i,g,s,t,A);
                end;elseif t<=59 then
                if t<=49 then
                    if t<=44 then
                        t,g,i,s,A,b=Q:d(K,g,H,G,r,b,i,s,t,p,X,A);elseif t<=46 then
                        t,s,r,n=Q:E(i,s,n,Y,r,t);
                    else
                        t,s,v,n=Q:C(t,i,n,v,I,s,Y);
                    end;elseif t<=54 then
                    t,s,H,D,w,K,n=Q:i(n,Y,i,l,w,I,t,D,U,H,s,K);
                else
                    t,s,H,A,v,B=Q:T(v,B,b,A,s,K,r,t,w,p,H,i);
                end;elseif t<=69 then
                if t<=64 then
                    if t<=61 then
                        t,s,A=Q:t(g,i,A,s,t,b,v);
                    else
                        t,s,b,I=Q:b(I,s,X,t,r,i,b);
                    end;
                else
                    t,g,s,H,A,b,D,U=Q:z(H,U,v,s,i,b,D,t,g,A);
                end;elseif t<=74 then
                t,J,s,A,b=Q:A(H,i,b,A,s,J,r,X,t);
            else
                t,g,s,A,B,K=Q:_(g,D,i,K,w,A,B,s,t,l);
            end;elseif t<=121 then
            if t<=100 then
                if t<=90 then
                    if t<=85 then
                        t,s,A,r,X=Q:N(s,v,S,t,H,D,i,X,A,r);
                    else
                        t,g,i,J,s,U,w=Q:P(s,n,A,t,K,w,H,g,U,i,J,Y);
                    end;elseif t<=95 then
                    if t<=92 then
                        t,J,s,l=Q:S(s,i,B,w,H,l,J,t);
                    else
                        t,g,s,A,B,w=Q:e(w,A,s,v,p,H,B,g,i,t);
                    end;
                else
                    t,s,D,l=Q:O(l,s,g,i,t,D);
                end;elseif t<=110 then
                if t<=105 then
                    t,s,H,v,D,l=Q:K(v,t,l,s,H,D,B,i);
                else
                    t,J,s,H,A=Q:Y(G,l,s,J,A,i,D,U,w,r,b,t,S,H,B,p,X,v);
                end;elseif t<=115 then
                t,g,J,s,A,p,r,X=Q:p(v,X,A,t,J,S,H,r,i,s,b,p,g,D);elseif t<=118 then
                t,i,s,U,K=Q:o(U,K,s,i,n,t,g);
            else
                t,s,b,r,S=Q:U(s,X,i,S,t,r,b);
            end;elseif t<=141 then
            if t<=131 then
                if t<=126 then
                    if t<=123 then
                        t,i,J,s,Y=Q:y(J,s,H,t,i,Y,A);
                    else
                        t,X,l,B=Q:X(t,l,i,X,B,s);
                    end;
                else
                    t,g,s,r,D,U=Q:f(s,i,r,X,U,g,D,t);
                end;elseif t<=136 then
                k,_,Z,q=Q:w(s,D,l,t,K,S,g);
                if k==2 then
                    t,s,K=_,Z,q;elseif k==1 then
                    return A,J,s;
                end;
            else
                t,g,s,A,p,D,S,Y=Q:c(A,t,D,i,s,Y,p,g,S);
            end;elseif t<=151 then
            if t<=146 then
                t,g,J,s,A,r=Q:l(A,t,p,s,g,H,J,r,i);elseif t<=148 then
                t,s,r,B=Q:I(K,t,X,s,w,i,r,B);
            else
                t,v,l,w=Q:u(v,l,s,i,w,g,t);
            end;elseif t<=156 then
            t,J,s,v,b,n=Q:x(v,t,D,U,J,i,s,n,r,S,H,b);elseif t<=159 then
            t,J,s,p,D=Q:q(t,A,J,i,D,U,s,p,l,H);
        else
            t,s,X,B=Q:k(t,s,X,B,H,i,w);
        end;
    end;
end,Qf=function(Q,a,x,z,E,F,N,u,Z,o,_)
    if N<=144 then
        local h=Q[66](u,x);
        if 128>h then
            return 19,Z,h,o;
        else
            return 160,Z,u,h;
        end;elseif N<=145 then
        local x=Q[66](u,a+1);
        return 128>x and 159 or 61,x,u,o;
    else
        local x=(Z*_+z)%256;
        Q[64](F,E,(Q[70](o,x,(Q[66](u,E+a)))));
        return 21,x,u,o;
    end;
end,[64]=buffer.writeu8,WI=function(Q,a,x,z,E,F,N,u,Z,o,_,h)
    if _<=164 then
        if _<=163 then
            return E>22 and 205 or 92,Z,E,u;
        else
            local O=Q[66](a,x+1);
            return O>=128 and 181 or 54,O,E,u;
        end;elseif _<=165 then
        local a=Q[66](z,E+3);
        local z,_,O,R,j=(u-128)*16384,(N-128)*2097152,h-128,a%128*128,a%128;
        local N=(a-j)*2097152;
        j=O+z+(R+(_+N));
        return 177,Z,4+E,j;
    else
        local a=Q[62](o);
        Q[75](a,0,F,x,o);
        local Q=o+x;
        return 45,a,E,u;
    end;
end,[48]=pairs,[81]=buffer.readu32,[42]=next,[126]=string.find,sf=function(Q,a,x,z,E,F,N,u,Z)
    if N<=6 then
        local o,_,h,O=Q[66](E,z+3),(F-128)*16384,(x-128)*2097152,u-128;
        local Q=o%128*128+((o-o%128)*2097152+O)+h+_;
        return 174,z+4,Q,Z;elseif N<=7 then
        return F~=108 and 69 or 186,z,E,Z;
    else
        local Q,x,F=a[3],a[5],a[1];
        local N,u=Q+x,x<=0;
        x,Q=N>=F,N<=F;
        F=u and x or not u and Q;
        a[3]=N;
        if F then
            return 121,z,E,N;
        else
            return 85,z,E,Z;
        end;
    end;
end,[88]=function(Q,Q,Q,Q,Q)
    return function(Q,a,a)
        local a=Q[1];
        local x=Q[2];
        local z=Q[3];
        local E=Q[4];
        local F=Q[5];
        return function()
            local Q=0;
            while true do
                if Q<=0 then
                    a[4][a[6]]=true;
                    local a=x[4][x[6]][nil];
                    z[4][z[6]](142448820,4);
                    E[4][E[6]]=331703587;
                    F[4][F[6]]();
                    Q=1;
                else
                    return;
                end;
            end;
        end;
    end;
end,[124]=(0),hI=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O)
    if a<=193 then
        local R=Q[66](u,1);
        return 128<=R and 112 or 100,h,R,O,Z,N,o,E,u,_,F,x;elseif a<=194 then
        local a,R,j=h[1],h[3],h[4];
        local M,k=a+R,R<=0;
        R,a=M>=j,M<=j;
        j=k and R or not k and a;
        h[1]=M;
        if j then
            return 71,h,z,O,Z,N,o,E,u,_,F,M;
        else
            return 79,h,z,O,Z,N,o,E,u,_,F,x;
        end;
    else
        local a,E,F,N=Q[46],(O+78)%256,Q[62](z),z-z%4;
        local Q,u=N-1,4+0;
        local Z=0-u;
        return 65,{u,nil,Q+0,Z,h},z,E,78,a,253,155,F,1313754702,N,x;
    end;
end,[1]=string.gmatch,L=function(Q,a,x,z,E,F,N,u,Z,o,_,h)
    if F<=21 then
        if F<=20 then
            return 9,h,N+1,Z,z,o,u;
        else
            local O=Q[66](a,N+2);
            return 128>O and 52 or 158,h,N,Z,z,o,O;
        end;elseif F<=22 then
        local O=z-30928;
        local R,j,M=Q[122](O),Q[122](O),1+0;
        local k=1-M;
        return 149,{O+0,h,k,M,nil},N,Z,R,j,u;elseif F<=23 then
        x[_]=E;
        return 136,h,N,Z,z,o,u;
    else
        local x=Q[66](a,N+1);
        return x>=128 and 105 or 119,h,N,x,z,o,u;
    end;
end,[123]=Vector3.new,Z={26846,2855196766,1324877771,2375262330,1654062187,3067327154,68303792,1114430657,2513857806},vI=function(Q,a,x,z,E,F,N,u,Z,o,_,h)
    if u<=173 then
        local O,R,j=Q[60](E,N%a+1,N%a+2),N+1,1+0;
        return 191,{j,Z,nil,R-j,z+0},o,O,F;elseif u<=174 then
        return 45,Z,a(E,z,o),N,F;
    else
        local a,z,E,u=Q[66](_,N+3),16384*(F-128),2097152*(x-128),h-128;
        local Q=a%128*128+(z+2097152*(a-a%128))+(E+u);
        return 142,Z,o,4+N,Q;
    end;
end,[89]=function(Q,a,a,a,a,a)
    return function(a,x)
        local x=a[1];
        local z=a[2];
        local E=a[3];
        return function()
            local a,F,N,u,Z,o,_,h,O,R,j,M,k,L,P=3;
            while true do
                local W,C;
                if a<=5 then
                    if a<=2 then
                        if a<=0 then
                            local y,q,d=F[1],F[2],F[3];
                            local f,t=y+q,q<=0;
                            q,y=f>=d,f<=d;
                            d=t and q or not t and y;
                            F[1]=f;
                            if d then
                                a,k=10,f;
                            else
                                a=7;
                            end;elseif a<=1 then
                            return j;
                        else
                            local y,q,d=F[1],F[2],F[3];
                            local f,t=y+q,q<=0;
                            y,q=f>=d,f<=d;
                            d=t and y or not t and q;
                            F[1]=f;
                            if d then
                                a,N=6,f;
                            else
                                a=8;
                            end;
                        end;elseif a<=3 then
                        local y,q=x[4][x[6]],z[4][z[6]];
                        local x,z,d,f=Q[97](y)-q;
                        z,W,C,d,f=E[4][E[6]],0,0,Q[62](x),x-x%4;
                        local E,t=f-1,4+0;
                        local g,i=0-t;
                        i,a={g,t,E+0,F,nil},0;
                        F,Z,o,_,h,O,R,j,M=i,0,0,y,q,x,z,d,f;elseif a<=4 then
                        local x,z=O-1,1+0;
                        local E={M-z,z,x+0,nil,F};
                        a,F=2,E;
                    else
                        local x=Q[51](o,255);
                        local z=Q[51](u+R[x],255);
                        R[x],R[z]=R[z],R[x];
                        local E;
                        o,a,u,E=Q[17](R[Q[51](R[x]+R[z],255)],8),9,z,Q[51](x+1,255);
                        L=E;
                    end;elseif a<=8 then
                    if a<=6 then
                        W=Q[51](Z+1,255);
                        C=Q[51](o+R[W],255);
                        R[W],R[C]=R[C],R[W];
                        local x=R[Q[51](R[W]+R[C],255)];
                        Q[64](j,N,(Q[70](Q[66](_,h+N),x)));
                        a,Z,o=2,W,C;elseif a<=7 then
                        local x=F[4];
                        a,F=4,x;
                    else
                        local x=F[5];
                        a,F=1,x;
                    end;elseif a<=9 then
                    local x=Q[51](u+R[L],255);
                    R[L],R[x]=R[x],R[L];
                    local z;
                    u,a,z=Q[17](R[Q[51](R[L]+R[x],255)],16),11,Q[51](L+1,255);
                    L,P=z,x+R[z];elseif a<=10 then
                    local x,z=0,Q[51](Z+1,255);
                    local E=Q[51](o+R[z],255);
                    R[z],R[E]=R[E],R[z];
                    a,N,u,Z,o=5,x,E,Q[17](R[Q[51](R[z]+R[E],255)],0),z+1;
                else
                    local x=Q[51](P,255);
                    R[L],R[x]=R[x],R[L];
                    local z=Q[67](N,Z,o,u,(Q[17](R[Q[51](R[L]+R[x],255)],24)));
                    Q[22](j,k,(Q[70](Q[81](_,h+k),z)));
                    a,N,u,Z,o=0,L,x,L,x;
                end;
            end;
        end;
    end;
end,[115]=function(Q,Q,Q,Q,Q)
    return function(Q,Q,a)
        local a=Q[1];
        local x=Q[2];
        local z=Q[3];
        return function()
            local Q=0;
            while true do
                if Q<=0 then
                    a[4][a[6]]=true;
                    x[4][x[6]]=x[4][x[6]]-x[4][x[6]]%2+1;
                    z[4][z[6]],Q=(906571*z[4][z[6]]+32779565)%268435456,1;
                else
                    return;
                end;
            end;
        end;
    end;
end,[56]=buffer.writef64,RI=function(Q)
    return true,17,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,[63]=coroutine.status,wf=function(Q,a,x,z,E,F,N,u,Z,o,_)
    if x<=106 then
        local h=E+(u-128)*128;
        return 166,a+2,h,E,_,Z;elseif x<=107 then
        local x=Q[66](F,u+3);
        local Q,F,h,O=16384*(E-128),(_-128)*2097152,o-128,x%128*128;
        local o=Q+(2097152*(x-x%128)+(O+F)+h);
        return 144,a,4+u,o,_,Z;
    else
        local Q=128*(Z-128);
        local x=N-128+(Q+z*16384);
        return 177,a,u,E,_+3,x;
    end;
end,[62]=buffer.create,[69]=string.char,[28]=buffer.fill,C=function(Q,a,x,z,E,F,N,u)
    if a<=47 then
        local Z=Q[66](x,N+3);
        local o,_,h,O,R=(z-128)*16384,(u-128)*2097152,F-128,Z%128*128,Z%128;
        local F=(Z-R)*2097152;
        Z=O+(o+h)+(F+_);
        return 23,N+4,E,Z;elseif a<=48 then
        return 109,N~=1,E,z;
    else
        local a=Q[66](x,N+1);
        return 128<=a and 41 or 83,N,a,z;
    end;
end,[116]=table.move,Kf=function(Q,a,x,z,E,F,N,u,Z)
    if z<=79 then
        if z<=77 then
            local o=Q[66](a,x+1);
            return 128<=o and 167 or 22,N,x,F,E,o;elseif z<=78 then
            return Q[60](x,1+a%F,2+a%F)~=u and 191 or 161,N,x,F,E,Z;
        else
            return 132,N[5],x,F,E,Z;
        end;elseif z<=80 then
        local a=F+1;
        local o,_,_=Q[66](Z,a),a+1,F+2;
        a=Q[66](Z,_);
        return 128<=a and 103 or 5,N,o,_,a,Z;elseif z<=81 then
        local a=Q.B;
        if F>0 then
            return 137,N,x,F,E,Z;
        else
            return 23,N,x,a,E,Z;
        end;
    else
        local Q,a=Z+128*(u-128),E+2;
        return 110,N,x,F,E,Q;
    end;
end,af=function(Q,a,x,z,E,F,N,u,Z)
    if E<=28 then
        if E<=27 then
            local o=Q[66](Z,z+1);
            return 128<=o and 2 or 13,a,u,o,x;
        else
            local Q=N+(u-128)*128;
            return 7,a+2,Q,N,x;
        end;elseif E<=29 then
        local Q,z,E=F[1],F[5],F[4];
        local Z,o=Q+z,z<=0;
        z,Q=Z>=E,Z<=E;
        E=o and z or not o and Q;
        F[1]=Z;
        if E then
            return 3,a,Z,N,x;
        else
            return 5,a,u,N,x;
        end;
    else
        local Q,z,E=F[2],F[5],F[3];
        local Z,o=Q+z,z<=0;
        z,Q=Z>=E,Z<=E;
        E=o and z or not o and Q;
        F[2]=Z;
        if E then
            return 10,a,u,N,Z;
        else
            return 18,a,u,N,x;
        end;
    end;
end,j=function(Q,a,x,z,E,F,N,u,Z)
    if u<=36 then
        if u<=35 then
            return 44,F[1],E,N,x,a,z;
        else
            local o=Q[66](E,N);
            return o<128 and 15 or 150,F,E,N,x,o,z;
        end;elseif u<=37 then
        return 137,F,E,N+1,x,a,z;elseif u<=38 then
        local u=Q[66](E,3);
        local o,_,h,O,R=16384*(N-128),2097152*(x-128),Z-128,u%128*128,u-u%128;
        local u,Z=2097152*R+h,O+_+o;
        return 11,F,E,u+Z,4,a,z;
    else
        local u=Q[66](E,N+1);
        if u<128 then
            return 42,F,u,N,x,a,z;
        else
            return 122,F,E,N,x,a,u;
        end;
    end;
end,[82]=tonumber,Lf=function(Q,a,x,z,E,F,N,u)
    if F<=18 then
        return z>183 and 171 or 155,E,u;elseif F<=19 then
        local z=1+u;
        return 38,E,u;
    else
        local z,F,Z,o=Q[66](N,3+E),16384*(u-128),2097152*(x-128),a-128;
        local Q=128*(z%128)+((z-z%128)*2097152+F+(o+Z));
        return 184,4+E,Q;
    end;
end,M=function(Q,Q,a)
    return Q(a);
end,[73]=coroutine.wrap,YI=function(Q,a,x,z,E)
    local F,N,u,Z,o,_,h,O,R,j,M,k,L=Q:vf();
    local P,W,C,y,q,d,f,t,g,i,G,J,s,H,A,p=N,u,x,a,z,E,Z,o,_,h,O,R,j,M,k,L;
    while F do
        if P<=102 then
            if P<=50 then
                if P<=24 then
                    if P<=11 then
                        if P<=5 then
                            if P<=2 then
                                P,C,y,q,d,f,g=Q:Bf(C,q,d,f,P,y,g,t,G);
                            else
                                P,W,C,y=Q:Vf(s,d,C,P,y,W);
                            end;elseif P<=8 then
                            P,q,d,H=Q:sf(W,t,q,d,f,P,g,H);
                        else
                            P,C,y,q,d,g=Q:gf(f,t,P,y,g,q,C,d);
                        end;elseif P<=17 then
                        if P<=14 then
                            P,C,q,t=Q:rf(q,G,y,t,f,C,P);
                        else
                            P,f,g,J=Q:hf(J,P,g,i,W,f,H,s);
                        end;elseif P<=20 then
                        P,C,y=Q:Lf(t,f,g,C,P,d,y);
                    else
                        P,C,y,d,J=Q:Df(t,d,f,y,J,P,C,g,q,W);
                    end;elseif P<=37 then
                    if P<=30 then
                        if P<=27 then
                            P,q,f,t=Q:Ff(P,G,q,f,t,y,J,H,C,s,d,i,g);
                        else
                            P,C,y,d,f=Q:Rf(g,f,s,G,t,J,C,P,d,y);
                        end;elseif P<=33 then
                        P,W,C,q,d,f=Q:jf(d,q,t,y,C,G,f,P,W);
                    else
                        P,W,C,y,q,d=Q:df(q,d,P,f,C,t,g,y,W);
                    end;elseif P<=43 then
                    if P<=40 then
                        P,W,y,q,t=Q:Ef(y,f,W,G,i,P,g,q,d,s,J,t,C);
                    else
                        P,W,q,d=Q:Cf(P,W,q,d,t,f);
                    end;elseif P<=46 then
                    O,_,o,x,R,N=Q:Tf(f,G,P,t,g,y,C,q);
                    if O==2 then
                        P,C,y,t,g=_,o,x,R,N;elseif O==1 then
                        return q;
                    end;elseif P<=48 then
                    P,W,C,y=Q:tf(P,W,g,q,C,t,y,d);
                else
                    P,y,q,f,t,g,i,G,J,s=Q:bf(P,J,i,C,s,f,y,G,q,g,d,t);
                end;elseif P<=76 then
                if P<=63 then
                    if P<=56 then
                        if P<=53 then
                            P,W,d,J=Q:zf(f,d,P,J,W,y);
                        else
                            P,C,y,q,f=Q:Af(q,t,P,f,C,d,y);
                        end;elseif P<=59 then
                        P,C,y,t=Q:_f(P,f,y,C,d,t);
                    else
                        P,W,C,y,q,d,f=Q:Nf(G,y,C,q,d,t,P,W,f);
                    end;elseif P<=69 then
                    if P<=66 then
                        P,y,q,H=Q:Pf(H,W,q,P,t,f,y);
                    else
                        P,C,y,q,d,f,t,g,i,G,J,s,H=Q:Sf(H,t,i,P,f,d,g,G,y,J,C,s,q);
                    end;elseif P<=72 then
                    P,C,y,d,f=Q:ef(s,f,P,y,t,d,p,q,C,H);
                else
                    P,C,y,f,t=Q:Of(f,P,t,y,C,d);
                end;elseif P<=89 then
                if P<=82 then
                    P,W,C,y,q,d=Q:Kf(t,C,P,q,y,W,f,d);elseif P<=85 then
                    P,W,f=Q:Yf(W,t,d,P,f,C,q);
                else
                    P,C,y,q,d,f,t=Q:pf(W,f,y,C,P,t,d,q,g);
                end;elseif P<=95 then
                if P<=92 then
                    P,q,d,t,s=Q:of(d,s,q,y,f,P,C,t,G);
                else
                    P,C,y,i=Q:Uf(P,i,q,d,y,C,G,f,t);
                end;elseif P<=98 then
                P,q,d=Q:yf(q,P,W,d,g);
            else
                P,C,y=Q:Xf(C,g,f,d,y,P);
            end;elseif P<=153 then
            if P<=127 then
                if P<=114 then
                    if P<=108 then
                        if P<=105 then
                            P,C,y,q,f=Q:ff(i,g,P,t,J,C,G,s,d,q,H,y,f);
                        else
                            P,C,y,q,f,g=Q:wf(C,P,J,q,d,i,y,g,t,f);
                        end;
                    else
                        P,W,C,q,f,J=Q:cf(t,f,s,G,W,C,y,J,q,P,d);
                    end;elseif P<=120 then
                    P,W,C,y,q=Q:lf(f,d,G,q,W,C,P,t,y);elseif P<=123 then
                    P,W,q,d,g,i,G,J,s=Q:If(q,i,W,f,H,s,d,J,G,g,C,y,P);
                else
                    P,C,y,q=Q:uf(f,P,g,t,i,y,d,C,G,q);
                end;elseif P<=140 then
                if P<=133 then
                    if P<=130 then
                        P,C,y=Q:xf(P,C,f,d,q,y,t);
                    else
                        P,W,C,y=Q:qf(C,P,W,A,d,y,q);
                    end;elseif P<=136 then
                    P=Q:kf(P,g,J,t,i,y);
                else
                    P,W,y,J=Q:Jf(J,W,f,P,s,G,y);
                end;elseif P<=146 then
                if P<=143 then
                    P,y,q,f,J=Q:mf(G,f,q,t,P,W,g,J,y);
                else
                    P,q,d,f=Q:Qf(C,y,i,J,G,P,d,q,f,g);
                end;elseif P<=149 then
                P,C,f,H=Q:nI(W,f,P,H,C);
            else
                P,y,q,g,J=Q:ZI(P,g,f,J,t,y,q,G,C);
            end;elseif P<=179 then
            if P<=166 then
                if P<=159 then
                    P,W,C,y,q,f=Q:GI(C,W,g,P,i,d,y,q,f,s,G);elseif P<=162 then
                    P,C,y,q,d,t=Q:HI(C,q,t,d,y,P);
                else
                    P,q,f,g=Q:WI(t,C,G,f,d,i,g,q,y,P,J);
                end;elseif P<=172 then
                if P<=169 then
                    P,C,y,g=Q:aI(P,f,d,C,q,g,y,t);
                else
                    P,y,q=Q:MI(f,P,t,g,q,G,y,d);
                end;elseif P<=175 then
                P,W,q,f,J=Q:vI(y,s,d,C,J,f,P,W,q,G,H);
            else
                P,W,d,f,g,i,J=Q:BI(P,y,d,q,i,J,W,s,g,f);
            end;elseif P<=192 then
            if P<=185 then
                if P<=182 then
                    P,y,d=Q:VI(P,G,d,C,f,y,t);
                else
                    P,W,q,d,f,t,g,i,G,J,s=Q:sI(P,y,q,g,t,i,s,d,G,J,W,f);
                end;elseif P<=188 then
                P,q=Q:gI(y,d,H,t,P,q,J,C,G);
            else
                P,C,y,t=Q:rI(W,d,g,y,P,t,f,C);
            end;elseif P<=198 then
            if P<=195 then
                P,W,y,q,f,t,g,i,G,J,s,p=Q:hI(P,p,y,i,s,t,G,f,g,J,W,q);
            else
                P,W,C,y,q,d,g,i,G,J,s,H=Q:LI(y,C,G,d,g,J,P,t,q,s,W,i,f,H);
            end;elseif P<=201 then
            P,W,d,f,g,i,G,J,s,H,A=Q:DI(A,i,f,s,q,P,g,G,H,y,W,J,d);
        else
            P,C,y,q=Q:FI(f,d,W,q,y,P,C);
        end;
    end;
end,sI=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O)
    if a<=183 then
        local R=Q[66](Z,1+z);
        if R<128 then
            return 88,h,z,R,O,F,E,N,o,_,u;
        else
            return 179,h,z,Z,O,R,E,N,o,_,u;
        end;elseif a<=184 then
        local a,R,j,M=Q[46],(78+z)%256,Q[62](x),x-x%4;
        local Q,x=M-1,4+0;
        local k=0-x;
        return 8,{Q+0,nil,k,h,x},R,Z,78,a,253,155,j,1313754702,M;
    else
        return 68>=O and 124 or 152,h,z,Z,O,F,E,N,o,_,u;
    end;
end,dI=function(Q,a,x,z,E,F,N,u,Z)
    if E<=4 then
        local E=Q[66](a,3+F);
        local Q,a,o,_=16384*(x-128),(Z-128)*2097152,N-128,E%128*128;
        local N=a+(E-E%128)*2097152+o+(Q+_);
        return 15,F+4,u,N;
    else
        local Q,a=128*(u-128),z-128;
        local z=16384*x+(Q+a);
        return 20,3+F,z,x;
    end;
end,T=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O)
    if Z<=56 then
        if Z<=55 then
            local R,j=(x-128)*128,o-128;
            local o=16384*N+(j+R);
            return 94,3+F,h,E,a,o;
        else
            E[z]=u;
            return 30,F,h,E,a,x;
        end;elseif Z<=57 then
        local N,o,R=128*(a-128),z-128,16384*u;
        local z=o+N+R;
        return 106,3+F,h,E,z,x;elseif Z<=58 then
        local z=Q[66](O,F);
        return z<128 and 129 or 75,F,z,E,a,x;
    else
        local Q,z=128*(E-128),_-128;
        local E=16384*a+(Q+z);
        return 115,3+F,h,E,a,x;
    end;
end,[8]=table.insert,[44]=string.unpack,[71]=table.clear,[122]=table.create,Hf=function(Q,a,x,z,E,F,N,u,Z)
    if N<=20 then
        if N<=19 then
            return 7,F,E+1,u,Z;
        else
            local o=Q[66](z,E+3);
            local Q,z,_,h,O=16384*(u-128),2097152*(Z-128),a-128,128*(o%128),o%128;
            local R=2097152*(o-O);
            o=z+h+Q+(R+_);
            return 7,F,4+E,o,Z;
        end;elseif N<=21 then
        local Q=128*(Z-128);
        local z=a-128+x*16384+Q;
        return 11,3+F,E,u,z;
    else
        local Q,x=(u-128)*128,Z-128;
        return 14,F,E,x+(Q+a*16384),Z;
    end;
end,c=function(Q,a,x,z,E,F,N,u,Z,o)
    if x<=138 then
        if x<=137 then
            local _,h,O=Q[81](E,F),F+4,1+0;
            local R=1-O;
            return 116,{nil,_+0,O,R,Z},h,a,u,1,{},N;
        else
            local _=Q[66](E,F+1);
            return 128<=_ and 63 or 46,Z,F,a,u,z,o,_;
        end;elseif x<=139 then
        local _=Q[66](E,2+F);
        return 128>_ and 108 or 3,Z,F,a,_,z,o,N;elseif x<=140 then
        return 113,Z,F+1,a,u,z,o,N;
    else
        return 107,Z,F,Q[66](E,2),u,z,o,N;
    end;
end,kf=function(Q,Q,a,x,z,E,F)
    if Q<=134 then
        F[z+1]=x;
        F[3+z]=a;
        F[z+2]=E;
        return 87;elseif Q<=135 then
        return a>=197 and 1 or 196;
    else
        return a>176 and 114 or 37;
    end;
end,[22]=buffer.writeu32,[74]=function(Q,Q,Q,Q,Q)
    return function(Q)
        local a=Q[1];
        local x=Q[2];
        return function()
            local Q=1;
            while true do
                if Q<=0 then
                    return;
                else
                    a[4][a[6]](x[4][x[6]]);
                    Q=0;
                end;
            end;
        end;
    end;
end,Yf=function(Q,a,x,z,E,F,N,u)
    if E<=83 then
        F[x]=Q[70](u*x,N);
        return 39,a,F;elseif E<=84 then
        local x=Q[66](z,N+1);
        return x>=128 and 26 or 189,a,x;
    else
        return 139,a[4],F;
    end;
end,U=function(Q,a,x,z,E,F,N,u)
    if F<=119 then
        local Z=(N-128)*128+x;
        return 161,a+2,u,Z,E;elseif F<=120 then
        local x=Q[66](z,a);
        return 128<=x and 45 or 62,a,x,N,E;
    else
        local x=Q[66](z,a+2);
        return 128>x and 82 or 111,a,u,N,x;
    end;
end,[87]=function(Q,Q,Q,Q,Q,Q)
    return function(Q,Q,a,a)
        local a=Q[1];
        local x=Q[2];
        local z=Q[3];
        return function()
            local Q=0;
            while true do
                if Q<=0 then
                    a[4][a[6]]=true;
                    x[4][x[6]]=x[4][x[6]]-x[4][x[6]]%2+1;
                    z[4][z[6]]=(1044549*z[4][z[6]]+184408503)%268435456;
                    z[4][z[6]],Q=(20665*z[4][z[6]]+3751059)%268435456,1;
                else
                    return;
                end;
            end;
        end;
    end;
end,[127]=setmetatable,GI=function(Q,a,x,z,E,F,N,u,Z,o,_,h)
    if E<=156 then
        if E<=154 then
            return 117,x,1+a,u,Z,o;elseif E<=155 then
            return 145>=z and 99 or 192,x,a,u,Z,o;
        else
            local O,R=x[3],F(_);
            N[Z]=R;
            return 45,O,a,u,R,o;
        end;elseif E<=157 then
        local F,N=Q[66](h,u),u+1;
        if F<=18 then
            return 170,x,a,N,Z,o;
        else
            return 180,x,a,F,Z,N;
        end;elseif E<=158 then
        local Q,E=128*(u-128),o-128;
        local F=z*16384+(Q+E);
        return 200,x,a+3,F,Z,o;
    else
        local Q=Z+(u-128)*128;
        return 117,x,2+a,Q,Z,o;
    end;
end,eI=function(Q,a)
    local x={[1]=a};
    local a,z=Q:Mf(x);
    if a==1 then
        return z;
    end;
end,[34]=buffer.writebits,B={},[41]=buffer.writei32,[32]=getmetatable,i=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O)
    if u<=51 then
        if u<=50 then
            local R=Q[66](z,2+h);
            return R<128 and 55 or 147,h,_,Z,F,R,a;
        else
            return 11,h,1,Z,F,O,a;
        end;elseif u<=52 then
        local R,j=128*(Z-128),o-128;
        local o=16384*E+j+R;
        return 22,3+h,_,o,F,O,a;elseif u<=53 then
        local E,u,o=128*(a-128),x-128,16384*N;
        local x=u+E+o;
        return 23,h+3,_,Z,F,O,x;
    else
        local x=Q[66](z,1+h);
        return 128<=x and 76 or 10,h,_,Z,x,O,a;
    end;
end,[39]=select,o=function(Q,a,x,z,E,F,N,u)
    if N<=116 then
        local Z,o,_=u[4],u[3],u[2];
        local h,O=Z+o,o<=0;
        Z,o=h>=_,h<=_;
        _=O and Z or not O and o;
        u[4]=h;
        if _ then
            return 128,E,z,h,x;
        else
            return 88,E,z,a,x;
        end;elseif N<=117 then
        local N=Q[66](E,z);
        if 128>N then
            return 98,N,z,a,x;
        else
            return 39,E,z,a,N;
        end;
    else
        local Q,N,u=128*(x-128),F-128,16384*E;
        return 110,N+Q+u,z+3,a,x;
    end;
end,of=function(Q,a,x,z,E,F,N,u,Z,o)
    if N<=90 then
        local _=Q[66](o,F+1);
        return _<128 and 109 or 67,z,a,Z,_;elseif N<=91 then
        local F=Q[66](a,1+z);
        if 128>F then
            return 82,z,F,Z,x;
        else
            return 199,z,a,F,x;
        end;
    else
        local F,N,N=1+E,0,(155+(z+234)%256*253)%256;
        Q[64](Q.oI,0,(Q[70](N,234,(Q[66](a,F+0)))));
        return 45,-Q[66](Q.oI,u),a,Z,x;
    end;
end,[78]=table.pack,Mf=function(Q,a)
    local x,z,E,F=0,a[1];
    while true do
        if x<=1 then
            if x<=0 then
                x,z,E=a[1][4]and 2 or 1,a[1],a[2];
            else
                local N=a[1][7];
                if N then
                    x,z,E,F=4,a[1],a[2],N;
                else
                    x,z,E=3,a[1],a[2];
                end;
            end;elseif x<=2 then
            return 1,(Q[112](a[1]));elseif x<=3 then
            a[2]=a[1][6];
            local N={__index=function(u,Z)
                local o,_=Q:pI(a,u,Z);
                if o==1 then
                    return _;
                end;
            end};
            a[1][7]=N;
            x,z,E,F=4,a[1],a[2],N;
        else
            return 1,F;
        end;
    end;
    a[2]=E;
    a[1]=z;
    return 0;
end,Xf=function(Q,a,x,z,E,F,N)
    if N<=100 then
        if N<=99 then
            return 145<=x and 62 or 202,a,F;
        else
            return 31,F+(a-128)*128,2;
        end;elseif N<=101 then
        local x=F+1;
        local N=Q[66](E,x);
        return 128<=N and 84 or 13,x,N;
    else
        return 57>=z and 163 or 185,a,F;
    end;
end,BI=function(Q,a,x,z,E,F,N,u,Z,o,_)
    if a<=177 then
        if a<=176 then
            local h,O=x-1,1+0;
            local x=Z-O;
            return 66,{h+0,O,x,u,nil},z,_,o,F,N;
        else
            local x,Z,h=Q[51](o,3),Q[36](o,2),6608;
            if x~=3 then
                return 134,u,z,_,x,Z,h;
            else
                return 150,u,z,_,x,Z,N;
            end;
        end;elseif a<=178 then
        return 177,u,z,_+1,o,F,N;
    else
        local a=Q[66](z,2+E);
        if 128<=a then
            return 6,u,z,_,a,F,N;
        else
            return 42,u,a,_,o,F,N;
        end;
    end;
end,[85]=coroutine.isyieldable,[17]=bit32.lshift,d=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O)
    if o<=41 then
        if o<=40 then
            local R=Q[66](u,3+Z);
            local j,M,k,L,P=(N-128)*16384,2097152*(F-128),h-128,R%128*128,R%128;
            local F=2097152*(R-P);
            R=j+M+L+k+F;
            return 113,x,u,Z+4,O,R;
        else
            local F=Q[66](u,2+Z);
            return 128>F and 65 or 60,x,u,Z,O,F;
        end;elseif o<=42 then
        return 110,x,(a-128)*128+u,2+Z,O,N;elseif o<=43 then
        return 126,x[2],u,Z,O,N;
    else
        _[-2]=O;
        _[-1]={};
        Q[127](_,E);
        return 133,x,u,Z,Q[z](Q,_,nil,nil),N;
    end;
end,[100]=function(Q,Q,Q,Q,Q,Q)
    return function(Q,Q,Q,Q,a)
        local a=Q[1];
        local x=Q[2];
        return function()
            local Q,z,E=2;
            while true do
                if Q<=1 then
                    if Q<=0 then
                        a[4][a[6]]=(z+52956665)%268435456;
                        a[4][a[6]]=(835963*a[4][a[6]]+168308713)%268435456;
                        a[4][a[6]]=(1040113*a[4][a[6]]+131650351)%268435456;
                        Q,z,E=3,181127*a[4][a[6]]+231472461,268435456;
                    else
                        return;
                    end;elseif Q<=2 then
                    a[4][a[6]]=(447877*a[4][a[6]]+12665271)%268435456;
                    a[4][a[6]]=(92307*a[4][a[6]]+263886145)%268435456;
                    a[4][a[6]]=(137199*a[4][a[6]]+42466913)%268435456;
                    Q,z=0,1007381*a[4][a[6]];
                else
                    a[4][a[6]]=z%E;
                    a[4][a[6]]=(279557*a[4][a[6]]+98088087)%268435456;
                    a[4][a[6]]=(758739*a[4][a[6]]+50653747)%268435456;
                    x[4][x[6]],Q=(1*x[4][x[6]]+33990506)%268435456,1;
                end;
            end;
        end;
    end;
end,f=function(Q,a,x,z,E,F,N,u,Z)
    if Z<=128 then
        if Z<=127 then
            return 120,N[4],a,z,u,F;
        else
            local o,_=Q[81](x,a),a+4;
            local h=o/2;
            if o%2~=0 then
                return 69,N,_,z,h,F;
            else
                return 156,N,_,z,u,h;
            end;
        end;elseif Z<=129 then
        return 72,N,a+1,z,u,F;elseif Z<=130 then
        local Z=Q[66](x,3+a);
        local Q,x,o,_=(z-128)*16384,(E-128)*2097152,u-128,Z%128*128;
        local E=(Z-Z%128)*2097152+(Q+o)+_+x;
        return 56,N,a+4,E,u,F;
    else
        return 22,N,a+1,z,u,F;
    end;
end,[27]=string.pack,[9]=tostring,g=function(Q,a,x,z,E,F,N,u,Z,o,_)
    if Z<=6 then
        if Z<=5 then
            local h,O=(E-128)*128,_-128;
            return 11,N,o*16384+h+O,3,o,u,z;
        else
            local h,O=128*(z-128),a-128;
            local R=16384*x+O+h;
            return 56,N,3+E,_,o,u,R;
        end;elseif Z<=7 then
        local h=Q[66](F,E+3);
        local F,O,R,j,M=16384*(z-128),(a-128)*2097152,x-128,h%128*128,h%128;
        local a=(h-M)*2097152;
        h=F+O+(a+R+j);
        return 161,N,E+4,_,o,u,h;elseif Z<=8 then
        return 56,N,E+1,_,o,u,z;
    else
        local a=o-30928;
        local x,F,u=Q[122](a),Q[122](a),1+0;
        return 30,{nil,1-u,a+0,N,u},E,_,x,F,z;
    end;
end,r=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O,R)
    if E<=11 then
        if E<=10 then
            local j=h+(a-128)*128;
            return 79,F,2+R,_,N,u,O,j;
        else
            local j;
            local M=F[7];
            if 2==R then
                return 114,M,R,_,N,u,O,a;
            else
                return 48,F,R,j,M,u,O,a;
            end;
        end;elseif E<=12 then
        local j,M=(O-128)*128,z-128;
        local z=o*16384+j+M;
        return 161,F,3+R,_,N,u,z,a;elseif E<=13 then
        local z=Q[66](Z,R+3);
        local E,o,j,M=(a-128)*16384,2097152*(h-128),x-128,128*(z%128);
        local x=(z-z%128)*2097152+j+M+(E+o);
        return 79,F,4+R,_,N,u,O,x;
    else
        local x=Q[66](Z,R);
        return 128<=x and 81 or 140,F,R,_,N,x,O,a;
    end;
end,s=function(Q,a,x,z,E,F,N,u,Z,o,_)
    if N then
        if a<=0 then
            local N=u-30928;
            local h,O,R=Q[122](N),Q[122](N),1+0;
            return 61,{R,1-R,z,N+0,nil},h,_,O,o;
        else
            local N=Q[66](Z,0);
            return N<128 and 51 or 29,z,nil,N,x,o;
        end;elseif a<=2 then
        local N=Q[66](Z,2+_);
        return 128<=N and 95 or 59,z,u,_,x,N;elseif a<=3 then
        local a=Q[66](Z,_+3);
        local Q,N,Z,h,O=(x-128)*16384,2097152*(F-128),E-128,128*(a%128),a%128;
        local E=(a-O)*2097152;
        O=Q+(Z+h)+E+N;
        return 72,z,u,_+4,O,o;
    else
        return 36,z,u,1+_,x,o;
    end;
end,Rf=function(Q,a,x,z,E,F,N,u,Z,o,_)
    if Z<=28 then
        local h=128*(_-128)+x;
        return 184,u+2,h,o,x;elseif Z<=29 then
        local Z,h=128*(x-128),F-128;
        local O,R=16384*o+(h+Z),3+_;
        return 38,u,_,O,x;
    else
        local Z=(N+E*x)%256;
        Q[64](z,_,(Q[70](Z,Q[66](F,u+_),a)));
        return 204,u,_,o,Z;
    end;
end,gf=function(Q,a,x,z,E,F,N,u,Z)
    if z<=9 then
        local o=Q[66](Z,2+E);
        if 128<=o then
            return 24,u,E,N,Z,o;
        else
            return 29,u,E,N,o,F;
        end;elseif z<=10 then
        local z,o=128*(E-128),a-128;
        local a=16384*x+o+z;
        return 195,3+u,a,N,Z,F;
    else
        local a=Q[66](Z,u+1);
        return a>=128 and 25 or 106,u,E,a,Z,F;
    end;
end,jI=function(Q,a,x,z,E,F,N,u,Z)
    if u<=1 then
        if u<=0 then
            local o=Q[66](E,2+Z);
            return o>=128 and 25 or 19,Z,z,a,o;
        else
            local o=Q[66](E,2+Z);
            return o>=128 and 9 or 2,Z,z,o,x;
        end;elseif u<=2 then
        local u=128*(z-128)+(N-128+16384*a);
        return 33,Z+3,u,a,x;
    else
        local N=(Z+E*F)%256;
        local u=(Z+E*N)%256;
        local o=(Z+u*E)%256;
        local _,h,O,R=(Z+o*E)%256,Q.OI,256*u,65536*o;
        h[F]=O+16777216*_+(N+R);
        Q.KI[F]=_;
        return 10,Z,z,a,x;
    end;
end,F=function(Q,a,x,z,E,F,N,u)
    if a<=30 then
        local a,Z,o=z[2],z[5],z[3];
        local _,h=a+Z,Z<=0;
        Z,a=_>=o,_<=o;
        o=h and Z or not h and a;
        z[2]=_;
        if o then
            return 84,F,E,_;
        else
            return 127,F,E,x;
        end;
    else
        local a=Q[66](u,F+3);
        local Q,z,u,Z=16384*(E-128),(x-128)*2097152,N-128,128*(a%128);
        local E=(a-a%128)*2097152+(z+u)+(Q+Z);
        return 106,4+F,E,x;
    end;
end,R=function(Q,a,x,z,E,F,N,u)
    if a<=32 then
        local Z,o=128*(z-128),N-128;
        local N=16384*x+(Z+o);
        return 113,E+3,N,x;elseif a<=33 then
        local a=(x-128)*128+u;
        return 137,2+E,z,a;
    else
        local a=Q[66](F,2+E);
        return a<128 and 74 or 64,E,z,a;
    end;
end,S=function(Q,a,x,z,E,F,N,u,Z)
    if Z<=91 then
        return 58,128*(u-128)+a,2+F,N;
    else
        local F=Q[66](x,3+a);
        local Q,x,Z,o=(N-128)*16384,(z-128)*2097152,E-128,128*(F%128);
        local z=Q+(Z+(F-F%128)*2097152)+x+o;
        return 36,u,4+a,z;
    end;
end,X=function(Q,a,x,z,E,F,N)
    if a<=124 then
        local u=Q[66](z,N);
        return u<128 and 132 or 54,E,x,u;elseif a<=125 then
        local a=Q[66](z,1+N);
        return 128>a and 148 or 25,a,x,F;
    else
        local a=Q[66](z,N);
        return a<128 and 4 or 26,E,a,F;
    end;
end,[29]=function(Q,Q,Q,Q,Q,Q)
    return function(Q,a,a)
        local a=Q[1];
        local x=Q[2];
        return function()
            local Q=1;
            while true do
                if Q<=0 then
                    return;
                else
                    a[4][a[6]]=a[4][a[6]]-a[4][a[6]]%2+1;
                    x[4][x[6]]=(47361*x[4][x[6]]+56085839)%268435456;
                    x[4][x[6]],Q=(123353*x[4][x[6]]+98008167)%268435456,0;
                end;
            end;
        end;
    end;
end,[118]=bit32.bnot,[36]=bit32.rshift,[35]=bit32.lrotate,a=function(Q,...)
    return(...)();
end,[113]=error,[70]=bit32.bxor,xf=function(Q,a,x,z,E,F,N,u)
    if a<=128 then
        local Z=z+(N-128)*128;
        return 200,2+x,Z;elseif a<=129 then
        local a=N+1;
        local Z=Q[66](u,a);
        return 128<=Z and 73 or 113,a,Z;
    else
        local a=Q[66](E,x+3);
        local Q,E,u,Z=16384*(N-128),2097152*(F-128),z-128,a%128*128;
        local z=Q+((a-a%128)*2097152+u)+(Z+E);
        return 117,4+x,z;
    end;
end,[68]=buffer.readf64,zf=function(Q,Q,a,x,z,E,F)
    if x<=51 then
        return 3,E[5],a,z;elseif x<=52 then
        local x,N=(Q-128)*128+a,2+F;
        return 38,E,x,z;
    else
        local Q,x,F=E[4],E[3],E[1];
        local N,u=Q+x,x<=0;
        x,Q=N>=F,N<=F;
        F=u and x or not u and Q;
        E[4]=N;
        if F then
            return 123,E,a,N;
        else
            return 32,E,a,z;
        end;
    end;
end,HI=function(Q,a,x,z,E,F,N)
    if N<=160 then
        local u=Q[66](E,1+F);
        if u>=128 then
            return 9,a,F,x,E,u;
        else
            return 52,a,F,x,u,z;
        end;elseif N<=161 then
        return 191,a,F,1+x,E,z;
    else
        local Q,N=128*(a-128),F-128;
        return 31,N+(16384*x+Q),3,x,E,z;
    end;
end,bf=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O)
    if a<=49 then
        local a,R=Q.KI[u],4;
        Q[22](Q.oI,R,(Q[70](Q[81](O,E+R),Q.OI[a],o)));
        R=Q.KI[a];
        return 45,u,Q[68](Q.oI,N),N,O,_,z,Z,x,F;
    else
        local a,x,z,E=1+u,(o+134)%256,2256963206,0;
        local F,N,u=Q[22],Q.oI,Q[81](h,a+E);
        F(N,E,(Q[70](Q.OI[x],u,z)));
        u=Q.KI[x];
        E=4;
        return 40,a,z,u,E,Q[22],Q.oI,Q[81](h,E+a),Q.OI[u],Q[70];
    end;
end,[43]=pcall,mf=function(Q,a,x,z,E,F,N,u,Z,o)
    if F<=141 then
        local _,h,O=N[5],N[3],N[2];
        local R,j=_+h,h<=0;
        h,_=R>=O,R<=O;
        O=j and h or not j and _;
        N[5]=R;
        if O then
            return 63,o,R,x,Z;
        else
            return 36,o,z,x,Z;
        end;elseif F<=142 then
        return 134,o,z,x,1+Z;
    else
        local F=Q[66](a,3+x);
        local Q,a,N,_,h=16384*(o-128),2097152*(E-128),u-128,F%128*128,2097152*(F-F%128);
        return 81,a+(N+Q)+(_+h),z,x+4,Z;
    end;
end,_=function(Q,a,x,z,E,F,N,u,Z,o,_)
    if o<=77 then
        if o<=75 then
            local h=Q[66](z,1+Z);
            return h>=128 and 139 or 67,a,Z,h,u,E;elseif o<=76 then
            local h=Q[66](z,2+Z);
            return 128>h and 77 or 13,a,Z,N,u,h;
        else
            local Q,z=128*(u-128),F-128;
            local F=16384*E+Q+z;
            return 79,a,Z+3,N,F,E;
        end;elseif o<=78 then
        return 143,a[3],Z,N,u,E;elseif o<=79 then
        x[_]=u;
        return 149,a,Z,N,u,E;
    else
        return 23,a,1+Z,N,u,E;
    end;
end,[16]=buffer.readstring,q=function(Q,a,x,z,E,F,N,u,Z,o,_)
    if a<=157 then
        local h=Q[66](E,1+u);
        return 128>h and 142 or 2,z,u,h,F;elseif a<=158 then
        local a,h,O,R=Q[66](E,3+u),16384*(F-128),2097152*(N-128),o-128;
        local Q=128*(a%128)+(O+(h+2097152*(a-a%128)))+R;
        return 22,z,4+u,Z,Q;
    else
        local Q,a=128*(z-128),u-128;
        return 58,16384*x+Q+a,3+_,Z,F;
    end;
end,[33]=function(Q,a,x,x,z,E,E,E,E,F,N,u,Z,o,_,_,_)
    local _,h,O,R,j,M,k,L,P,W,C,y,q=Q[122],Q[43],Q[116],Q[78],Q[39],Q[70],Q[66],Q[22],Q[81],Q[64],Q[42],Q[93],Q.PI;
    local function d(f)
        local f,t,g,i,G,J,s,H,A,p,v,b,r=_,h,O,R,j,M,k,L,P,W,C,y,q;
        local function _(...)
            local h=f;
            local O,R,j,M=h(N),z;
            local z,N,k,L,P,W,C,y,q=v,g,i,G,J,s,H,A,p;
            local f,g,i,G,J=t(function(...)
                local t,s,H;
                while true do
                    local A=x[R];
                    if A>=3 then
                        if A>=4 then
                            if A==5 then
                                t,s,H=Z[R],{...},u[R];
                                N(s,1,t-1,H,O);
                                O[H+t-1]=k(L(t,...));
                            else
                            end;
                        else
                            local k,L,t=F[R],u[R],E[6];
                            local s=P(t[k],99715046);
                            t[k]=s;
                            t,k=E[5],s+1;
                            s=W(t,k);
                            local E,H;
                            if s<128 then
                                E,H=s,k+1;
                            else
                                local p=W(t,k+1);
                                if p<128 then
                                    E,H=(s-128)*128+p,k+2;
                                else
                                    local v=W(t,k+2);
                                    if v<128 then
                                        E,H=(s-128)*128+(p-128)+v*16384,k+3;
                                    else
                                        local X=W(t,k+3);
                                        E,H=(s-128)*16384+(p-128)*2097152+(v-128)+X%128*128+(X-X%128)*2097152,k+4;
                                    end;
                                end;
                            end;
                            s,k=L*16843009,H+E;
                            local p=k-E%4;
                            for E=H,p-1,4 do
                                C(t,E,(P(y(t,E),s)));
                            end;
                            for E=p,k-1,1 do
                                q(t,E,(P(W(t,E),L)));
                            end;
                            s,L,p=R,R,R;
                            F[R]=16;
                            u[s]=31;
                            Z[L]=93;
                            x[p]=4;
                        end;
                    else
                        if A>=1 then
                            if A~=2 then
                                O[u[R]](o[R]);
                            else
                                O[u[R]]=print;
                            end;
                        else
                            if j then
                                for x in z,j,nil do
                                    local E=j[x];
                                    if E then
                                        E[4]=E;
                                        E[5]=O[x];
                                        E[6]=5;
                                        j[x]=nil;
                                    end;
                                end;
                            end;
                            if M then
                                for x,E in z,M,nil do
                                    local F=E[5];
                                    if M then
                                        E=M[x];
                                        if E then
                                            local u,Z=x+F-1,h(F);
                                            N(O,x,u,1,Z);
                                            E[4]=Z;
                                            E[6]=1;
                                            M[x]=nil;
                                        end;
                                    end;
                                end;
                            end;
                            return false,false;
                        end;
                    end;
                    R+=1;
                end;
            end,...);
            if f then
                if g then
                    if i then
                        return O[G](b(J,1,J.n));
                    else
                        return O[G](b(O,G+1,J));
                    end;elseif G then
                    if i then
                        return b(G,1,G.n);
                    else
                        return b(O,G,J);
                    end;
                end;
            else
                if j then
                    for x in z,j,nil do
                        local E=j[x];
                        if E then
                            E[4]=E;
                            E[5]=O[x];
                            E[6]=5;
                            j[x]=nil;
                        end;
                    end;
                end;
                if M then
                    for x,E in z,M,nil do
                        local z=E[5];
                        if M then
                            E=M[x];
                            if E then
                                local F=h(z);
                                N(O,x,x+z-1,1,F);
                                E[4]=F;
                                E[6]=1;
                                M[x]=nil;
                            end;
                        end;
                    end;
                end;
                r(Q,g,R,a);
            end;
        end;
        return _;
    end;
    return d;
end,Ef=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O,R)
    if N<=38 then
        local j,M=Q[122](Z),1+0;
        local k=1-M;
        return 141,{nil,Z+0,M,z,k},j,Z,O;elseif N<=39 then
        local N,j,M=z[4],z[3],z[2];
        local k,L=N+j,j<=0;
        j,N=k>=M,k<=M;
        M=L and j or not L and N;
        z[4]=k;
        if M then
            return 83,z,a,Z,k;
        else
            return 118,z,a,Z,O;
        end;
    else
        u(F,O,(_(Z,E,h)));
        local E,F=Q.KI[x],8;
        Q[22](Q.oI,F,(Q[70](Q[81](o,F+a),Z,Q.OI[E])));
        local x,x=Q.KI[E],Q.oI;
        local E,F,N=Q[57](x,R),Q[57](x,4),Q[57](x,8);
        return 45,z,a,Q[123](E,F,N),O;
    end;
end,y=function(Q,a,x,z,E,F,N,u)
    if E<=122 then
        local E=Q[66](F,2+x);
        if 128>E then
            return 118,E,a,x,N;
        else
            return 87,F,a,x,E;
        end;
    else
        local E=Q[66](F,3+z);
        local Q,Z,o,_=(a-128)*16384,(x-128)*2097152,u-128,E%128*128;
        return 58,F,o+(E-E%128)*2097152+(Z+Q+_),4+z,N;
    end;
end,yf=function(Q,Q,a,x,z,E)
    if a<=96 then
        return 174,1+Q,z;elseif a<=97 then
        local a,F,N=x[2],x[4],x[3];
        local u,Z=a+F,F<=0;
        a,F=u>=N,u<=N;
        N=Z and a or not Z and F;
        x[2]=u;
        if N then
            return 157,Q,u;
        else
            return 47,Q,z;
        end;
    else
        return 235>E and 126 or 74,Q,z;
    end;
end,W=function(Q,...)
    return(...)[...];
end,Df=function(Q,a,x,z,E,F,N,u,Z,o,_)
    if N<=22 then
        if N<=21 then
            local h,O,R=_[4],_[3],_[5];
            local j,M=h+O,O<=0;
            h,O=j>=R,j<=R;
            R=M and h or not M and O;
            _[4]=j;
            if R then
                return 146,u,E,x,j;
            else
                return 60,u,E,x,F;
            end;
        else
            local _=(E-128)*128+x;
            return 122,u+2,_,x,F;
        end;elseif N<=23 then
        o[0]=x;
        o[-1]=E;
        return 97,u,z,x,F;
    else
        local N=Q[66](x,E+3);
        local Q,x,o,_,h=(z-128)*16384,(a-128)*2097152,Z-128,128*(N%128),N%128;
        local a=(N-h)*2097152;
        h,N=x+(_+o+(Q+a)),E+4;
        return 38,u,E,h,F;
    end;
end,LI=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O,R,j)
    if u<=196 then
        local M,k,L=a+1,253,155;
        local P,W=0,(L+k*((113+o)%256))%256;
        return 27,h,M,113,k,L,P,W,Q[64],Q.oI,Q[66](Z,M+P),Q[70];elseif u<=197 then
        local u,Z=h[4],Q[66](z,R);
        return 128<=Z and 193 or 120,u,Z,a,o,E,F,O,z,N,_,j;
    else
        local u=Q[66](z,3);
        local Q,Z,R,M,k=(x-128)*16384,2097152*(a-128),o-128,u%128*128,(u-u%128)*2097152;
        return 31,h,R+(Z+M+(Q+k)),4,o,E,F,O,z,N,_,j;
    end;
end,[94]=string.gsub,PI=function(Q,a,x,z)
    local E,F,N,u,Z,o,_,h=Q[113],Q[91],Q[21],7,a,z,x;
    while true do
        if u<=3 then
            if u<=1 then
                if u<=0 then
                    u,h=3,"?";
                else
                    return;
                end;elseif u<=2 then
                E(Z,0);
                u=1;
            else
                o(_..h..": "..Z,0);
                u=1;
            end;elseif u<=5 then
            if u<=4 then
                x=o[_];
                if x then
                    u,o,_,h=3,E,"LPH:",x;
                else
                    u,o,_=0,E,"LPH:";
                end;
            else
                u=F(Z,"%:[^%d%D]?([%d]%d*)[^%s%S]-[\10\13:][^%x%X]-")and 4 or 2;
            end;elseif u<=6 then
            E(Z,1);
            u=1;
        else
            u=N(Z)=="string"and 5 or 6;
        end;
    end;
end,[109]=rawset,[60]=string.sub,VI=function(Q,a,x,z,E,F,N,u)
    if a<=180 then
        return 121>=N and 182 or 119,N,z;elseif a<=181 then
        local a=Q[66](u,E+2);
        return a<128 and 131 or 95,N,a;
    else
        local a=Q[66](x,F);
        return a<128 and 33 or 12,a,z;
    end;
end,[37]=assert,[76]=vector.create,nf=function(Q,a,x,z,E,F,N,u,Z,o,_,h,O,R)
    if R<=8 then
        if R<=7 then
            local j,M,k,L=(N+z)%256,Q[62](F),16843009*N,F-F%4;
            local F,P=L-1,4+0;
            return 30,{nil,0-P,F+0,x,P},j,253,155,M,k,L;
        else
            local F=Q[66](E,1+h);
            return 128>F and 28 or 0,x,z,F,O,a,_,Z;
        end;elseif R<=9 then
        local F=Q[66](a,N+1);
        return 128<=F and 15 or 4,x,z,o,F,a,_,Z;
    else
        local F,N=Q[22],Q[81](E,h+u);
        F(a,u,(Q[70](Q.OI[z],_,N)));
        return 30,x,Q.KI[z],o,O,a,_,Z;
    end;
end,[96]=string.byte,O=function(Q,a,x,z,E,F,N)
    if F<=97 then
        if F<=96 then
            local u,Z,o=z[3],z[4],z[5];
            local _,h=u+Z,Z<=0;
            Z,u=_>=o,_<=o;
            o=h and Z or not h and u;
            z[3]=_;
            if o then
                return 134,x,N,_;
            else
                return 66,x,N,a;
            end;
        else
            local z=Q[66](E,x);
            return z>=128 and 89 or 131,x,z,a;
        end;elseif F<=98 then
        return 110,1+x,N,a;elseif F<=99 then
        local z=Q[66](E,1+x);
        return z>=128 and 121 or 33,x,z,a;
    else
        return 116,x,N+1,a;
    end;
end,Af=function(Q,a,x,z,E,F,N,u)
    if z<=54 then
        local Z=(u-128)*128+a;
        return 116,F+2,Z,a,E;elseif z<=55 then
        local z,Z,o=Q[22],Q.oI,Q[81](x,N+F);
        z(Z,N,(Q[70](Q.OI[a],u,o)));
        Z,z=Q.KI[a],Q.oI;
        local N,Z=Q[57](z,E),Q[57](z,4);
        return 45,F,u,Q[30](N,Z),E;
    else
        return 81,F,x+(u-128)*128,a,E+2;
    end;
end,A=function(Q,a,x,z,E,F,N,u,Z,o)
    if o<=71 then
        if o<=70 then
            return 115,N,F+1,E,z;
        else
            return 161,N,F+1,E,z;
        end;elseif o<=72 then
        local _=Q[66](x,F);
        return 128>_ and 70 or 157,N,F,_,z;elseif o<=73 then
        local o=Q[66](x,a+3);
        local Q,x,_,h,O=16384*(N-128),2097152*(F-128),E-128,o%128*128,(o-o%128)*2097152;
        return 0,Q+x+(O+_+h),a+4,E,z;
    else
        local Q,a,x=128*(z-128),u-128,Z*16384;
        local z=a+Q+x;
        return 112,N,F+3,E,z;
    end;
end,[97]=buffer.len,[108]=string.format},{}):yI(...);