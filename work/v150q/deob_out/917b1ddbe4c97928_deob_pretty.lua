return setmetatable({[88]=buffer.readi32,[43]=buffer.readbits,[97]=string.format,[12]=table.move,wk=function(G,y,W,w,_,k,p,l,h,P,m,Q)
    if P<=303 then
        if P<=302 then
            local o,D=h-128,(k-128)*16384;
            local s,v=o+128*_+D,3+y;
            return 271,m[1],m[2],v,Q,l,s,_;
        else
            local o,D=l-128,16384*(h-128);
            local s,v=o+(128*k+D),3+y;
            return 136,m[1],m[2],v,Q,s,h,_;
        end;elseif P<=304 then
        local k,o=(y-128)*128+l,Q+2;
        return 152,m[1],m[2],k,o,l,h,_;elseif P<=305 then
        local k=Q+1;
        return 290,m[1],m[2],y,k,l,h,_;
    else
        local k,P,o,D=G[115](W,Q+3),2097152*(_-128),128*(p-128),w-128;
        local G,W=16384*(k%128),(k-k%128)*2097152;
        local w,_=G+(o+D)+W+P,Q+4;
        return 244,m[1],m[2],y,_,l,h,w;
    end;
end,JR=function(G,y,W,w,_,k,p,l,h,P,m,Q,o,D)
    if p<=33 then
        if p<=32 then
            local s,v,b,M=G[115](D,3),(k-128)*2097152,(o-128)*128,P-128;
            local V,Y=16384*(s%128),2097152*(s-s%128);
            return 105,b+v+(V+M)+Y,4,P,W,l,m,D,Q,h,y,w;
        else
            return 93,k,1+o,P,W,l,m,D,Q,h,y,w;
        end;elseif p<=34 then
        local p,s,v,b=G[115](_,3+o),2097152*(W-128),128*(l-128),m-128;
        local _,M=v+(16384*(p%128)+2097152*(p-p%128)+(b+s)),4+o;
        return 109,k,o,P,_,l,m,D,Q,h,y,w;
    else
        local y,w,_,p,l=o+1,77,129,(32+k)%256,0;
        return 39,y,32,w,W,_,G[3](2),l,(_+w*p)%256,G[123],G[115],y+l;
    end;
end,uk=function(G,y,W,w,_,k,p,l,h,P)
    if _<=180 then
        if _<=179 then
            local m=128*(P-128)+l;
            return 190,k[1],k[2],p,m,2,y,w,W;
        else
            p[y]=w;
            local m,Q=p[3],G[115](h,l);
            return not(128<=Q)and 237 or 225,k[1],k[2],p,P,l,m,Q,W;
        end;elseif _<=181 then
        local m=p+1;
        return 301,k[1],k[2],m,P,l,y,w,W;elseif _<=182 then
        local _,m=l+128*(P-128),p+2;
        return 301,k[1],k[2],m,_,l,y,w,W;
    else
        local W=G[115](h,2+l);
        return not(128<=W)and 127 or 313,k[1],k[2],p,P,l,y,w,W;
    end;
end,IR=function(G,y,W,w,_,k,p,l,h,P)
    if h<=71 then
        if h<=70 then
            return 210,_,k(w,P,l),k,l,y,p,W;
        else
            return 23<p and 43 or 1,_,w,k,l,y,p,W;
        end;elseif h<=72 then
        local h,m,Q,o=(w+187)%256,G[3](l),l-1,1+0;
        return 141,{_,nil,o,0-o,Q+0},h,k,187,77,129,m;
    else
        local h,m,Q,o=G[115](P,w+3),2097152*(k-128),(l-128)*128,y-128;
        local G=h%128*16384;
        local k=m+2097152*(h-h%128)+(G+(Q+o));
        return 226,_,4+w,k,l,y,p,W;
    end;
end,qI=function(G,y,W,w,_,k,p,l,h,P,m,Q)
    if k<=158 then
        P(_,l,m);
        local k,P=4,(y+W*w)%256;
        G[123](_,k,(G[5](G[115](Q,h+k),P,p)));
        k=5;
        local m=(P*W+y)%256;
        G[123](_,k,(G[5](p,m,(G[115](Q,h+k)))));
        return 211,W,6,W*m+y;
    else
        local y=G[115](Q,p+1);
        return y<128 and 81 or 0,y,l,w;
    end;
end,oR=function(G,y,W,w)
    local _=G[2];
    _();
    local k=G.Qk;
    for G,p in y,W,w do
        _(k,G,p);
    end;
end,d=function(G,y,W,w,_,k,p,l,h,P)
    if w<=67 then
        if w<=66 then
            local m=G[115](y,1+p);
            return not(m>=128)and 242 or 9,W[1],W[2],p,k,P,m;
        else
            local G,y=_+(P-128)*128,2+p;
            return 195,W[1],W[2],y,k,G,_;
        end;elseif w<=68 then
        local G,y=128*(k-128)+l,2+p;
        return 327,W[1],W[2],y,G,P,_;elseif w<=69 then
        return not(h[h[2]]==1)and 189 or 4,W[1],W[2],p,k,P,_;
    else
        local G,y=l+(k-128)*128,p+2;
        return 307,W[1],W[2],y,G,P,_;
    end;
end,[9]=buffer.readu32,e=function(G,G,y,W,w,_,k,p)
    if y<=25 then
        local y,l,h=_[1],_[4],_[3];
        local P,m=y+l,l<=0;
        local l,Q,o=not m,P>=h,P<=h;
        y=m and Q or l and o;
        _[1]=P;
        if y then
            return 230,w[1],w[2],k,G,P;
        else
            return 167,w[1],w[2],k,G,W;
        end;
    else
        local y,_=G-128,16384*(p-128);
        local G,p=y+(W*128+_),k+3;
        return 122,w[1],w[2],p,G,W;
    end;
end,ER=function(G,y,W,w,_,k,p)
    if W<=7 then
        local l=G[115](k,p);
        if not not(l>=128)then
            return 42,k,l;
        else
            return 38,l,_;
        end;elseif W<=8 then
        local W=G[115](y,p);
        return not(W>=128)and 113 or 215,W,_;
    else
        return w<77 and 117 or 166,k,_;
    end;
end,gk=function(G,y,W,w,_,k,p,l,h,P)
    if W<=242 then
        if W<=240 then
            local m=G[115](P,2+y);
            return not(m<128)and 0 or 14,l[1],l[2],k,y,h,m;elseif W<=241 then
            local m=1+k;
            return 271,l[1],l[2],m,y,h,w;
        else
            local m,Q=_+128*(h-128),2+y;
            return 208,l[1],l[2],k,Q,m,w;
        end;elseif W<=243 then
        local m=1+y;
        return 152,l[1],l[2],k,m,h,w;elseif W<=244 then
        p[h]=_;
        return 94,l[1],l[2],k,y,h,w;
    else
        local W=G[115](P,2+y);
        return W<128 and 37 or 40,l[1],l[2],k,y,h,W;
    end;
end,Hk=function(G,y,W,w,_,k,p,l,h,P)
    if p<=293 then
        if p<=292 then
            k[_]=l;
            local k=G[115](y,w);
            return 128>k and 312 or 308,h[1],h[2],W,w,P,6,k;
        else
            local k=G[115](y,W);
            return not not(128<=k)and 83 or 184,h[1],h[2],W,w,P,_,k;
        end;elseif p<=294 then
        local k=G[115](y,w);
        return k<128 and 314 or 100,h[1],h[2],W,w,8,k,l;elseif p<=295 then
        local k=G[115](y,1+w);
        return not(128>k)and 10 or 247,h[1],h[2],W,w,k,_,l;
    else
        local G=W-128;
        local y,W=16384*(P-128)+(G+_*128),w+3;
        return 138,h[1],h[2],y,W,P,_,l;
    end;
end,Wk=function(G,y,W,w,_,k,p,l,h,P,m,Q)
    if p<=206 then
        if p<=205 then
            local o,D=(_-128)*128+y,2+k;
            return 268,l,h[1],h[2],w,D,m,W,o;
        else
            local y,o=G[9](Q,w),w+4;
            local D,s,v,b=G[9](Q,o),4+o,k-k%1,1+0;
            return 151,{l,v-b,b,nil,y+0},h[1],h[2],y,D,m,s,_;
        end;elseif p<=207 then
        local y,o=128*(W-128)+_,k+2;
        return 187,l,h[1],h[2],w,o,m,y,_;elseif p<=208 then
        P[m]=W;
        local y=G[115](Q,k);
        return 128>y and 11 or 145,l,h[1],h[2],w,k,3,y,_;
    else
        return not not(0~=w)and 298 or 294,l,h[1],h[2],w,k,m,W,_;
    end;
end,t=function(G,y,W,w,_,k,p,l,h,P)
    if _<=2 then
        local m,Q=128*(W-128)+l,2+y;
        return 251,p[1],p[2],Q,m,k;elseif _<=3 then
        local _=G[115](w,y+1);
        return not(_<128)and 240 or 20,p[1],p[2],y,W,_;
    else
        local w,_=h[h[11]],h[h[14]];
        w[0]=h[h[9]];
        _[0]=h[h[12]];
        G[92](w,P);
        G[92](_,P);
        return 29,p[1],p[2],y,W,k;
    end;
end,lR=function(G,y,W,w,_,k,p,l,h,P,m,Q)
    if _<=93 then
        if _<=92 then
            local o=h[h[4]]-1;
            h[h[4]]=o;
            return not(0==o)and 210 or 60,P,h,k,p,w,y,W,Q,m;
        else
            local o,D,s,v,b=G[6],(h+28)%256,G[3](l),l-1,1+0;
            local l=0-b;
            return 88,{nil,b,v+0,P,l},D,k,28,w,o,77,129,s;
        end;elseif _<=94 then
        local _=G[115](p,h+2);
        return 128>_ and 76 or 73,P,h,k,p,_,y,W,Q,m;
    else
        local _=k+1;
        local k=G[115](w,_);
        return 128>k and 176 or 19,P,_,k,p,w,y,W,Q,m;
    end;
end,EI=function(G,y,W,w,_,k,p,l,h,P,m,Q,o,D,s)
    if p<=191 then
        if p<=190 then
            local v,b=o-128,(h-128)*16384;
            local M=l*128+v+b;
            return 214,w,P,3+D,_,M;
        else
            return 210,w[2],P,D,_,o;
        end;elseif p<=192 then
        W(l,k,(G[5](D,m(Q,s),y)));
        local W,k=1,(o*y+h)%256;
        G[123](l,W,(G[5](G[115](Q,P+W),D,k)));
        return 210,w,G[29](l,_),D,_,o;
    else
        local y,W,k,p=G[115](Q,D+3),2097152*(_-128),128*(o-128),h-128;
        local G,_=y%128*16384,(y-y%128)*2097152;
        y=G+(p+k)+(_+W);
        return 209,w,P,4+D,y,o;
    end;
end,hR=function(G,y,W,w,_,k,p,l,h,P,m,Q)
    if _<=116 then
        if _<=115 then
            local o=G[115](h,w+1);
            if o<128 then
                return 57,y,o,p,w,k,Q,m,l,P;
            else
                return 37,y,h,p,w,o,Q,m,l,P;
            end;
        else
            return 202,y,h+1,p,w,k,Q,m,l,P;
        end;elseif _<=117 then
        local _,o,D,s,v,b=1+h,77,129,(y+215)%256,G[3](8),0;
        local M=(s*o+D)%256;
        G[123](v,b,(G[5](215,M,(G[115](W,b+_)))));
        return 200,_,215,o,w,D,v,1,(D+o*M)%256,G[123];
    else
        local G,_=W+(w-128)*128,h+2;
        return 109,y,h,p,G,k,Q,m,l,P;
    end;
end,gR=function(G,y,W,w,_,k,p,l,h,P,m,Q,o,D,s)
    if P<=26 then
        if P<=25 then
            local v=y+(l-128)*128;
            return 165,k,h,p+2,v,m,s,W,Q;
        else
            W(D,m,(G[5](s,_,(Q(p,w)))));
            local v,b=4,(y+s*l)%256;
            G[123](D,v,(G[5](G[115](p,h+v),b,_)));
            v=5;
            local M=(y+l*b)%256;
            return 31,k,h,p,l,v,M,G[123],(G[5](G[115](p,v+h),M,_));
        end;elseif P<=27 then
        W(D,m,(G[5](_,Q(l,w),s)));
        local w,P=2,(y+s*o)%256;
        G[123](D,w,(G[5](_,P,(G[115](l,h+w)))));
        w=3;
        local v=(y+o*P)%256;
        G[123](D,w,(G[5](G[115](l,w+h),v,_)));
        return 210,k,G[9](D,p),p,l,m,s,W,Q;
    else
        local y,w=k[5],G[115](m,o);
        return 128>w and 56 or 55,y,w,p,l,m,s,W,Q;
    end;
end,[92]=setmetatable,kR=function(G,y,W,w,_,k,p)
    if _<=138 then
        if _<=137 then
            local l=G[115](p,w+1);
            return 128>l and 230 or 63,W,w,p,l;
        else
            return 208,W,w+1,p,k;
        end;elseif _<=139 then
        local G,_=w-128,(y-128)*16384;
        local y=p*128+G+_;
        return 149,3+W,y,p,k;
    else
        return 165,W,w,p+1,k;
    end;
end,[121]=getmetatable,sk=function(G,y,W,w,_,k,p,l,h,P,m,Q)
    if l<=298 then
        if l<=297 then
            local o,D=_-128,16384*(h-128);
            local s,v=o+(k*128+D),3+m;
            return 319,p,Q[1],Q[2],w,P,v,s,y,h,k;
        else
            local o=G[115](y,m);
            return not(128>o)and 295 or 201,p,Q[1],Q[2],w,o,m,_,y,h,k;
        end;elseif l<=299 then
        W[h]=k;
        local W=G[115](y,m);
        return W<128 and 289 or 165,p,Q[1],Q[2],w,P,m,_,y,15,W;elseif l<=300 then
        local W=G[115](y,m+2);
        return 128>W and 297 or 147,p,Q[1],Q[2],w,P,m,_,y,h,W;
    else
        local y,W,_,l=(w+143)%256,G[3](P),P-1,1+0;
        local G=0-l;
        return 169,{l,_+0,p,G,nil},Q[1],Q[2],y,143,77,129,W,h,k;
    end;
end,[21]=coroutine.create,[87]=type,FR=function(G,y,W,w,_,k,p)
    if w<=0 then
        local l=G[115](_,W+2);
        return not(128>l)and 193 or 52,p,W,l;elseif w<=1 then
        local w=W+1;
        local l=G[115](y,w);
        return l<128 and 125 or 91,w,l,k;
    else
        local y=G[_];
        if not not y then
            return 92,y,W,k;
        else
            return 102,p,W,k;
        end;
    end;
end,[6]=buffer.tostring,SR=function(G,y,W,w,_,k,p,l,...)
    if l<=18 then
        if l<=17 then
            local h,P,m,Q=G[115](p,3+w),(y-128)*2097152,(_-128)*128,W-128;
            local W,o=16384*(h%128),2097152*(h-h%128);
            h=P+W+Q+(o+m);
            return 28,p,4+w,k,h,_;
        else
            local W=G[115](p,w);
            return not(128>W)and 32 or 1,p,w,k,W,_;
        end;elseif l<=19 then
        local W=G[115](p,1+w);
        return not(128>W)and 0 or 13,p,w,k,y,W;
    else
        G.Y=...;
        local y,W=G.Y,G[23];
        local w=G[115](y,W);
        return not(128>w)and 19 or 25,y,W,{},w,_;
    end;
end,[52]=buffer.copy,[103]=buffer.writestring,b=function(G,G)
    G[2]=nil;
    return true,231,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,Nk=function(G,y,W,w,_,k,p,l,h,P)
    if y<=288 then
        if y<=287 then
            local m,Q=W-128,16384*(k-128);
            local o,D=m+(128*l+Q),_+3;
            return 180,h[1],h[2],D,P,o,k,l;
        else
            local m=G[115](p,2+_);
            return not not(128<=m)and 175 or 75,h[1],h[2],_,P,W,k,m;
        end;elseif y<=289 then
        local m=_+1;
        return 259,h[1],h[2],m,P,W,k,l;elseif y<=290 then
        w[P]=W;
        local y=G[115](p,_);
        return y<128 and 133 or 267,h[1],h[2],_,2,y,k,l;
    else
        local G,y=l+(k-128)*128,2+_;
        return 244,h[1],h[2],y,P,W,G,l;
    end;
end,rk=function(G,y,W,w,_,k,p,l)
    if y<=13 then
        if y<=12 then
            local h=l+128*(p-128);
            return 1,10,2+_,w,h;
        else
            local l=(w-128)*128+W;
            return 1,2,_+2,l,p;
        end;elseif y<=14 then
        local l,h,P,m=G[115](k,_+3),(w-128)*2097152,128*(W-128),p-128;
        local W=l%128*16384;
        local Q=P+(m+2097152*(l-l%128)+(h+W));
        return 1,2,4+_,Q,p;elseif y<=15 then
        return 2;
    else
        local y=G[115](k,_+2);
        return 1,128>y and 22 or 17,_,w,y;
    end;
end,pk=function(G,y,W,w,_,k,p,l,h,P)
    if p<=247 then
        if p<=246 then
            local m=G[115](_,l+1);
            return not(m>=128)and 205 or 282,W[1],W[2],w,l,k,h,m;
        else
            local m,Q=y+(w-128)*128,2+l;
            return 138,W[1],W[2],m,Q,k,h,P;
        end;elseif p<=248 then
        local y=G[115](_,1+l);
        return not(y>=128)and 198 or 149,W[1],W[2],w,l,y,h,P;elseif p<=249 then
        local y=G[115](_,l);
        return not(y>=128)and 44 or 131,W[1],W[2],w,l,k,y,P;
    else
        local y=G[115](_,2+l);
        return not(128<=y)and 142 or 326,W[1],W[2],w,l,k,y,P;
    end;
end,Z=function(G,y,W,w,_,k,p,l,h)
    if w<=27 then
        local P=G[115](y,k+2);
        return 2,not(P<128)and 255 or 93,_[1],_[2],k,p,P;elseif w<=28 then
        local w,P,m,Q=G[115](y,3+k),2097152*(p-128),(W-128)*128,h-128;
        local G=w%128*16384;
        local y,W=2097152*(w-w%128)+(G+(m+Q))+P,4+k;
        return 2,99,_[1],_[2],W,y,l;
    else
        return 1;
    end;
end,Dk=function(G,y,W,w,_,k,p,l)
    if y<=256 then
        local y,h=p+128*(_-128),W+2;
        return 259,k[1],k[2],h,y;
    else
        local y,h,P,m=G[115](w,3+W),2097152*(_-128),(p-128)*128,l-128;
        local G=y%128*16384;
        local w,_=h+(2097152*(y-y%128)+P)+G+m,4+W;
        return 156,k[1],k[2],_,w;
    end;
end,kk=function(G,y,W,w,_,k,p,l,h)
    if h<=10 then
        local h=G[3](l);
        G[52](h,0,k,W,l);
        local P=l+W;
        p[y]=h;
        local y,l=G[115](k,P),1+P;
        p[4]=y~=0;
        G[23]=l;
        P=G:o(p,w);
        return 15,G[P[P[3]]](G,P,G.q),_;
    else
        local y=G[115](k,1+W);
        return not(128>y)and 30 or 27,k,y;
    end;
end,[93]=rawset,[59]=string.find,[0]=pcall,rR=function(G,y,W,w,_,k,p,l,h,P)
    if P<=142 then
        if P<=141 then
            local m,Q,o=_[4],_[3],_[5];
            local D,s=m+Q,Q<=0;
            local m,Q,v=not s,D>=o,D<=o;
            o=s and Q or m and v;
            _[4]=D;
            if o then
                return 2,155,k,w,h,D;
            else
                return 2,162,k,w,h,p;
            end;
        else
            local _,m=h-128,16384*(l-128);
            local Q=128*y+m+_;
            return 2,202,k,3+w,Q,p;
        end;elseif P<=143 then
        local y,_,P,m=w+1,(k+232)%256,G[3](1),0;
        local k=(_*77+129)%256;
        G[123](P,m,(G[5](G[115](l,y+m),k,232)));
        return 2,210,G[115](P,W)~=208,w,h,p;
    else
        return 1;
    end;
end,fR=function(G,y,W,w)
    local _,k,p,l,h,P,m,Q,o,D,s,v=G[76],G.Mk,G.Ck,G[87],G.hk,G[44],G.yk,3,y,w,W;
    while true do
        if Q<=3 then
            if Q<=1 then
                if Q<=0 then
                    Q=_(o,k)and 6 or 7;
                else
                    return;
                end;elseif Q<=2 then
                D(s..v..p..o,0);
                Q=1;
            else
                Q=l(o)==h and 0 or 4;
            end;elseif Q<=5 then
            if Q<=4 then
                P(o,1);
                Q=1;
            else
                Q,v=2,m;
            end;elseif Q<=6 then
            y=D[s];
            if y then
                Q,D,s,v=2,P,"LPH:",y;
            else
                Q,D,s=5,P,"LPH:";
            end;
        else
            P(o,0);
            Q=1;
        end;
    end;
end,[65]=assert,tI=function(G,y,W,w,_,k,p,l,h,P,m,Q,o)
    if Q<=179 then
        k(w,h,(G[5](p,m(W,h+P),o)));
        local k=15;
        G[123](w,k,(G[5]((y+_*p)%256,o,(G[115](W,k+P)))));
        return 210,G[67](G[84](w,l),G[84](w,4),G[84](w,8),(G[84](w,12))),l,W,_;elseif Q<=180 then
        local G=W+(_-128)*128;
        return 70,P,l+2,G,_;
    else
        local G,k=_-128,(y-128)*16384;
        local y=G+(w*128+k);
        return 165,P,l,3+W,y;
    end;
end,AR=function(G,y,W,w,_,k,p)
    if w<=61 then
        if w<=59 then
            local l,h=128*(W-128)+_,2+p;
            return 74,k,l,y;elseif w<=60 then
            G[_]=nil;
            return 210,k,_,y;
        else
            return 186,1+k,_,y;
        end;elseif w<=63 then
        if w<=62 then
            local l=G[115](W,k+2);
            return not(128>l)and 156 or 85,k,l,y;
        else
            local W=G[115](_,p+2);
            return W<128 and 82 or 41,k,_,W;
        end;elseif w<=64 then
        local W=1+p;
        return 2,k,_,y;
    else
        local y=G[115](_,2+p);
        return not(128>y)and 77 or 228,k,_,y;
    end;
end,[94]=string.sub,Fk=function(G,y,W,w,_,k,p,l,h)
    if y<=211 then
        if y<=210 then
            return 264,W[5],k[1],k[2],p,w,h;
        else
            local P=G[115](l,p+2);
            return not(128>P)and 36 or 90,W,k[1],k[2],p,w,P;
        end;elseif y<=212 then
        local G=p+1;
        return 99,W,k[1],k[2],G,w,h;elseif y<=213 then
        local G,y=h+128*(w-128),2+p;
        return 103,W,k[1],k[2],y,G,h;
    else
        local G,y=w-128,(h-128)*16384;
        local w,l=G+(128*_+y),3+p;
        return 219,W,k[1],k[2],l,w,h;
    end;
end,HR=function(G,y,W,w,_,k,p,l,h,P,m,Q,o)
    if o<=77 then
        local o,D,s,v=G[115](p,P+3),(l-128)*2097152,128*(_-128),y-128;
        local b=16384*(o%128);
        local M=D+(s+((o-o%128)*2097152+b)+v);
        return 72,W,4+P,M;
    else
        k(w,m,(G[5](Q,P,(h(p,W+m)))));
        local k,h=11,(_*Q+y)%256;
        G[123](w,k,(G[5](P,G[115](p,W+k),h)));
        return 210,G[67](G[84](w,l),G[84](w,4),(G[84](w,8))),P,l;
    end;
end,iR=function(G,y,W,w,_,k,p,l,h,P,m,Q,o)
    if k<=67 then
        if k<=66 then
            local D=_+1;
            local s=G[115](m,D);
            return not not(s>=128)and 16 or 120,D,s,w,m,p,h,P,o;
        else
            local D,s,v=W-128,16384*(l-128),128*m;
            local b=s+D+v;
            return 70,Q,_,3+w,b,p,h,P,o;
        end;elseif k<=68 then
        G[123](y,p,(G[5](h,G[115](m,Q+p),_)));
        local k,D=2,(W*h+l)%256;
        G[123](y,k,(G[5](D,_,(G[115](m,k+Q)))));
        k=3;
        return 184,Q,_,w,m,k,(D*W+l)%256,G[123],(G[115](m,k+Q));
    else
        return 51<l and 14 or 24,Q,_,w,m,p,h,P,o;
    end;
end,ak=function(G,y,W,w,_,k,p,l,h)
    if _<=199 then
        local P=p-128;
        local m,Q=16384*(y-128)+h*128+P,w+3;
        return 188,W[1],W[2],Q,k,m;elseif _<=200 then
        local _,h,P,m=G[115](l,w+3),2097152*(k-128),(p-128)*128,y-128;
        local G,y=16384*(_%128)+(h+(_-_%128)*2097152)+m+P,w+4;
        return 157,W[1],W[2],y,G,p;
    else
        local G=1+w;
        return 138,W[1],W[2],G,k,p;
    end;
end,D=function(G,y,W,w,_,k,p,l,h,P)
    if h<=52 then
        if h<=51 then
            local m,Q,o,D=G[115](y,3+w),2097152*(_-128),128*(W-128),l-128;
            local s=m%128*16384;
            local v,b=o+(Q+2097152*(m-m%128))+(D+s),4+w;
            return 163,p,k[1],k[2],b,v,W,P;
        else
            return 12,p[3],k[1],k[2],w,_,W,P;
        end;elseif h<=53 then
        local m=G[115](y,w+2);
        return 128>m and 84 or 283,p,k[1],k[2],w,_,W,m;elseif h<=54 then
        local h=G[115](y,w);
        return not not(128<=h)and 143 or 115,p,k[1],k[2],w,1,h,P;
    else
        local G,y=W-128,(l-128)*16384;
        local W,l=G+(P*128+y),3+w;
        return 47,p,k[1],k[2],l,_,W,P;
    end;
end,aR=function(G,y,W)
    local w=G[77];
    y,W=w(y,4294967295),w(W,4294967295);
    local _,k=w(y,65535),G[4];
    local p,l,h=k(y,16),w(W,65535),k(W,16);
    return w(_*l+G[72](w(_*h+p*l,65535),16),4294967295)%4294967296;
end,[120]=string.byte,X=function(G,y,W,w,_)
    if _<=148 then
        local _=G[115](y,W+2);
        return not not(_>=128)and 105 or 26,w[1],w[2],_;
    else
        local _=G[115](y,W+2);
        return not(_>=128)and 321 or 51,w[1],w[2],_;
    end;
end,mk=function(G,y,W,w,_,k,p,l)
    if l<=322 then
        local h=G[115](k,1+y);
        return not(h<128)and 48 or 32,w[1],w[2],W,p,h;elseif l<=323 then
        local l=G[115](k,y+1);
        return not(l<128)and 262 or 68,w[1],w[2],W,l,_;
    else
        local G=w[1][7];
        if not not G then
            return 223,w[1],w[2],G,p,_;
        else
            return 140,w[1],w[2],W,p,_;
        end;
    end;
end,SI=function(G,y,W,w,_,k,p,l,h,P)
    if l<=149 then
        return 210,G[33](w,G[115](P,p),1+p),w,k,P,h,_,y,W;elseif l<=150 then
        local l,m,Q,o=G[115](y,3+w),2097152*(k-128),(P-128)*128,h-128;
        local D,s=l%128*16384,(l-l%128)*2097152;
        l=o+m+(s+(D+Q));
        return 227,p,4+w,l,P,h,_,y,W;
    else
        local y,W,_,l,h,P=1+w,77,129,(p+119)%256,G[3](8),0;
        local w=(l*W+_)%256;
        G[123](h,P,(G[5](G[115](k,y+P),w,119)));
        return 79,y,119,k,W,_,h,1,(w*W+_)%256;
    end;
end,[115]=buffer.readu8,Rk=function(G)
    return true,20,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,PR=function(G,y,W,w,_,k,p,l,h,P)
    if k<=131 then
        if k<=130 then
            local m=128*(P-128)+p;
            return 186,h,y+2,m,w,W;
        else
            return not(209<w)and 220 or 187,h,y,P,w,W;
        end;elseif k<=132 then
        local k,p=G[33](_),1+0;
        return 203,{p,h,1-p,_+0,nil},y,P,k,W;
    else
        local W=G[115](l,2+P);
        return not(W>=128)and 204 or 150,h,y,P,w,W;
    end;
end,fI=function(G,y,W,w,_,k,p,l)
    if l<=171 then
        local l,h=_-128,(y-128)*16384;
        local P=k*128+l+h;
        return 93,w,3+W,P;
    else
        local k,l,h,P=G[115](y,3+w),(W-128)*2097152,(_-128)*128,p-128;
        local G,y=k%128*16384,(k-k%128)*2097152;
        k=l+G+P+(y+h);
        return 186,w+4,k,_;
    end;
end,V=function(G,...)
    return(...)[...];
end,[105]=buffer.fill,[51]=setfenv,[111]=buffer.len,pR=function(G,y,W,w,_,k,p,l,h,P,m,Q,o)
    if P<=29 then
        local D=G[115](y,1+m);
        return not not(128<=D)and 65 or 146,w,D;elseif P<=30 then
        local P=G[115](y,2+w);
        return not not(P>=128)and 172 or 13,w,P;
    else
        Q(W,o,_);
        local _,P=6,(k+p*l)%256;
        G[123](W,_,(G[5](G[115](y,w+_),m,P)));
        _=7;
        G[123](W,_,(G[5]((P*l+k)%256,G[115](y,w+_),m)));
        return 210,G[35](W,h),l;
    end;
end,tR="__index",N=function(G,y,W,w,_,k,p,l,h)
    if h<=84 then
        local P,m,Q=y-128,16384*(l-128),W*128;
        local o,D=m+P+Q,3+w;
        return 1,p[1],p[2],D,o,_;elseif h<=85 then
        local h=G[115](k,2+w);
        return h<128 and 18 or 87,p[1],p[2],w,y,h;
    else
        local h,P,m,Q=G[115](k,w+3),(y-128)*2097152,128*(l-128),W-128;
        local G,y=16384*(h%128),(h-h%128)*2097152;
        local W,k=Q+G+P+(y+m),w+4;
        return 47,p[1],p[2],k,W,_;
    end;
end,uR=false,[3]=buffer.create,a=function(G,y,W,w,_,k,p,l,h,P,m,Q)
    if _<=0 then
        local _,o,D,s=G[115](l,3+w),(h-128)*2097152,128*(Q-128),P-128;
        local P,Q=_%128*16384,2097152*(_-_%128);
        local _,v=D+o+(s+(Q+P)),w+4;
        return 92,m,W[1],W[2],y,v,p,_;
    else
        k[y]=p;
        local y={};
        k[k[5]]=y;
        local _,k,p=G[9](l,w),4+w,1+0;
        local G=1-p;
        return 132,{nil,_+0,p,G,m},W[1],W[2],k,1,y,h;
    end;
end,ZI=function(G,y,W,w,_,k,p)
    if _<=206 then
        if _<=205 then
            return 70,p,1+W,y;
        else
            return 157,p[3],W,y;
        end;elseif _<=207 then
        k[y]=G[5](y*W,w);
        return 203,p,W,y;
    else
        local G,w,_=p[5],p[4],p[2];
        local k,l=G+w,w<=0;
        local G,w,h=not l,k>=_,k<=_;
        _=l and w or G and h;
        p[5]=k;
        if _ then
            return 6,p,W,k;
        else
            return 206,p,W,y;
        end;
    end;
end,[49]=string.unpack,z=function(G,y,W,w,_,k,p,l)
    if W<=143 then
        local W=G[115](k,_+1);
        return not(W<128)and 33 or 285,y[1],y[2],_,p,W;
    else
        local G,W=128*(p-128)+w,_+2;
        return 319,y[1],y[2],W,G,l;
    end;
end,M=function(G,y,W,w,_,k,p,l,h,P,m,Q,o)
    if o<=124 then
        if o<=123 then
            local D=G[115](W,p+1);
            return not not(D>=128)and 85 or 15,P[1],P[2],_,l,p,k,W,w,Q,D;
        else
            local G,D,s,v=y[y[13]],y[y[8]],y[y[10]],y[y[12]];
            G[0]=y[y[14]];
            local b=y[16];
            return 72,P[1],P[2],G,D,s,v,0,b,Q,h;
        end;elseif o<=125 then
        local G,y=Q-128,16384*(h-128);
        local D,s=128*m+(y+G),3+p;
        return 110,P[1],P[2],_,l,s,k,W,w,D,h;elseif o<=126 then
        local G=p+1;
        return 1,P[1],P[2],_,l,G,k,W,w,Q,h;
    else
        local G,y=Q-128,16384*(h-128);
        local Q,o=128*m+y+G,3+p;
        return 64,P[1],P[2],_,l,o,k,W,w,Q,h;
    end;
end,Tk=function(G,y,W,w,_,k,p,l,h,P)
    if k<=267 then
        if k<=266 then
            local m,Q=_+(y-128)*128,2+W;
            return 136,P[1],P[2],Q,w,m,l,p;
        else
            local m=G[115](h,w+1);
            return not not(m>=128)and 186 or 109,P[1],P[2],W,w,y,l,m;
        end;elseif k<=268 then
        _[l]=p;
        return 25,P[1],P[2],W,w,y,l,p;elseif k<=269 then
        local G,_=(l-128)*128+p,2+w;
        return 180,P[1],P[2],W,_,y,G,p;
    else
        local G=w+1;
        return 180,P[1],P[2],W,G,y,l,p;
    end;
end,Ak=function(G,y,W,w,_,k,p,l,h,P,m)
    if m<=277 then
        if m<=276 then
            local Q,o,D,s=G[115](W,k+3),(p-128)*2097152,(w-128)*128,y-128;
            local v,b=Q%128*16384,(Q-Q%128)*2097152;
            local Q,M=s+v+(b+o)+D,k+4;
            return 217,_[1],_[2],M,l,Q,w,P;
        else
            local Q,o=y+128*(w-128),2+k;
            return 290,_[1],_[2],o,l,p,Q,P;
        end;elseif m<=278 then
        local y=G[115](W,2+k);
        return 128>y and 159 or 257,_[1],_[2],k,l,p,w,y;elseif m<=279 then
        local y=G[115](W,1+h);
        return not not(y>=128)and 80 or 229,_[1],_[2],k,l,p,y,P;
    else
        local G,y=128*(l-128)+p,2+k;
        return 122,_[1],_[2],y,G,p,w,P;
    end;
end,OR=function(G,y)
    return G[11](y,1,y[G.f]);
end,[33]=table.create,[15]=coroutine.resume,[30]=buffer.writei16,C=function(G,y,W,w,_)
    if y<=128 then
        local y=G[115](w,W+1);
        return 128>y and 269 or 62,_[1],_[2],y;
    else
        local y=G[115](w,W+1);
        return y<128 and 21 or 183,_[1],_[2],y;
    end;
end,Zk=function(G,y,W,w,_,k,p,l,h)
    if l<=232 then
        local P,m=k-128,16384*(W-128);
        local Q,o=_*128+P+m,h+3;
        return 217,p[1],p[2],y,o,Q,_;elseif l<=233 then
        local l=G[115](w,h+1);
        return not(128<=l)and 227 or 130,p[1],p[2],y,h,k,l;
    else
        local l,P,m,Q=G[115](w,y+3),2097152*(k-128),128*(W-128),_-128;
        local G=l%128*16384;
        local W,w=P+(l-l%128)*2097152+Q+(m+G),y+4;
        return 271,p[1],p[2],w,h,W,_;
    end;
end,NR=function(G,y,W,w,_,k,p)
    if _<=74 then
        local l,h=G[33](y),1+0;
        local G=1-h;
        return 213,{y+0,k,h,nil,G},p,l;elseif _<=75 then
        return not not(240==w)and 58 or 174,k,p,W;
    else
        local G,_,l=W-128,16384*(y-128),w*128;
        local y=_+G+l;
        return 226,k,p+3,y;
    end;
end,[77]=bit32.band,nI=function(G,y,W,w,_,k,p,l,h,P)
    if P<=187 then
        if P<=186 then
            local m,Q,Q=G[115](l,k),k+1,G[3](y);
            G[105](Q,0,m);
            return 210,Q;
        else
            return W>=212 and 183 or 4,k;
        end;elseif P<=188 then
        return not(149>=W)and 145 or 36,k;
    else
        local P=(_+k*p)%256;
        G[123](w,h,(G[5](W,G[115](l,y+h),P)));
        return 198,P;
    end;
end,nk=function(G,y,W,w,_,k,p)
    if _<=215 then
        local _,l,h=y[3],y[1],y[5];
        local P,m=_+l,l<=0;
        local _,l,Q=not m,P>=h,P<=h;
        h=m and l or _ and Q;
        y[3]=P;
        if h then
            return 177,W[1],W[2],P;
        else
            return 42,W[1],W[2],p;
        end;
    else
        local y=G[115](w,k+1);
        return not not(128<=y)and 120 or 304,W[1],W[2],y;
    end;
end,[29]=buffer.readu16,[11]=unpack,Ok=function(G,y,W,w,_,k,p,l,h,P,m,Q)
    if y<=158 then
        local o=G[115](p,2+P);
        return not not(128<=o)and 281 or 111,W[1],W[2],l,o,_;elseif y<=159 then
        local y,p=_-128,(Q-128)*16384;
        local P,Q=h*128+(p+y),l+3;
        return 156,W[1],W[2],Q,k,P;
    else
        local y,p,h,P=G[115](w,l+3),(k-128)*2097152,(m-128)*128,_-128;
        local G,w=16384*(y%128)+(P+(y-y%128)*2097152)+h+p,l+4;
        return 327,W[1],W[2],w,G,_;
    end;
end,XR=function(G,y,W,w,_,k,p)
    if w<=134 then
        return 214,_,1+p;elseif w<=135 then
        return 7,_,p+1;
    else
        local w,l,h,P=G[115](W,3+_),2097152*(p-128),128*(k-128),y-128;
        local G=w%128*16384;
        local y=(w-w%128)*2097152+(P+(h+(G+l)));
        return 149,_+4,y;
    end;
end,L=function(G,y,W,w,_,k,p,l)
    if k<=21 then
        if k<=20 then
            local h,P=128*(l-128)+y,_+2;
            return 92,p[1],p[2],P,h;
        else
            local h,P=y+(l-128)*128,2+_;
            return 64,p[1],p[2],P,h;
        end;elseif k<=22 then
        local h,P,m,Q=G[115](w,3+_),2097152*(l-128),(y-128)*128,W-128;
        local G,W=h%128*16384,(h-h%128)*2097152;
        local w,h=Q+G+(W+m)+P,4+_;
        return 180,p[1],p[2],h,w;elseif k<=23 then
        local G=1+_;
        return 299,p[1],p[2],G,l;
    else
        local G,W=y+128*(l-128),2+_;
        return 156,p[1],p[2],W,G;
    end;
end,[119]=string.gsub,Qk=true,w=function(G,y,W,w,_,k,p,l,h,P,m)
    if w<=98 then
        if w<=97 then
            local Q=G[115](p,k);
            return not(Q>=128)and 171 or 279,_[1],_[2],h,Q,P,y;
        else
            local k=G[115](p,1+m);
            return not not(k>=128)and 278 or 24,_[1],_[2],h,l,P,k;
        end;elseif w<=99 then
        W[h]=l;
        local W=G[115](p,m);
        return not(128<=W)and 275 or 226,_[1],_[2],4,W,P,y;elseif w<=100 then
        local W=G[115](p,1+m);
        return W<128 and 79 or 239,_[1],_[2],h,l,W,y;
    else
        local W=G[115](p,m+1);
        return W<128 and 144 or 300,_[1],_[2],h,W,P,y;
    end;
end,q={},K=function(G,y,W,w,_,k,p,l,h,P,m,Q)
    if k<=58 then
        return 107,P[5],l[1],l[2],m,h,_,w,W;elseif k<=59 then
        local k,o=P[3],G[115](p,0);
        return not not(o>=128)and 204 or 172,k,l[1],l[2],h,{},o,w,W;
    else
        local k,o,D,s=G[115](p,w+3),(W-128)*2097152,128*(y-128),Q-128;
        local G,y=16384*(k%128),2097152*(k-k%128);
        local W,k=D+(s+(o+G+y)),w+4;
        return 118,P,l[1],l[2],m,h,_,k,W;
    end;
end,yR=function(G,y,W,w,_,k,p,l,h)
    if _<=121 then
        if _<=119 then
            local P=(p-128)*128+w;
            return 202,W,y+2,P,w,l,h;elseif _<=120 then
            return 226,W+1,y,p,w,l,h;
        else
            local P=1+y;
            local m=G[115](k,P);
            return m<128 and 134 or 236,W,P,p,m,l,h;
        end;elseif _<=123 then
        if _<=122 then
            local P=(y-128)*128+p;
            return 226,W+2,P,p,w,l,h;
        else
            local P=G[115](w,y+2);
            if not(128>P)then
                return 34,W,y,p,w,l,P;
            else
                return 170,W,y,p,P,l,h;
            end;
        end;elseif _<=124 then
        local _=G[115](y,k+1);
        return not not(128<=_)and 5 or 25,W,y,p,w,_,h;
    else
        return 149,1+W,y,p,w,l,h;
    end;
end,T=function(G,y,W,w,_,k,p,l,h,P,m)
    if y<=62 then
        if y<=61 then
            local Q,o=128*(k-128)+p,2+_;
            return 197,l[1],l[2],o,w,h,Q,W;
        else
            local Q=G[115](m,2+w);
            return not(Q<128)and 22 or 287,l[1],l[2],_,w,h,k,Q;
        end;elseif y<=63 then
        local Q,o=k+(h-128)*128,2+_;
        return 271,l[1],l[2],o,w,Q,k,W;elseif y<=64 then
        P[h]=k;
        local y=G[115](m,w);
        return not not(128<=y)and 41 or 305,l[1],l[2],_,w,16,y,W;
    else
        local G,y,P=k-128,(p-128)*16384,128*W;
        local k,p=y+G+P,w+3;
        return 299,l[1],l[2],_,p,h,k,W;
    end;
end,nR=function(G,y,W,w,_,k,p,l,h,P)
    if l<=4 then
        if l<=3 then
            return 210,_[2],p,W;
        else
            local m,Q,o,D=p+1,(P+87)%256,G[3](1),0;
            G[123](o,D,(G[5](87,(77*Q+129)%256,(G[115](w,D+m)))));
            return 210,_,G[115](o,k),W;
        end;elseif l<=5 then
        local l=G[115](p,w+2);
        return not(l>=128)and 181 or 173,_,P,l;
    else
        return h==G[94](P,1+y%k,y%k+2)and 138 or 208,_,P,W;
    end;
end,Pk=function(G,G,y,W,w,_,k)
    if w<=5 then
        if w<=4 then
            return 24,_,W+1,G,y;
        else
            local p,l=G-128,16384*(y-128);
            local h=p+128*k+l;
            return 2,_,W+3,h,y;
        end;elseif w<=6 then
        local w,k,p=_[2],_[4],_[5];
        local l,h=w+k,k<=0;
        local w,P,m=not h,l>=p,l<=p;
        k=h and P or w and m;
        _[2]=l;
        if k then
            return 33,_,W,G,l;
        else
            return 7,_,W,G,y;
        end;
    else
        return 18,_[1],W,G,y;
    end;
end,[95]=xpcall,y=function(G,y,W,w,_,k,p,l,h,P,m,Q,o)
    if P<=134 then
        if P<=133 then
            local D=1+h;
            return 188,_[1],_[2],D,Q,y,w;
        else
            local D,s,v,b=G[115](l,h+3),(y-128)*2097152,128*(W-128),k-128;
            local W,k=D%128*16384,2097152*(D-D%128);
            local D,M=v+b+(W+s+k),4+h;
            return 195,_[1],_[2],M,Q,D,w;
        end;elseif P<=135 then
        local W,k=(Q-128)*128+y,h+2;
        return 89,_[1],_[2],k,W,y,w;elseif P<=136 then
        o[h]=p;
        return 298,_[1],_[2],m,Q,y,w;
    else
        local W=G[115](l,h+2);
        return not(W>=128)and 6 or 306,_[1],_[2],h,Q,y,W;
    end;
end,[54]=buffer.readi16,lk=function(G,y,W,w,_,k,p,l,h,P,m)
    if W<=318 then
        if W<=317 then
            local Q=l+1;
            return 156,k[1],k[2],w,Q,p,m,h,y;
        else
            P[m]=h;
            local Q=G[115](_,l);
            return not(128<=Q)and 88 or 3,k[1],k[2],w,l,p,9,Q,y;
        end;elseif W<=319 then
        P[w]=p;
        P[P[1]]=k[1];
        local P=G[115](_,l);
        return not(128<=P)and 243 or 216,k[1],k[2],P,l,p,m,h,y;elseif W<=320 then
        local W=G[115](_,2+w);
        return W<128 and 302 or 234,k[1],k[2],w,l,p,m,h,W;
    else
        local G,W=p-128,(m-128)*16384;
        local _,p=G+h*128+W,3+l;
        return 163,k[1],k[2],w,p,_,m,h,y;
    end;
end,dR=function(G,y,W,w,_,k,p,l,h,P,m,Q,o)
    if W<=56 then
        if W<=55 then
            local D=G[115](h,1);
            return 128>D and 164 or 89,w,D,l,P,o,_,h,k,p,Q,m;
        else
            return 105,w,1,l,P,o,_,h,k,p,Q,m;
        end;elseif W<=57 then
        local W,D=y+(P-128)*128,l+2;
        return 2,w,y,W,P,o,_,h,k,p,Q,m;
    else
        local W,_,k,p,h,P=y+1,77,129,(230+w)%256,G[3](16),0;
        local y=(k+_*p)%256;
        G[123](h,P,(G[5](G[115](l,W+P),y,230)));
        P=1;
        return 235,W,230,l,_,k,h,P,(k+y*_)%256,G[123],G[115],W+P;
    end;
end,m=function(G,y,W,w,_,k,p,l)
    if W<=113 then
        if W<=112 then
            local h,P,m,Q=G[115](_,y+3),(k-128)*2097152,(w-128)*128,l-128;
            local w,l=16384*(h%128)+(P+(m+2097152*(h-h%128))+Q),y+4;
            return 208,p[1],p[2],l,w;
        else
            local w=1+y;
            return 132,p[1],p[2],w,k;
        end;elseif W<=114 then
        local w=1+y;
        return 187,p[1],p[2],w,k;elseif W<=115 then
        local W=y+1;
        return 157,p[1],p[2],W,k;
    else
        local W=G[115](_,y+2);
        return not not(128<=W)and 19 or 45,p[1],p[2],y,W;
    end;
end,LR=function(G,y,W,w,_,k,p,l)
    if y<=14 then
        return not(_<=77)and 223 or 9,k,w;elseif y<=15 then
        local y,h,P,m=G[115](w,3+k),(p-128)*2097152,128*(_-128),W-128;
        local W,_=y%128*16384,2097152*(y-y%128);
        y=W+h+(P+_)+m;
        return 70,4+k,y;
    else
        local y=G[115](w,1+l);
        return not not(128<=y)and 94 or 122,y,w;
    end;
end,eR=function(G,y,W,w,_,k,p,l,h,P,m,Q,o,D)
    if Q<=17 then
        h(_,y,(G[5](o,D(w,m),k)));
        local y,h=2,(p*k+l)%256;
        G[123](_,y,(G[5](h,o,(G[115](w,W+y)))));
        y=3;
        G[123](_,y,(G[5](o,(l+h*p)%256,(G[115](w,y+W)))));
        return 210,G[88](_,P),P,l;
    else
        local y=G[115](P,p+1);
        if not(128<=y)then
            return 180,W,y,l;
        else
            return 87,W,P,y;
        end;
    end;
end,[14]=buffer.writebits,[70]=function(G,y,y,W)
    return function()
        local W,w,_,k,p,l,h,P,m,Q,o,D,s=7;
        while true do
            if W<=4 then
                if W<=1 then
                    if W<=0 then
                        local v,b,M=w[3],w[1],w[4];
                        local V,Y=v+b,b<=0;
                        local b,T,J=not Y,V>=M,V<=M;
                        v=Y and T or b and J;
                        w[3]=V;
                        if v then
                            W,_=4,V;
                        else
                            W=5;
                        end;
                    else
                        return o;
                    end;elseif W<=2 then
                    local v,b=m-1,1+0;
                    W,w=0,{b,nil,D-b,v+0,w};elseif W<=3 then
                    local v,b=G[72](l,16),G[77](k+1,255);
                    local M=G[77](p+Q[b],255);
                    local V,Y=Q[M],Q[b];
                    Q[b]=V;
                    Q[M]=Y;
                    Y=G[27](_,v,(G[72](Q[G[77](Q[b]+Q[M],255)],24)));
                    G[82](o,s,(G[5](G[9](h,P+s),Y)));
                    W,_,k,p,l=9,b,M,b,M;
                else
                    local v=G[77](p+1,255);
                    local b=G[77](l+Q[v],255);
                    Q[v],Q[b]=Q[b],Q[v];
                    local M=Q[G[77](Q[v]+Q[b],255)];
                    G[123](o,_,(G[5](G[115](h,P+_),M)));
                    W,p,l=0,v,b;
                end;elseif W<=7 then
                if W<=5 then
                    W,w=1,w[5];elseif W<=6 then
                    Q[k],Q[p]=l,Q[k];
                    local v,b=G[27](_,(G[72](Q[G[77](Q[k]+Q[p],255)],8))),G[77](k+1,255);
                    local M=G[77](p+Q[b],255);
                    Q[b],Q[M]=Q[M],Q[b];
                    W,_,k,p,l=3,v,b,M,Q[G[77](Q[b]+Q[M],255)];
                else
                    local v=y[1][5][y[1][4]];
                    local b=y[2][5][y[2][4]];
                    local M=G[111](v)-b;
                    local V,Y,T=y[3][5][y[3][4]],G[3](M),M-M%4;
                    local y,J=T-1,4+0;
                    W,w,p,l,h,P,m,Q,o,D=9,{J,0-J,y+0,nil,w},0,0,v,b,M,V,Y,T;
                end;elseif W<=8 then
                W,w=2,w[5];elseif W<=9 then
                local y,h,P=w[2],w[1],w[3];
                local m,o=y+h,h<=0;
                local h,D,v=not o,m>=P,m<=P;
                y=o and D or h and v;
                w[2]=m;
                if y then
                    W,s=10,m;
                else
                    W=8;
                end;
            else
                local y=G[77](p+1,255);
                local w=G[77](l+Q[y],255);
                Q[y],Q[w]=Q[w],Q[y];
                local h,P=G[27](0,(G[72](Q[G[77](Q[y]+Q[w],255)],0))),G[77](y+1,255);
                y=G[77](w+Q[P],255);
                W,_,k,p,l=6,h,P,y,Q[y];
            end;
        end;
    end;
end,[82]=buffer.writeu32,I=function(G,y,W,w,_,k,p,l,h)
    if p<=82 then
        local p,P=l-128,16384*(y-128);
        local m,Q=p+(W*128+P),h+3;
        return 103,_[1],_[2],Q,m,y;
    else
        local y=G[115](w,k+1);
        return not not(y>=128)and 81 or 61,_[1],_[2],h,l,y;
    end;
end,jI=function(G,y,W,w,_,k,p,l,h,P)
    if _<=221 then
        if _<=220 then
            local m=1+w;
            local Q=G[115](h,m);
            return not not(128<=Q)and 83 or 116,y,p,m,Q,h,P;
        else
            return 210,y,w*4294967296+p,w,W,h,P;
        end;elseif _<=222 then
        local _,m,Q,o=y[1],k(l),G[37],W+w;
        local l=G[115](h,o);
        if not(l<128)then
            return 18,_,m,Q,o,h,l;
        else
            return 205,_,m,Q,o,l,P;
        end;
    else
        return not(97~=k)and 11 or 143,y,p,w,W,h,P;
    end;
end,Q=function(G,y,W,w,_,k,p,l,h)
    if w<=120 then
        local P=G[115](p,2+k);
        return 128>P and 57 or 258,y[1],y[2],_,k,l,P;elseif w<=121 then
        local w=k+1;
        return 217,y[1],y[2],_,w,l,W;
    else
        h[_]=l;
        local w,_=h[3],G[115](p,k);
        return not(128>_)and 101 or 168,y[1],y[2],w,k,_,W;
    end;
end,pI=function(G,y,W,w,_,k,p,l,h)
    if l<=214 then
        local l,P,m,Q=(240+w)%256,G[3](h),h-1,1+0;
        local h=0-Q;
        return 40,{Q,m+0,nil,h,k},l,240,77,129,P;
    else
        local l=G[115](y,_+1);
        return not not(l>=128)and 133 or 195,k,w,l,p,W,y;
    end;
end,[104]=function(G,G,G)
    return function()
        local y=1;
        while true do
            if y<=0 then
                return;
            else
                G[1][5][G[1][4]]=(969285*G[1][5][G[1][4]]+135295133)%268435456;
                G[1][5][G[1][4]],y=(356013*G[1][5][G[1][4]]+171303891)%268435456,0;
            end;
        end;
    end;
end,W=function(G,y,W,w,_,k,p,l,h)
    if y<=5 then
        local y,P,m,Q=G[115](w,3+k),2097152*(p-128),(h-128)*128,W-128;
        local G,w=16384*(y%128),(y-y%128)*2097152;
        local y,o=G+m+(P+Q+w),k+4;
        return 187,_[1],_[2],o,y,h;
    else
        local G,y=h-128,16384*(W-128);
        local W,w=G+(128*l+y),3+k;
        return 244,_[1],_[2],w,p,W;
    end;
end,wR=function(G,y,W,w,_,k,p,l,h,P,m,Q,o)
    if h<=82 then
        if h<=81 then
            local D=p+128*(l-128);
            return 209,_+2,D,p,Q,W,m,y;
        else
            local D,s,v=l-128,(p-128)*16384,128*k;
            local b=s+D+v;
            return 7,_+3,b,p,Q,W,m,y;
        end;elseif h<=83 then
        local h=G[115](P,1+_);
        return not(128>h)and 168 or 119,_,l,h,Q,W,m,y;
    else
        local y,W=12,(p*Q+k)%256;
        G[123](o,y,(G[5](_,W,(G[115](P,y+w)))));
        y=13;
        local h=(p*W+k)%256;
        G[123](o,y,(G[5](_,G[115](P,w+y),h)));
        return 179,_,l,p,14,(h*p+k)%256,G[123],G[115];
    end;
end,J=function(G,y,W,w,_,k,p,l,h,P,m)
    if _<=42 then
        if _<=41 then
            local Q=G[115](p,m+1);
            return Q<128 and 277 or 288,P,h[1],h[2],k,m,W,w,Q;
        else
            return 298,P[4],h[1],h[2],k,m,W,w,y;
        end;elseif _<=43 then
        local Q,o=G[9](p,k),4+k;
        local G=Q/2;
        if not(0~=Q%2)then
            return 153,P,h[1],h[2],o,m,W,G,y;
        else
            return 206,P,h[1],h[2],o,G,W,w,y;
        end;elseif _<=44 then
        local G=1+m;
        return 244,P,h[1],h[2],k,G,W,w,y;
    else
        local G=W-128;
        local W,_=16384*(l-128)+(G+128*w),m+3;
        return 307,P,h[1],h[2],k,_,W,w,y;
    end;
end,FI=function(G,y,W,w,_,k,p,l,h,P,m,Q,o)
    if W<=184 then
        m(P,k,(G[5](Q,p,y)));
        local y,W=4,(h+Q*o)%256;
        G[123](P,y,(G[5](G[115](_,y+w),W,p)));
        y=5;
        local m=(o*W+h)%256;
        G[123](P,y,(G[5](G[115](_,w+y),p,m)));
        return 23,p,l,m,6;
    else
        local y,W,w,P=G[115](_,3+p),(l-128)*2097152,(o-128)*128,h-128;
        local G,_=16384*(y%128),(y-y%128)*2097152;
        y=W+G+P+_+w;
        return 202,4+p,y,k,Q;
    end;
end,YI=function(G,y,W,w,_,k,p,l,h,P)
    if l<=153 then
        if l<=152 then
            local m=k+128*(W-128);
            return 214,y,_+2,m;
        else
            return 72,y,_+1,W;
        end;elseif l<=154 then
        local l=1+_;
        return 109,y,_,W;
    else
        local l=(W*y+k)%256;
        G[123](p,w,(G[5](l,P,(G[115](h,_+w)))));
        return 141,l,_,W;
    end;
end,Vk=function(G,y,W,w,_,k,p,l,h)
    if h<=176 then
        local P,m,Q,o=G[115](W,3+w),2097152*(k-128),128*(_-128),y-128;
        local _=16384*(P%128);
        local D,s=2097152*(P-P%128)+_+(o+m+Q),4+w;
        return 299,l[1],l[2],s,p,D,y;elseif h<=177 then
        local _=G[115](W,w);
        return 128>_ and 77 or 161,l[1],l[2],w,_,k,y;
    else
        local y=G[115](W,w+2);
        return not not(y>=128)and 17 or 82,l[1],l[2],w,p,k,y;
    end;
end,[44]=error,dI=function(G,...)
    local y,W,w,_,k,p,l,h,P,m,Q=G:Rk();
    local o,D,s,v,b,M,V,Y,T,J,U=W,w,G[114](...),_,k,p,l,h,P,m,Q;
    while y do
        if o<=16 then
            if o<=7 then
                if o<=3 then
                    o,D,b,V,T,J=G:zk(T,D,V,M,b,o,J,v);
                else
                    o,D,b,V,Y=G:Pk(V,Y,b,o,D,T);
                end;elseif o<=11 then
                if o<=9 then
                    o,b,T=G:Xk(J,b,T,o,v,U);
                else
                    o,v,J=G:kk(Y,b,V,J,v,M,T,o);
                end;
            else
                h,l,m,W,k=G:rk(o,Y,V,b,v,T,J);
                if h==1 then
                    o,b,V,T=l,m,W,k;elseif h==2 then
                    return v;
                end;
            end;elseif o<=24 then
            if o<=20 then
                o,v,b,M,V,Y=G:SR(V,T,b,Y,M,v,o,G:OR(s));
            else
                o,b,V,U=G:YR(b,T,v,Y,o,U,V);
            end;elseif o<=28 then
            o,b,Y,T=G:GR(U,T,v,o,Y,b,J);elseif o<=30 then
            o,b,V,U=G:qR(b,Y,v,U,V,o);
        else
            o,b,Y,T=G:VR(o,J,U,v,Y,b,T);
        end;
    end;
end,[90]=function(G,y,W,w)
    local w,_,k;
    local p,l,h,P,m,Q,o,D,s,v,b,M,V,Y,T,J,U,d,E,n,N,z,X,i,K,O,t,f,L,Z,R,q,B,S,e,c=G[33],G[36],G[72],G[77],G[4],G[5],G[62],G[27],G[114],G[11],G.f,G[19],G[115],G[123],G[12],G[51],G[10],G[34],G.oR,2;
    while true do
        if n<=0 then
            return L;elseif n<=1 then
            N=y[y[R]];
            z=y[y[L]];
            X=y[y[c]];
            i=y[y[S]];
            K=y[y[Z]];
            O=y[y[q]];
            t=y[y[e]];
            f=y[y[B]];
            n,L=0,function(...)
                local A,H,x,C,u,r,F,a,j,I,g;
                local GH,yH=X;
                local X,WH,wH=p(t),i;
                local i=l();
                if WH==133 then
                    while true do
                        local l=_[GH];
                        if l<28 then
                            if l<14 then
                                if l<7 then
                                    if l<3 then
                                        if l<1 then
                                            X[k[GH]]=X[O[GH]]+z[GH];elseif l~=2 then
                                            GH=X[k[GH]];
                                        else
                                            x=W[O[GH]];
                                            X[z[GH]]=x[5][x[4]][X[k[GH]]];
                                        end;elseif l<5 then
                                        if l==4 then
                                            x,I,yH=O[GH],k[GH],z[GH];
                                            a=I<16384 and 7 or(I<2097152 and 14 or 21);
                                            A,C=P(I,h(1,a)-1),m(I,a);
                                            local t,_H,kH=O,G:bR(x),G:bR(a);
                                            t[GH]=G:bR(Q(_H,96)+G:aR(141860303,4294967295)+(G:aR(4153106993,kH)+G:aR(4153106993,(o(kH)))));
                                            t,_H,kH=k,G:bR(A),G:bR(a);
                                            t[GH]=G:bR(Q(_H,117)+G:aR(67124032,4294967295)+(G:aR(4227843264,kH)+G:aR(4227843264,(o(kH)))));
                                            t,_H=z,G:bR(yH);
                                            t[GH]=G:bR(G:aR(1483526994,_H)+G:aR(1483526994,9)+(G:aR(1327913308,(P(9,_H)))+G:aR(2811440303,(Q(_H,9)))));
                                            t,kH=_,G:bR(C);
                                            t[GH]=G:bR(G:aR(446075164,kH)+G:aR(446075164,56)+(G:aR(3402816968,(D(kH,56)))+(G:aR(446075165,4294967295)+G:aR(3848892131,(o((Q(kH,56))))))));
                                            GH-=1;
                                        else
                                            X[O[GH]]=X[z[GH]]<=X[k[GH]];
                                        end;elseif l~=6 then
                                        x=X[O[GH]];
                                        X[z[GH]]=s(v(x,k[GH],x[b]));
                                    else
                                        X[k[GH]]=X[z[GH]]%O[GH];
                                    end;elseif l<10 then
                                    if l<8 then
                                        X[k[GH]]=z[GH]-X[O[GH]];elseif l==9 then
                                        X[O[GH]]=z[GH];
                                    else
                                        X[O[GH]]=X[k[GH]]+X[z[GH]];
                                    end;elseif l<12 then
                                    if l~=11 then
                                        if j then
                                            for t in M,j,nil do
                                                if j then
                                                    local _H=j[t];
                                                    if _H then
                                                        _H[5]=_H;
                                                        _H[7]=X[t];
                                                        _H[4]=7;
                                                        j[t]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return X[k[GH]];
                                    else
                                        X[z[GH]][k[GH]]=X[O[GH]];
                                    end;elseif l~=13 then
                                    X[O[GH]]=X[z[GH]]<=k[GH];
                                else
                                    X[z[GH]]=p(O[GH]);
                                end;elseif l<21 then
                                local t=GH;
                                if l>=17 then
                                    if l>=19 then
                                        if l==20 then
                                            x=k[t]+1;
                                            for _H=1,z[t],1 do
                                                I=P(Q(O[t],_H),127);
                                                O[x]=Q(O[x],I);
                                                k[x]=Q(k[x],I);
                                                z[x]=Q(z[x],I);
                                                _[x]=Q(_[x],I);
                                                x+=1;
                                            end;
                                            _[t]=51;
                                        else
                                            X[k[t]]=X[z[t]]-X[O[t]];
                                        end;elseif l~=18 then
                                        X[z[t]]=X[k[t]]>=X[O[t]];
                                    else
                                        WH,GH=z[t],k[t]+1;
                                        break;
                                    end;elseif l<15 then
                                    x=z[t];
                                    I,yH,a=X[x],X[x+1],X[x+2];
                                    X[x]=I(yH,a);elseif l==16 then
                                    X[z[t]](X[O[t]]);
                                else
                                    x=W[k[t]];
                                    X[z[t]]=x[5][x[4]];
                                end;elseif l>=24 then
                                if l<26 then
                                    if l==25 then
                                        local t,_H,kH=y,O[GH],k[GH];
                                        local pH=t[t[1]];
                                        t=pH[6];
                                        local lH=Q(t[_H],517261857);
                                        t[_H]=lH;
                                        t,_H=pH[5],lH+1;
                                        pH=V(t,_H);
                                        local hH,PH;
                                        if pH<128 then
                                            hH,PH=pH,_H+1;
                                        else
                                            lH=V(t,_H+1);
                                            if lH<128 then
                                                hH,PH=(pH-128)*128+lH,_H+2;
                                            else
                                                local mH=V(t,_H+2);
                                                if mH<128 then
                                                    hH,PH=pH-128+(lH-128)*16384+mH*128,_H+3;
                                                else
                                                    local QH=V(t,_H+3);
                                                    hH,PH=(pH-128)*2097152+(lH-128)*128+(mH-128)+QH%128*16384+(QH-QH%128)*2097152,_H+4;
                                                end;
                                            end;
                                        end;
                                        for _H=PH,PH+hH-1,1 do
                                            Y(t,_H,(Q(V(t,_H),kH)));
                                        end;
                                        O[GH],k[GH],z[GH],_[GH]=152,95,252,51;
                                    else
                                        X[O[GH]]();
                                    end;elseif l~=27 then
                                    GH=if X[O[GH]]<=z[GH]then k[GH]else GH;
                                else
                                    x=W[z[GH]];
                                    x[5][x[4]][X[k[GH]]]=X[O[GH]];
                                end;elseif l>=22 then
                                if l~=23 then
                                    X[O[GH]]=X[z[GH]](w[GH]);
                                else
                                    GH=O[GH];
                                end;
                            else
                                X[z[GH]]=X[O[GH]][k[GH]];
                            end;elseif l<42 then
                            if l>=35 then
                                if l<38 then
                                    if l>=36 then
                                        if l~=37 then
                                            x,I={...},k[GH];
                                            T(x,1,z[GH],I,X);
                                        else
                                            x,I,yH,a=z[GH],u();
                                            if I then
                                                X[x+1]=yH;
                                                X[x+2]=a;
                                                GH=k[GH];
                                            end;
                                        end;
                                    else
                                        X[z[GH]]=X[k[GH]];
                                    end;elseif l<40 then
                                    if l==39 then
                                        x=W[k[GH]];
                                        x[5][x[4]][X[z[GH]]]=N[GH];
                                    else
                                        X[O[GH]]=X[z[GH]]/k[GH];
                                    end;elseif l~=41 then
                                    x=K[GH];
                                    local t,_H=N[GH],W;
                                    local N=t and#t/2 or 0;
                                    local kH,pH=N>0 and{};
                                    if kH then
                                        pH=j;
                                        for lH=1,N,1 do
                                            local N=(lH-1)*2;
                                            local hH,PH=t[N+1],t[N+2];
                                            if hH==3 then
                                                pH=if not pH then{}else pH;
                                                local N,t=pH[PH];
                                                if not N then
                                                    N={[4]=PH,[5]=X};
                                                    pH[PH]=N;
                                                    t=N;
                                                else
                                                    t=N;
                                                end;
                                                kH[lH]=t;elseif hH==1 then
                                                kH[lH]=X[PH];elseif hH==2 then
                                                kH[lH]={[5]=X,[4]=PH};elseif hH==0 then
                                                kH[lH]=_H[PH];
                                            end;
                                        end;
                                    else
                                        pH=j;
                                    end;
                                    yH=G[x[x[3]]](G,x,kH);
                                    J(yH,i);
                                    X[k[GH]]=yH;
                                    I,j=kH,pH;
                                else
                                    x=W[z[GH]];
                                    x[5][x[4]]=X[O[GH]];
                                end;elseif l<31 then
                                if l<29 then
                                    x,I,yH=z[GH],{...},k[GH];
                                    T(I,1,x-1,yH,X);
                                    X[yH+x-1]=s(U(x,...));elseif l~=30 then
                                    x,I,yH=z[GH],O[GH],k[GH];
                                    a=x<16384 and 7 or(x<2097152 and 14 or 21);
                                    A,C=P(x,h(1,a)-1),m(x,a);
                                    local U,N=O,G:bR(I);
                                    U[GH]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,N)+(G:aR(2147483648,39)+G:aR(2147483647,(o((Q(N,39)))))));
                                    local U,t,_H=k,G:bR(yH),G:bR(A);
                                    U[GH]=G:bR(Q(t,124)+G:aR(71039325,4294967295)+(G:aR(4223927971,_H)+G:aR(4223927971,(o(_H)))));
                                    N,U,t=z,G:bR(A),G:bR(C);
                                    N[GH]=G:bR(Q(U,122)+G:aR(349554076,4294967295)+(G:aR(3945413220,t)+G:aR(3945413220,(o(t)))));
                                    _H,t,U=_,G:bR(C),G:bR(GH);
                                    _H[GH]=G:bR(Q(t,79)+G:aR(607360302,4294967295)+(G:aR(3687606994,U)+G:aR(3687606994,(o(U)))));
                                    GH-=1;
                                else
                                    x,I,yH=O[GH],k[GH],z[GH];
                                    a=X[x];
                                    T(X,x+1,x+I,yH+1,a);
                                end;elseif l>=33 then
                                if l==34 then
                                    X[z[GH]]=k[GH]*X[O[GH]];
                                else
                                    X[O[GH]]=X[z[GH]]==X[k[GH]];
                                end;elseif l==32 then
                                X[k[GH]]=G[z[GH]];
                            else
                                X[O[GH]]=K[GH]+w[GH];
                            end;elseif l>=49 then
                            if l<52 then
                                if l>=50 then
                                    if l~=51 then
                                        x=W[k[GH]];
                                        x[5][x[4]][K[GH]]=X[O[GH]];
                                    end;
                                else
                                    x,I,yH=z[GH],k[GH],O[GH];
                                    a=yH<16384 and 7 or(yH<2097152 and 14 or 21);
                                    A,C=P(yH,h(1,a)-1),m(yH,a);
                                    local U,N,t=O,G:bR(A),G:bR(a);
                                    U[GH]=G:bR(Q(N,36)+G:aR(1491457746,4294967295)+(G:aR(2803509550,t)+G:aR(2803509550,(o(t)))));
                                    U,t=k,G:bR(I);
                                    U[GH]=G:bR(G:aR(1175471595,t)+G:aR(1175471595,69)+(G:aR(1944024106,(P(t,69)))+G:aR(3119495702,(Q(t,69)))));
                                    U,t,N=z,G:bR(x),G:bR(yH);
                                    U[GH]=G:bR(G:aR(193056643,4294967295)+G:aR(4294967295,(o((Q(t,53)))))+(G:aR(4101910654,N)+G:aR(4101910654,(o(N)))));
                                    U,t=_,G:bR(C);
                                    U[GH]=G:bR(G:aR(2072649836,t)+G:aR(2072649836,10)+(G:aR(149667624,(P(10,t)))+G:aR(2222317461,(Q(t,10)))));
                                    GH-=1;
                                end;elseif l>=54 then
                                if l==55 then
                                    X[O[GH]]=X[z[GH]](X[k[GH]]);
                                else
                                    x,I,yH=z[GH],k[GH],O[GH];
                                    a,A=x+yH-1,x+I;
                                    C=X[A];
                                    wH=C[b];
                                    F=I+wH-1;
                                    C[b]=F;
                                    T(C,1,wH,I,C);
                                    T(X,x+1,A-1,1,C);
                                    A=s(X[x](v(C,1,C[b])));
                                    T(A,1,yH,x,X);
                                end;elseif l==53 then
                                r,x,I={[7]=r,[9]=g,[6]=u,[8]=H},O[GH],d(E);
                                I(G,X[x],X[x+1],X[x+2]);
                                GH,u=z[GH],I;
                            else
                                GH=if X[k[GH]]then O[GH]else z[GH];
                            end;elseif l<45 then
                            if l<43 then
                                X[z[GH]]=not X[O[GH]];elseif l==44 then
                                if j then
                                    for U in M,j,nil do
                                        if j then
                                            local N=j[U];
                                            if N then
                                                N[5]=N;
                                                N[7]=X[U];
                                                N[4]=7;
                                                j[U]=nil;
                                            end;
                                        end;
                                    end;
                                end;
                                return;
                            else
                                u,g,H,r=r[6],r[9],r[8],r[7];
                            end;elseif l<47 then
                            if l~=46 then
                                X[O[GH]]=K[GH];
                            else
                                x,I=k[GH],O[GH];
                                yH={[b]=I-x+1};
                                T(X,x,I,1,yH);
                                X[z[GH]]=yH;
                            end;elseif l==48 then
                            X[O[GH]]=X[z[GH]]==k[GH];
                        else
                            X[O[GH]][X[k[GH]]]=X[z[GH]];
                        end;
                        GH+=1;
                    end;
                end;
                if WH==247 then
                    while true do
                        local l=O[GH];
                        if l<34 then
                            if l<17 then
                                if l>=8 then
                                    if l<12 then
                                        if l<10 then
                                            if l==9 then
                                                X[k[GH]]={};
                                            else
                                                x,I,yH=z[GH],_[GH],k[GH];
                                                a=X[x];
                                                T(X,x+1,x+I,yH+1,a);
                                            end;elseif l==11 then
                                            GH=_[GH];
                                        else
                                            x,I,yH=k[GH],_[GH],z[GH];
                                            a,A,C=x+yH-1,x+I,s(X[x](v(X,x+1,x+I)));
                                            T(C,1,yH,x,X);
                                        end;elseif l<14 then
                                        if l==13 then
                                            X[k[GH]]=X[_[GH]]*z[GH];
                                        else
                                            X[_[GH]]=X[k[GH]]-z[GH];
                                        end;elseif l>=15 then
                                        if l~=16 then
                                            x=W[_[GH]];
                                            X[k[GH]]=x[5][x[4]][X[z[GH]]];
                                        else
                                            X[k[GH]]=X[_[GH]]==X[z[GH]];
                                        end;
                                    else
                                        X[k[GH]]=X[_[GH]](K[GH]);
                                    end;elseif l<4 then
                                    if l<2 then
                                        if l~=1 then
                                            x,I,yH=z[GH],k[GH],_[GH];
                                            a=x<16384 and 7 or(x<2097152 and 14 or 21);
                                            A,C=P(x,h(1,a)-1),m(x,a);
                                            local U,N,t=_,G:bR(yH),G:bR(C);
                                            U[GH]=G:bR(Q(N,122)+G:aR(975287864,4294967295)+(G:aR(3319679432,t)+G:aR(3319679432,(o(t)))));
                                            t,N,U=z,G:bR(A),G:bR(a);
                                            t[GH]=G:bR(Q(N,63)+G:aR(211168643,4294967295)+(G:aR(4083798653,U)+G:aR(4083798653,(o(U)))));
                                            U,t=k,G:bR(I);
                                            U[GH]=G:bR(G:aR(963117485,t)+G:aR(963117485,81)+(G:aR(2368732326,(D(81,t)))+G:aR(963117486,(Q(t,81)))));
                                            t,U=O,G:bR(C);
                                            t[GH]=G:bR(G:aR(670063512,U)+G:aR(670063512,24)+(G:aR(2954840272,(D(24,U)))+G:aR(670063513,(Q(U,24)))));
                                            GH-=1;
                                        else
                                            GH=if X[z[GH]]then _[GH]else k[GH];
                                        end;elseif l==3 then
                                        X[k[GH]]=X[_[GH]]<=X[z[GH]];
                                    else
                                        X[k[GH]](X[z[GH]],f[GH]);
                                    end;elseif l>=6 then
                                    if l~=7 then
                                        x,I,yH=_[GH],z[GH],k[GH];
                                        a=yH<2097152 and 7 or 14;
                                        A,C=P(yH,h(1,a)-1),m(yH,a);
                                        local U,N,t=_,G:bR(x),G:bR(C);
                                        U[GH]=G:bR(Q(N,48)+G:aR(1216698799,4294967295)+(G:aR(3078268497,t)+G:aR(3078268497,(o(t)))));
                                        U,N,t=z,G:bR(I),G:bR(C);
                                        U[GH]=G:bR(Q(N,113)+G:aR(476664921,4294967295)+(G:aR(3818302375,t)+G:aR(3818302375,(o(t)))));
                                        t,U=k,G:bR(A);
                                        t[GH]=G:bR(G:aR(365923657,U)+G:aR(365923657,72)+(G:aR(3563119982,(P(72,U)))+G:aR(3929043640,(Q(U,72)))));
                                        N,t=O,G:bR(C);
                                        N[GH]=G:bR(G:aR(2072986780,t)+G:aR(2072986780,121)+(G:aR(148993736,(P(121,t)))+G:aR(2221980517,(Q(t,121)))));
                                        GH-=1;
                                    else
                                        if j then
                                            for U in M,j,nil do
                                                if j then
                                                    local N=j[U];
                                                    if N then
                                                        N[5]=N;
                                                        N[7]=X[U];
                                                        N[4]=7;
                                                        j[U]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return f[GH];
                                    end;elseif l~=5 then
                                    GH=X[k[GH]];
                                else
                                    X[z[GH]]();
                                end;elseif l>=25 then
                                if l>=29 then
                                    if l<31 then
                                        if l==30 then
                                            GH=if X[z[GH]]<=k[GH]then _[GH]else GH;
                                        else
                                            x,I,yH=k[GH],z[GH],_[GH];
                                            a=I<2097152 and 7 or 14;
                                            A,C=P(I,h(1,a)-1),m(I,a);
                                            local U,N=_,G:bR(yH);
                                            U[GH]=G:bR(Q(N,76)+G:aR(986474504,4294967295)+(G:aR(3308492792,N)+G:aR(3308492792,(o(N)))));
                                            local t,_H,kH=z,G:bR(A),G:bR(I);
                                            t[GH]=G:bR(Q(_H,41)+G:aR(1431048123,4294967295)+(G:aR(2863919173,kH)+G:aR(2863919173,(o(kH)))));
                                            U,t,N=k,G:bR(x),G:bR(a);
                                            U[GH]=G:bR(Q(t,88)+G:aR(2147483648,N)+(G:aR(2147483648,88)+G:aR(2147483648,(Q(N,88)))));
                                            N,_H,t,kH=O,G:bR(C),G:bR(GH),G:bR(yH);
                                            N[GH]=G:bR(Q(_H,97)+G:aR(2147483648,t)+(G:aR(2147483648,kH)+G:aR(2147483648,(Q(t,kH)))));
                                            GH-=1;
                                        end;elseif l<32 then
                                        x=_[GH]+1;
                                        for U=1,z[GH],1 do
                                            I=P(Q(k[GH],U),127);
                                            _[x]=Q(_[x],I);
                                            z[x]=Q(z[x],I);
                                            k[x]=Q(k[x],I);
                                            O[x]=Q(O[x],I);
                                            x+=1;
                                        end;
                                        O[GH]=60;elseif l==33 then
                                        X[k[GH]]=X[z[GH]]<=_[GH];
                                    else
                                        X[z[GH]]=G[k[GH]];
                                    end;elseif l>=27 then
                                    if l~=28 then
                                        X[z[GH]][k[GH]]=X[_[GH]];
                                    else
                                        X[_[GH]]=K[GH]+w[GH];
                                    end;elseif l~=26 then
                                    X[_[GH]]=#X[z[GH]];
                                else
                                    X[k[GH]]=p(z[GH]);
                                end;elseif l<21 then
                                local U=GH;
                                if l>=19 then
                                    if l~=20 then
                                        X[z[U]]=X[k[U]]%_[U];
                                    else
                                        WH,GH=k[U],z[U]+1;
                                        break;
                                    end;elseif l==18 then
                                    X[k[U]]=X[_[U]][K[U]];
                                else
                                    x,I,yH=_[U],k[U],z[U];
                                    a,A=X[x],x+I;
                                    C=X[A];
                                    T(X,x+1,A-1,yH+1,a);
                                    T(C,1,C[b],yH+I,a);
                                end;elseif l>=23 then
                                if l~=24 then
                                    x,I,yH=_[GH],z[GH],k[GH];
                                    a=yH<16384 and 7 or(yH<2097152 and 14 or 21);
                                    A,C=P(yH,h(1,a)-1),m(yH,a);
                                    local U,N=_,G:bR(x);
                                    U[GH]=G:bR(Q(N,61)+G:aR(1180516231,4294967295)+(G:aR(3114451065,N)+G:aR(3114451065,(o(N)))));
                                    z[GH]=G:bR(Q(G:bR(I),92)+G:aR(1318102183,4294967295)+(G:aR(2976865113,92)+G:aR(2976865113,(o(92)))));
                                    local N,t,_H=k,G:bR(A),G:bR(GH);
                                    N[GH]=G:bR(Q(t,65)+G:aR(708192347,4294967295)+(G:aR(3586774949,_H)+G:aR(3586774949,(o(_H)))));
                                    N,t,U=O,G:bR(C),G:bR(GH);
                                    N[GH]=G:bR(Q(t,90)+G:aR(1203960177,4294967295)+(G:aR(3091007119,U)+G:aR(3091007119,(o(U)))));
                                    GH-=1;
                                else
                                    x,I,yH=z[GH],k[GH],_[GH];
                                    a=yH<2097152 and 7 or 14;
                                    A,C=P(yH,h(1,a)-1),m(yH,a);
                                    local U,N,t=_,G:bR(A),G:bR(I);
                                    U[GH]=G:bR(Q(N,81)+G:aR(862323270,4294967295)+(G:aR(3432644026,t)+G:aR(3432644026,(o(t)))));
                                    z[GH]=G:bR(Q(G:bR(x),82)+G:aR(2211586007,4294967295)+(G:aR(2083381289,82)+G:aR(2083381289,(o(82)))));
                                    t,N=k,G:bR(I);
                                    t[GH]=G:bR(G:aR(1070657026,N)+G:aR(1070657026,124)+(G:aR(2153653244,(D(124,N)))+G:aR(1070657027,(Q(N,124)))));
                                    U,N=O,G:bR(C);
                                    U[GH]=G:bR(G:aR(776105228,N)+G:aR(776105228,10)+(G:aR(2742756840,(P(N,10)))+G:aR(3518862069,(Q(N,10)))));
                                    GH-=1;
                                end;elseif l~=22 then
                                X[_[GH]]=W[k[GH]];
                            else
                                X[z[GH]]=X[_[GH]]>=X[k[GH]];
                            end;elseif l<51 then
                            if l>=42 then
                                if l>=46 then
                                    if l>=48 then
                                        if l>=49 then
                                            if l==50 then
                                                X[_[GH]]=Q(X[k[GH]],K[GH]);
                                            else
                                                X[k[GH]]=not X[z[GH]];
                                            end;
                                        else
                                            X[k[GH]]=X[_[GH]](X[z[GH]]);
                                        end;elseif l~=47 then
                                        X[z[GH]]=w[GH];
                                    else
                                        X[_[GH]]=X[z[GH]]();
                                    end;elseif l<44 then
                                    if l==43 then
                                        X[_[GH]](X[z[GH]],X[k[GH]]);
                                    else
                                        local U,N,t=y,z[GH],_[GH];
                                        local _H=U[U[1]];
                                        U=_H[6];
                                        local kH=Q(U[N],517261857);
                                        U[N]=kH;
                                        U,N=_H[5],kH+1;
                                        _H=V(U,N);
                                        local pH,lH;
                                        if _H<128 then
                                            pH,lH=_H,N+1;
                                        else
                                            kH=V(U,N+1);
                                            if kH<128 then
                                                pH,lH=(_H-128)*128+kH,N+2;
                                            else
                                                local hH=V(U,N+2);
                                                if hH<128 then
                                                    pH,lH=_H-128+(kH-128)*16384+hH*128,N+3;
                                                else
                                                    local PH=V(U,N+3);
                                                    pH,lH=(_H-128)*2097152+(kH-128)*128+(hH-128)+PH%128*16384+(PH-PH%128)*2097152,N+4;
                                                end;
                                            end;
                                        end;
                                        for N=lH,lH+pH-1,1 do
                                            Y(U,N,(Q(V(U,N),t)));
                                        end;
                                        z[GH],_[GH],k[GH],O[GH]=18,164,198,60;
                                    end;elseif l~=45 then
                                    X[z[GH]]=k[GH]*X[_[GH]];
                                else
                                    x=f[GH];
                                    local U,N=K[GH],W;
                                    local t=U and#U/2 or 0;
                                    local _H,kH=t>0 and{};
                                    if _H then
                                        kH=j;
                                        for pH=1,t,1 do
                                            local t=(pH-1)*2;
                                            local lH,hH=U[t+1],U[t+2];
                                            if lH==3 then
                                                kH=if not kH then{}else kH;
                                                local U,t=kH[hH];
                                                if not U then
                                                    U={[4]=hH,[5]=X};
                                                    kH[hH]=U;
                                                    t=U;
                                                else
                                                    t=U;
                                                end;
                                                _H[pH]=t;elseif lH==1 then
                                                _H[pH]=X[hH];elseif lH==2 then
                                                _H[pH]={[5]=X,[4]=hH};elseif lH==0 then
                                                _H[pH]=N[hH];
                                            end;
                                        end;
                                    else
                                        kH=j;
                                    end;
                                    yH=G[x[x[3]]](G,x,_H);
                                    J(yH,i);
                                    X[k[GH]]=yH;
                                    I,j=_H,kH;
                                end;elseif l<38 then
                                if l>=36 then
                                    if l==37 then
                                        X[z[GH]]=y;
                                    else
                                        X[k[GH]]=X[_[GH]]*X[z[GH]];
                                    end;elseif l~=35 then
                                    X[_[GH]]=X[z[GH]]<k[GH];
                                else
                                    X[k[GH]]=X[z[GH]][X[_[GH]]];
                                end;elseif l<40 then
                                if l==39 then
                                    X[k[GH]]=X[z[GH]]/_[GH];
                                else
                                    X[k[GH]]=X[z[GH]]%f[GH];
                                end;elseif l==41 then
                                x,I=_[GH],X[z[GH]];
                                X[x+1]=I;
                                X[x]=I[w[GH]];
                            else
                                for U=k[GH],_[GH],1 do
                                    X[U]=nil;
                                end;
                            end;elseif l<60 then
                            if l<55 then
                                if l<53 then
                                    if l==52 then
                                        X[k[GH]]=X[_[GH]];
                                    else
                                        x,I,yH=z[GH],k[GH],_[GH];
                                        a=yH<16384 and 7 or(yH<2097152 and 14 or 21);
                                        A,C=P(yH,h(1,a)-1),m(yH,a);
                                        local U,N=_,G:bR(A);
                                        U[GH]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,N)+(G:aR(2147483648,111)+G:aR(2147483647,(o((Q(N,111)))))));
                                        local t,_H,kH=z,G:bR(x),G:bR(yH);
                                        t[GH]=G:bR(Q(_H,67)+G:aR(852266846,4294967295)+(G:aR(3442700450,kH)+G:aR(3442700450,(o(kH)))));
                                        U,N=k,G:bR(I);
                                        U[GH]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,N)+(G:aR(2147483648,10)+G:aR(2147483647,(o((Q(N,10)))))));
                                        _H,kH,t=O,G:bR(C),G:bR(I);
                                        _H[GH]=G:bR(Q(kH,17)+G:aR(3672773627,4294967295)+(G:aR(622193669,t)+G:aR(622193669,(o(t)))));
                                        GH-=1;
                                    end;elseif l~=54 then
                                    X[k[GH]]=z[GH]-X[_[GH]];
                                else
                                    x=W[z[GH]];
                                    x[5][x[4]]=w[GH];
                                end;elseif l<57 then
                                if l==56 then
                                    x=_[GH];
                                    I,yH,a=X[x],X[x+1],X[x+2];
                                    X[x]=I(yH,a);
                                else
                                    X[k[GH]]=Q(X[z[GH]],X[_[GH]]);
                                end;elseif l<58 then
                                x=W[z[GH]];
                                x[5][x[4]]=X[_[GH]];elseif l~=59 then
                                x,I,yH=k[GH],z[GH],_[GH];
                                a=x+I;
                                X[x]=s(X[x](v(X,x+1,a)));
                            else
                                X[k[GH]]=X[z[GH]]-X[_[GH]];
                            end;elseif l<64 then
                            if l<62 then
                                if not(l~=61)then
                                    X[z[GH]]=X[_[GH]][k[GH]];
                                end;elseif l~=63 then
                                X[k[GH]]=z[GH];
                            else
                                X[_[GH]]=X[k[GH]]+X[z[GH]];
                            end;elseif l>=66 then
                            if l<67 then
                                local U=_[GH];
                                if j then
                                    local N=j[U];
                                    if N then
                                        N[5]=N;
                                        N[7]=X[U];
                                        N[4]=7;
                                        j[U]=nil;
                                    end;
                                end;elseif l==68 then
                                x=W[_[GH]];
                                X[k[GH]]=x[5][x[4]];
                            else
                                X[z[GH]]=X[_[GH]]+k[GH];
                            end;elseif l~=65 then
                            if j then
                                for l in M,j,nil do
                                    if j then
                                        local U=j[l];
                                        if U then
                                            U[5]=U;
                                            U[7]=X[l];
                                            U[4]=7;
                                            j[l]=nil;
                                        end;
                                    end;
                                end;
                            end;
                            return;
                        else
                            X[z[GH]](X[k[GH]]);
                        end;
                        GH+=1;
                    end;
                end;
                if WH==67 then
                    while true do
                        local l=O[GH];
                        if l<54 then
                            if l>=27 then
                                if l>=40 then
                                    if l>=47 then
                                        if l<50 then
                                            if l>=48 then
                                                if l~=49 then
                                                    X[z[GH]]=P(f[GH],w[GH]);
                                                else
                                                    X[k[GH]][_[GH]]=X[z[GH]];
                                                end;
                                            else
                                                local U=z[GH];
                                                X[U],X[k[GH]]=X[_[GH]]();
                                            end;elseif l>=52 then
                                            if l~=53 then
                                                local U,N,t=k[GH],f[GH],K[GH];
                                                local _H,kH=P(N,4294967295),P(t,4294967295);
                                                local N,t,pH,lH=P(_H,65535),m(_H,16),P(kH,65535),m(kH,16);
                                                X[U]=P(N*pH+h(P(N*lH+t*pH,65535),16),4294967295)%4294967296;
                                            else
                                                x,I,yH=k[GH],z[GH],_[GH];
                                                a=yH<16384 and 7 or(yH<2097152 and 14 or 21);
                                                A,C=P(yH,h(1,a)-1),m(yH,a);
                                                local U,N,t=_,G:bR(A),G:bR(GH);
                                                U[GH]=G:bR(Q(N,100)+G:aR(1032264586,4294967295)+(G:aR(3262702710,t)+G:aR(3262702710,(o(t)))));
                                                N,U,t=k,G:bR(x),G:bR(a);
                                                N[GH]=G:bR(Q(U,106)+G:aR(1154252922,4294967295)+(G:aR(3140714374,t)+G:aR(3140714374,(o(t)))));
                                                U,t,N=z,G:bR(I),G:bR(C);
                                                U[GH]=G:bR(Q(t,70)+G:aR(241194672,4294967295)+(G:aR(4053772624,N)+G:aR(4053772624,(o(N)))));
                                                N,U=O,G:bR(C);
                                                N[GH]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,U)+(G:aR(2147483648,18)+G:aR(2147483647,(o((Q(U,18)))))));
                                                GH-=1;
                                            end;elseif l==51 then
                                            GH=if X[_[GH]]<=z[GH]then k[GH]else GH;
                                        else
                                            local U,N,t=z[GH],X[_[GH]],w[GH];
                                            local _H,kH=P(N,4294967295),P(t,4294967295);
                                            local N,t,pH,lH=P(_H,65535),m(_H,16),P(kH,65535),m(kH,16);
                                            X[U]=P(N*pH+h(P(N*lH+t*pH,65535),16),4294967295)%4294967296;
                                        end;elseif l>=43 then
                                        if l<45 then
                                            if l~=44 then
                                                X[z[GH]]=G[w[GH]];
                                            else
                                                x=w[GH];
                                                local U,N=K[GH],W;
                                                local t=U and#U/2 or 0;
                                                local _H,kH=t>0 and{};
                                                if _H then
                                                    kH=j;
                                                    for pH=1,t,1 do
                                                        local t=(pH-1)*2;
                                                        local lH,hH=U[t+1],U[t+2];
                                                        if lH==3 then
                                                            kH=if not kH then{}else kH;
                                                            local U,t=kH[hH];
                                                            if not U then
                                                                U={[4]=hH,[5]=X};
                                                                kH[hH]=U;
                                                                t=U;
                                                            else
                                                                t=U;
                                                            end;
                                                            _H[pH]=t;elseif lH==1 then
                                                            _H[pH]=X[hH];elseif lH==2 then
                                                            _H[pH]={[5]=X,[4]=hH};elseif lH==0 then
                                                            _H[pH]=N[hH];
                                                        end;
                                                    end;
                                                else
                                                    kH=j;
                                                end;
                                                yH=G[x[x[3]]](G,x,_H);
                                                J(yH,i);
                                                X[_[GH]]=yH;
                                                I,j=_H,kH;
                                            end;elseif l==46 then
                                            X[z[GH]]=P(X[_[GH]],k[GH]);
                                        else
                                            GH=k[GH];
                                        end;elseif l<41 then
                                        X[k[GH]]=X[_[GH]]>=X[z[GH]];elseif l==42 then
                                        X[_[GH]]=X[z[GH]]==k[GH];
                                    else
                                        X[_[GH]]=z[GH]+X[k[GH]];
                                    end;elseif l<33 then
                                    if l<30 then
                                        if l>=28 then
                                            if l~=29 then
                                                X[z[GH]]=D(_[GH],X[k[GH]]);
                                            else
                                                X[z[GH]]=o(X[k[GH]]);
                                            end;
                                        else
                                            X[z[GH]]=X[k[GH]]();
                                        end;elseif l>=31 then
                                        if l==32 then
                                            X[k[GH]][X[z[GH]]]=_[GH];
                                        else
                                            x=W[z[GH]];
                                            x[5][x[4]][X[_[GH]]]=k[GH];
                                        end;
                                    else
                                        GH=X[_[GH]];
                                    end;elseif l<36 then
                                    if l<34 then
                                        X[_[GH]]=X[k[GH]]<=z[GH];elseif l==35 then
                                        if j then
                                            for U in M,j,nil do
                                                if j then
                                                    local N=j[U];
                                                    if N then
                                                        N[5]=N;
                                                        N[7]=X[U];
                                                        N[4]=7;
                                                        j[U]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return;
                                    else
                                        X[k[GH]](X[z[GH]],X[_[GH]]);
                                    end;elseif l>=38 then
                                    if l==39 then
                                        X[k[GH]]=f[GH]+K[GH];
                                    else
                                        local U,N,t=k[GH],X[_[GH]],X[z[GH]];
                                        local _H,kH=P(N,4294967295),P(t,4294967295);
                                        local N,t,pH,lH=P(_H,65535),m(_H,16),P(kH,65535),m(kH,16);
                                        X[U]=P(N*pH+h(P(N*lH+t*pH,65535),16),4294967295)%4294967296;
                                    end;elseif l==37 then
                                    x,I,yH=k[GH],z[GH],_[GH];
                                    a=yH<2097152 and 7 or 14;
                                    A,C=P(yH,h(1,a)-1),m(yH,a);
                                    local U,N=_,G:bR(A);
                                    U[GH]=G:bR(Q(N,45)+G:aR(203815989,4294967295)+(G:aR(4091151307,N)+G:aR(4091151307,(o(N)))));
                                    N,U=k,G:bR(x);
                                    N[GH]=G:bR(G:aR(528705926,U)+G:aR(528705926,110)+(G:aR(3237555444,(P(110,U)))+G:aR(3766261371,(Q(U,110)))));
                                    local U,N,t=z,G:bR(I),G:bR(a);
                                    U[GH]=G:bR(Q(N,113)+G:aR(3060671947,4294967295)+(G:aR(1234295349,t)+G:aR(1234295349,(o(t)))));
                                    N,t,U=O,G:bR(C),G:bR(A);
                                    N[GH]=G:bR(Q(t,101)+G:aR(3651958111,4294967295)+(G:aR(643009185,U)+G:aR(643009185,(o(U)))));
                                    GH-=1;
                                else
                                    x,I,yH=_[GH],z[GH],k[GH];
                                    a=X[x];
                                    T(X,x+1,x+I,yH+1,a);
                                end;elseif l<13 then
                                if l<6 then
                                    if l>=3 then
                                        if l>=4 then
                                            if l==5 then
                                                G[_[GH]]=X[z[GH]];
                                            else
                                                X[_[GH]]=X[k[GH]]%z[GH];
                                            end;
                                        else
                                            GH=if X[z[GH]]then _[GH]else k[GH];
                                        end;
                                    else
                                        local U=GH;
                                        if l<1 then
                                            X[z[U]]=X[_[U]]*w[U];elseif l==2 then
                                            WH,GH=k[U],_[U]+1;
                                            break;
                                        else
                                            if j then
                                                for N in M,j,nil do
                                                    if j then
                                                        local t=j[N];
                                                        if t then
                                                            t[5]=t;
                                                            t[7]=X[N];
                                                            t[4]=7;
                                                            j[N]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return X[_[U]];
                                        end;
                                    end;elseif l<9 then
                                    if l>=7 then
                                        if l==8 then
                                            X[k[GH]]=X[z[GH]]%4294967296;
                                        else
                                            X[k[GH]]=-X[z[GH]];
                                        end;
                                    else
                                        X[z[GH]]=X[_[GH]]~=k[GH];
                                    end;elseif l>=11 then
                                    if l==12 then
                                        X[k[GH]]=D(X[z[GH]],f[GH]);
                                    else
                                        X[_[GH]]=Q(w[GH],X[z[GH]]);
                                    end;elseif l~=10 then
                                    x=W[z[GH]];
                                    X[k[GH]]=x[5][x[4]];
                                else
                                    X[k[GH]]=X[_[GH]]<=X[z[GH]];
                                end;elseif l<20 then
                                if l<16 then
                                    if l<14 then
                                        X[k[GH]]=Q(K[GH],f[GH]);elseif l==15 then
                                        local U=_[GH];
                                        if j then
                                            local N=j[U];
                                            if N then
                                                N[5]=N;
                                                N[7]=X[U];
                                                N[4]=7;
                                                j[U]=nil;
                                            end;
                                        end;
                                    else
                                        X[z[GH]]=X[k[GH]]+f[GH];
                                    end;elseif l>=18 then
                                    if l~=19 then
                                        X[_[GH]]=X[k[GH]]-z[GH];
                                        X[k[GH+1]]=X[z[GH+1]]*_[GH+1];
                                        X[_[GH+2]]=X[k[GH+2]]+X[z[GH+2]];
                                        GH+=2;
                                    else
                                        X[z[GH]]=p(_[GH]);
                                    end;elseif l==17 then
                                    X[z[GH]]=X[_[GH]]%X[k[GH]];
                                else
                                    GH=if X[k[GH]]<z[GH]then _[GH]else GH;
                                end;elseif l<23 then
                                if l>=21 then
                                    if l==22 then
                                        X[_[GH]]=X[k[GH]]-K[GH];
                                    else
                                        x,I,yH=_[GH],z[GH],k[GH];
                                        a=I<16384 and 7 or(I<2097152 and 14 or 21);
                                        A,C=P(I,h(1,a)-1),m(I,a);
                                        local U,N,t=_,G:bR(x),G:bR(I);
                                        U[GH]=G:bR(Q(N,101)+G:aR(715525850,4294967295)+(G:aR(3579441446,t)+G:aR(3579441446,(o(t)))));
                                        N,t,U=k,G:bR(yH),G:bR(A);
                                        N[GH]=G:bR(Q(t,77)+G:aR(2147483648,t)+(G:aR(2147483648,U)+G:aR(2147483648,(Q(U,t)))));
                                        U,t,N=z,G:bR(A),G:bR(GH);
                                        U[GH]=G:bR(Q(t,113)+G:aR(82020946,4294967295)+(G:aR(4212946350,N)+G:aR(4212946350,(o(N)))));
                                        N,t,U=O,G:bR(C),G:bR(I);
                                        N[GH]=G:bR(Q(t,66)+G:aR(1020585434,4294967295)+(G:aR(3274381862,U)+G:aR(3274381862,(o(U)))));
                                        GH-=1;
                                    end;
                                else
                                    X[k[GH]]=#X[_[GH]];
                                end;elseif l<25 then
                                if l==24 then
                                    x=W[_[GH]];
                                    X[z[GH]]=x[5][x[4]][X[k[GH]]];
                                else
                                    X[k[GH]]=X[z[GH]]==X[_[GH]];
                                end;elseif l==26 then
                                x=W[k[GH]];
                                x[5][x[4]]=X[z[GH]];
                            else
                                X[_[GH]]=X[k[GH]]+X[z[GH]];
                            end;elseif l>=81 then
                            if l>=95 then
                                if l<102 then
                                    if l<98 then
                                        if l>=96 then
                                            if l~=97 then
                                                X[k[GH]]=X[z[GH]]-X[_[GH]];
                                            else
                                                X[_[GH]]=G[k[GH]];
                                            end;
                                        else
                                            X[k[GH]]=P(X[z[GH]],f[GH]);
                                        end;elseif l>=100 then
                                        if l==101 then
                                            x,I,yH=k[GH],z[GH],_[GH];
                                            a=x+I;
                                            X[x]=s(X[x](v(X,x+1,a)));
                                        else
                                            GH=if X[z[GH]]==_[GH]then k[GH]else GH;
                                        end;elseif l~=99 then
                                        X[z[GH]]=Q(X[_[GH]],w[GH]);
                                    end;elseif l<105 then
                                    if l<103 then
                                        X[k[GH]]=G;elseif l==104 then
                                        X[z[GH]]=X[_[GH]]>=k[GH];
                                    else
                                        X[_[GH]]=h(X[k[GH]],z[GH]);
                                    end;elseif l>=107 then
                                    if l==108 then
                                        x,I,yH=z[GH],_[GH],k[GH];
                                        a=x<2097152 and 7 or 14;
                                        A,C=P(x,h(1,a)-1),m(x,a);
                                        local U,N,t=_,G:bR(I),G:bR(yH);
                                        U[GH]=G:bR(Q(N,48)+G:aR(504398331,4294967295)+(G:aR(3790568965,t)+G:aR(3790568965,(o(t)))));
                                        k[GH]=G:bR(Q(G:bR(yH),75)+G:aR(1111360556,4294967295)+(G:aR(3183606740,75)+G:aR(3183606740,(o(75)))));
                                        U,N,t=z,G:bR(A),G:bR(GH);
                                        U[GH]=G:bR(Q(N,93)+G:aR(361967619,4294967295)+(G:aR(3932999677,t)+G:aR(3932999677,(o(t)))));
                                        U,N=O,G:bR(C);
                                        U[GH]=G:bR(Q(N,47)+G:aR(1259020449,4294967295)+(G:aR(3035946847,N)+G:aR(3035946847,(o(N)))));
                                        GH-=1;
                                    else
                                        X[_[GH]]=m(X[z[GH]],k[GH]);
                                    end;elseif l==106 then
                                    X[_[GH]]=P(w[GH],X[z[GH]]);
                                else
                                    x,I,yH=k[GH],_[GH],z[GH];
                                    a=x<2097152 and 7 or 14;
                                    A,C=P(x,h(1,a)-1),m(x,a);
                                    local U,N=_,G:bR(I);
                                    U[GH]=G:bR(G:aR(2040973478,N)+G:aR(2040973478,53)+(G:aR(213020340,(P(N,53)))+G:aR(2253993819,(Q(N,53)))));
                                    local t,_H,kH=k,G:bR(A),G:bR(yH);
                                    t[GH]=G:bR(Q(_H,43)+G:aR(3298596802,4294967295)+(G:aR(996370494,kH)+G:aR(996370494,(o(kH)))));
                                    t,kH=z,G:bR(yH);
                                    t[GH]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,kH)+(G:aR(2147483648,60)+G:aR(2147483647,(o((Q(kH,60)))))));
                                    kH,U,N=O,G:bR(C),G:bR(x);
                                    kH[GH]=G:bR(Q(U,72)+G:aR(649993865,4294967295)+(G:aR(3644973431,N)+G:aR(3644973431,(o(N)))));
                                    GH-=1;
                                end;elseif l<88 then
                                if l<84 then
                                    if l<82 then
                                        X[z[GH]]=X[_[GH]];
                                        x,I,yH=_[GH+1],k[GH+1],z[GH+1];
                                        a,A,C=x+yH-1,x+I,s(X[x](v(X,x+1,x+I)));
                                        T(C,1,yH,x,X);
                                        GH+=1;elseif l~=83 then
                                        X[_[GH]]=P(X[k[GH]],X[z[GH]]);
                                    else
                                        GH=if X[k[GH]]<X[_[GH]]then z[GH]else GH;
                                    end;elseif l<86 then
                                    if l==85 then
                                        X[z[GH]]=not X[_[GH]];
                                    else
                                        X[k[GH]]=X[z[GH]]*_[GH];
                                    end;elseif l~=87 then
                                    X[z[GH]]=X[k[GH]]>=f[GH];
                                else
                                    X[_[GH]]=z[GH]*X[k[GH]];
                                end;elseif l>=91 then
                                if l>=93 then
                                    if l==94 then
                                        X[z[GH]]=_[GH];
                                        X[z[GH+1]]=X[_[GH+1]];
                                        GH+=1;
                                    else
                                        X[k[GH]][X[_[GH]]]=X[z[GH]];
                                    end;elseif l==92 then
                                    X[_[GH]]=w[GH];
                                else
                                    local U,N,t=_[GH],w[GH],X[z[GH]];
                                    local _H,kH=P(N,4294967295),P(t,4294967295);
                                    local N,t,pH,lH=P(_H,65535),m(_H,16),P(kH,65535),m(kH,16);
                                    X[U]=P(N*pH+h(P(N*lH+t*pH,65535),16),4294967295)%4294967296;
                                end;elseif l>=89 then
                                if l==90 then
                                    x,I,yH=k[GH],_[GH],z[GH];
                                    a=x<16384 and 7 or(x<2097152 and 14 or 21);
                                    A,C=P(x,h(1,a)-1),m(x,a);
                                    local U,N=_,G:bR(I);
                                    U[GH]=G:bR(Q(N,66)+G:aR(804074022,4294967295)+(G:aR(3490893274,N)+G:aR(3490893274,(o(N)))));
                                    local t,_H,kH=k,G:bR(A),G:bR(GH);
                                    t[GH]=G:bR(Q(_H,82)+G:aR(257026262,4294967295)+(G:aR(4037941034,kH)+G:aR(4037941034,(o(kH)))));
                                    t,N,_H=z,G:bR(yH),G:bR(A);
                                    t[GH]=G:bR(Q(N,14)+G:aR(162503716,4294967295)+(G:aR(4132463580,_H)+G:aR(4132463580,(o(_H)))));
                                    kH,N,U=O,G:bR(C),G:bR(A);
                                    kH[GH]=G:bR(Q(N,109)+G:aR(3004265721,4294967295)+(G:aR(1290701575,U)+G:aR(1290701575,(o(U)))));
                                    GH-=1;
                                else
                                    X[_[GH]]=D(X[k[GH]],X[z[GH]]);
                                end;
                            else
                                X[z[GH]]=_[GH]-X[k[GH]];
                            end;elseif l>=67 then
                            if l>=74 then
                                if l<77 then
                                    if l<75 then
                                        X[k[GH]]=D(K[GH],X[_[GH]]);elseif l==76 then
                                        X[_[GH]]=X[k[GH]](K[GH]);
                                    else
                                        X[k[GH]][K[GH]]=X[_[GH]];
                                    end;elseif l<79 then
                                    if l==78 then
                                        X[z[GH]]=X[_[GH]];
                                    else
                                        X[k[GH]]=X[z[GH]]+_[GH];
                                    end;elseif l==80 then
                                    X[z[GH]]=_[GH];
                                else
                                    X[k[GH]]=X[_[GH]][X[z[GH]]];
                                end;elseif l>=70 then
                                if l<72 then
                                    if l==71 then
                                        X[k[GH]]=X[z[GH]][_[GH]];
                                    else
                                        X[_[GH]]={};
                                    end;elseif l~=73 then
                                    local U,N,t=z[GH],_[GH],X[k[GH]];
                                    local _H,kH=P(N,4294967295),P(t,4294967295);
                                    local N,t,pH,lH=P(_H,65535),m(_H,16),P(kH,65535),m(kH,16);
                                    X[U]=P(N*pH+h(P(N*lH+t*pH,65535),16),4294967295)%4294967296;
                                else
                                    x,I,yH=_[GH],k[GH],z[GH];
                                    a,A,C=x+yH-1,x+I,s(X[x](v(X,x+1,x+I)));
                                    T(C,1,yH,x,X);
                                end;elseif l>=68 then
                                if l==69 then
                                    X[z[GH]]=X[_[GH]];
                                    X[z[GH+1]]=X[_[GH+1]];
                                    GH+=1;
                                else
                                    x=_[GH]+1;
                                    for U=1,z[GH],1 do
                                        I=P(Q(k[GH],U),127);
                                        _[x]=Q(_[x],I);
                                        k[x]=Q(k[x],I);
                                        z[x]=Q(z[x],I);
                                        O[x]=Q(O[x],I);
                                        x+=1;
                                    end;
                                    O[GH]=99;
                                end;
                            else
                                X[_[GH]]=X[k[GH]]<z[GH];
                            end;elseif l<60 then
                            if l>=57 then
                                if l>=58 then
                                    if l~=59 then
                                        X[_[GH]]=X[k[GH]]-z[GH];
                                    else
                                        X[z[GH]]=X[k[GH]]*X[_[GH]];
                                    end;
                                else
                                    X[z[GH]]=X[_[GH]]>k[GH];
                                end;elseif l<55 then
                                X[z[GH]]();elseif l~=56 then
                                X[_[GH]]=w[GH]%X[z[GH]];
                            else
                                X[_[GH]]=X[z[GH]](X[k[GH]]);
                            end;elseif l>=63 then
                            if l<65 then
                                if l~=64 then
                                    local U,N,t=y,z[GH],_[GH];
                                    local _H=U[U[1]];
                                    U=_H[6];
                                    local kH=Q(U[N],517261857);
                                    U[N]=kH;
                                    N,U=_H[5],kH+1;
                                    _H=V(N,U);
                                    local pH,lH;
                                    if _H<128 then
                                        pH,lH=_H,U+1;
                                    else
                                        kH=V(N,U+1);
                                        if kH<128 then
                                            pH,lH=(_H-128)*128+kH,U+2;
                                        else
                                            local hH=V(N,U+2);
                                            if hH<128 then
                                                pH,lH=_H-128+(kH-128)*16384+hH*128,U+3;
                                            else
                                                local PH=V(N,U+3);
                                                pH,lH=(_H-128)*2097152+(kH-128)*128+(hH-128)+PH%128*16384+(PH-PH%128)*2097152,U+4;
                                            end;
                                        end;
                                    end;
                                    for U=lH,lH+pH-1,1 do
                                        Y(N,U,(Q(V(N,U),t)));
                                    end;
                                    z[GH],_[GH],k[GH],O[GH]=196,215,20,99;
                                else
                                    X[z[GH]]=_[GH];
                                    X[z[GH+1]]=_[GH+1];
                                    GH+=1;
                                end;elseif l==66 then
                                X[k[GH]]=X[z[GH]]*_[GH];
                                X[_[GH+1]]=X[k[GH+1]]+X[z[GH+1]];
                                X[k[GH+2]]=X[z[GH+2]]+_[GH+2];
                                X[z[GH+3]]=_[GH+3];
                                GH+=3;
                            else
                                X[k[GH]]=X[_[GH]](v(X[z[GH]],1,X[z[GH]][b]));
                            end;elseif l>=61 then
                            if l~=62 then
                                X[_[GH]]=Q(X[z[GH]],X[k[GH]]);
                            else
                                x=W[k[GH]];
                                x[5][x[4]]=K[GH];
                            end;
                        else
                            X[z[GH]]=X[_[GH]];
                            X[z[GH+1]]=_[GH+1];
                            GH+=1;
                        end;
                        GH+=1;
                    end;
                end;
                if WH==159 then
                    while true do
                        local l=O[GH];
                        if l>=45 then
                            if l<67 then
                                if l>=56 then
                                    if l>=61 then
                                        if l>=64 then
                                            if l<65 then
                                                X[z[GH]]=X[k[GH]]+X[_[GH]];elseif l==66 then
                                                x=W[k[GH]];
                                                x[5][x[4]]=X[z[GH]];
                                            else
                                                X[z[GH]](X[_[GH]],X[k[GH]]);
                                            end;elseif l<62 then
                                            x,I,yH=k[GH],z[GH],_[GH];
                                            a,A=x+yH-1,x+I;
                                            C=X[A];
                                            wH=C[b];
                                            F=I+wH-1;
                                            C[b]=F;
                                            T(C,1,wH,I,C);
                                            T(X,x+1,A-1,1,C);
                                            wH=s(X[x](v(C,1,C[b])));
                                            T(wH,1,yH,x,X);elseif l~=63 then
                                            X[z[GH]]=X[k[GH]]%4294967296;
                                        else
                                            X[z[GH]]=Q(X[k[GH]],X[_[GH]]);
                                        end;elseif l<58 then
                                        if l==57 then
                                            x,I,yH=k[GH],_[GH],z[GH];
                                            a=yH<16384 and 7 or(yH<2097152 and 14 or 21);
                                            A,C=P(yH,h(1,a)-1),m(yH,a);
                                            local U,N=k,G:bR(x);
                                            U[GH]=G:bR(G:aR(3736020677,N)+G:aR(3736020677,91)+(G:aR(1117893238,(P(91,N)))+G:aR(558946620,(Q(N,91)))));
                                            local t,F,WH=_,G:bR(I),G:bR(a);
                                            t[GH]=G:bR(Q(F,77)+G:aR(538036967,4294967295)+(G:aR(3756930329,WH)+G:aR(3756930329,(o(WH)))));
                                            U,WH,F=z,G:bR(A),G:bR(I);
                                            U[GH]=G:bR(Q(WH,90)+G:aR(1852552861,4294967295)+(G:aR(2442414435,F)+G:aR(2442414435,(o(F)))));
                                            N,WH,F=O,G:bR(C),G:bR(A);
                                            N[GH]=G:bR(Q(WH,101)+G:aR(174732814,4294967295)+(G:aR(4120234482,F)+G:aR(4120234482,(o(F)))));
                                            GH-=1;
                                        else
                                            x,I,yH=z[GH],_[GH],k[GH];
                                            a=X[x];
                                            T(X,x+1,x+I,yH+1,a);
                                        end;elseif l>=59 then
                                        if l~=60 then
                                            X[k[GH]]=X[z[GH]]~=f[GH];
                                        else
                                            X[z[GH]][k[GH]]=_[GH];
                                        end;
                                    else
                                        X[_[GH]][z[GH]]=w[GH];
                                    end;elseif l<50 then
                                    if l<47 then
                                        if l==46 then
                                            X[k[GH]][X[_[GH]]]=X[z[GH]];
                                        else
                                            r,x,I={[7]=r,[9]=g,[6]=u,[8]=H},_[GH],d(E);
                                            I(G,X[x],X[x+1],X[x+2]);
                                            GH,u=k[GH],I;
                                        end;elseif l>=48 then
                                        if l~=49 then
                                            X[_[GH]][w[GH]]=z[GH];
                                        else
                                            x=W[k[GH]];
                                            X[_[GH]]=x[5][x[4]];
                                        end;
                                    else
                                        X[k[GH]]=_[GH];
                                    end;elseif l<53 then
                                    if l<51 then
                                        X[k[GH]]=X[z[GH]]();elseif l~=52 then
                                        X[k[GH]]=P(X[z[GH]],X[_[GH]]);
                                    else
                                        X[z[GH]]=not X[_[GH]];
                                    end;elseif l>=54 then
                                    if l~=55 then
                                        X[k[GH]]=X[_[GH]]<=z[GH];
                                    else
                                        X[k[GH]]=i[f[GH]];
                                    end;
                                else
                                    X[k[GH]][K[GH]]=f[GH];
                                end;elseif l<78 then
                                if l<72 then
                                    if l<69 then
                                        if l~=68 then
                                            X[k[GH]]=z[GH]*X[_[GH]];
                                        else
                                            x,I,yH=_[GH],z[GH],k[GH];
                                            a=x<2097152 and 7 or 14;
                                            A,C=P(x,h(1,a)-1),m(x,a);
                                            local U,d,E=k,G:bR(yH),G:bR(a);
                                            U[GH]=G:bR(Q(d,66)+G:aR(182738812,4294967295)+(G:aR(4112228484,E)+G:aR(4112228484,(o(E)))));
                                            E,U,d=_,G:bR(A),G:bR(yH);
                                            E[GH]=G:bR(G:aR(2494141472,4294967295)+G:aR(4294967295,(o((Q(U,23)))))+(G:aR(1800825825,d)+G:aR(1800825825,(o(d)))));
                                            d,U=z,G:bR(I);
                                            d[GH]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,U)+(G:aR(2147483648,101)+G:aR(2147483647,(o((Q(U,101)))))));
                                            U,d,E=O,G:bR(C),G:bR(yH);
                                            U[GH]=G:bR(Q(d,78)+G:aR(2314458528,4294967295)+(G:aR(1980508768,E)+G:aR(1980508768,(o(E)))));
                                            GH-=1;
                                        end;elseif l>=70 then
                                        if l~=71 then
                                            X[k[GH]](X[_[GH]],K[GH]);
                                        else
                                            if j then
                                                for U in M,j,nil do
                                                    if j then
                                                        local d=j[U];
                                                        if d then
                                                            d[5]=d;
                                                            d[7]=X[U];
                                                            d[4]=7;
                                                            j[U]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return f[GH];
                                        end;
                                    else
                                        x=k[GH];
                                        I,yH,a=X[x],X[x+1],X[x+2];
                                        X[x]=I(yH,a);
                                    end;elseif l>=75 then
                                    if l<76 then
                                        G[f[GH]]=K[GH];elseif l==77 then
                                        x,I=_[GH],X[k[GH]];
                                        X[x+1]=I;
                                        X[x]=I[K[GH]];
                                    else
                                        X[z[GH]]=p(k[GH]);
                                    end;elseif l>=73 then
                                    if l==74 then
                                        x,I,yH=_[GH],z[GH],k[GH];
                                        a=x+I;
                                        A=X[a];
                                        C=A[b];
                                        wH=I+C-1;
                                        A[b]=wH;
                                        T(A,1,C,I,A);
                                        T(X,x+1,a-1,1,A);
                                        X[x]=s(X[x](v(A,1,A[b])));
                                    else
                                        x,I,yH=z[GH],k[GH],_[GH];
                                        a=x+I;
                                        X[x]=s(X[x](v(X,x+1,a)));
                                    end;
                                else
                                    local p,U,d=z[GH],w[GH],f[GH];
                                    local E,N=P(U,4294967295),P(d,4294967295);
                                    local U,d,t,F=P(E,65535),m(E,16),P(N,65535),m(N,16);
                                    X[p]=P(U*t+h(P(U*F+d*t,65535),16),4294967295)%4294967296;
                                end;elseif l>=84 then
                                if l>=87 then
                                    if l>=88 then
                                        if l~=89 then
                                            X[_[GH]]=X[z[GH]]>=X[k[GH]];
                                        else
                                            x,I,yH=_[GH],k[GH],z[GH];
                                            a=I<2097152 and 7 or 14;
                                            A,C=P(I,h(1,a)-1),m(I,a);
                                            local p,U=k,G:bR(A);
                                            p[GH]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,U)+(G:aR(2147483648,34)+G:aR(2147483647,(o((Q(U,34)))))));
                                            local d,E,N=_,G:bR(x),G:bR(GH);
                                            d[GH]=G:bR(Q(E,35)+G:aR(249789323,4294967295)+(G:aR(4045177973,N)+G:aR(4045177973,(o(N)))));
                                            p,U,E=z,G:bR(yH),G:bR(I);
                                            p[GH]=G:bR(Q(U,4)+G:aR(2776270286,4294967295)+(G:aR(1518697010,E)+G:aR(1518697010,(o(E)))));
                                            N,E,d=O,G:bR(C),G:bR(yH);
                                            N[GH]=G:bR(Q(E,94)+G:aR(649927375,4294967295)+(G:aR(3645039921,d)+G:aR(3645039921,(o(d)))));
                                            GH-=1;
                                        end;
                                    else
                                        x,I,yH=k[GH],z[GH],_[GH];
                                        a=I<2097152 and 7 or 14;
                                        A,C=P(I,h(1,a)-1),m(I,a);
                                        local p,U=k,G:bR(x);
                                        p[GH]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,U)+(G:aR(2147483648,28)+G:aR(2147483647,(o((Q(U,28)))))));
                                        p,U=_,G:bR(yH);
                                        p[GH]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,U)+(G:aR(2147483648,70)+G:aR(2147483647,(o((Q(U,70)))))));
                                        local U,d,E=z,G:bR(A),G:bR(a);
                                        U[GH]=G:bR(Q(d,102)+G:aR(440195178,4294967295)+(G:aR(3854772118,E)+G:aR(3854772118,(o(E)))));
                                        d,p=O,G:bR(C);
                                        d[GH]=G:bR(G:aR(710341928,p)+G:aR(4294967295,59)+(G:aR(2,(D(p,59)))+(G:aR(3584625367,4294967295)+G:aR(710341929,(o(p))))));
                                        GH-=1;
                                    end;elseif l>=85 then
                                    if l~=86 then
                                        X[k[GH]]=o(X[_[GH]]);
                                    else
                                        if j then
                                            for p in M,j,nil do
                                                if j then
                                                    local D=j[p];
                                                    if D then
                                                        D[5]=D;
                                                        D[7]=X[p];
                                                        D[4]=7;
                                                        j[p]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return;
                                    end;
                                else
                                    if j then
                                        for p in M,j,nil do
                                            if j then
                                                local D=j[p];
                                                if D then
                                                    D[5]=D;
                                                    D[7]=X[p];
                                                    D[4]=7;
                                                    j[p]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return X[_[GH]];
                                end;elseif l>=81 then
                                if l>=82 then
                                    if l==83 then
                                        X[k[GH]]=G[z[GH]];
                                    else
                                        if j then
                                            for p in M,j,nil do
                                                if j then
                                                    local D=j[p];
                                                    if D then
                                                        D[5]=D;
                                                        D[7]=X[p];
                                                        D[4]=7;
                                                        j[p]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return v(X[k[GH]],1,X[k[GH]][b]);
                                    end;
                                else
                                    x=f[GH];
                                    local p,D=K[GH],W;
                                    local W=p and#p/2 or 0;
                                    local U,d=W>0 and{};
                                    if U then
                                        d=j;
                                        for E=1,W,1 do
                                            local W=(E-1)*2;
                                            local N,t=p[W+1],p[W+2];
                                            if N==3 then
                                                d=if not d then{}else d;
                                                local W,p=d[t];
                                                if not W then
                                                    W={[4]=t,[5]=X};
                                                    d[t]=W;
                                                    p=W;
                                                else
                                                    p=W;
                                                end;
                                                U[E]=p;elseif N==1 then
                                                U[E]=X[t];elseif N==2 then
                                                U[E]={[5]=X,[4]=t};elseif N==0 then
                                                U[E]=D[t];
                                            end;
                                        end;
                                    else
                                        d=j;
                                    end;
                                    yH=G[x[x[3]]](G,x,U);
                                    J(yH,i);
                                    X[k[GH]]=yH;
                                    I,j=U,d;
                                end;elseif l>=79 then
                                if l~=80 then
                                    X[z[GH]]=X[k[GH]][_[GH]];
                                else
                                    X[z[GH]]=X[_[GH]](X[k[GH]]);
                                end;
                            else
                                X[_[GH]]=X[z[GH]]%k[GH];
                            end;elseif l>=22 then
                            if l>=33 then
                                if l>=39 then
                                    if l<42 then
                                        if l<40 then
                                            X[_[GH]]=X[z[GH]][X[k[GH]]];elseif l==41 then
                                            X[k[GH]][z[GH]]=X[_[GH]];
                                        end;elseif l>=43 then
                                        if l~=44 then
                                            x=z[GH]+1;
                                            for W=1,k[GH],1 do
                                                I=P(Q(_[GH],W),127);
                                                k[x]=Q(k[x],I);
                                                _[x]=Q(_[x],I);
                                                z[x]=Q(z[x],I);
                                                O[x]=Q(O[x],I);
                                                x+=1;
                                            end;
                                            O[GH]=40;
                                        else
                                            G[z[GH]]=X[k[GH]];
                                        end;
                                    else
                                        X[_[GH]]=X;
                                    end;elseif l>=36 then
                                    if l>=37 then
                                        if l~=38 then
                                            X[z[GH]]=f[GH]+w[GH];
                                        else
                                            if j then
                                                for W in M,j,nil do
                                                    if j then
                                                        local p=j[W];
                                                        if p then
                                                            p[5]=p;
                                                            p[7]=X[W];
                                                            p[4]=7;
                                                            j[W]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return X[z[GH]],X[k[GH]];
                                        end;
                                    else
                                        x,I,yH=_[GH],k[GH],z[GH];
                                        a=I<16384 and 7 or(I<2097152 and 14 or 21);
                                        A,C=P(I,h(1,a)-1),m(I,a);
                                        local W,p=k,G:bR(A);
                                        W[GH]=G:bR(Q(p,117)+G:aR(485402113,4294967295)+(G:aR(3809565183,p)+G:aR(3809565183,(o(p)))));
                                        local D,M,J=_,G:bR(x),G:bR(a);
                                        D[GH]=G:bR(Q(M,1)+G:aR(404941631,4294967295)+(G:aR(3890025665,J)+G:aR(3890025665,(o(J)))));
                                        J,M,W=z,G:bR(yH),G:bR(x);
                                        J[GH]=G:bR(Q(M,110)+G:aR(268411596,4294967295)+(G:aR(4026555700,W)+G:aR(4026555700,(o(W)))));
                                        D,p,M=O,G:bR(C),G:bR(GH);
                                        D[GH]=G:bR(Q(p,27)+G:aR(1471313858,4294967295)+(G:aR(2823653438,M)+G:aR(2823653438,(o(M)))));
                                        GH-=1;
                                    end;elseif l<34 then
                                    X[z[GH]]=#X[k[GH]];elseif l~=35 then
                                    local W,p,D=z[GH],k[GH],X[_[GH]];
                                    local M,J=P(p,4294967295),P(D,4294967295);
                                    local p,D,U,d=P(M,65535),m(M,16),P(J,65535),m(J,16);
                                    X[W]=P(p*U+h(P(p*d+D*U,65535),16),4294967295)%4294967296;
                                else
                                    x,I,yH,a=_[GH],u();
                                    if I then
                                        X[x+1]=yH;
                                        X[x+2]=a;
                                        GH=k[GH];
                                    end;
                                end;elseif l>=27 then
                                if l>=30 then
                                    if l<31 then
                                        X[k[GH]]=_[GH];
                                        X[k[GH+1]]=_[GH+1];
                                        GH+=1;elseif l~=32 then
                                        X[k[GH]]=X[z[GH]]-X[_[GH]];
                                    else
                                        X[_[GH]]=X[z[GH]]<k[GH];
                                    end;elseif l>=28 then
                                    if l==29 then
                                        local W,p,D=_[GH],K[GH],X[k[GH]];
                                        local M,J=P(p,4294967295),P(D,4294967295);
                                        local p,D,U,d=P(M,65535),m(M,16),P(J,65535),m(J,16);
                                        X[W]=P(p*U+h(P(p*d+D*U,65535),16),4294967295)%4294967296;
                                    else
                                        X[z[GH]]={};
                                    end;
                                else
                                    X[k[GH]]=z[GH]-X[_[GH]];
                                end;elseif l<24 then
                                if l~=23 then
                                    X[z[GH]]=X[k[GH]][f[GH]];
                                else
                                    X[_[GH]]=s(X[k[GH]](v(X[z[GH]],1,X[z[GH]][b])));
                                end;elseif l>=25 then
                                if l~=26 then
                                    X[_[GH]](X[k[GH]]);
                                else
                                    x,I,yH=k[GH],_[GH],z[GH];
                                    a,A=X[x],x+I;
                                    C=X[A];
                                    T(X,x+1,A-1,yH+1,a);
                                    T(C,1,C[b],yH+I,a);
                                end;
                            else
                                X[_[GH]]=G;
                            end;elseif l<11 then
                            if l<5 then
                                if l>=2 then
                                    if l>=3 then
                                        if l==4 then
                                            GH=z[GH];
                                        else
                                            X[_[GH]]=s(X[k[GH]](X[z[GH]]));
                                        end;
                                    else
                                        GH=if X[k[GH]]then z[GH]else _[GH];
                                    end;elseif l==1 then
                                    X[_[GH]]=X[z[GH]];
                                else
                                    local W,p,D=k[GH],X[z[GH]],X[_[GH]];
                                    local b,M=P(p,4294967295),P(D,4294967295);
                                    local p,D,J,U=P(b,65535),m(b,16),P(M,65535),m(M,16);
                                    X[W]=P(p*J+h(P(p*U+D*J,65535),16),4294967295)%4294967296;
                                end;elseif l>=8 then
                                if l>=9 then
                                    if l~=10 then
                                        X[z[GH]]=w[GH];
                                    else
                                        X[_[GH]]=w[GH]%4294967296;
                                    end;
                                else
                                    x,I,yH=k[GH],z[GH],_[GH];
                                    a=yH<16384 and 7 or(yH<2097152 and 14 or 21);
                                    A,C=P(yH,h(1,a)-1),m(yH,a);
                                    local W,p,h=k,G:bR(x),G:bR(A);
                                    W[GH]=G:bR(Q(p,87)+G:aR(2019796960,4294967295)+(G:aR(2275170336,h)+G:aR(2275170336,(o(h)))));
                                    _[GH]=G:bR(Q(G:bR(A),104)+G:aR(720246469,4294967295)+(G:aR(3574720827,104)+G:aR(3574720827,(o(104)))));
                                    p,W,h=z,G:bR(I),G:bR(A);
                                    p[GH]=G:bR(Q(W,77)+G:aR(627153291,4294967295)+(G:aR(3667814005,h)+G:aR(3667814005,(o(h)))));
                                    p,W,h=O,G:bR(C),G:bR(GH);
                                    p[GH]=G:bR(Q(W,17)+G:aR(165843746,4294967295)+(G:aR(4129123550,h)+G:aR(4129123550,(o(h)))));
                                    GH-=1;
                                end;elseif l>=6 then
                                if l~=7 then
                                    local W,p,h=y,k[GH],_[GH];
                                    local P=W[W[1]];
                                    W=P[6];
                                    local m=Q(W[p],517261857);
                                    W[p]=m;
                                    W,p=P[5],m+1;
                                    P=V(W,p);
                                    local o,D;
                                    if P<128 then
                                        o,D=P,p+1;
                                    else
                                        m=V(W,p+1);
                                        if m<128 then
                                            o,D=(P-128)*128+m,p+2;
                                        else
                                            local b=V(W,p+2);
                                            if b<128 then
                                                o,D=P-128+(m-128)*16384+b*128,p+3;
                                            else
                                                local M=V(W,p+3);
                                                o,D=(P-128)*2097152+(m-128)*128+(b-128)+M%128*16384+(M-M%128)*2097152,p+4;
                                            end;
                                        end;
                                    end;
                                    for p=D,D+o-1,1 do
                                        Y(W,p,(Q(V(W,p),h)));
                                    end;
                                    k[GH],_[GH],z[GH],O[GH]=19,174,253,40;
                                else
                                    GH=X[_[GH]];
                                end;
                            else
                                X[z[GH]][w[GH]]=X[_[GH]];
                            end;elseif l>=16 then
                            if l>=19 then
                                if l<20 then
                                    local W=z[GH];
                                    if j then
                                        local p=j[W];
                                        if p then
                                            p[5]=p;
                                            p[7]=X[W];
                                            p[4]=7;
                                            j[W]=nil;
                                        end;
                                    end;elseif l~=21 then
                                    X[z[GH]]=X[k[GH]]<=X[_[GH]];
                                else
                                    x,I,yH=z[GH],k[GH],_[GH];
                                    a,A,C=x+yH-1,x+I,s(X[x](v(X,x+1,x+I)));
                                    T(C,1,yH,x,X);
                                end;elseif l<17 then
                                GH=if X[_[GH]]<=k[GH]then z[GH]else GH;elseif l==18 then
                                G[K[GH]]=X[k[GH]];
                            else
                                u,g,H,r=r[6],r[9],r[8],r[7];
                            end;elseif l<13 then
                            if l==12 then
                                GH=if _[GH]<X[z[GH]]then k[GH]else GH;
                            else
                                X[_[GH]]();
                            end;elseif l>=14 then
                            if l~=15 then
                                X[z[GH]]=G[w[GH]];
                            else
                                X[z[GH]]=X[k[GH]](f[GH]);
                            end;
                        else
                            X[z[GH]]=X[k[GH]]+_[GH];
                        end;
                        GH+=1;
                    end;
                end;
            end;
        else
            w=y[y[13]];
            _=y[y[15]];
            k,n,L,Z,R,q,B,S,e,c=y[y[14]],1,9,12,8,16,10,7,11,6;
        end;
    end;
end,i=function(G,y,W,w,_,k,p,l,h,P,m)
    if m<=78 then
        if m<=76 then
            local Q,o=h-128,(y-128)*16384;
            local D=p*128+Q+o;
            return 190,W[1],W[2],D,3,P,w,_;elseif m<=77 then
            local p=1+y;
            return 89,W[1],W[2],h,p,P,w,_;
        else
            local p=P-128;
            local Q,o=(l-128)*16384+(128*w+p),3+y;
            return 118,W[1],W[2],h,o,Q,w,_;
        end;elseif m<=79 then
        local p,Q=(P-128)*128+l,y+2;
        return 47,W[1],W[2],h,Q,p,w,_;elseif m<=80 then
        local p=G[115](k,h+2);
        return 128>p and 155 or 185,W[1],W[2],h,y,P,p,_;
    else
        local _=G[115](k,2+h);
        return not(128>_)and 284 or 315,W[1],W[2],h,y,P,w,_;
    end;
end,[31]=table.insert,[32]=buffer.writeu16,[127]=buffer.writei32,eI=function(G,y,W,w,_,k,p,l,h,P,m)
    if y<=202 then
        if y<=201 then
            local Q=(W-128)*128+P;
            return 97,_,p+2,Q,P,w,h,m,l,k;
        else
            local Q,o,D,s,v=G[6],(p+28)%256,G[3](P),P-1,1+0;
            local G=0-v;
            return 10,{_,nil,s+0,G,v},o,W,28,w,Q,77,129,D;
        end;elseif y<=203 then
        local G,y,Q=_[3],_[1],_[4];
        local o,D=G+y,y<=0;
        local G,y,s=not D,o>=Q,o<=Q;
        Q=D and y or G and s;
        _[3]=o;
        if Q then
            return 207,_,p,W,P,w,h,o,l,k;
        else
            return 106,_,p,W,P,w,h,m,l,k;
        end;
    else
        local G=w-128;
        local y=16384*(h-128)+(G+m*128);
        return 227,_,p,W+3,P,y,h,m,l,k;
    end;
end,Ck=": ",P=function(G,y,W,w,_,k,p,l,h)
    if l<=145 then
        local P=G[115](p,y+1);
        return P<128 and 263 or 272,_[1],_[2],y,W,k,w,P;elseif l<=146 then
        local l=G[115](p,y);
        return not(l<128)and 236 or 261,_[1],_[2],y,W,11,l,h;
    else
        local l,P,m,Q=G[115](p,3+y),2097152*(W-128),128*(k-128),w-128;
        local G,W=16384*(l%128)+(2097152*(l-l%128)+Q+P+m),y+4;
        return 319,_[1],_[2],W,G,k,w,h;
    end;
end,R=function(G,y,W,w,_,k,p,l,h,P,m,Q)
    if P<=139 then
        if P<=138 then
            local o=G[115](w,W);
            return not(o<128)and 323 or 46,y[1],y[2],p,W,o,Q,h;
        else
            local o=G[115](w,W);
            return not not(128<=o)and 233 or 202,y[1],y[2],p,W,m,13,o;
        end;elseif P<=140 then
        local w={[G.tR]=function(o,D)
            local s,v,b,M,V,Y,T,J,U,d,E,n,N,z,X=G:WR();
            local i,K,O,t,f,L,Z,R,q,B,S,e,c,A,H,x=v,b,o,D,M,V,Y,T,J,U,d,E,n,N,z,X;
            while s do
                if i<=118 then
                    if i<=58 then
                        if i<=28 then
                            if i<=13 then
                                if i<=6 then
                                    if i<=2 then
                                        i,f,L,B=G:FR(q,L,i,R,B,f);
                                    else
                                        X=nil;
                                        i,K,f,S,X=G:nR(B,S,R,K,Z,L,i,q,f);
                                    end;elseif i<=9 then
                                    i,R,q=G:ER(e,i,B,q,R,L);
                                else
                                    i,f,L,Z,c=G:xR(i,q,Z,B,f,c,K,L);
                                end;elseif i<=20 then
                                if i<=16 then
                                    i,Z,R=G:LR(i,S,R,B,Z,q,f);elseif i<=18 then
                                    i,f,R,B=G:eR(e,f,q,S,c,Z,B,A,R,x,i,L,H);
                                else
                                    i,Z,e,c=G:ZR(Z,i,H,c,L,A,e,S,R,B,f,q);
                                end;elseif i<=24 then
                                i,R,e,c,A,H=G:cR(q,R,A,B,i,L,e,f,S,H,c,Z);
                            else
                                i,K,f,R,q,e,c,A,H=G:gR(B,A,x,L,K,R,q,f,i,e,H,Z,S,c);
                            end;elseif i<=43 then
                            if i<=35 then
                                if i<=31 then
                                    i,f,q=G:pR(R,S,f,H,B,c,q,Z,i,L,A,e);
                                else
                                    i,f,L,Z,R,B,S,e,c,A,H,x=G:JR(H,R,x,q,f,i,B,A,Z,S,c,L,e);
                                end;elseif i<=39 then
                                i,f,L,S=G:jR(c,R,A,Z,L,i,B,q,S,f,H,e,x);
                            else
                                i,L,Z,R,B,c=G:DR(B,i,q,c,L,R,Z,K,i<=41);
                            end;elseif i<=50 then
                            if i<=46 then
                                i,f,L,Z,B,S,e,c,A,H,x=G:vR(f,c,A,x,i,e,H,Z,R,S,B,q,L);
                            else
                                i,f,e,c,A,H=G:KR(L,e,f,A,Z,c,i,q,S,H,B,R);
                            end;elseif i<=54 then
                            i,f,L,Z,B,S,e,c,A,H,x=G:TR(Z,c,i,R,f,B,x,L,A,H,e,q,S);
                        else
                            i,f,L,R,q,B,S,e,c,A,H,x=G:dR(L,i,f,S,c,A,R,e,q,x,H,B);
                        end;elseif i<=88 then
                        if i<=73 then
                            if i<=65 then
                                i,f,R,B=G:AR(B,q,i,R,f,L);elseif i<=69 then
                                i,f,L,Z,R,e,c,A,H=G:iR(S,q,Z,L,i,e,B,c,A,R,f,H);
                            else
                                i,K,f,L,Z,q,B,S=G:IR(q,S,f,K,L,B,Z,i,R);
                            end;elseif i<=80 then
                            if i<=76 then
                                i,K,f,L=G:NR(Z,L,q,i,K,f);elseif i<=78 then
                                i,f,L,Z=G:HR(B,f,S,q,A,R,Z,H,L,e,c,i);
                            else
                                i,e,c,A,H,x=G:sR(i,H,B,q,Z,A,e,S,x,R,L,f,c);
                            end;elseif i<=84 then
                            i,L,Z,q,e,c,A,H=G:wR(H,c,f,L,B,q,Z,i,R,A,e,S);
                        else
                            i,f,L,R,S,A=G:BR(K,A,i,R,S,L,f,Z);
                        end;elseif i<=103 then
                        if i<=95 then
                            if i<=91 then
                                i,Z,e,c,A=G:_R(c,H,S,A,L,f,i,B,e,q,Z);
                            else
                                i,K,f,L,R,q,B,S,e,c=G:lR(B,S,q,i,L,R,Z,f,K,c,e);
                            end;elseif i<=99 then
                            i,f,L,R,q,B=G:mR(i,f,q,Z,B,R,L);
                        else
                            i,f,L,Z,R,q,B,S,e,c,A=G:UR(y,O,q,R,i,B,A,Z,S,f,c,e,t,L);
                        end;elseif i<=110 then
                        if i<=106 then
                            i,K,f,e,c,A,H=G:QR(c,H,e,A,B,q,S,L,K,f,i,R,Z);
                        else
                            i,K,f,L,Z,R,S=G:MR(S,Z,f,L,K,e,H,i,q,A,R,c,B);
                        end;elseif i<=114 then
                        i,f,L,Z=G:CR(L,i,c,x,B,H,f,q,S,Z,e,R,A);
                    else
                        i,f,L,Z,R,B,S,e,c,A=G:hR(f,q,R,i,B,Z,c,L,A,e,S);
                    end;elseif i<=178 then
                    if i<=148 then
                        if i<=133 then
                            if i<=125 then
                                i,f,L,Z,q,B,S=G:yR(L,f,q,i,R,Z,B,S);elseif i<=129 then
                                if i<=127 then
                                    i,L,Z,e,c,A=G:RR(i,c,A,f,L,S,Z,e,R,B,q);
                                else
                                    i,e,c,A,H=G:zR(e,f,L,i,c,S,A,q,H,R,B);
                                end;
                            else
                                i,K,f,L,q,B=G:PR(f,B,q,R,i,Z,e,K,L);
                            end;elseif i<=140 then
                            if i<=136 then
                                i,f,L=G:XR(R,q,i,f,Z,L);
                            else
                                i,f,L,R,q=G:kR(Z,f,L,i,q,R);
                            end;elseif i<=144 then
                            D,b,V,U,Y,o=G:rR(B,R,L,K,f,e,q,Z,i);
                            if D==2 then
                                i,f,L,Z,e=b,V,U,Y,o;elseif D==1 then
                                return f;
                            end;
                        else
                            i,f,L,Z,q,B,S,e,c=G:OI(q,f,B,R,Z,i,c,S,L,e);
                        end;elseif i<=163 then
                        if i<=155 then
                            if i<=151 then
                                i,f,L,R,q,B,S,e,c=G:SI(e,c,L,S,R,f,i,B,q);
                            else
                                i,f,L,q=G:YI(f,q,e,L,B,S,i,R,Z);
                            end;elseif i<=159 then
                            if i<=157 then
                                i,f,L,q=G:GI(i,q,f,L,K,Z,R);
                            else
                                i,q,e,c=G:qI(B,q,c,S,i,L,e,f,A,H,R);
                            end;
                        else
                            i,K,f,L,R,e,c,A,H=G:VI(q,c,B,A,K,f,S,H,Z,R,e,L,i);
                        end;elseif i<=170 then
                        if i<=166 then
                            i,f,L,Z,R,q,B,S,e,c,A,H,x=G:uI(A,x,B,L,e,S,R,f,H,Z,q,i,c);
                        else
                            i,K,f,R,B=G:oI(e,q,f,i,B,L,R,K);
                        end;elseif i<=174 then
                        if i<=172 then
                            i,f,L,Z=G:fI(R,L,f,Z,B,q,i);
                        else
                            i,L,Z,R,q=G:bI(q,L,i,R,B,Z,S);
                        end;
                    else
                        i,f,L,Z,B,S,e,c=G:aI(q,i,c,Z,B,L,f,K,e,S);
                    end;elseif i<=208 then
                    if i<=193 then
                        if i<=185 then
                            if i<=181 then
                                i,f,Z,R,q=G:tI(B,R,S,q,A,c,Z,e,f,H,i,L);elseif i<=183 then
                                i,f,L,q,B,S,e,c,A,H,x=G:WI(L,c,S,B,q,A,H,x,f,R,e,i);
                            else
                                i,L,Z,e,c=G:FI(H,i,f,R,e,L,Z,B,S,A,c,q);
                            end;elseif i<=189 then
                            i,f=G:nI(L,q,c,e,f,S,R,A,i);
                        else
                            i,K,f,L,Z,q=G:EI(c,A,K,Z,e,i,S,B,f,H,R,q,L,x);
                        end;elseif i<=200 then
                        if i<=196 then
                            i,L,R,q=G:xI(q,Z,f,L,B,i,R);
                        else
                            i,f,L,e,c,A,H=G:LI(Z,L,K,e,B,q,c,i,A,f,S,H);
                        end;elseif i<=204 then
                        i,K,f,L,Z,R,q,B,S,e=G:eI(i,L,R,K,e,f,S,q,Z,B);
                    else
                        i,K,Z,B=G:ZI(B,Z,f,i,q,K);
                    end;elseif i<=223 then
                    if i<=215 then
                        if i<=211 then
                            i,K,f,q,B,S,e,c=G:cI(S,L,Z,e,R,q,t,O,i,f,K,c,B);elseif i<=213 then
                            i,K,Z,q=G:gI(R,i,K,Z,f,q);
                        else
                            i,K,f,q,B,S,e=G:pI(e,S,f,L,K,B,i,q);
                        end;elseif i<=219 then
                        i,K,f,S=G:JI(i,q,L,f,S,R,K,c,e,B);
                    else
                        i,K,f,L,Z,R,q=G:jI(K,Z,L,i,B,f,c,R,q);
                    end;elseif i<=230 then
                    if i<=226 then
                        i,f,B=G:DI(B,q,R,i,L,f);
                    else
                        i,L,Z,R=G:vI(L,Z,q,R,f,B,i);
                    end;elseif i<=234 then
                    i,f,L,R=G:KI(S,B,e,Z,R,q,A,L,f,c,i);
                else
                    i,f,B,e,c=G:TI(i,R,A,c,L,f,e,H,q,S,B,x);
                end;
            end;
        end};
        y[1][7]=w;
        return 223,y[1],y[2],w,W,m,Q,h;elseif P<=141 then
        local w=G[115](k,1+l);
        return not(w<128)and 158 or 182,y[1],y[2],p,w,m,Q,h;
    else
        local G=Q-128;
        local w,k=(h-128)*16384+128*_+G,3+W;
        return 89,y[1],y[2],p,k,m,w,h;
    end;
end,oI=function(G,y,W,w,_,k,p,l,h)
    if _<=168 then
        if _<=167 then
            return 210,h[1],W(y),l,k;
        else
            local y=G[115](l,2+p);
            return not(128>y)and 185 or 142,h,w,l,y;
        end;elseif _<=169 then
        local G,y=W-128,(k-128)*16384;
        local _,P=128*p+(y+G),3+l;
        return 2,h,w,_,k;
    else
        local G,y=l-128,(k-128)*16384;
        local _,l=W*128+(G+y),3+p;
        return 109,h,w,_,k;
    end;
end,[26]=string.pack,WR=function(G)
    return true,103,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,Xk=function(G,y,W,w,_,k,p)
    if _<=8 then
        local _,l=w-128,(y-128)*16384;
        local h=p*128+(l+_);
        return 24,W+3,h;
    else
        local _,l,h,P=G[115](k,3+W),2097152*(w-128),(y-128)*128,p-128;
        local G,y=_%128*16384,2097152*(_-_%128);
        _=G+(P+h)+(y+l);
        return 24,W+4,_;
    end;
end,Yk=function(G,y,W,w,_,k,p,l,h,P)
    if W<=165 then
        if W<=164 then
            local m=G[115](y,2+w);
            return not(128<=m)and 303 or 170,p,P[1],P[2],k,m,l;
        else
            local w=G[115](y,1+k);
            return 128>w and 256 or 27,p,P[1],P[2],k,h,w;
        end;elseif W<=166 then
        local G,y=h-128,(l-128)*16384;
        local w,m=G+_*128+y,k+3;
        return 208,p,P[1],P[2],m,w,l;elseif W<=167 then
        return 139,p[5],P[1],P[2],k,h,l;
    else
        local G=k+1;
        return 319,p,P[1],P[2],G,h,l;
    end;
end,Mk=":(%d+)[:\13\10]",[76]=string.match,[38]=buffer.writei8,B=function(G,y,W,w,_,k,p,l,h)
    if W<=102 then
        local W=G[115](l,1+p);
        return not(W<128)and 53 or 325,y[1],y[2],w,k,W;
    else
        _[k]=h;
        _[_[2]]=w;
        local W,w=_[7],G[115](l,p);
        return 128>w and 126 or 102,y[1],y[2],W,w,h;
    end;
end,E=function(G,G,y,W,w,_)
    if G<=15 then
        local G,k=W+128*(y-128),w+2;
        return 292,_[1],_[2],k,G;
    else
        local G=w+1;
        return 122,_[1],_[2],G,y;
    end;
end,[50]=tostring,Bk=function(G,y,W,w,_,k,p,l,h,P,m,Q)
    if y<=308 then
        if y<=307 then
            w[p]=W;
            local o=G[115](k,P);
            return 128>o and 16 or 106,Q,l[1],l[2],9,P,o,_,m;
        else
            local o=G[115](k,1+P);
            return not(o>=128)and 192 or 245,Q,l[1],l[2],p,P,W,_,o;
        end;elseif y<=309 then
        P[W]=_;
        return 7,Q,l[1],l[2],p,P,W,_,m;elseif y<=310 then
        w[_]=h;
        local y,k=G[33](W),G[33](W);
        w[w[16]]=y;
        w[w[8]]=k;
        k=1+0;
        return 25,{1-k,nil,W+0,k,Q},l[1],l[2],p,P,W,y,m;
    else
        local G=P+1;
        return 292,Q,l[1],l[2],p,G,W,_,m;
    end;
end,xk=function(G,y,W,w,_,k,p,l,h,P,m,Q)
    if w<=221 then
        if w<=220 then
            local o=G[115](m,1+Q);
            return o<128 and 2 or 211,P,y[1],y[2],Q,W,o,p;
        else
            return 146,P[5],y[1],y[2],Q,W,h,p;
        end;elseif w<=222 then
        local o,D,s=W-128,16384*(h-128),p*128;
        local v,b=D+o+s,3+Q;
        return 157,P,y[1],y[2],b,v,h,p;elseif w<=223 then
        return not(l[l[2]]==2)and 69 or 124,P,y[1],y[2],Q,W,h,p;
    else
        local w,l,o,D=G[115](m,3+Q),2097152*(p-128),(k-128)*128,_-128;
        local G,_=16384*(w%128),(w-w%128)*2097152;
        local w,k=G+D+(_+l)+o,4+Q;
        return 268,P,y[1],y[2],k,W,h,w;
    end;
end,[84]=buffer.readf32,mR=function(G,y,W,w,_,k,p,l)
    if y<=97 then
        if y<=96 then
            local h=G[115](w,1+l);
            return not(h<128)and 224 or 107,W,l,h,w,k;
        else
            return 210,G[40](w,W,l),l,p,w,k;
        end;elseif y<=98 then
        local y,h=W-128,(l-128)*16384;
        return 105,_*128+(y+h),3,p,w,k;
    else
        local y=G[115](w,l+1);
        if not(y<128)then
            return 123,W,l,p,w,y;
        else
            return 118,W,l,p,y,k;
        end;
    end;
end,bR=function(G,G)
    return G%4294967296;
end,[110]=coroutine.close,Gk=function(G,y,W,w,_,k,p,l,h,P,m)
    if k then
        if h<=169 then
            local k,Q,o=p[4],p[1],p[2];
            local D,s=k+Q,Q<=0;
            local k,v,b=not s,D>=o,D<=o;
            Q=s and v or k and b;
            p[4]=D;
            if Q then
                return 117,l[1],l[2],W,P,w,D;
            else
                return 59,l[1],l[2],W,P,w,m;
            end;
        else
            local k,p,Q,o=G[115](y,W+3),2097152*(w-128),128*(m-128),_-128;
            local _=16384*(k%128);
            local D,s=Q+(k-k%128)*2097152+_+o+p,4+W;
            return 136,l[1],l[2],s,P,D,m;
        end;elseif h<=171 then
        local _=1+W;
        return 309,l[1],l[2],_,P,w,m;elseif h<=172 then
        return 190,l[1],l[2],W,1,w,m;
    else
        local w=G[115](y,2);
        return w<128 and 76 or 39,l[1],l[2],W,P,w,m;
    end;
end,YR=function(G,y,W,w,_,k,p,l)
    if k<=22 then
        if k<=21 then
            return 10,y+1,l,p;
        else
            local h,P=l-128,(_-128)*16384;
            local m=128*W+(h+P);
            return 28,y+3,m,p;
        end;elseif k<=23 then
        local k=G[115](w,y+2);
        return not(128>k)and 31 or 26,y,l,k;
    else
        l[_]=W;
        return 6,y,l,p;
    end;
end,bk=function(G,y,W,w,_,k,p,l,h,P)
    if h<=195 then
        if h<=194 then
            local m=1+w;
            return 251,_[1],_[2],m,l,y,p,P;
        else
            k[y]=p;
            local k=G[115](W,w);
            return 128>k and 311 or 123,_[1],_[2],w,l,8,k,P;
        end;elseif h<=196 then
        local k=G[115](W,1+w);
        return k<128 and 67 or 254,_[1],_[2],w,l,y,p,k;elseif h<=197 then
        w[y]=p;
        return 154,_[1],_[2],w,l,y,p,P;
    else
        local G,W=128*(l-128)+y,2+w;
        return 163,_[1],_[2],W,G,y,p,P;
    end;
end,[36]=getfenv,[118]=tonumber,[27]=bit32.bor,[35]=buffer.readf64,[10]=select,vR=function(G,y,W,w,_,k,p,l,h,P,m,Q,o,D)
    if k<=44 then
        local s,v,b,M,V,Y=1+D,77,129,(y+167)%256,G[3](4),0;
        local T=(b+v*M)%256;
        G[123](V,Y,(G[5](T,167,(G[115](o,Y+s)))));
        Y=1;
        return 114,s,167,v,b,V,Y,(T*v+b)%256,G[123],G[115],s+Y;elseif k<=45 then
        return not(240>=o)and 197 or 75,y,D,h,Q,m,p,W,w,l,_;
    else
        local y=D+1;
        local k,h,h=G[115](P,y),1+y,2+D;
        y=G[115](P,h);
        return 128>y and 135 or 137,k,h,y,Q,m,p,W,w,l,_;
    end;
end,ik=function(G,y,W,w,_,k,p,l,h,P,m,Q,o)
    if o<=281 then
        local D,s,v,b=G[115](w,3+l),(P-128)*2097152,128*(h-128),_-128;
        local w,_=D%128*16384,(D-D%128)*2097152;
        local D,M=w+b+(_+v+s),4+l;
        return 301,Q[1],Q[2],M,D,h,W,y;elseif o<=282 then
        local w=G[115](p,h+2);
        return not not(128<=w)and 224 or 35,Q[1],Q[2],l,P,h,W,w;
    else
        local w,_,o,D=G[115](p,3+h),2097152*(W-128),(k-128)*128,m-128;
        local G,W=w%128*16384,(w-w%128)*2097152;
        local w,k=_+o+(W+D)+G,h+4;
        return 1,Q[1],Q[2],l,P,k,w,y;
    end;
end,zR=function(G,y,W,w,_,k,p,l,h,P,m,Q)
    if _<=128 then
        G[123](p,y,(G[5](G[115](m,W+y),w,k)));
        local _,o=10,(Q+k*h)%256;
        G[123](p,_,(G[5](G[115](m,W+_),o,w)));
        _=11;
        local D=(o*h+Q)%256;
        G[123](p,_,(G[5](w,G[115](m,W+_),D)));
        return 84,D,k,l,P;
    else
        l(p,y,(G[5](k,w,(G[115](m,W+y)))));
        local y,_=2,(Q+k*h)%256;
        G[123](p,y,(G[5](_,w,(G[115](m,W+y)))));
        y=3;
        local k=(Q+_*h)%256;
        return 158,y,k,G[123],(G[5](k,G[115](m,W+y),w));
    end;
end,j=function(G,y,W,w,_,k,p,l,h,P,m)
    if p<=47 then
        if p<=46 then
            local Q=w+1;
            return 327,y[1],y[2],Q,W,_,P,h;
        else
            l[W]=_;
            local l=G[115](m,w);
            return not(128<=l)and 212 or 253,y[1],y[2],w,2,l,P,h;
        end;elseif p<=48 then
        local l=G[115](m,2+w);
        return not not(128<=l)and 276 or 232,y[1],y[2],w,W,_,P,l;elseif p<=49 then
        local p=G[115](m,1+w);
        return p<128 and 8 or 71,y[1],y[2],w,W,_,P,p;
    else
        local p=G[115](m,k+1);
        return not not(128<=p)and 320 or 63,y[1],y[2],w,W,_,p,h;
    end;
end,[7]=bit32.rrotate,A=function(G,y,W,w,_,k,p,l,h,P,m,Q,o,D)
    if P<=72 then
        if P<=71 then
            local s=G[115](w,m+2);
            return not(128<=s)and 65 or 176,l[1],l[2],m,D,_,s;
        else
            h[w]=o[D];
            m[0]=o[o[15]];
            y[0]=o[o[9]];
            G[92](Q,p);
            G[92](h,p);
            G[92](m,p);
            G[92](y,p);
            return 29,l[1],l[2],m,D,_,k;
        end;elseif P<=73 then
        local G,y=(D-128)*128+_,2+m;
        return 118,l[1],l[2],y,G,_,k;elseif P<=74 then
        D[W]=m;
        return 151,l[1],l[2],m,D,_,k;
    else
        local G,y=_-128+(16384*(W-128)+k*128),m+3;
        return 290,l[1],l[2],y,D,G,k;
    end;
end,[34]=coroutine.wrap,cI=function(G,y,W,w,_,k,p,l,h,P,m,Q,o,D)
    if P<=209 then
        local s,v,b,M,V=G[6],(m+28)%256,G[3](w),w-1,1+0;
        local Y=0-V;
        return 198,{Q,M+0,V,Y,nil},v,28,s,77,129,b;elseif P<=210 then
        h[l]=m;
        return 144,Q,m,p,D,y,_,o;
    else
        local l=o%256;
        G[123](y,_,(G[5](l,W,(G[115](k,_+m)))));
        local h,P=7,(p*l+D)%256;
        G[123](y,h,(G[5](W,G[115](k,h+m),P)));
        return 210,Q,G[28](G[84](y,w),(G[84](y,4))),p,D,y,_,o;
    end;
end,[64]=table.concat,[101]=typeof,_R=function(G,y,W,w,_,k,p,l,h,P,m,Q)
    if l<=89 then
        local o=G[115](P,2);
        return not not(128<=o)and 32 or 98,o,P,y,_;elseif l<=90 then
        _(w,P,W);
        local W,l=4,(h+Q*y)%256;
        G[123](w,W,(G[5](G[115](m,W+p),l,k)));
        W=5;
        local o=(h+Q*l)%256;
        G[123](w,W,(G[5](k,o,(G[115](m,W+p)))));
        return 234,Q,6,Q*o+h,256;
    else
        local W=G[115](m,p+1);
        return not not(128<=W)and 229 or 199,W,P,y,_;
    end;
end,VR=function(G,y,W,w,_,k,p,l)
    if y<=31 then
        local h,P,m,Q=G[115](_,p+3),2097152*(l-128),(W-128)*128,w-128;
        local W,w=h%128*16384,(h-h%128)*2097152;
        h=m+W+(P+w)+Q;
        return 10,4+p,k,h;elseif y<=32 then
        local y=G[115](_,p+1);
        return not(y<128)and 16 or 29,p,y,l;
    else
        local y=G[115](_,p);
        return not(128<=y)and 4 or 11,p,k,y;
    end;
end,aI=function(G,y,W,w,_,k,p,l,h,P,m)
    if W<=176 then
        if W<=175 then
            return 221,l,p-4294967296,_,k,m,P,w;
        else
            return 97,l+1,p,_,k,m,P,w;
        end;elseif W<=177 then
        local W,Q,o=h[5],h[1],h[3];
        local D,s=W+Q,Q<=0;
        local Q,v,b=not s,D>=o,D<=o;
        W=s and v or Q and b;
        h[5]=D;
        if W then
            return 8,l,p,D,k,m,P,w;
        else
            return 191,l,p,_,k,m,P,w;
        end;
    else
        local W,w,_,k,h,P=1+p,77,129,(l+88)%256,G[3](12),0;
        local p=(k*w+_)%256;
        G[123](h,P,(G[5](88,G[115](y,P+W),p)));
        return 21,W,88,w,_,h,1,(w*p+_)%256;
    end;
end,[74]=table.clear,Sk=function(G,y,W,w,_,k,p,l,h)
    if w<=161 then
        local P=G[115](y,1+l);
        return not(128>P)and 250 or 135,k[1],k[2],l,_,W,P;elseif w<=162 then
        local w,P=p+128*(h-128),2+l;
        return 310,k[1],k[2],P,_,W,w;
    else
        local W,w=_-44843,G[115](y,l);
        return 128>w and 191 or 129,k[1],k[2],l,W,10,w;
    end;
end,UR=function(G,y,W,w,_,k,p,l,h,P,m,Q,o,D,s)
    if k<=101 then
        if k<=100 then
            local v,b,M,V,Y,T=1+s,77,129,(253+m)%256,G[3](8),0;
            local J=(M+V*b)%256;
            G[123](Y,T,(G[5](G[115](_,T+v),253,J)));
            return 129,v,253,h,_,b,M,Y,1,(M+J*b)%256,G[123];
        else
            local v=G[115](_,1+m);
            return not(128>v)and 30 or 130,m,s,v,_,w,p,P,o,Q,l;
        end;elseif k<=102 then
        local k=G:o(h,m);
        G[_]=k;
        return 92,k,s,h,_,w,p,P,o,Q,l;
    else
        local w=W[0][D];
        local W,_,k=y[2][w],y[1],0;
        local y=_[5];
        local h,m=G[115](y,W),W+1;
        if not not(h>127)then
            return 219,w,W,k,y,h,p,P,o,Q,l;
        else
            return 238,w,W,_,k,y,h,P,o,Q,l;
        end;
    end;
end,[86]=string.gmatch,[45]=buffer.fromstring,DR=function(G,y,W,w,_,k,p,l,h,P)
    if P then
        if W<=40 then
            local P,m,Q=h[4],h[1],h[2];
            local o,D=P+m,m<=0;
            local m,s,v=not D,o>=Q,o<=Q;
            P=D and s or m and v;
            h[4]=o;
            if P then
                return 218,k,l,p,y,o;
            else
                return 28,k,l,p,y,_;
            end;
        else
            local h,P,m,Q=G[115](p,k+3),(l-128)*2097152,128*(w-128),y-128;
            local w=h%128*16384+2097152*(h-h%128)+(P+m)+Q;
            return 7,k+4,w,p,y,_;
        end;elseif W<=42 then
        local W=G[115](p,k+1);
        if not not(W>=128)then
            return 108,k,l,p,W,_;
        else
            return 59,k,l,W,y,_;
        end;
    else
        return y<=35 and 35 or 48,k,l,p,y,_;
    end;
end,VI=function(G,y,W,w,_,k,p,l,h,P,m,Q,o,D)
    if D<=161 then
        if D<=160 then
            local s,v,b,M=G[115](o,3+m),2097152*(y-128),(w-128)*128,l-128;
            local V,Y=16384*(s%128),(s-s%128)*2097152;
            local s,T=v+(M+V)+(Y+b),m+4;
            return 2,k,p,o,s,Q,W,_,h;
        else
            local s,v,b=k[4],w(W),P+o;
            local M=G[115](y,b);
            return 128>M and 154 or 99,s,v,b,M,Q,W,_,h;
        end;elseif D<=162 then
        return 210,k[1],l,o,m,Q,W,_,h;
    else
        local h=W%_;
        G[123](l,Q,(G[5](o,h,(G[115](y,p+Q)))));
        local W,_=9,(w+P*h)%256;
        G[123](l,W,(G[5](o,G[115](y,p+W),_)));
        return 110,k,p,o,m,10,(w+P*_)%256,G[123],G[115];
    end;
end,[39]=function(G,y,W,w,w,w)
    local w,_,k;
    local p,l,h,P,m,Q,o,D,s,v,b,M,V,Y,T,J,U,d,E,n,N,z,X,i,K,O,t,f,L,Z,R,q,B,S,e,c,A,H,x,C,u,r=G[33],G[36],G[0],G[19],G.uR,G.Qk,G[114],G[12],G[72],G[77],G[4],G[5],G[62],G.f,G[11],G[27],G[34],G.oR,G[51],G[10],G[115],G[123],G.fR,1;
    while true do
        if i<=0 then
            return S;elseif i<=1 then
            w=y[y[16]];
            _=y[y[7]];
            k=y[y[11]];
            i,S,e,c,A,H,x,C,u,r=2,15,10,12,14,5,13,6,9,y[8];
        else
            K=y[r];
            O=y[y[A]];
            t=y[y[u]];
            f=y[y[H]];
            L=y[y[x]];
            Z=y[y[S]];
            R=y[y[e]];
            q=y[y[c]];
            B=y[y[C]];
            i,S=0,function(...)
                local i,S,e,c,A;
                local H,x,C,u,r,F,a,j,I,g,GH,yH,WH,wH,_H,kH,pH,lH,hH,PH,mH,QH,oH=B,_,p(k),l(),T,Y,P,m,Q,o,D,s,v,b,M,V,J,U,d,E,n,N,z;
                local _,k,p,l,P=h(function(...)
                    local h,m,Q,o,D,s,v,b;
                    if x==174 then
                        while true do
                            local M=w[H];
                            if M<57 then
                                if M<28 then
                                    if M<14 then
                                        if M>=7 then
                                            if M<10 then
                                                if M<8 then
                                                    C[O[H]]=C[Z[H]][q[H]];elseif M==9 then
                                                    C[O[H]]=C[t[H]]-C[Z[H]];
                                                else
                                                    C[t[H]]=C[O[H]]==R[H];
                                                end;elseif M<12 then
                                                if M==11 then
                                                    C[O[H]][R[H]]=q[H];
                                                else
                                                    H=t[H];
                                                end;elseif M~=13 then
                                                local V,Y=C[Z[H]],C[O[H]];
                                                if V<Y then
                                                    H=t[H];
                                                end;
                                            else
                                                C[O[H]]=C[t[H]]/Z[H];
                                            end;elseif M>=3 then
                                            if M<5 then
                                                if M~=4 then
                                                    local V=c;
                                                    if V then
                                                        for Y in a,V,nil do
                                                            if V then
                                                                local T=V[Y];
                                                                if T then
                                                                    T[5]=T;
                                                                    T[7]=C[Y];
                                                                    T[4]=7;
                                                                    V[Y]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return j,I,g(L[H],C[Z[H]],q[H]);
                                                else
                                                    local V,Y=C[O[H]],C[Z[H]];
                                                    if V~=Y then
                                                        H=t[H];
                                                    end;
                                                end;elseif M==6 then
                                                x=t[H];
                                                H=O[H]+1;
                                                break;
                                            else
                                                o=W[t[H]];
                                                o[5][o[4]][R[H]]=L[H];
                                            end;elseif M<1 then
                                            C[t[H]]=C[Z[H]]>=C[O[H]];elseif M==2 then
                                            C[Z[H]]=C[O[H]](C[t[H]]);
                                        else
                                            C[Z[H]]=-C[t[H]];
                                        end;elseif M<21 then
                                        if M>=17 then
                                            if M>=19 then
                                                if M==20 then
                                                    C[O[H]]=C[Z[H]]~=q[H];
                                                else
                                                    o=W[Z[H]];
                                                    C[O[H]]=o[5][o[4]][q[H]];
                                                end;elseif M~=18 then
                                                C[O[H]]=W[Z[H]][q[H]];
                                            else
                                                local V=c;
                                                if V then
                                                    for Y in a,V,nil do
                                                        if V then
                                                            local T=V[Y];
                                                            if T then
                                                                T[5]=T;
                                                                T[7]=C[Y];
                                                                T[4]=7;
                                                                V[Y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return I,I,Z[H],C[t[H]];
                                            end;elseif M<15 then
                                            C[t[H]](R[H],C[O[H]]);elseif M==16 then
                                            C[O[H]]=C[Z[H]]>=q[H];
                                        else
                                            W[Z[H]][L[H]]=C[t[H]];
                                        end;elseif M>=24 then
                                        if M>=26 then
                                            if M~=27 then
                                                C[O[H]]=C[Z[H]]+t[H];
                                            else
                                                o,Q={...},Z[H];
                                                GH(o,1,O[H],Q,C);
                                            end;elseif M~=25 then
                                            C[O[H]]=C[t[H]]*Z[H];
                                        else
                                            o=O[H];
                                            Q,h,m=C[o],C[o+1],C[o+2];
                                            C[o]=Q(h,m);
                                        end;elseif M>=22 then
                                        if M~=23 then
                                            o=W[t[H]];
                                            o[5][o[4]]=C[O[H]];
                                        else
                                            A={[8]=e,[9]=i,[6]=S,[7]=A};
                                            o=t[H];
                                            e=C[o+2]+0;
                                            i=C[o+1]+0;
                                            S=C[o]-e;
                                            H=Z[H];
                                        end;
                                    else
                                        o,Q,h=Z[H],O[H],t[H];
                                        m=Q<16384 and 7 or(Q<2097152 and 14 or 21);
                                        s,D=WH(Q,yH(1,m)-1),wH(Q,m);
                                        local V,Y,T,J=t,H,G:bR(h),G:bR(s);
                                        V[Y]=G:bR(_H(T,82)+G:aR(104237341,4294967295)+(G:aR(4190729955,J)+G:aR(4190729955,(kH(J)))));
                                        Y,V,T=Z,H,G:bR(o);
                                        Y[V]=G:bR(_H(T,34)+G:aR(570561273,4294967295)+(G:aR(3724406023,T)+G:aR(3724406023,(kH(T)))));
                                        O[H]=G:bR(_H(G:bR(s),32)+G:aR(1686874946,4294967295)+(G:aR(2608092350,32)+G:aR(2608092350,(kH(32)))));
                                        T,V,J,Y=w,H,G:bR(D),G:bR(m);
                                        T[V]=G:bR(_H(J,55)+G:aR(2232972101,4294967295)+(G:aR(2061995195,Y)+G:aR(2061995195,(kH(Y)))));
                                        H-=1;
                                    end;elseif M<42 then
                                    if M<35 then
                                        if M<31 then
                                            if M>=29 then
                                                if M~=30 then
                                                    C[Z[H]]=C[O[H]]==t[H];
                                                else
                                                    C[t[H]][R[H]]=O[H];
                                                end;
                                            else
                                                H=if C[t[H]]then O[H]else Z[H];
                                            end;elseif M<33 then
                                            if M==32 then
                                                C[t[H]]=u[R[H]];
                                            else
                                                local V=c;
                                                if V then
                                                    for Y in a,V,nil do
                                                        if V then
                                                            local T=V[Y];
                                                            if T then
                                                                T[5]=T;
                                                                T[7]=C[Y];
                                                                T[4]=7;
                                                                V[Y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return I,I,Z[H],g(C[t[H]],L[H]);
                                            end;elseif M==34 then
                                            o,Q,h=O[H],t[H],Z[H];
                                            m,s=o+h-1,o+Q;
                                            D=C[s];
                                            v=D[F];
                                            D[F]=Q+v-1;
                                            GH(D,1,v,Q,D);
                                            GH(C,o+1,s-1,1,D);
                                            b=g(C[o](r(D,1,D[F])));
                                            GH(b,1,h,o,C);
                                        else
                                            C[t[H]]=C[O[H]]*C[Z[H]];
                                        end;elseif M>=38 then
                                        if M<40 then
                                            if M~=39 then
                                                o,Q,h=Z[H],O[H],t[H];
                                                m=o<2097152 and 7 or 14;
                                                s,D=WH(o,yH(1,m)-1),wH(o,m);
                                                local V,Y,T,J=t,H,H,G:bR(h);
                                                local U=G:bR(T);
                                                V[Y]=G:bR(_H(J,44)+G:aR(537060609,4294967295)+(G:aR(3757906687,U)+G:aR(3757906687,(kH(U)))));
                                                J,Y,T,V=Z,H,H,G:bR(s);
                                                U=G:bR(T);
                                                J[Y]=G:bR(_H(V,41)+G:aR(1275669068,4294967295)+(G:aR(3019298228,U)+G:aR(3019298228,(kH(U)))));
                                                T,J,V,Y=O,H,G:bR(Q),G:bR(s);
                                                T[J]=G:bR(_H(V,42)+G:aR(738807076,4294967295)+(G:aR(3556160220,Y)+G:aR(3556160220,(kH(Y)))));
                                                J,U,Y=w,H,G:bR(D);
                                                J[U]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,Y)+(G:aR(2147483648,104)+G:aR(2147483647,(kH((_H(Y,104)))))));
                                                H-=1;
                                            else
                                                C[t[H]]=C[O[H]]<C[Z[H]];
                                            end;elseif M~=41 then
                                            o=W[t[H]];
                                            o[5][o[4]][R[H]]=C[O[H]];
                                        else
                                            C[t[H]]={};
                                        end;elseif M>=36 then
                                        if M~=37 then
                                            C[t[H]](R[H]);
                                        else
                                            o,Q,h=t[H],Z[H],O[H];
                                            m=h<2097152 and 7 or 14;
                                            s,D=WH(h,yH(1,m)-1),wH(h,m);
                                            local V,Y,T=t,H,G:bR(o);
                                            V[Y]=G:bR(G:aR(880269286,T)+G:aR(880269286,52)+(G:aR(2534428724,(pH(52,T)))+G:aR(880269287,(_H(T,52)))));
                                            local V,J,U,d=Z,H,G:bR(Q),G:bR(D);
                                            V[J]=G:bR(_H(U,56)+G:aR(424909986,4294967295)+(G:aR(3870057310,d)+G:aR(3870057310,(kH(d)))));
                                            V,d,J,T=O,H,G:bR(s),G:bR(D);
                                            V[d]=G:bR(_H(J,14)+G:aR(1250285325,4294967295)+(G:aR(3044681971,T)+G:aR(3044681971,(kH(T)))));
                                            Y,V,J,U=w,H,H,G:bR(D);
                                            d=G:bR(J);
                                            Y[V]=G:bR(_H(U,8)+G:aR(658864068,4294967295)+(G:aR(3636103228,d)+G:aR(3636103228,(kH(d)))));
                                            H-=1;
                                        end;
                                    else
                                        C[t[H]]=C[O[H]]%Z[H];
                                    end;elseif M>=49 then
                                    if M>=53 then
                                        if M>=55 then
                                            if M==56 then
                                                local V,Y=C[t[H]],O[H];
                                                if V<=Y then
                                                    H=Z[H];
                                                end;
                                            else
                                                W[Z[H]][C[t[H]]]=C[O[H]];
                                            end;elseif M==54 then
                                            o,Q,h=t[H],O[H],Z[H];
                                            m=o<16384 and 7 or(o<2097152 and 14 or 21);
                                            s,D=WH(o,yH(1,m)-1),wH(o,m);
                                            local V,Y,T,J=t,H,H,G:bR(s);
                                            local U=G:bR(T);
                                            V[Y]=G:bR(_H(J,18)+G:aR(1206335631,4294967295)+(G:aR(3088631665,U)+G:aR(3088631665,(kH(U)))));
                                            Y,J,U,T=Z,H,G:bR(h),G:bR(Q);
                                            Y[J]=G:bR(_H(U,48)+G:aR(1132698323,4294967295)+(G:aR(3162268973,T)+G:aR(3162268973,(kH(T)))));
                                            V,T,U=O,H,G:bR(Q);
                                            V[T]=G:bR(G:aR(2352173273,U)+G:aR(2352173273,75)+(G:aR(3885588046,(pH(75,U)))+G:aR(2352173274,(_H(U,75)))));
                                            Y,J,V,T=w,H,G:bR(D),G:bR(Q);
                                            Y[J]=G:bR(G:aR(1658328886,4294967295)+G:aR(4294967295,(kH((_H(V,81)))))+(G:aR(2636638411,T)+G:aR(2636638411,(kH(T)))));
                                            H-=1;
                                        else
                                            local V,Y=C[Z[H]],L[H];
                                            if V~=Y then
                                                H=t[H];
                                            end;
                                        end;elseif M<51 then
                                        if M==50 then
                                            C[O[H]]=W[t[H]][Z[H]];
                                        else
                                            W[t[H]][L[H]]=R[H];
                                        end;elseif M==52 then
                                        C[O[H]]=C[Z[H]]();
                                    else
                                        C[O[H]](C[Z[H]],q[H]);
                                    end;elseif M<45 then
                                    if M<43 then
                                        A={[8]=e,[9]=i,[6]=S,[7]=A};
                                        o,Q=t[H],lH(hH);
                                        Q(G,C[o],C[o+1],C[o+2]);
                                        S=Q;
                                        H=Z[H];elseif M~=44 then
                                        o,Q,h=O[H],Z[H],t[H];
                                        m=C[o];
                                        GH(C,o+1,o+Q,h+1,m);
                                    else
                                        C[O[H]]();
                                    end;elseif M<47 then
                                    if M==46 then
                                        C[Z[H]]=W[t[H]][C[O[H]]];
                                    else
                                        o,Q,h=Z[H],O[H],t[H];
                                        m=h<2097152 and 7 or 14;
                                        s,D=WH(h,yH(1,m)-1),wH(h,m);
                                        local V,Y,T=t,H,G:bR(s);
                                        V[Y]=G:bR(G:aR(475883627,T)+G:aR(475883627,81)+(G:aR(3343200042,(pH(81,T)))+G:aR(475883628,(_H(T,81)))));
                                        local Y,J,U,d=Z,H,G:bR(o),G:bR(m);
                                        Y[J]=G:bR(_H(U,33)+G:aR(79553589,4294967295)+(G:aR(4215413707,d)+G:aR(4215413707,(kH(d)))));
                                        T,V,J=O,H,G:bR(Q);
                                        T[V]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,J)+(G:aR(2147483648,3)+G:aR(2147483647,(kH((_H(J,3)))))));
                                        d,V,T=w,H,G:bR(D);
                                        d[V]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,T)+(G:aR(2147483648,33)+G:aR(2147483647,(kH((_H(T,33)))))));
                                        H-=1;
                                    end;elseif M==48 then
                                    o,Q,h=O[H],t[H],Z[H];
                                    m,s,D=o+h-1,o+Q,g(C[o](r(C,o+1,o+Q)));
                                    GH(D,1,h,o,C);
                                else
                                    C[O[H]]=C[Z[H]]>C[t[H]];
                                end;elseif M>=86 then
                                if M>=100 then
                                    if M>=107 then
                                        if M<111 then
                                            if M<109 then
                                                if M~=108 then
                                                    C[O[H]](C[t[H]],C[Z[H]]);
                                                else
                                                    o=W[t[H]];
                                                    C[O[H]]=o[5][o[4]];
                                                end;elseif M==110 then
                                                o,Q,h,m=O[H],S();
                                                if Q then
                                                    C[o+1]=h;
                                                    C[o+2]=m;
                                                    H=t[H];
                                                end;
                                            else
                                                C[O[H]]=C[Z[H]]>=t[H];
                                            end;elseif M<113 then
                                            if M~=112 then
                                                C[Z[H]][q[H]]=C[O[H]];
                                            else
                                                C[O[H]]=C[t[H]]~=C[Z[H]];
                                            end;elseif M==114 then
                                            C[Z[H]]=C[t[H]]/C[O[H]];
                                        else
                                            local V,Y=C[t[H]],L[H];
                                            if V==Y then
                                                H=Z[H];
                                            end;
                                        end;elseif M<103 then
                                        if not(M<101)then
                                            if M==102 then
                                                C[t[H]]=C[O[H]]==C[Z[H]];
                                            else
                                                C[Z[H]]=C[t[H]]+L[H];
                                            end;
                                        end;elseif M>=105 then
                                        if M~=106 then
                                            C[Z[H]]=g(C[O[H]](C[t[H]]));
                                        else
                                            o=W[t[H]];
                                            o[5][o[4]]=R[H];
                                        end;elseif M~=104 then
                                        local V,Y=c,t[H];
                                        if V then
                                            local T=V[Y];
                                            if T then
                                                T[5]=T;
                                                T[7]=C[Y];
                                                T[4]=7;
                                                V[Y]=nil;
                                            end;
                                        end;
                                    else
                                        o=t[H]+1;
                                        for V=1,Z[H],1 do
                                            Q=WH(_H(O[H],V),127);
                                            t[o]=_H(t[o],Q);
                                            Z[o]=_H(Z[o],Q);
                                            O[o]=_H(O[o],Q);
                                            w[o]=_H(w[o],Q);
                                            o+=1;
                                        end;
                                        w[H]=100;
                                    end;elseif M<93 then
                                    if M>=89 then
                                        if M>=91 then
                                            if M~=92 then
                                                local V=c;
                                                if V then
                                                    for Y in a,V,nil do
                                                        if V then
                                                            local T=V[Y];
                                                            if T then
                                                                T[5]=T;
                                                                T[7]=C[Y];
                                                                T[4]=7;
                                                                V[Y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return I,I,O[H],g(C[t[H]]);
                                            else
                                                o=W[O[H]];
                                                o[5][o[4]][q[H]]=Z[H];
                                            end;elseif M~=90 then
                                            S=A[6];
                                            i=A[9];
                                            e=A[8];
                                            A=A[7];
                                        else
                                            local V=C[t[H]]<C[O[H]];
                                            if not V then
                                                H=Z[H];
                                            end;
                                        end;elseif M<87 then
                                        o=q[H];
                                        local V,Y,T=L[H],W,c;
                                        local J=V and#V/2 or 0;
                                        local U,d=J>0 and{};
                                        if U then
                                            d=T;
                                            for E=1,J,1 do
                                                local J=(E-1)*2;
                                                local n,N=V[J+1],V[J+2];
                                                if n==3 then
                                                    d=if not d then{}else d;
                                                    local V,J=d[N];
                                                    if not V then
                                                        V={[4]=N,[5]=C};
                                                        d[N]=V;
                                                        J=V;
                                                    else
                                                        J=V;
                                                    end;
                                                    U[E]=J;elseif n==1 then
                                                    U[E]=C[N];elseif n==2 then
                                                    U[E]={[5]=C,[4]=N};elseif n==0 then
                                                    U[E]=Y[N];
                                                end;
                                            end;
                                        else
                                            d=T;
                                        end;
                                        c=d;
                                        h=G[o[o[3]]](G,o,U);
                                        PH(h,u);
                                        C[Z[H]]=h;
                                        Q=U;elseif M~=88 then
                                        C[Z[H]]=C[O[H]]+C[t[H]];
                                    else
                                        C[Z[H]]=O[H];
                                    end;elseif M>=96 then
                                    if M>=98 then
                                        if M==99 then
                                            C[t[H]]=#C[O[H]];
                                        else
                                            o=W[Z[H]];
                                            C[O[H]]=o[5][o[4]][C[t[H]]];
                                        end;elseif M~=97 then
                                        o,Q,h=Z[H],O[H],t[H];
                                        m,s=C[o],o+Q;
                                        D=C[s];
                                        GH(C,o+1,s-1,h+1,m);
                                        GH(D,1,D[F],h+Q,m);
                                    else
                                        C[Z[H]]=C[O[H]]<t[H];
                                    end;elseif M>=94 then
                                    if M==95 then
                                        C[Z[H]]=C[O[H]]>t[H];
                                    else
                                        C[Z[H]]=C[O[H]];
                                    end;
                                else
                                    C[t[H]](R[H],r(C[O[H]],1,C[O[H]][F]));
                                end;elseif M>=71 then
                                if M>=78 then
                                    if M>=82 then
                                        if M<84 then
                                            if M~=83 then
                                                local V,Y=t[H],C[O[H]];
                                                if V<=Y then
                                                    H=Z[H];
                                                end;
                                            else
                                                C[Z[H]]=g(C[O[H]]());
                                            end;elseif M==85 then
                                            C[t[H]]=C[O[H]][C[Z[H]]];
                                        else
                                            o,Q,h=O[H],Z[H],t[H];
                                            m=o+Q;
                                            C[o]=g(C[o](r(C,o+1,m)));
                                        end;elseif M>=80 then
                                        if M==81 then
                                            C[Z[H]]=q[H];
                                        else
                                            o,Q,h=O[H],{...},Z[H];
                                            GH(Q,1,o-1,h,C);
                                            C[h+o-1]=g(mH(o,...));
                                        end;elseif M~=79 then
                                        local V,Y,T=y,t[H],Z[H];
                                        local J=V[V[1]];
                                        V=J[6];
                                        local U=_H(V[Y],517261857);
                                        V[Y]=U;
                                        V,Y=J[5],U+1;
                                        U=QH(V,Y);
                                        local d,E;
                                        if U<128 then
                                            d,E=U,Y+1;
                                        else
                                            J=QH(V,Y+1);
                                            if J<128 then
                                                d,E=(U-128)*128+J,Y+2;
                                            else
                                                local n=QH(V,Y+2);
                                                if n<128 then
                                                    d,E=U-128+(J-128)*16384+n*128,Y+3;
                                                else
                                                    local N=QH(V,Y+3);
                                                    d,E=(U-128)*2097152+(J-128)*128+(n-128)+N%128*16384+(N-N%128)*2097152,Y+4;
                                                end;
                                            end;
                                        end;
                                        for Y=E,E+d-1,1 do
                                            oH(V,Y,(_H(QH(V,Y),T)));
                                        end;
                                        t[H],Z[H],O[H],w[H]=58,69,107,100;
                                    else
                                        C[O[H]]=g(C[Z[H]](q[H]));
                                    end;elseif M>=74 then
                                    if M>=76 then
                                        if M==77 then
                                            local V=c;
                                            if V then
                                                for Y in a,V,nil do
                                                    if V then
                                                        local T=V[Y];
                                                        if T then
                                                            T[5]=T;
                                                            T[7]=C[Y];
                                                            T[4]=7;
                                                            V[Y]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return j,true,g(C[Z[H]]);
                                        else
                                            C[t[H]]=C[O[H]]%C[Z[H]];
                                        end;elseif M==75 then
                                        local V,Y=C[t[H]],R[H];
                                        if V<Y then
                                            H=O[H];
                                        end;
                                    else
                                        C[O[H]]=C[Z[H]]<=t[H];
                                    end;elseif M<72 then
                                    H=C[O[H]];elseif M~=73 then
                                    local V=c;
                                    if V then
                                        for Y in a,V,nil do
                                            if V then
                                                local T=V[Y];
                                                if T then
                                                    T[5]=T;
                                                    T[7]=C[Y];
                                                    T[4]=7;
                                                    V[Y]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return j,j;
                                else
                                    local V=C[Z[H]]<O[H];
                                    if not V then
                                        H=t[H];
                                    end;
                                end;elseif M<64 then
                                if M<60 then
                                    if M>=58 then
                                        if M~=59 then
                                            local V=Z[H]<C[t[H]];
                                            if not V then
                                                H=O[H];
                                            end;
                                        else
                                            C[Z[H]][C[O[H]]]=C[t[H]];
                                        end;
                                    else
                                        C[Z[H]]=C[O[H]](r(C[t[H]],1,C[t[H]][F]));
                                    end;elseif M>=62 then
                                    if M~=63 then
                                        C[t[H]]=C[Z[H]][O[H]];
                                    else
                                        C[O[H]]=not C[t[H]];
                                    end;elseif M==61 then
                                    C[t[H]]=C[Z[H]](L[H]);
                                else
                                    o,Q=Z[H],C[t[H]];
                                    C[o+1]=Q;
                                    C[o]=Q[L[H]];
                                end;elseif M<67 then
                                if M>=65 then
                                    if M==66 then
                                        C[O[H]]=Z[H]-C[t[H]];
                                    else
                                        local V,Y=C[Z[H]],C[O[H]];
                                        if V==Y then
                                            H=t[H];
                                        end;
                                    end;
                                else
                                    C[t[H]](C[Z[H]]);
                                end;elseif M<69 then
                                if M~=68 then
                                    C[Z[H]]=W[t[H]];
                                else
                                    local V,Y=C[O[H]],t[H];
                                    if V~=Y then
                                        H=Z[H];
                                    end;
                                end;elseif M~=70 then
                                o,Q,h=t[H],O[H],Z[H];
                                m=h<16384 and 7 or(h<2097152 and 14 or 21);
                                s,D=WH(h,yH(1,m)-1),wH(h,m);
                                local M,V,Y,T=t,H,G:bR(o),G:bR(h);
                                M[V]=G:bR(_H(Y,85)+G:aR(615513904,4294967295)+(G:aR(3679453392,T)+G:aR(3679453392,(kH(T)))));
                                M,T,Y=Z,H,G:bR(s);
                                M[T]=G:bR(G:aR(171817241,Y)+G:aR(171817241,126)+(G:aR(3951332814,(WH(Y,126)))+G:aR(4123150056,(_H(Y,126)))));
                                Y,M,V,T=O,H,G:bR(Q),G:bR(m);
                                Y[M]=G:bR(_H(V,32)+G:aR(1451129748,4294967295)+(G:aR(2843837548,T)+G:aR(2843837548,(kH(T)))));
                                w[H]=G:bR(_H(G:bR(D),114)+G:aR(1133223571,4294967295)+(G:aR(3161743725,114)+G:aR(3161743725,(kH(114)))));
                                H-=1;
                            else
                                C[Z[H]]=t[H]/C[O[H]];
                            end;
                            H+=1;
                        end;
                    end;
                    if x==59 then
                        while true do
                            local M=t[H];
                            if M>=52 then
                                if M<78 then
                                    if M>=65 then
                                        if M>=71 then
                                            if M<74 then
                                                if M>=72 then
                                                    if M==73 then
                                                        C[w[H]]=W[Z[H]][L[H]];
                                                    else
                                                        o,Q,h=O[H],Z[H],w[H];
                                                        m=Q<16384 and 7 or(Q<2097152 and 14 or 21);
                                                        s,D=WH(Q,yH(1,m)-1),wH(Q,m);
                                                        local V,Y,T,J=O,H,G:bR(o),G:bR(Q);
                                                        V[Y]=G:bR(_H(T,27)+G:aR(2078446952,4294967295)+(G:aR(2216520344,J)+G:aR(2216520344,(kH(J)))));
                                                        V,J,T,Y=Z,H,G:bR(s),G:bR(Q);
                                                        V[J]=G:bR(_H(T,26)+G:aR(507013098,4294967295)+(G:aR(3787954198,Y)+G:aR(3787954198,(kH(Y)))));
                                                        V,J,Y,T=w,H,G:bR(h),G:bR(s);
                                                        V[J]=G:bR(_H(Y,18)+G:aR(167278323,4294967295)+(G:aR(4127688973,T)+G:aR(4127688973,(kH(T)))));
                                                        local V,Y,T,J,U=t,H,G:bR(D),G:bR(Q),G:bR(h);
                                                        V[Y]=G:bR(_H(T,66)+G:aR(2147483648,J)+(G:aR(2147483648,U)+G:aR(2147483648,(_H(U,J)))));
                                                        H-=1;
                                                    end;
                                                else
                                                    C[O[H]]=K[H]..C[Z[H]];
                                                end;elseif M>=76 then
                                                if M~=77 then
                                                    A={[8]=e,[9]=i,[6]=S,[7]=A};
                                                    o=w[H];
                                                    e=C[o+2]+0;
                                                    i=C[o+1]+0;
                                                    S=C[o]-e;
                                                    H=O[H];
                                                else
                                                    W[O[H]][R[H]]=K[H];
                                                end;elseif M~=75 then
                                                C[Z[H]]=C[w[H]]/O[H];
                                            else
                                                C[Z[H]]=not C[O[H]];
                                            end;elseif M<68 then
                                            if M<66 then
                                                C[Z[H]](C[w[H]]);elseif M==67 then
                                                C[Z[H]]=C[w[H]][L[H]];
                                            else
                                                S+=e;
                                                o=if e<=0 then S>=i else S<=i;
                                                if o then
                                                    C[O[H]]=S;
                                                    H=Z[H];
                                                end;
                                            end;elseif M<69 then
                                            C[O[H]]=#C[w[H]];elseif M~=70 then
                                            C[w[H]]=O[H]+C[Z[H]];
                                        else
                                            o,Q,h=w[H],O[H],Z[H];
                                            m=h<2097152 and 7 or 14;
                                            s,D=WH(h,yH(1,m)-1),wH(h,m);
                                            local V,Y,T=O,H,G:bR(Q);
                                            V[Y]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,T)+(G:aR(2147483648,114)+G:aR(2147483647,(kH((_H(T,114)))))));
                                            T,V,Y=Z,H,G:bR(s);
                                            T[V]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,Y)+(G:aR(2147483648,119)+G:aR(2147483647,(kH((_H(Y,119)))))));
                                            V,T,Y=w,H,G:bR(o);
                                            V[T]=G:bR(_H(Y,90)+G:aR(473297813,4294967295)+(G:aR(3821669483,Y)+G:aR(3821669483,(kH(Y)))));
                                            local V,Y,T,J=t,H,G:bR(D),G:bR(h);
                                            V[Y]=G:bR(_H(T,0)+G:aR(2984111700,4294967295)+(G:aR(1310855596,J)+G:aR(1310855596,(kH(J)))));
                                            H-=1;
                                        end;elseif M<58 then
                                        if M<55 then
                                            if M>=53 then
                                                if M==54 then
                                                    C[O[H]](C[Z[H]],r(C[w[H]],1,C[w[H]][F]));
                                                else
                                                    C[Z[H]]=C[w[H]]==C[O[H]];
                                                end;
                                            else
                                                C[w[H]]=C[O[H]](R[H]);
                                            end;elseif M<56 then
                                            C[O[H]]=C[w[H]]~=R[H];elseif M~=57 then
                                            C[Z[H]][L[H]]=K[H];
                                        else
                                            local V=c;
                                            if V then
                                                for Y in a,V,nil do
                                                    if V then
                                                        local T=V[Y];
                                                        if T then
                                                            T[5]=T;
                                                            T[7]=C[Y];
                                                            T[4]=7;
                                                            V[Y]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return false,I,g(C[w[H]]);
                                        end;elseif M>=61 then
                                        if M>=63 then
                                            if M==64 then
                                                C[O[H]]=C[Z[H]]==K[H];
                                            else
                                                C[Z[H]]=C[w[H]]<O[H];
                                            end;elseif M~=62 then
                                            C[O[H]]=C[Z[H]];
                                        else
                                            C[O[H]](r(C[Z[H]],1,C[Z[H]][F]));
                                        end;elseif M<59 then
                                        o=W[w[H]];
                                        C[O[H]]=o[5][o[4]][R[H]];elseif M==60 then
                                        o=Z[H];
                                        Q,h,m,s=C[o],C[o+1],C[o+2],C[o+3];
                                        C[o]=Q(h,m,s);
                                    else
                                        C[O[H]](C[Z[H]],C[w[H]]);
                                    end;elseif M<91 then
                                    if M<84 then
                                        if M>=81 then
                                            if M>=82 then
                                                if M==83 then
                                                    C[Z[H]]=W[w[H]][C[O[H]]];
                                                else
                                                    W[O[H]][C[w[H]]]=C[Z[H]];
                                                end;
                                            else
                                                C[w[H]]=C[O[H]]<C[Z[H]];
                                            end;elseif M>=79 then
                                            if M==80 then
                                                C[w[H]](L[H],C[Z[H]]);
                                            else
                                                o,Q,h=Z[H],w[H],O[H];
                                                m,s,D=o+h-1,o+Q,g(C[o](r(C,o+1,o+Q)));
                                                GH(D,1,h,o,C);
                                            end;
                                        else
                                            local V=C[O[H]]<C[Z[H]];
                                            if not V then
                                                H=w[H];
                                            end;
                                        end;elseif M>=87 then
                                        if M<89 then
                                            if M==88 then
                                                local V=c;
                                                if V then
                                                    for Y in a,V,nil do
                                                        if V then
                                                            local T=V[Y];
                                                            if T then
                                                                T[5]=T;
                                                                T[7]=C[Y];
                                                                T[4]=7;
                                                                V[Y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return false,I,g(C[O[H]],C[w[H]],R[H]);
                                            else
                                                C[w[H]]();
                                            end;elseif M~=90 then
                                            C[O[H]]=C[w[H]]>=C[Z[H]];
                                        else
                                            C[Z[H]]=C[w[H]][O[H]];
                                        end;elseif M<85 then
                                        H=C[w[H]];elseif M~=86 then
                                        local V,Y=C[O[H]],C[Z[H]];
                                        if V<=Y then
                                            H=w[H];
                                        end;
                                    else
                                        local V,Y,T=y,w[H],O[H];
                                        local J=V[V[1]];
                                        V=J[6];
                                        local U=_H(V[Y],517261857);
                                        V[Y]=U;
                                        V,Y=J[5],U+1;
                                        J=QH(V,Y);
                                        local d,E;
                                        if J<128 then
                                            d,E=J,Y+1;
                                        else
                                            U=QH(V,Y+1);
                                            if U<128 then
                                                d,E=(J-128)*128+U,Y+2;
                                            else
                                                local n=QH(V,Y+2);
                                                if n<128 then
                                                    d,E=J-128+(U-128)*16384+n*128,Y+3;
                                                else
                                                    local N=QH(V,Y+3);
                                                    d,E=(J-128)*2097152+(U-128)*128+(n-128)+N%128*16384+(N-N%128)*2097152,Y+4;
                                                end;
                                            end;
                                        end;
                                        for Y=E,E+d-1,1 do
                                            oH(V,Y,(_H(QH(V,Y),T)));
                                        end;
                                        w[H],O[H],Z[H],t[H]=201,166,96,10;
                                    end;elseif M>=98 then
                                    if M>=101 then
                                        if M>=103 then
                                            if M==104 then
                                                o=W[w[H]];
                                                o[5][o[4]][R[H]]=L[H];
                                            else
                                                C[w[H]]=C[Z[H]]+O[H];
                                            end;elseif M~=102 then
                                            C[w[H]]=C[Z[H]]/C[O[H]];
                                        else
                                            C[Z[H]]=C[w[H]](r(C[O[H]],1,C[O[H]][F]));
                                        end;elseif M>=99 then
                                        if M~=100 then
                                            o,Q,h=w[H],O[H],Z[H];
                                            m=o<16384 and 7 or(o<2097152 and 14 or 21);
                                            s,D=WH(o,yH(1,m)-1),wH(o,m);
                                            local V,Y,T,J=O,H,G:bR(Q),G:bR(s);
                                            V[Y]=G:bR(_H(T,18)+G:aR(280035612,4294967295)+(G:aR(4014931684,J)+G:aR(4014931684,(kH(J)))));
                                            T,Y,J,V=Z,H,G:bR(h),G:bR(o);
                                            T[Y]=G:bR(_H(J,11)+G:aR(2642489,4294967295)+(G:aR(4292324807,V)+G:aR(4292324807,(kH(V)))));
                                            Y,J,T=w,H,G:bR(s);
                                            Y[J]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,T)+(G:aR(2147483648,119)+G:aR(2147483647,(kH((_H(T,119)))))));
                                            T,V,Y,J=t,H,H,G:bR(D);
                                            local U=G:bR(Y);
                                            T[V]=G:bR(_H(J,111)+G:aR(274172469,4294967295)+(G:aR(4020794827,U)+G:aR(4020794827,(kH(U)))));
                                            H-=1;
                                        else
                                            W[Z[H]][L[H]]=C[w[H]];
                                        end;
                                    else
                                        o,Q,h=O[H],w[H],Z[H];
                                        m=o<16384 and 7 or(o<2097152 and 14 or 21);
                                        s,D=WH(o,yH(1,m)-1),wH(o,m);
                                        local V,Y,T,J,U=O,H,G:bR(s),G:bR(Q),G:bR(D);
                                        V[Y]=G:bR(_H(T,73)+G:aR(2147483648,J)+(G:aR(2147483648,U)+G:aR(2147483648,(_H(U,J)))));
                                        V,U,Y,J=Z,H,G:bR(h),G:bR(Q);
                                        V[U]=G:bR(_H(Y,6)+G:aR(72475831,4294967295)+(G:aR(4222491465,J)+G:aR(4222491465,(kH(J)))));
                                        T,U,Y,V=w,H,G:bR(Q),G:bR(s);
                                        T[U]=G:bR(_H(Y,103)+G:aR(410445256,4294967295)+(G:aR(3884522040,V)+G:aR(3884522040,(kH(V)))));
                                        t[H]=G:bR(_H(G:bR(D),89)+G:aR(2153013912,4294967295)+(G:aR(2141953384,89)+G:aR(2141953384,(kH(89)))));
                                        H-=1;
                                    end;elseif M>=94 then
                                    if M>=96 then
                                        if M==97 then
                                            local V,Y=C[O[H]],C[w[H]];
                                            if V<Y then
                                                H=Z[H];
                                            end;
                                        else
                                            C[Z[H]]=C[w[H]]+L[H];
                                        end;elseif M==95 then
                                        C[Z[H]]=C[O[H]]();
                                    else
                                        o=W[w[H]];
                                        o[5][o[4]]=C[O[H]];
                                    end;elseif M<92 then
                                    C[w[H]]=g(C[Z[H]](C[O[H]]));elseif M~=93 then
                                    C[O[H]]=C[w[H]]*C[Z[H]];
                                else
                                    C[O[H]][C[w[H]]]=R[H];
                                end;elseif M<26 then
                                if M<13 then
                                    if M<6 then
                                        if M<3 then
                                            if M<1 then
                                                C[w[H]]=C[Z[H]]~=C[O[H]];elseif M~=2 then
                                                C[O[H]]=C[Z[H]]+C[w[H]];
                                            else
                                                o=R[H];
                                                local V,Y,T=L[H],W,c;
                                                local J=V and#V/2 or 0;
                                                local U,d=J>0 and{};
                                                if U then
                                                    d=T;
                                                    for E=1,J,1 do
                                                        local J=(E-1)*2;
                                                        local n,N=V[J+1],V[J+2];
                                                        if n==3 then
                                                            d=if not d then{}else d;
                                                            local V,J=d[N];
                                                            if not V then
                                                                V={[4]=N,[5]=C};
                                                                d[N]=V;
                                                                J=V;
                                                            else
                                                                J=V;
                                                            end;
                                                            U[E]=J;elseif n==1 then
                                                            U[E]=C[N];elseif n==2 then
                                                            U[E]={[5]=C,[4]=N};elseif n==0 then
                                                            U[E]=Y[N];
                                                        end;
                                                    end;
                                                else
                                                    d=T;
                                                end;
                                                c=d;
                                                h=G[o[o[3]]](G,o,U);
                                                PH(h,u);
                                                C[w[H]]=h;
                                                Q=U;
                                            end;elseif M<4 then
                                            C[Z[H]]=C[w[H]](C[O[H]]);elseif M==5 then
                                            C[w[H]]=u[R[H]];
                                        else
                                            C[w[H]](C[Z[H]],L[H]);
                                        end;elseif M>=9 then
                                        if M<11 then
                                            if not(M==10)then
                                                H=if C[O[H]]then w[H]else Z[H];
                                            end;elseif M==12 then
                                            local V,Y=C[Z[H]],C[O[H]];
                                            if V~=Y then
                                                H=w[H];
                                            end;
                                        else
                                            o,Q,h=w[H],Z[H],O[H];
                                            m=C[o];
                                            GH(C,o+1,o+Q,h+1,m);
                                        end;elseif M<7 then
                                        C[w[H]]=Z[H];elseif M==8 then
                                        C[w[H]][C[Z[H]]]=C[O[H]];
                                    else
                                        o=W[Z[H]];
                                        o[5][o[4]][L[H]]=C[w[H]];
                                    end;elseif M>=19 then
                                    if M>=22 then
                                        if M<24 then
                                            if M==23 then
                                                o,Q=O[H],C[w[H]];
                                                C[o+1]=Q;
                                                C[o]=Q[R[H]];
                                            else
                                                C[O[H]]=C[Z[H]]-K[H];
                                            end;elseif M==25 then
                                            o=w[H]+1;
                                            for V=1,Z[H],1 do
                                                Q=WH(_H(O[H],V),127);
                                                O[o]=_H(O[o],Q);
                                                Z[o]=_H(Z[o],Q);
                                                w[o]=_H(w[o],Q);
                                                t[o]=_H(t[o],Q);
                                                o+=1;
                                            end;
                                            t[H]=10;
                                        else
                                            o,Q,h=w[H],O[H],Z[H];
                                            m=o<2097152 and 7 or 14;
                                            s,D=WH(o,yH(1,m)-1),wH(o,m);
                                            O[H]=G:bR(_H(G:bR(Q),112)+G:aR(4264466090,4294967295)+(G:aR(30501206,112)+G:aR(30501206,(kH(112)))));
                                            local V,Y,T,J=Z,H,G:bR(h),G:bR(s);
                                            V[Y]=G:bR(_H(T,17)+G:aR(244043806,4294967295)+(G:aR(4050923490,J)+G:aR(4050923490,(kH(J)))));
                                            J,T,V=w,H,G:bR(s);
                                            J[T]=G:bR(G:aR(2638631596,V)+G:aR(2638631596,65)+(G:aR(1656335701,(pH(65,V)))+G:aR(1656335699,(WH(65,V)))));
                                            J,V,T,Y=t,H,H,G:bR(D);
                                            local U=G:bR(T);
                                            J[V]=G:bR(_H(Y,56)+G:aR(497844882,4294967295)+(G:aR(3797122414,U)+G:aR(3797122414,(kH(U)))));
                                            H-=1;
                                        end;elseif M<20 then
                                        C[Z[H]]=C[w[H]]>O[H];elseif M~=21 then
                                        C[O[H]]=C[w[H]]*R[H];
                                    else
                                        local V,Y=C[w[H]],L[H];
                                        if V~=Y then
                                            H=Z[H];
                                        end;
                                    end;elseif M>=16 then
                                    if M<17 then
                                        o=W[O[H]];
                                        o[5][o[4]]=R[H];elseif M~=18 then
                                        local V,Y=c,w[H];
                                        if V then
                                            local T=V[Y];
                                            if T then
                                                T[5]=T;
                                                T[7]=C[Y];
                                                T[4]=7;
                                                V[Y]=nil;
                                            end;
                                        end;
                                        Y,V=c,w[H+1];
                                        if Y then
                                            local T=Y[V];
                                            if T then
                                                T[5]=T;
                                                T[7]=C[V];
                                                T[4]=7;
                                                Y[V]=nil;
                                            end;
                                        end;
                                        Y,V=c,w[H+2];
                                        if Y then
                                            local T=Y[V];
                                            if T then
                                                T[5]=T;
                                                T[7]=C[V];
                                                T[4]=7;
                                                Y[V]=nil;
                                            end;
                                        end;
                                        V,Y=c,w[H+3];
                                        if V then
                                            local T=V[Y];
                                            if T then
                                                T[5]=T;
                                                T[7]=C[Y];
                                                T[4]=7;
                                                V[Y]=nil;
                                            end;
                                        end;
                                        H+=3;
                                    else
                                        A={[8]=e,[9]=i,[6]=S,[7]=A};
                                        o,Q=Z[H],lH(hH);
                                        Q(G,C[o],C[o+1],C[o+2]);
                                        S=Q;
                                        H=O[H];
                                    end;elseif M<14 then
                                    o=O[H];
                                    h=o+w[H];
                                    local V=c;
                                    if V then
                                        for Y in a,V,nil do
                                            if V then
                                                local T=V[Y];
                                                if T then
                                                    T[5]=T;
                                                    T[7]=C[Y];
                                                    T[4]=7;
                                                    V[Y]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return I,j,o,h;elseif M~=15 then
                                    C[Z[H]]=W[O[H]];
                                else
                                    o,Q,h=Z[H],w[H],O[H];
                                    m=h<2097152 and 7 or 14;
                                    s,D=WH(h,yH(1,m)-1),wH(h,m);
                                    local V,Y,T,J=O,H,G:bR(s),G:bR(D);
                                    V[Y]=G:bR(_H(T,90)+G:aR(4156597,4294967295)+(G:aR(4290810699,J)+G:aR(4290810699,(kH(J)))));
                                    J,T,Y=Z,H,G:bR(o);
                                    J[T]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,Y)+(G:aR(2147483648,25)+G:aR(2147483647,(kH((_H(Y,25)))))));
                                    J,V,T=w,H,G:bR(Q);
                                    J[V]=G:bR(G:aR(1253959306,4294967295)+G:aR(4294967295,(kH((_H(T,15)))))+(G:aR(3041007991,15)+G:aR(3041007991,(kH(15)))));
                                    Y,V,T,J=t,H,G:bR(D),G:bR(m);
                                    Y[V]=G:bR(_H(T,90)+G:aR(900783208,4294967295)+(G:aR(3394184088,J)+G:aR(3394184088,(kH(J)))));
                                    H-=1;
                                end;elseif M<39 then
                                if M<32 then
                                    if M>=29 then
                                        if M>=30 then
                                            if M==31 then
                                                local V=c;
                                                if V then
                                                    for Y in a,V,nil do
                                                        if V then
                                                            local T=V[Y];
                                                            if T then
                                                                T[5]=T;
                                                                T[7]=C[Y];
                                                                T[4]=7;
                                                                V[Y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return j,j;
                                            else
                                                o,Q,h=w[H],Z[H],O[H];
                                                m=o+Q;
                                                C[o]=g(C[o](r(C,o+1,m)));
                                            end;
                                        else
                                            C[O[H]]=C[w[H]]==Z[H];
                                        end;elseif M<27 then
                                        local V=C[O[H]]<=C[Z[H]];
                                        if not V then
                                            H=w[H];
                                        end;elseif M~=28 then
                                        H=Z[H];
                                    else
                                        C[w[H]]=C[O[H]]<=C[Z[H]];
                                    end;elseif M<35 then
                                    if M>=33 then
                                        if M~=34 then
                                            C[Z[H]]=C[O[H]]-C[w[H]];
                                        else
                                            o,Q,h,m=O[H],S();
                                            if Q then
                                                C[o+1]=h;
                                                C[o+2]=m;
                                                H=Z[H];
                                            end;
                                        end;
                                    else
                                        local V,Y=C[O[H]],w[H];
                                        if V==Y then
                                            H=Z[H];
                                        end;
                                    end;elseif M>=37 then
                                    if M~=38 then
                                        C[Z[H]]=L[H];
                                    else
                                        C[Z[H]]={};
                                    end;elseif M==36 then
                                    C[w[H]]=C[O[H]]>C[Z[H]];
                                else
                                    C[O[H]]=C[Z[H]][C[w[H]]];
                                end;elseif M<45 then
                                if M>=42 then
                                    if M<43 then
                                        C[Z[H]](L[H]);elseif M==44 then
                                        o=W[Z[H]];
                                        C[O[H]]=o[5][o[4]];
                                    else
                                        C[O[H]][K[H]]=Z[H];
                                    end;elseif M<40 then
                                    S=A[6];
                                    i=A[9];
                                    e=A[8];
                                    A=A[7];elseif M~=41 then
                                    C[O[H]][K[H]]=C[Z[H]];
                                else
                                    local V=w[H];
                                    C[V],C[O[H]]=C[Z[H]]();
                                end;elseif M<48 then
                                if M<46 then
                                    C[Z[H]]=g(C[O[H]](K[H]));elseif M~=47 then
                                    o,Q,h=Z[H],w[H],O[H];
                                    m,s=o+h-1,o+Q;
                                    D=C[s];
                                    v=D.n;
                                    D[F]=Q+v-1;
                                    GH(D,1,v,Q,D);
                                    GH(C,o+1,s-1,1,D);
                                    b=g(C[o](r(D,1,D[F])));
                                    GH(b,1,h,o,C);
                                else
                                    local V,Y=c,w[H];
                                    if V then
                                        local T=V[Y];
                                        if T then
                                            T[5]=T;
                                            T[7]=C[Y];
                                            T[4]=7;
                                            V[Y]=nil;
                                        end;
                                    end;
                                end;elseif M>=50 then
                                if M~=51 then
                                    local V,Y=c,w[H];
                                    if V then
                                        local T=V[Y];
                                        if T then
                                            T[5]=T;
                                            T[7]=C[Y];
                                            T[4]=7;
                                            V[Y]=nil;
                                        end;
                                    end;
                                    V,Y=c,w[H+1];
                                    if V then
                                        local T=V[Y];
                                        if T then
                                            T[5]=T;
                                            T[7]=C[Y];
                                            T[4]=7;
                                            V[Y]=nil;
                                        end;
                                    end;
                                    V,Y=c,w[H+2];
                                    if V then
                                        local T=V[Y];
                                        if T then
                                            T[5]=T;
                                            T[7]=C[Y];
                                            T[4]=7;
                                            V[Y]=nil;
                                        end;
                                    end;
                                    H+=2;
                                else
                                    x=Z[H];
                                    H=O[H]+1;
                                    break;
                                end;elseif M~=49 then
                                local M,V=C[Z[H]],O[H];
                                if M~=V then
                                    H=w[H];
                                end;
                            else
                                local M=c;
                                if M then
                                    for V in a,M,nil do
                                        if M then
                                            local Y=M[V];
                                            if Y then
                                                Y[5]=Y;
                                                Y[7]=C[V];
                                                Y[4]=7;
                                                M[V]=nil;
                                            end;
                                        end;
                                    end;
                                end;
                                return false,I,g(R[H]);
                            end;
                            H+=1;
                        end;
                    end;
                    if x==10 then
                        while true do
                            local M=t[H];
                            if M<57 then
                                if M<28 then
                                    if M<14 then
                                        if M>=7 then
                                            if M<10 then
                                                if M>=8 then
                                                    if M==9 then
                                                        local V,Y=C[O[H]],C[Z[H]];
                                                        if V==Y then
                                                            H=w[H];
                                                        end;
                                                    else
                                                        C[Z[H]]=C[w[H]]%O[H];
                                                    end;
                                                else
                                                    C[O[H]]=C[Z[H]](K[H]);
                                                end;elseif M>=12 then
                                                if M~=13 then
                                                    local V=C[O[H]]<Z[H];
                                                    if not V then
                                                        H=w[H];
                                                    end;
                                                else
                                                    C[O[H]][C[w[H]]]=R[H];
                                                end;elseif M~=11 then
                                                o,Q,h=Z[H],w[H],O[H];
                                                m,s=o+h-1,o+Q;
                                                D=C[s];
                                                v=D[F];
                                                b=Q+v-1;
                                                D[F]=b;
                                                GH(D,1,v,Q,D);
                                                GH(C,o+1,s-1,1,D);
                                                v=g(C[o](r(D,1,D[F])));
                                                GH(v,1,h,o,C);
                                            else
                                                o=W[O[H]];
                                                C[w[H]]=o[5][o[4]];
                                            end;elseif M>=3 then
                                            if M>=5 then
                                                if M~=6 then
                                                    C[Z[H]]=C[O[H]]==C[w[H]];
                                                else
                                                    C[w[H]](R[H]);
                                                end;elseif M==4 then
                                                C[Z[H]][C[w[H]]]=C[O[H]];
                                            else
                                                o,Q,h=O[H],w[H],Z[H];
                                                m=o<2097152 and 7 or 14;
                                                s,D=WH(o,yH(1,m)-1),wH(o,m);
                                                local V,Y,T=Z,H,G:bR(h);
                                                V[Y]=G:bR(G:aR(295614618,T)+G:aR(295614618,10)+(G:aR(3703738060,(WH(T,10)))+G:aR(3999352679,(_H(T,10)))));
                                                local J,U,d,E=w,H,H,G:bR(Q);
                                                V=G:bR(d);
                                                J[U]=G:bR(_H(E,125)+G:aR(2147483648,V)+(G:aR(2147483648,125)+G:aR(2147483648,(_H(V,125)))));
                                                E,d,T,V=O,H,G:bR(s),G:bR(D);
                                                E[d]=G:bR(_H(T,23)+G:aR(490662140,4294967295)+(G:aR(3804305156,V)+G:aR(3804305156,(kH(V)))));
                                                T,d,Y,J,U=t,H,G:bR(D),G:bR(h),G:bR(s);
                                                T[d]=G:bR(_H(Y,69)+G:aR(2147483648,J)+(G:aR(2147483648,U)+G:aR(2147483648,(_H(U,J)))));
                                                H-=1;
                                            end;elseif M<1 then
                                            local V=c;
                                            if V then
                                                for Y in a,V,nil do
                                                    if V then
                                                        local T=V[Y];
                                                        if T then
                                                            T[5]=T;
                                                            T[7]=C[Y];
                                                            T[4]=7;
                                                            V[Y]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return I,I,Z[H],g(C[w[H]],r(C[O[H]],1,C[O[H]][F]));elseif M~=2 then
                                            x=O[H];
                                            H=Z[H]+1;
                                            break;
                                        else
                                            o,Q,h,m=O[H],S();
                                            if Q then
                                                C[o+1]=h;
                                                C[o+2]=m;
                                                H=w[H];
                                            end;
                                        end;elseif M<21 then
                                        if M<17 then
                                            if M>=15 then
                                                if M==16 then
                                                    C[Z[H]]=C[w[H]](r(C[O[H]],1,C[O[H]][F]));
                                                else
                                                    C[w[H]]=C[O[H]]<C[Z[H]];
                                                end;
                                            else
                                                C[O[H]]=#C[w[H]];
                                            end;elseif M<19 then
                                            if M~=18 then
                                                o=w[H]+1;
                                                for V=1,O[H],1 do
                                                    Q=WH(_H(Z[H],V),127);
                                                    Z[o]=_H(Z[o],Q);
                                                    w[o]=_H(w[o],Q);
                                                    O[o]=_H(O[o],Q);
                                                    t[o]=_H(t[o],Q);
                                                    o+=1;
                                                end;
                                                t[H]=54;
                                            else
                                                o=R[H];
                                                local V,Y,T=L[H],W,c;
                                                local J=V and#V/2 or 0;
                                                local U,d=J>0 and{};
                                                if U then
                                                    d=T;
                                                    for E=1,J,1 do
                                                        local J=(E-1)*2;
                                                        local n,N=V[J+1],V[J+2];
                                                        if n==3 then
                                                            d=if not d then{}else d;
                                                            local V,J=d[N];
                                                            if not V then
                                                                V={[4]=N,[5]=C};
                                                                d[N]=V;
                                                                J=V;
                                                            else
                                                                J=V;
                                                            end;
                                                            U[E]=J;elseif n==1 then
                                                            U[E]=C[N];elseif n==2 then
                                                            U[E]={[5]=C,[4]=N};elseif n==0 then
                                                            U[E]=Y[N];
                                                        end;
                                                    end;
                                                else
                                                    d=T;
                                                end;
                                                c=d;
                                                h=G[o[o[3]]](G,o,U);
                                                PH(h,u);
                                                C[w[H]]=h;
                                                Q=U;
                                            end;elseif M==20 then
                                            W[O[H]][C[w[H]]]=C[Z[H]];
                                        else
                                            local V=c;
                                            if V then
                                                for Y in a,V,nil do
                                                    if V then
                                                        local T=V[Y];
                                                        if T then
                                                            T[5]=T;
                                                            T[7]=C[Y];
                                                            T[4]=7;
                                                            V[Y]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return j,I,g(C[w[H]]);
                                        end;elseif M>=24 then
                                        if M<26 then
                                            if M==25 then
                                                C[O[H]][K[H]]=R[H];
                                            else
                                                local V,Y=C[Z[H]],K[H];
                                                if V~=Y then
                                                    H=O[H];
                                                end;
                                            end;elseif M==27 then
                                            local V,Y=C[Z[H]],L[H];
                                            if V<Y then
                                                H=w[H];
                                            end;
                                        else
                                            C[Z[H]]=C[O[H]]();
                                        end;elseif M>=22 then
                                        if M==23 then
                                            C[Z[H]](C[w[H]],C[O[H]]);
                                        else
                                            H=if C[Z[H]]then O[H]else w[H];
                                        end;
                                    else
                                        o,Q,h=Z[H],O[H],w[H];
                                        m=h<16384 and 7 or(h<2097152 and 14 or 21);
                                        s,D=WH(h,yH(1,m)-1),wH(h,m);
                                        local V,Y,T,J=Z,H,G:bR(o),G:bR(h);
                                        V[Y]=G:bR(_H(T,68)+G:aR(212611358,4294967295)+(G:aR(4082355938,J)+G:aR(4082355938,(kH(J)))));
                                        Y,V,T,J=w,H,H,G:bR(s);
                                        local U=G:bR(T);
                                        Y[V]=G:bR(_H(J,112)+G:aR(970140817,4294967295)+(G:aR(3324826479,U)+G:aR(3324826479,(kH(U)))));
                                        V,U,Y=O,H,G:bR(Q);
                                        V[U]=G:bR(_H(Y,78)+G:aR(1126035850,4294967295)+(G:aR(3168931446,Y)+G:aR(3168931446,(kH(Y)))));
                                        U,J,Y,V=t,H,G:bR(D),G:bR(Q);
                                        U[J]=G:bR(_H(Y,78)+G:aR(501993130,4294967295)+(G:aR(3792974166,V)+G:aR(3792974166,(kH(V)))));
                                        H-=1;
                                    end;elseif M>=42 then
                                    if M<49 then
                                        if M>=45 then
                                            if M<47 then
                                                if M~=46 then
                                                    local V=C[Z[H]]<C[O[H]];
                                                    if not V then
                                                        H=w[H];
                                                    end;
                                                else
                                                    C[Z[H]]=C[O[H]]*K[H];
                                                end;elseif M~=48 then
                                                C[O[H]]=R[H];
                                            else
                                                C[O[H]]=g(C[w[H]](C[Z[H]]));
                                            end;elseif M>=43 then
                                            if M==44 then
                                                S=A[6];
                                                i=A[9];
                                                e=A[8];
                                                A=A[7];
                                            else
                                                local V,Y=C[w[H]],L[H];
                                                if V==Y then
                                                    H=Z[H];
                                                end;
                                            end;
                                        else
                                            local V=Z[H]<C[w[H]];
                                            if not V then
                                                H=O[H];
                                            end;
                                        end;elseif M<53 then
                                        if M<51 then
                                            if M==50 then
                                                o,Q,h=O[H],Z[H],w[H];
                                                m=Q<16384 and 7 or(Q<2097152 and 14 or 21);
                                                s,D=WH(Q,yH(1,m)-1),wH(Q,m);
                                                local V,Y,T=Z,H,G:bR(s);
                                                V[Y]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,T)+(G:aR(2147483648,35)+G:aR(2147483647,(kH((_H(T,35)))))));
                                                V,Y,T=w,H,G:bR(h);
                                                V[Y]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,T)+(G:aR(2147483648,119)+G:aR(2147483647,(kH((_H(T,119)))))));
                                                V,T,Y=O,H,G:bR(o);
                                                V[T]=G:bR(G:aR(4294967295,Y)+G:aR(3751752428,119)+(G:aR(2,(pH(Y,119)))+(G:aR(543214867,4294967295)+G:aR(3751752429,(kH(119))))));
                                                T,V,Y=t,H,G:bR(D);
                                                T[V]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,Y)+(G:aR(2147483648,7)+G:aR(2147483647,(kH((_H(Y,7)))))));
                                                H-=1;
                                            else
                                                o=W[w[H]];
                                                C[Z[H]]=o[5][o[4]][L[H]];
                                            end;elseif M~=52 then
                                            o=W[O[H]];
                                            o[5][o[4]][K[H]]=C[Z[H]];
                                        else
                                            C[O[H]]=C[w[H]];
                                            C[w[H+1]]=Z[H+1];
                                            H+=1;
                                        end;elseif M<55 then
                                        if not(M==54)then
                                            C[Z[H]][K[H]]=C[O[H]];
                                        end;elseif M~=56 then
                                        H=Z[H];
                                    else
                                        local V,Y=C[Z[H]],C[w[H]];
                                        if V<Y then
                                            H=O[H];
                                        end;
                                    end;elseif M>=35 then
                                    if M>=38 then
                                        if M>=40 then
                                            if M==41 then
                                                W[w[H]][R[H]]=L[H];
                                            else
                                                C[Z[H]]=C[w[H]][O[H]];
                                            end;elseif M==39 then
                                            local V=c;
                                            if V then
                                                for Y in a,V,nil do
                                                    if V then
                                                        local T=V[Y];
                                                        if T then
                                                            T[5]=T;
                                                            T[7]=C[Y];
                                                            T[4]=7;
                                                            V[Y]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return j,I,g(R[H]);
                                        else
                                            C[Z[H]]=C[O[H]]==K[H];
                                        end;elseif M>=36 then
                                        if M==37 then
                                            C[w[H]]=C[O[H]]..C[Z[H]];
                                        else
                                            C[w[H]]=not C[O[H]];
                                        end;
                                    else
                                        C[Z[H]]=C[w[H]]+C[O[H]];
                                    end;elseif M<31 then
                                    if M>=29 then
                                        if M~=30 then
                                            C[O[H]][C[w[H]]]=Z[H];
                                        else
                                            C[Z[H]]();
                                        end;
                                    else
                                        o,Q,h=Z[H],w[H],O[H];
                                        m=C[o];
                                        GH(C,o+1,o+Q,h+1,m);
                                    end;elseif M<33 then
                                    if M==32 then
                                        o=w[H];
                                        Q,h,m,s=C[o],C[o+1],C[o+2],C[o+3];
                                        C[o]=Q(h,m,s);
                                    else
                                        W[w[H]][L[H]]=C[Z[H]];
                                    end;elseif M==34 then
                                    C[w[H]]=C[Z[H]]>C[O[H]];
                                else
                                    local V,Y=c,Z[H];
                                    if V then
                                        local T=V[Y];
                                        if T then
                                            T[5]=T;
                                            T[7]=C[Y];
                                            T[4]=7;
                                            V[Y]=nil;
                                        end;
                                    end;
                                    Y,V=c,Z[H+1];
                                    if Y then
                                        local T=Y[V];
                                        if T then
                                            T[5]=T;
                                            T[7]=C[V];
                                            T[4]=7;
                                            Y[V]=nil;
                                        end;
                                    end;
                                    V,Y=c,Z[H+2];
                                    if V then
                                        local T=V[Y];
                                        if T then
                                            T[5]=T;
                                            T[7]=C[Y];
                                            T[4]=7;
                                            V[Y]=nil;
                                        end;
                                    end;
                                    V,Y=c,Z[H+3];
                                    if V then
                                        local T=V[Y];
                                        if T then
                                            T[5]=T;
                                            T[7]=C[Y];
                                            T[4]=7;
                                            V[Y]=nil;
                                        end;
                                    end;
                                    H+=3;
                                end;elseif M>=86 then
                                if M>=100 then
                                    if M>=107 then
                                        if M>=111 then
                                            if M<113 then
                                                if M==112 then
                                                    o,Q,h=Z[H],O[H],w[H];
                                                    m=o+Q;
                                                    C[o]=g(C[o](r(C,o+1,m)));
                                                else
                                                    C[O[H]]=W[Z[H]];
                                                end;elseif M==114 then
                                                C[O[H]]=W[Z[H]][C[w[H]]];
                                            else
                                                o,Q,h=Z[H],O[H],w[H];
                                                m=Q<16384 and 7 or(Q<2097152 and 14 or 21);
                                                s,D=WH(Q,yH(1,m)-1),wH(Q,m);
                                                local V,Y,T,J=Z,H,G:bR(o),G:bR(s);
                                                V[Y]=G:bR(_H(T,48)+G:aR(418019374,4294967295)+(G:aR(3876947922,J)+G:aR(3876947922,(kH(J)))));
                                                V,T,Y,J=w,H,G:bR(h),G:bR(s);
                                                V[T]=G:bR(_H(Y,56)+G:aR(2147483648,Y)+(G:aR(2147483648,J)+G:aR(2147483648,(_H(J,Y)))));
                                                J,Y,T,V=O,H,H,G:bR(s);
                                                local U=G:bR(T);
                                                J[Y]=G:bR(_H(V,13)+G:aR(730587240,4294967295)+(G:aR(3564380056,U)+G:aR(3564380056,(kH(U)))));
                                                U,Y,T,J=t,H,H,G:bR(D);
                                                local V,d=G:bR(T),G:bR(h);
                                                U[Y]=G:bR(_H(J,49)+G:aR(2147483648,V)+(G:aR(2147483648,d)+G:aR(2147483648,(_H(d,V)))));
                                                H-=1;
                                            end;elseif M<109 then
                                            if M~=108 then
                                                C[Z[H]](C[w[H]],L[H]);
                                            else
                                                C[Z[H]]=C[w[H]]-O[H];
                                            end;elseif M~=110 then
                                            C[O[H]]=C[w[H]]*C[Z[H]];
                                        else
                                            o,Q,h=O[H],w[H],Z[H];
                                            m,s,D=o+h-1,o+Q,g(C[o](r(C,o+1,o+Q)));
                                            GH(D,1,h,o,C);
                                        end;elseif M>=103 then
                                        if M<105 then
                                            if M==104 then
                                                local V=c;
                                                if V then
                                                    for Y in a,V,nil do
                                                        if V then
                                                            local T=V[Y];
                                                            if T then
                                                                T[5]=T;
                                                                T[7]=C[Y];
                                                                T[4]=7;
                                                                V[Y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return I,I,w[H],g(C[O[H]]);
                                            else
                                                local V,Y=C[O[H]],C[Z[H]];
                                                if V~=Y then
                                                    H=w[H];
                                                end;
                                            end;elseif M~=106 then
                                            C[O[H]]=w[H]-C[Z[H]];
                                        else
                                            C[w[H]](L[H],R[H]);
                                        end;elseif M>=101 then
                                        if M~=102 then
                                            local V=c;
                                            if V then
                                                for Y in a,V,nil do
                                                    if V then
                                                        local T=V[Y];
                                                        if T then
                                                            T[5]=T;
                                                            T[7]=C[Y];
                                                            T[4]=7;
                                                            V[Y]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return false,j;
                                        else
                                            C[Z[H]]=-C[w[H]];
                                        end;
                                    else
                                        H=C[O[H]];
                                    end;elseif M>=93 then
                                    if M>=96 then
                                        if M<98 then
                                            if M==97 then
                                                W[O[H]][C[Z[H]]]=K[H];
                                            else
                                                C[Z[H]](C[w[H]],r(C[O[H]],1,C[O[H]][F]));
                                            end;elseif M~=99 then
                                            C[O[H]](C[w[H]]);
                                        else
                                            C[O[H]]=g(C[w[H]]());
                                        end;elseif M>=94 then
                                        if M~=95 then
                                            A={[8]=e,[9]=i,[6]=S,[7]=A};
                                            o=O[H];
                                            e=C[o+2]+0;
                                            i=C[o+1]+0;
                                            S=C[o]-e;
                                            H=w[H];
                                        else
                                            o=W[O[H]];
                                            C[w[H]]=o[5][o[4]][C[Z[H]]];
                                        end;
                                    else
                                        A={[8]=e,[9]=i,[6]=S,[7]=A};
                                        o,Q=w[H],lH(hH);
                                        Q(G,C[o],C[o+1],C[o+2]);
                                        S=Q;
                                        H=O[H];
                                    end;elseif M>=89 then
                                    if M<91 then
                                        if M==90 then
                                            C[Z[H]]=C[w[H]]-C[O[H]];
                                        else
                                            C[w[H]][L[H]]=Z[H];
                                        end;elseif M==92 then
                                        o=O[H];
                                        Q,h,m=C[o],C[o+1],C[o+2];
                                        C[o]=Q(h,m);
                                    else
                                        C[O[H]]=C[w[H]]<=C[Z[H]];
                                    end;elseif M>=87 then
                                    if M~=88 then
                                        local V,Y,T=y,w[H],Z[H];
                                        local J=V[V[1]];
                                        V=J[6];
                                        local U=_H(V[Y],517261857);
                                        V[Y]=U;
                                        Y,V=J[5],U+1;
                                        U=QH(Y,V);
                                        local d,E;
                                        if U<128 then
                                            d,E=U,V+1;
                                        else
                                            J=QH(Y,V+1);
                                            if J<128 then
                                                d,E=(U-128)*128+J,V+2;
                                            else
                                                local n=QH(Y,V+2);
                                                if n<128 then
                                                    d,E=U-128+(J-128)*16384+n*128,V+3;
                                                else
                                                    local N=QH(Y,V+3);
                                                    d,E=(U-128)*2097152+(J-128)*128+(n-128)+N%128*16384+(N-N%128)*2097152,V+4;
                                                end;
                                            end;
                                        end;
                                        for V=E,E+d-1,1 do
                                            oH(Y,V,(_H(QH(Y,V),T)));
                                        end;
                                        w[H],Z[H],O[H],t[H]=58,221,26,54;
                                    else
                                        o=W[O[H]];
                                        o[5][o[4]]=K[H];
                                    end;
                                else
                                    C[w[H]]=C[O[H]]>Z[H];
                                end;elseif M<71 then
                                if M>=64 then
                                    if M<67 then
                                        if M>=65 then
                                            if M==66 then
                                                local V=c;
                                                if V then
                                                    for Y in a,V,nil do
                                                        if V then
                                                            local T=V[Y];
                                                            if T then
                                                                T[5]=T;
                                                                T[7]=C[Y];
                                                                T[4]=7;
                                                                V[Y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return false,I,g(C[O[H]],C[w[H]]);
                                            else
                                                o=W[O[H]];
                                                o[5][o[4]]=C[Z[H]];
                                            end;
                                        else
                                            o,Q,h=Z[H],O[H],w[H];
                                            m=h<2097152 and 7 or 14;
                                            s,D=WH(h,yH(1,m)-1),wH(h,m);
                                            local V,Y,T,J=Z,H,G:bR(o),G:bR(D);
                                            V[Y]=G:bR(_H(T,53)+G:aR(179103392,4294967295)+(G:aR(4115863904,J)+G:aR(4115863904,(kH(J)))));
                                            T,Y,V=w,H,G:bR(s);
                                            T[Y]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,V)+(G:aR(2147483648,119)+G:aR(2147483647,(kH((_H(V,119)))))));
                                            O[H]=G:bR(_H(G:bR(Q),120)+G:aR(1032752278,4294967295)+(G:aR(3262215018,120)+G:aR(3262215018,(kH(120)))));
                                            T,V,Y,J=t,H,G:bR(D),G:bR(o);
                                            T[V]=G:bR(_H(Y,57)+G:aR(380047313,4294967295)+(G:aR(3914919983,J)+G:aR(3914919983,(kH(J)))));
                                            H-=1;
                                        end;elseif M<69 then
                                        if M~=68 then
                                            o,Q=w[H],C[Z[H]];
                                            C[o+1]=Q;
                                            C[o]=Q[L[H]];
                                        else
                                            C[Z[H]]=W[O[H]][K[H]];
                                        end;elseif M~=70 then
                                        C[w[H]]=C[O[H]]+Z[H];
                                    else
                                        C[O[H]]=C[w[H]]>=C[Z[H]];
                                    end;elseif M>=60 then
                                    if M<62 then
                                        if M==61 then
                                            local V,Y=C[O[H]],C[Z[H]];
                                            if V<=Y then
                                                H=w[H];
                                            end;
                                        else
                                            C[O[H]]=C[w[H]];
                                        end;elseif M==63 then
                                        S+=e;
                                        o=if e<=0 then S>=i else S<=i;
                                        if o then
                                            C[O[H]]=S;
                                            H=w[H];
                                        end;
                                    else
                                        C[Z[H]]=C[w[H]]>L[H];
                                    end;elseif M<58 then
                                    local V,Y=C[w[H]],Z[H];
                                    if V==Y then
                                        H=O[H];
                                    end;elseif M~=59 then
                                    o,Q,h=Z[H],O[H],w[H];
                                    m=o<2097152 and 7 or 14;
                                    s,D=WH(o,yH(1,m)-1),wH(o,m);
                                    local V,Y,T,J=Z,H,G:bR(s),G:bR(D);
                                    V[Y]=G:bR(_H(T,42)+G:aR(192146810,4294967295)+(G:aR(4102820486,J)+G:aR(4102820486,(kH(J)))));
                                    V,T,Y=w,H,G:bR(h);
                                    V[T]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,Y)+(G:aR(2147483648,2)+G:aR(2147483647,(kH((_H(Y,2)))))));
                                    T,J,V,Y=O,H,G:bR(Q),G:bR(m);
                                    T[J]=G:bR(_H(V,7)+G:aR(405149901,4294967295)+(G:aR(3889817395,Y)+G:aR(3889817395,(kH(Y)))));
                                    J,T,V,Y=t,H,G:bR(D),G:bR(h);
                                    J[T]=G:bR(_H(V,50)+G:aR(1549320581,4294967295)+(G:aR(2745646715,Y)+G:aR(2745646715,(kH(Y)))));
                                    H-=1;
                                else
                                    C[w[H]]=C[Z[H]]..L[H];
                                end;elseif M>=78 then
                                if M>=82 then
                                    if M>=84 then
                                        if M==85 then
                                            C[O[H]]={};
                                        else
                                            C[w[H]]=Z[H];
                                        end;elseif M~=83 then
                                        local V,Y=c,Z[H];
                                        if V then
                                            local T=V[Y];
                                            if T then
                                                T[5]=T;
                                                T[7]=C[Y];
                                                T[4]=7;
                                                V[Y]=nil;
                                            end;
                                        end;
                                    else
                                        C[O[H]]=C[Z[H]][K[H]];
                                    end;elseif M>=80 then
                                    if M~=81 then
                                        C[w[H]]=C[O[H]]<Z[H];
                                    else
                                        C[Z[H]]=u[L[H]];
                                    end;elseif M==79 then
                                    C[Z[H]]=C[w[H]](C[O[H]]);
                                else
                                    C[O[H]]=C[Z[H]]/w[H];
                                end;elseif M<74 then
                                if M>=72 then
                                    if M==73 then
                                        C[Z[H]](K[H],C[O[H]]);
                                    else
                                        local V,Y=c,Z[H];
                                        if V then
                                            local T=V[Y];
                                            if T then
                                                T[5]=T;
                                                T[7]=C[Y];
                                                T[4]=7;
                                                V[Y]=nil;
                                            end;
                                        end;
                                        Y,V=c,Z[H+1];
                                        if Y then
                                            local T=Y[V];
                                            if T then
                                                T[5]=T;
                                                T[7]=C[V];
                                                T[4]=7;
                                                Y[V]=nil;
                                            end;
                                        end;
                                        V,Y=c,Z[H+2];
                                        if V then
                                            local T=V[Y];
                                            if T then
                                                T[5]=T;
                                                T[7]=C[Y];
                                                T[4]=7;
                                                V[Y]=nil;
                                            end;
                                        end;
                                        H+=2;
                                    end;
                                else
                                    C[Z[H]]=C[w[H]]+L[H];
                                end;elseif M<76 then
                                if M==75 then
                                    C[Z[H]]=C[w[H]][C[O[H]]];
                                else
                                    C[O[H]]=C[Z[H]]~=C[w[H]];
                                end;elseif M~=77 then
                                local M=O[H];
                                C[M],C[Z[H]]=C[w[H]]();
                            else
                                o,Q,h=O[H],w[H],Z[H];
                                m=o+Q;
                                s=C[m];
                                D=s[F];
                                v=Q+D-1;
                                s[F]=v;
                                GH(s,1,D,Q,s);
                                GH(C,o+1,m-1,1,s);
                                C[o]=g(C[o](r(s,1,s[F])));
                            end;
                            H+=1;
                        end;
                    end;
                    if x==156 then
                        while true do
                            local M=t[H];
                            if M<56 then
                                if M<28 then
                                    if M>=14 then
                                        if M>=21 then
                                            if M>=24 then
                                                if M<26 then
                                                    if M==25 then
                                                        C[O[H]]=C[w[H]]+C[Z[H]];
                                                    else
                                                        C[O[H]]=C[Z[H]][K[H]];
                                                    end;elseif M~=27 then
                                                    o,Q,h=Z[H],w[H],O[H];
                                                    m,s,D=o+h-1,o+Q,g(C[o](r(C,o+1,o+Q)));
                                                    GH(D,1,h,o,C);
                                                else
                                                    o=W[O[H]];
                                                    C[Z[H]]=o[5][o[4]];
                                                end;elseif M<22 then
                                                C[Z[H]][L[H]]=C[w[H]];elseif M==23 then
                                                local V=c;
                                                if V then
                                                    for Y in a,V,nil do
                                                        if V then
                                                            local T=V[Y];
                                                            if T then
                                                                T[5]=T;
                                                                T[7]=C[Y];
                                                                T[4]=7;
                                                                V[Y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return I,I,w[H],g(C[Z[H]],C[O[H]]);
                                            else
                                                o,Q,h=w[H],O[H],Z[H];
                                                m=h<2097152 and 7 or 14;
                                                s,D=WH(h,yH(1,m)-1),wH(h,m);
                                                local V,Y,T=Z,H,G:bR(s);
                                                V[Y]=G:bR(_H(T,70)+G:aR(1192471466,4294967295)+(G:aR(3102495830,T)+G:aR(3102495830,(kH(T)))));
                                                Y,V,T=w,H,G:bR(o);
                                                Y[V]=G:bR(G:aR(278460419,T)+G:aR(278460419,92)+(G:aR(3738046458,(pH(T,92)))+G:aR(278460420,(_H(T,92)))));
                                                local Y,T,J,U=O,H,G:bR(Q),G:bR(m);
                                                Y[T]=G:bR(_H(J,114)+G:aR(42356548,4294967295)+(G:aR(4252610748,U)+G:aR(4252610748,(kH(U)))));
                                                U,Y,V=t,H,G:bR(D);
                                                U[Y]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,V)+(G:aR(2147483648,94)+G:aR(2147483647,(kH((_H(V,94)))))));
                                                H-=1;
                                            end;elseif M>=17 then
                                            if M>=19 then
                                                if M==20 then
                                                    o=w[H];
                                                    Q,h,m=C[o],C[o+1],C[o+2];
                                                    C[o]=Q(h,m);
                                                else
                                                    o,Q,h=Z[H],w[H],O[H];
                                                    m=o+Q;
                                                    s=C[m];
                                                    D=s.n;
                                                    v=Q+D-1;
                                                    s[F]=v;
                                                    GH(s,1,D,Q,s);
                                                    GH(C,o+1,m-1,1,s);
                                                    C[o]=g(C[o](r(s,1,s[F])));
                                                end;elseif M~=18 then
                                                C[w[H]]=C[Z[H]]*O[H];
                                            else
                                                C[w[H]][C[O[H]]]=C[Z[H]];
                                            end;elseif M>=15 then
                                            if M~=16 then
                                                local V=c;
                                                if V then
                                                    for Y in a,V,nil do
                                                        if V then
                                                            local T=V[Y];
                                                            if T then
                                                                T[5]=T;
                                                                T[7]=C[Y];
                                                                T[4]=7;
                                                                V[Y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return false,j;
                                            else
                                                local V,Y,T=y,Z[H],w[H];
                                                local y=V[V[1]];
                                                V=y[6];
                                                local J=_H(V[Y],517261857);
                                                V[Y]=J;
                                                Y,V=y[5],J+1;
                                                J=QH(Y,V);
                                                local U,d;
                                                if J<128 then
                                                    U,d=J,V+1;
                                                else
                                                    y=QH(Y,V+1);
                                                    if y<128 then
                                                        U,d=(J-128)*128+y,V+2;
                                                    else
                                                        local E=QH(Y,V+2);
                                                        if E<128 then
                                                            U,d=J-128+(y-128)*16384+E*128,V+3;
                                                        else
                                                            local n=QH(Y,V+3);
                                                            U,d=(J-128)*2097152+(y-128)*128+(E-128)+n%128*16384+(n-n%128)*2097152,V+4;
                                                        end;
                                                    end;
                                                end;
                                                for y=d,d+U-1,1 do
                                                    oH(Y,y,(_H(QH(Y,y),T)));
                                                end;
                                                Z[H],w[H],O[H],t[H]=166,99,218,62;
                                            end;
                                        else
                                            C[Z[H]]=C[w[H]]>O[H];
                                        end;elseif M>=7 then
                                        if M>=10 then
                                            if M>=12 then
                                                if M==13 then
                                                    C[Z[H]]=C[w[H]]==O[H];
                                                else
                                                    local y=c;
                                                    if y then
                                                        for V in a,y,nil do
                                                            if y then
                                                                local Y=y[V];
                                                                if Y then
                                                                    Y[5]=Y;
                                                                    Y[7]=C[V];
                                                                    Y[4]=7;
                                                                    y[V]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return I,I,w[H],g(L[H],C[Z[H]]);
                                                end;elseif M~=11 then
                                                C[O[H]]=C[w[H]]/Z[H];
                                            else
                                                o=W[w[H]];
                                                o[5][o[4]][R[H]]=L[H];
                                            end;elseif M>=8 then
                                            if M==9 then
                                                C[O[H]](C[Z[H]],K[H]);
                                            else
                                                local y,V=C[Z[H]],C[O[H]];
                                                if y==V then
                                                    H=w[H];
                                                end;
                                            end;
                                        else
                                            local y,V=c,Z[H];
                                            if y then
                                                local Y=y[V];
                                                if Y then
                                                    Y[5]=Y;
                                                    Y[7]=C[V];
                                                    Y[4]=7;
                                                    y[V]=nil;
                                                end;
                                            end;
                                            V,y=c,Z[H+1];
                                            if V then
                                                local Y=V[y];
                                                if Y then
                                                    Y[5]=Y;
                                                    Y[7]=C[y];
                                                    Y[4]=7;
                                                    V[y]=nil;
                                                end;
                                            end;
                                            V,y=c,Z[H+2];
                                            if V then
                                                local Y=V[y];
                                                if Y then
                                                    Y[5]=Y;
                                                    Y[7]=C[y];
                                                    Y[4]=7;
                                                    V[y]=nil;
                                                end;
                                            end;
                                            V,y=c,Z[H+3];
                                            if V then
                                                local Y=V[y];
                                                if Y then
                                                    Y[5]=Y;
                                                    Y[7]=C[y];
                                                    Y[4]=7;
                                                    V[y]=nil;
                                                end;
                                            end;
                                            H+=3;
                                        end;elseif M<3 then
                                        if M>=1 then
                                            if M~=2 then
                                                W[Z[H]][L[H]]=K[H];
                                            else
                                                C[w[H]](C[Z[H]],r(C[O[H]],1,C[O[H]][F]));
                                            end;
                                        else
                                            C[w[H]]=C[O[H]](r(C[Z[H]],1,C[Z[H]].n));
                                        end;elseif M<5 then
                                        if M~=4 then
                                            C[w[H]]=C[Z[H]](L[H]);
                                        else
                                            local y=c;
                                            if y then
                                                for V in a,y,nil do
                                                    if y then
                                                        local Y=y[V];
                                                        if Y then
                                                            Y[5]=Y;
                                                            Y[7]=C[V];
                                                            Y[4]=7;
                                                            y[V]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return j,I,g(C[O[H]],R[H]);
                                        end;elseif M==6 then
                                        local y=c;
                                        if y then
                                            for V in a,y,nil do
                                                if y then
                                                    local Y=y[V];
                                                    if Y then
                                                        Y[5]=Y;
                                                        Y[7]=C[V];
                                                        Y[4]=7;
                                                        y[V]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return j,true,g(L[H]);
                                    else
                                        C[w[H]]=C[O[H]]-R[H];
                                    end;elseif M<42 then
                                    if M<35 then
                                        if M>=31 then
                                            if M>=33 then
                                                if M==34 then
                                                    local y,V=c,Z[H];
                                                    if y then
                                                        local Y=y[V];
                                                        if Y then
                                                            Y[5]=Y;
                                                            Y[7]=C[V];
                                                            Y[4]=7;
                                                            y[V]=nil;
                                                        end;
                                                    end;
                                                else
                                                    C[Z[H]]=W[O[H]][K[H]];
                                                end;elseif M==32 then
                                                H=if C[Z[H]]then O[H]else w[H];
                                            else
                                                o,Q,h=O[H],w[H],Z[H];
                                                m=Q<2097152 and 7 or 14;
                                                s,D=WH(Q,yH(1,m)-1),wH(Q,m);
                                                local y,V,Y,T=Z,H,G:bR(h),G:bR(m);
                                                y[V]=G:bR(_H(Y,20)+G:aR(2029726435,4294967295)+(G:aR(2265240861,T)+G:aR(2265240861,(kH(T)))));
                                                V,y,Y=w,H,G:bR(s);
                                                V[y]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,Y)+(G:aR(2147483648,116)+G:aR(2147483647,(kH((_H(Y,116)))))));
                                                y,T,V=O,H,G:bR(o);
                                                y[T]=G:bR(_H(V,40)+G:aR(1681143,4294967295)+(G:aR(4293286153,V)+G:aR(4293286153,(kH(V)))));
                                                T,V,y=t,H,G:bR(D);
                                                T[V]=G:bR(_H(y,76)+G:aR(265791418,4294967295)+(G:aR(4029175878,y)+G:aR(4029175878,(kH(y)))));
                                                H-=1;
                                            end;elseif M<29 then
                                            local y=c;
                                            if y then
                                                for V in a,y,nil do
                                                    if y then
                                                        local Y=y[V];
                                                        if Y then
                                                            Y[5]=Y;
                                                            Y[7]=C[V];
                                                            Y[4]=7;
                                                            y[V]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return j,I,g(R[H],C[O[H]],C[w[H]]);elseif M==30 then
                                            C[O[H]]=C[w[H]]..R[H];
                                        else
                                            C[Z[H]]=C[w[H]]==L[H];
                                        end;elseif M<38 then
                                        if M>=36 then
                                            if M~=37 then
                                                local y,V=C[w[H]],C[Z[H]];
                                                if y<V then
                                                    H=O[H];
                                                end;
                                            else
                                                o,Q,h=w[H],Z[H],O[H];
                                                m,s=o+h-1,o+Q;
                                                D=C[s];
                                                v=D[F];
                                                b=Q+v-1;
                                                D[F]=b;
                                                GH(D,1,v,Q,D);
                                                GH(C,o+1,s-1,1,D);
                                                s=g(C[o](r(D,1,D[F])));
                                                GH(s,1,h,o,C);
                                            end;
                                        else
                                            C[O[H]]=C[w[H]]+R[H];
                                        end;elseif M>=40 then
                                        if M~=41 then
                                            C[Z[H]]=C[O[H]]..C[w[H]];
                                        else
                                            C[O[H]]=not C[Z[H]];
                                        end;elseif M==39 then
                                        C[Z[H]]=L[H]..C[w[H]];
                                    else
                                        local y=c;
                                        if y then
                                            for v in a,y,nil do
                                                if y then
                                                    local b=y[v];
                                                    if b then
                                                        b[5]=b;
                                                        b[7]=C[v];
                                                        b[4]=7;
                                                        y[v]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return j,true,g(C[w[H]]);
                                    end;elseif M>=49 then
                                    if M>=52 then
                                        if M<54 then
                                            if M==53 then
                                                C[Z[H]]=w[H];
                                            else
                                                C[O[H]](R[H],K[H]);
                                            end;elseif M==55 then
                                            local y=c;
                                            if y then
                                                for v in a,y,nil do
                                                    if y then
                                                        local b=y[v];
                                                        if b then
                                                            b[5]=b;
                                                            b[7]=C[v];
                                                            b[4]=7;
                                                            y[v]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return I,I,w[H],g(C[Z[H]]);
                                        else
                                            C[Z[H]]=O[H]+C[w[H]];
                                        end;elseif M<50 then
                                        o,Q,h=O[H],Z[H],w[H];
                                        m,s=C[o],o+Q;
                                        D=C[s];
                                        GH(C,o+1,s-1,h+1,m);
                                        GH(D,1,D[F],h+Q,m);elseif M==51 then
                                        C[O[H]]=g(C[w[H]](C[Z[H]]));
                                    else
                                        local y,v=C[O[H]],K[H];
                                        if y==v then
                                            H=Z[H];
                                        end;
                                    end;elseif M>=45 then
                                    if M<47 then
                                        if M~=46 then
                                            A={[8]=e,[9]=i,[6]=S,[7]=A};
                                            o,Q=w[H],lH(hH);
                                            Q(G,C[o],C[o+1],C[o+2]);
                                            S=Q;
                                            H=Z[H];
                                        else
                                            C[w[H]](C[Z[H]]);
                                        end;elseif M==48 then
                                        C[O[H]]=#C[w[H]];
                                    else
                                        o=W[O[H]];
                                        C[w[H]]=o[5][o[4]][R[H]];
                                    end;elseif M>=43 then
                                    if M~=44 then
                                        C[w[H]](C[O[H]],C[Z[H]]);
                                    else
                                        C[Z[H]]=W[w[H]];
                                    end;
                                else
                                    o,Q,h=Z[H],O[H],w[H];
                                    m=o+Q;
                                    C[o]=g(C[o](r(C,o+1,m)));
                                end;elseif M<84 then
                                if M>=70 then
                                    if M>=77 then
                                        if M<80 then
                                            if M<78 then
                                                C[O[H]](K[H],C[Z[H]]);elseif M~=79 then
                                                A={[8]=e,[9]=i,[6]=S,[7]=A};
                                                o=Z[H];
                                                e=C[o+2]+0;
                                                i=C[o+1]+0;
                                                S=C[o]-e;
                                                H=O[H];
                                            else
                                                C[Z[H]][K[H]]=O[H];
                                            end;elseif M>=82 then
                                            if M==83 then
                                                C[Z[H]]=C[w[H]]==C[O[H]];
                                            else
                                                C[Z[H]]=C[w[H]]();
                                            end;elseif M==81 then
                                            o,Q,h=Z[H],O[H],w[H];
                                            m=o<16384 and 7 or(o<2097152 and 14 or 21);
                                            s,D=WH(o,yH(1,m)-1),wH(o,m);
                                            local y,v,b=Z,H,G:bR(s);
                                            y[v]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,b)+(G:aR(2147483648,59)+G:aR(2147483647,(kH((_H(b,59)))))));
                                            local V,Y,T,J=w,H,G:bR(h),G:bR(o);
                                            V[Y]=G:bR(_H(T,68)+G:aR(50552026,4294967295)+(G:aR(4244415270,J)+G:aR(4244415270,(kH(J)))));
                                            b,Y,T=O,H,G:bR(Q);
                                            b[Y]=G:bR(G:aR(1585012702,T)+G:aR(1585012702,7)+(G:aR(1124941892,(WH(7,T)))+G:aR(2709954595,(_H(T,7)))));
                                            b,J,y,v=t,H,G:bR(D),G:bR(h);
                                            b[J]=G:bR(_H(y,45)+G:aR(114367813,4294967295)+(G:aR(4180599483,v)+G:aR(4180599483,(kH(v)))));
                                            H-=1;
                                        else
                                            C[w[H]]=C[O[H]]<C[Z[H]];
                                        end;elseif M>=73 then
                                        if M>=75 then
                                            if M==76 then
                                                C[Z[H]]=C[w[H]];
                                            else
                                                o,Q=w[H],C[Z[H]];
                                                C[o+1]=Q;
                                                C[o]=Q[L[H]];
                                            end;elseif M==74 then
                                            C[Z[H]][L[H]]=K[H];
                                        else
                                            o,Q=w[H],O[H];
                                            h=o+Q;
                                            m=C[h];
                                            s=m[F];
                                            local y=c;
                                            if y then
                                                for v in a,y,nil do
                                                    if y then
                                                        local b=y[v];
                                                        if b then
                                                            b[5]=b;
                                                            b[7]=C[v];
                                                            b[4]=7;
                                                            y[v]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            m[F]=Q+s-1;
                                            GH(m,1,s,Q,m);
                                            GH(C,o+1,h-1,1,m);
                                            return I,I,o,m;
                                        end;elseif M<71 then
                                        C[Z[H]]=C[w[H]]~=C[O[H]];elseif M==72 then
                                        local y,v=C[O[H]],w[H];
                                        if y~=v then
                                            H=Z[H];
                                        end;
                                    else
                                        C[w[H]]=C[Z[H]]*C[O[H]];
                                    end;elseif M<63 then
                                    if M>=59 then
                                        if M>=61 then
                                            if not(M==62)then
                                                o=O[H]+1;
                                                for y=1,Z[H],1 do
                                                    Q=WH(_H(w[H],y),127);
                                                    Z[o]=_H(Z[o],Q);
                                                    w[o]=_H(w[o],Q);
                                                    O[o]=_H(O[o],Q);
                                                    t[o]=_H(t[o],Q);
                                                    o+=1;
                                                end;
                                                t[H]=62;
                                            end;elseif M==60 then
                                            H=C[Z[H]];
                                        else
                                            o=R[H];
                                            local y,v,b=L[H],W,c;
                                            local V=y and#y/2 or 0;
                                            local Y,T=V>0 and{};
                                            if Y then
                                                T=b;
                                                for J=1,V,1 do
                                                    local V=(J-1)*2;
                                                    local U,d=y[V+1],y[V+2];
                                                    if U==3 then
                                                        T=if not T then{}else T;
                                                        local y,V=T[d];
                                                        if not y then
                                                            y={[4]=d,[5]=C};
                                                            T[d]=y;
                                                            V=y;
                                                        else
                                                            V=y;
                                                        end;
                                                        Y[J]=V;elseif U==1 then
                                                        Y[J]=C[d];elseif U==2 then
                                                        Y[J]={[5]=C,[4]=d};elseif U==0 then
                                                        Y[J]=v[d];
                                                    end;
                                                end;
                                            else
                                                T=b;
                                            end;
                                            c=T;
                                            h=G[o[o[3]]](G,o,Y);
                                            PH(h,u);
                                            C[w[H]]=h;
                                            Q=Y;
                                        end;elseif M>=57 then
                                        if M==58 then
                                            W[Z[H]][K[H]]=C[O[H]];
                                        else
                                            C[Z[H]]=C[w[H]]*L[H];
                                        end;
                                    else
                                        C[w[H]]={};
                                    end;elseif M>=66 then
                                    if M<68 then
                                        if M~=67 then
                                            local y,v=C[Z[H]],K[H];
                                            if y~=v then
                                                H=O[H];
                                            end;
                                        else
                                            local y=c;
                                            if y then
                                                for v in a,y,nil do
                                                    if y then
                                                        local b=y[v];
                                                        if b then
                                                            b[5]=b;
                                                            b[7]=C[v];
                                                            b[4]=7;
                                                            y[v]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return I,I,O[H],C[Z[H]];
                                        end;elseif M~=69 then
                                        o=Z[H];
                                        Q,h,m,s=C[o],C[o+1],C[o+2],C[o+3];
                                        C[o]=Q(h,m,s);
                                    else
                                        S+=e;
                                        o=if e<=0 then S>=i else S<=i;
                                        if o then
                                            C[w[H]]=S;
                                            H=Z[H];
                                        end;
                                    end;elseif M>=64 then
                                    if M==65 then
                                        S=A[6];
                                        i=A[9];
                                        e=A[8];
                                        A=A[7];
                                    else
                                        C[w[H]]=C[Z[H]](C[O[H]]);
                                    end;
                                else
                                    H=Z[H];
                                end;elseif M>=98 then
                                if M<105 then
                                    if M<101 then
                                        if M>=99 then
                                            if M~=100 then
                                                o,Q,h=O[H],Z[H],w[H];
                                                m=o<2097152 and 7 or 14;
                                                s,D=WH(o,yH(1,m)-1),wH(o,m);
                                                local y,v,b,V=Z,H,H,G:bR(Q);
                                                local Y=G:bR(b);
                                                y[v]=G:bR(_H(V,69)+G:aR(1671738637,4294967295)+(G:aR(2623228659,Y)+G:aR(2623228659,(kH(Y)))));
                                                v,Y,V=w,H,G:bR(h);
                                                v[Y]=G:bR(G:aR(479683707,4294967295)+G:aR(3815283590,V)+(G:aR(2147483648,98)+(G:aR(2147483647,(kH((_H(V,98)))))+G:aR(1667799942,(kH(V))))));
                                                Y,v,y=O,H,G:bR(s);
                                                Y[v]=G:bR(_H(y,3)+G:aR(896735553,4294967295)+(G:aR(3398231743,y)+G:aR(3398231743,(kH(y)))));
                                                b,y,v,Y=t,H,G:bR(D),G:bR(s);
                                                b[y]=G:bR(_H(v,123)+G:aR(784523509,4294967295)+(G:aR(3510443787,Y)+G:aR(3510443787,(kH(Y)))));
                                                H-=1;
                                            else
                                                C[w[H]]=C[Z[H]][C[O[H]]];
                                            end;
                                        else
                                            o,Q,h=w[H],O[H],Z[H];
                                            m=C[o];
                                            GH(C,o+1,o+Q,h+1,m);
                                        end;elseif M>=103 then
                                        if M~=104 then
                                            o=w[H];
                                            h=o+O[H];
                                            local y=c;
                                            if y then
                                                for v in a,y,nil do
                                                    if y then
                                                        local b=y[v];
                                                        if b then
                                                            b[5]=b;
                                                            b[7]=C[v];
                                                            b[4]=7;
                                                            y[v]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return I,j,o,h;
                                        else
                                            o=W[O[H]];
                                            o[5][o[4]]=K[H];
                                        end;elseif M==102 then
                                        C[Z[H]][C[w[H]]]=L[H];
                                    else
                                        C[w[H]]=C[O[H]]/C[Z[H]];
                                    end;elseif M<108 then
                                    if M>=106 then
                                        if M~=107 then
                                            C[Z[H]]=u[L[H]];
                                        else
                                            local y=c;
                                            if y then
                                                for v in a,y,nil do
                                                    if y then
                                                        local b=y[v];
                                                        if b then
                                                            b[5]=b;
                                                            b[7]=C[v];
                                                            b[4]=7;
                                                            y[v]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return j,true,g(C[w[H]],C[O[H]]);
                                        end;
                                    else
                                        o=W[w[H]];
                                        o[5][o[4]][L[H]]=C[Z[H]];
                                    end;elseif M<110 then
                                    if M~=109 then
                                        C[Z[H]]();
                                    else
                                        C[O[H]]=C[w[H]]+Z[H];
                                    end;elseif M==111 then
                                    o,Q,h,m=Z[H],S();
                                    if Q then
                                        C[o+1]=h;
                                        C[o+2]=m;
                                        H=O[H];
                                    end;
                                else
                                    o,Q,h=O[H],w[H],Z[H];
                                    m=Q<16384 and 7 or(Q<2097152 and 14 or 21);
                                    s,D=WH(Q,yH(1,m)-1),wH(Q,m);
                                    local y,v,b=Z,H,G:bR(h);
                                    y[v]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,b)+(G:aR(2147483648,119)+G:aR(2147483647,(kH((_H(b,119)))))));
                                    local b,V,Y,T=w,H,G:bR(s),G:bR(D);
                                    b[V]=G:bR(_H(Y,0)+G:aR(541180327,4294967295)+(G:aR(3753786969,T)+G:aR(3753786969,(kH(T)))));
                                    T,V,v=O,H,G:bR(o);
                                    T[V]=G:bR(G:aR(542375456,v)+G:aR(542375456,83)+(G:aR(3210216384,(WH(v,83)))+G:aR(3752591841,(_H(v,83)))));
                                    V,v,y=t,H,G:bR(D);
                                    V[v]=G:bR(G:aR(2147483649,4294967295)+G:aR(2147483648,y)+(G:aR(2147483648,123)+G:aR(2147483647,(kH((_H(y,123)))))));
                                    H-=1;
                                end;elseif M<91 then
                                if M<87 then
                                    if M<85 then
                                        local y=c;
                                        if y then
                                            for v in a,y,nil do
                                                if y then
                                                    local b=y[v];
                                                    if b then
                                                        b[5]=b;
                                                        b[7]=C[v];
                                                        b[4]=7;
                                                        y[v]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return I,I,w[H],g(L[H],r(C[Z[H]],1,C[Z[H]][F]));elseif M==86 then
                                        C[O[H]](R[H]);
                                    else
                                        C[w[H]]=C[Z[H]]>C[O[H]];
                                    end;elseif M<89 then
                                    if M~=88 then
                                        C[O[H]]=C[w[H]]~=R[H];
                                    else
                                        o=W[O[H]];
                                        o[5][o[4]]=C[w[H]];
                                    end;elseif M==90 then
                                    C[w[H]](L[H],r(C[Z[H]],1,C[Z[H]][F]));
                                else
                                    C[O[H]]=R[H];
                                end;elseif M>=94 then
                                if M>=96 then
                                    if M==97 then
                                        local y,W=c,Z[H];
                                        if y then
                                            local v=y[W];
                                            if v then
                                                v[5]=v;
                                                v[7]=C[W];
                                                v[4]=7;
                                                y[W]=nil;
                                            end;
                                        end;
                                        y,W=c,Z[H+1];
                                        if y then
                                            local v=y[W];
                                            if v then
                                                v[5]=v;
                                                v[7]=C[W];
                                                v[4]=7;
                                                y[W]=nil;
                                            end;
                                        end;
                                        y,W=c,Z[H+2];
                                        if y then
                                            local v=y[W];
                                            if v then
                                                v[5]=v;
                                                v[7]=C[W];
                                                v[4]=7;
                                                y[W]=nil;
                                            end;
                                        end;
                                        H+=2;
                                    else
                                        C[Z[H]]=C[w[H]]-C[O[H]];
                                    end;elseif M~=95 then
                                    C[O[H]]=C[Z[H]]-w[H];
                                else
                                    C[Z[H]]=C[O[H]]/K[H];
                                end;elseif M>=92 then
                                if M==93 then
                                    o,Q,h=O[H],w[H],Z[H];
                                    m=o<16384 and 7 or(o<2097152 and 14 or 21);
                                    s,D=WH(o,yH(1,m)-1),wH(o,m);
                                    Z[H]=G:bR(_H(G:bR(h),49)+G:aR(262252537,4294967295)+(G:aR(4032714759,49)+G:aR(4032714759,(kH(49)))));
                                    local y,W,m,o=w,H,G:bR(Q),G:bR(h);
                                    y[W]=G:bR(_H(m,19)+G:aR(655755414,4294967295)+(G:aR(3639211882,o)+G:aR(3639211882,(kH(o)))));
                                    W,m,y,o=O,H,G:bR(s),G:bR(D);
                                    W[m]=G:bR(_H(y,59)+G:aR(387684224,4294967295)+(G:aR(3907283072,o)+G:aR(3907283072,(kH(o)))));
                                    t[H]=G:bR(_H(G:bR(D),101)+G:aR(357199276,4294967295)+(G:aR(3937768020,101)+G:aR(3937768020,(kH(101)))));
                                    H-=1;
                                else
                                    local y,W=c,Z[H];
                                    if y then
                                        local h=y[W];
                                        if h then
                                            h[5]=h;
                                            h[7]=C[W];
                                            h[4]=7;
                                            y[W]=nil;
                                        end;
                                    end;
                                    y,W=c,Z[H+1];
                                    if y then
                                        local h=y[W];
                                        if h then
                                            h[5]=h;
                                            h[7]=C[W];
                                            h[4]=7;
                                            y[W]=nil;
                                        end;
                                    end;
                                    y,W=c,Z[H+2];
                                    if y then
                                        local h=y[W];
                                        if h then
                                            h[5]=h;
                                            h[7]=C[W];
                                            h[4]=7;
                                            y[W]=nil;
                                        end;
                                    end;
                                    y,W=c,Z[H+3];
                                    if y then
                                        local h=y[W];
                                        if h then
                                            h[5]=h;
                                            h[7]=C[W];
                                            h[4]=7;
                                            y[W]=nil;
                                        end;
                                    end;
                                    y,W=c,Z[H+4];
                                    if y then
                                        local h=y[W];
                                        if h then
                                            h[5]=h;
                                            h[7]=C[W];
                                            h[4]=7;
                                            y[W]=nil;
                                        end;
                                    end;
                                    H+=4;
                                end;
                            else
                                local y=C[w[H]]<=C[O[H]];
                                if not y then
                                    H=Z[H];
                                end;
                            end;
                            H+=1;
                        end;
                    end;
                end,...);
                if _ then
                    if k then
                        if p then
                            return C[l](r(P,1,P[F]));
                        else
                            return C[l](r(C,l+1,P));
                        end;elseif l then
                        if p then
                            return r(l,1,l[F]);
                        else
                            return r(C,l,P);
                        end;
                    end;
                else
                    local y,W=c,C;
                    if y then
                        for w in a,y,nil do
                            if y then
                                local _=y[w];
                                if _ then
                                    _[5]=_;
                                    _[7]=W[w];
                                    _[4]=7;
                                    y[w]=nil;
                                end;
                            end;
                        end;
                    end;
                    X(G,k,H,f);
                end;
            end;
        end;
    end;
end,GI=function(G,y,W,w,_,k,p,l)
    if y<=156 then
        local y,h,P,m=G[115](W,w+3),(_-128)*2097152,128*(p-128),l-128;
        local G,p=16384*(y%128),2097152*(y-y%128);
        y=P+h+p+(m+G);
        return 97,4+w,y,W;
    else
        local G,y,p=k[5],k[3],k[2];
        local l,h=G+y,y<=0;
        local G,P,m=not h,l>=p,l<=p;
        y=h and P or G and m;
        k[5]=l;
        if y then
            return 212,w,_,l;
        else
            return 216,w,_,W;
        end;
    end;
end,_k=function(G,y,W,w,_,k,p,l,h)
    if p<=313 then
        if p<=312 then
            local P=_+1;
            return 318,w[1],w[2],k,P,h;
        else
            local P,m,Q,o=G[115](W,_+3),(h-128)*2097152,(l-128)*128,y-128;
            local G=16384*(P%128);
            local W,D=(P-P%128)*2097152+(o+m)+(G+Q),_+4;
            return 64,w[1],w[2],k,D,W;
        end;elseif p<=314 then
        local G=1+_;
        return 47,w[1],w[2],k,G,h;elseif p<=315 then
        local G,W=h-128,16384*(l-128);
        local p,l=y*128+(W+G),k+3;
        return 197,w[1],w[2],l,_,p;
    else
        local G=1+_;
        return 163,w[1],w[2],k,G,h;
    end;
end,[124]=buffer.writef64,QR=function(G,y,W,w,_,k,p,l,h,P,m,Q,o,D)
    if Q<=104 then
        local s=y%_;
        G[123](l,w,(G[5](G[115](o,m+w),h,s)));
        local v,b=9,(p*s+k)%256;
        G[123](l,v,(G[5](h,b,(G[115](o,m+v)))));
        return 78,P,m,10,(k+b*p)%256,G[123],G[115];elseif Q<=105 then
        local k,l=G[33](m*2),1+0;
        local G=1-l;
        return 177,{l,P,m+0,nil,G},k,w,y,_,W;
    else
        local G=P[2];
        h[D]=p;
        return 213,G,m,w,y,_,W;
    end;
end,[109]=function(G,G,G)
    return function()
        local y,W,w=3;
        while true do
            if y<=4 then
                if y<=1 then
                    if y<=0 then
                        G[1][5][G[1][4]]=W%w;
                        G[1][5][G[1][4]]=(485791*G[1][5][G[1][4]]+221730287)%268435456;
                        G[1][5][G[1][4]]=(420971*G[1][5][G[1][4]]+133032239)%268435456;
                        G[1][5][G[1][4]]=(736239*G[1][5][G[1][4]]+237138979)%268435456;
                        y,W=8,505797*G[1][5][G[1][4]]+87898877;
                    else
                        G[1][5][G[1][4]]=(W+173715835)%268435456;
                        G[1][5][G[1][4]]=(28241*G[1][5][G[1][4]]+141481621)%268435456;
                        G[1][5][G[1][4]]=(143201*G[1][5][G[1][4]]+15589177)%268435456;
                        G[1][5][G[1][4]]=(102261*G[1][5][G[1][4]]+84698081)%268435456;
                        y,W,w=7,318287,G[1][5][G[1][4]];
                    end;elseif y<=2 then
                    G[1][5][G[1][4]]=W;
                    G[1][5][G[1][4]]=(752489*G[1][5][G[1][4]]+153137295)%268435456;
                    G[1][5][G[1][4]]=(118547*G[1][5][G[1][4]]+111796611)%268435456;
                    G[1][5][G[1][4]]=(336603*G[1][5][G[1][4]]+238418619)%268435456;
                    y,W,w=0,45827*G[1][5][G[1][4]]+88567011,268435456;elseif y<=3 then
                    G[1][5][G[1][4]]=(1019537*G[1][5][G[1][4]]+56771099)%268435456;
                    G[1][5][G[1][4]]=(628699*G[1][5][G[1][4]]+110333287)%268435456;
                    G[1][5][G[1][4]]=(140145*G[1][5][G[1][4]]+263165481)%268435456;
                    G[1][5][G[1][4]],y=(516905*G[1][5][G[1][4]]+20474559)%268435456,9;
                else
                    G[1][5][G[1][4]]=(W*G[1][5][G[1][4]]+68740573)%268435456;
                    G[1][5][G[1][4]]=(875401*G[1][5][G[1][4]]+195881241)%268435456;
                    G[1][5][G[1][4]]=(613733*G[1][5][G[1][4]]+154430655)%268435456;
                    G[1][5][G[1][4]],y=(1023665*G[1][5][G[1][4]]+74863065)%268435456,5;
                end;elseif y<=6 then
                if y<=5 then
                    return;
                else
                    G[1][5][G[1][4]]=(W+w)%268435456;
                    G[1][5][G[1][4]]=(349539*G[1][5][G[1][4]]+137061519)%268435456;
                    G[1][5][G[1][4]]=(396901*G[1][5][G[1][4]]+144808253)%268435456;
                    G[1][5][G[1][4]]=(658421*G[1][5][G[1][4]]+261384453)%268435456;
                    y,W=1,561057*G[1][5][G[1][4]];
                end;elseif y<=7 then
                G[1][5][G[1][4]]=(W*w+267288159)%268435456;
                G[1][5][G[1][4]]=(309857*G[1][5][G[1][4]]+85584525)%268435456;
                G[1][5][G[1][4]]=(318401*G[1][5][G[1][4]]+254455973)%268435456;
                G[1][5][G[1][4]],y,W=(688359*G[1][5][G[1][4]]+68742951)%268435456,4,988963;elseif y<=8 then
                G[1][5][G[1][4]]=W%268435456;
                G[1][5][G[1][4]]=(253591*G[1][5][G[1][4]]+31930829)%268435456;
                G[1][5][G[1][4]]=(712491*G[1][5][G[1][4]]+135816865)%268435456;
                G[1][5][G[1][4]]=(381971*G[1][5][G[1][4]]+40597515)%268435456;
                y,W,w=6,954787*G[1][5][G[1][4]],120409811;
            else
                G[1][5][G[1][4]]=(457217*G[1][5][G[1][4]]+33164321)%268435456;
                G[1][5][G[1][4]]=(56139*G[1][5][G[1][4]]+130603577)%268435456;
                G[1][5][G[1][4]]=(309877*G[1][5][G[1][4]]+21708609)%268435456;
                y,W=2,(987027*G[1][5][G[1][4]]+249585487)%268435456;
            end;
        end;
    end;
end,uI=function(G,y,W,w,_,k,p,l,h,P,m,Q,o,D)
    if o<=164 then
        return 105,(h-128)*128+_,2,m,l,Q,w,p,k,D,y,P,W;elseif o<=165 then
        local o=l+Q;
        local s=G[115](_,o);
        if not(128<=s)then
            return 64,h,o,m,s,Q,w,p,k,D,y,P,W;
        else
            return 115,h,_,m,o,s,w,p,k,D,y,P,W;
        end;
    else
        local y,W,w,k,p,P=_+1,77,129,(h+215)%256,G[3](4),0;
        local _=(k*W+w)%256;
        G[123](p,P,(G[5](215,_,(G[115](Q,P+y)))));
        P=1;
        return 27,y,215,W,l,Q,w,p,P,(w+W*_)%256,G[123],G[115],P+y;
    end;
end,s=function(G,y,W,w,_,k,p,l,h,P,m,Q)
    if p<=93 then
        if p<=92 then
            w[_]=m;
            local o=G[115](Q,l);
            return not not(o>=128)and 49 or 23,h[1],h[2],l,12,o;
        else
            local Q,o=m-128,(k-128)*16384;
            local k,D=128*P+o+Q,l+3;
            return 259,h[1],h[2],D,_,k;
        end;elseif p<=94 then
        local k,P,Q=W[4],W[2],W[3];
        local o,D=k+P,P<=0;
        local k,P,s=not D,o>=Q,o<=Q;
        Q=D and P or k and s;
        W[4]=o;
        if Q then
            return 249,h[1],h[2],l,_,o;
        else
            return 221,h[1],h[2],l,_,m;
        end;elseif p<=95 then
        local W=w[w[9]];
        W[0]=w[w[8]];
        G[92](W,y);
        return 29,h[1],h[2],l,_,m;
    else
        local G=1+l;
        return 208,h[1],h[2],G,_,m;
    end;
end,h=function(G,y,W,w,_,k,p,l)
    if _<=130 then
        local h=G[115](W,2+p);
        return not(128<=h)and 125 or 13,w[1],w[2],k,h;elseif _<=131 then
        local _=G[115](W,p+1);
        return _<128 and 291 or 137,w[1],w[2],k,_;
    else
        local G,W,_=l[4],l[3],l[2];
        local p,h=G+W,W<=0;
        local W,P,m=not h,p>=_,p<=_;
        G=h and P or W and m;
        l[4]=p;
        if G then
            return 43,w[1],w[2],p,y;
        else
            return 58,w[1],w[2],k,y;
        end;
    end;
end,Kk=function(G,y,W,w,_,k,p,l,h,P)
    if _<=262 then
        if _<=261 then
            local m=l+1;
            return 310,w[1],w[2],m,k,y,P;
        else
            local m=G[115](h,l+2);
            return m<128 and 150 or 160,w[1],w[2],l,k,m,P;
        end;elseif _<=263 then
        local m,Q=128*(y-128)+P,2+l;
        return 219,w[1],w[2],Q,k,m,P;elseif _<=264 then
        local _,m=p[4],G[115](h,W);
        return not(128>m)and 34 or 218,w[1],w[2],_,m,y,P;
    else
        local W=G[115](h,2+l);
        return W<128 and 119 or 28,w[1],w[2],l,k,y,W;
    end;
end,tk=function(G,y,W,w,_,k)
    if _<=202 then
        local p=w+1;
        return 110,k[1],k[2],p,W;elseif _<=203 then
        local _=G[115](y,1+w);
        return not not(128<=_)and 193 or 207,k[1],k[2],w,_;
    else
        local w=G[115](y,1);
        return 128>w and 179 or 173,k[1],k[2],w,W;
    end;
end,[23]=(0),gI=function(G,y,W,w,_,k,p)
    if W<=212 then
        local W,l,h=G[94](k,p%_+1,p%_+2),p+1,1+0;
        local G=l-h;
        return 208,{nil,y+0,w,h,G},_,W;
    else
        local G,y,W=w[5],w[3],w[1];
        local k,l=G+y,y<=0;
        local G,h,P=not l,k>=W,k<=W;
        y=l and h or G and P;
        w[5]=k;
        if y then
            return 132,w,k,p;
        else
            return 3,w,_,p;
        end;
    end;
end,S=function(G,...)
    (...)[...]=nil;
end,[72]=bit32.lshift,sR=function(G,y,W,w,_,k,p,l,h,P,m,Q,o,D)
    if y<=79 then
        G[123](h,l,(G[5](Q,D,(G[115](m,o+l)))));
        local y,s=2,(w+D*_)%256;
        G[123](h,y,(G[5](Q,G[115](m,o+y),s)));
        y=3;
        return 26,y,(w+_*s)%256,G[123],G[115],o+y;
    else
        p(h,l,(G[5](D,Q,W)));
        local y,l=4,(k*D+w)%256;
        G[123](h,y,(G[5](Q,G[115](_,y+o),l)));
        y=5;
        local m=(w+k*l)%256;
        G[123](h,y,(G[5](Q,m,(G[115](_,o+y)))));
        return 127,m,6,p,W,P;
    end;
end,_=function(G,y,W,w,_,k,p,l)
    if p<=104 then
        local h=1+W;
        return 195,y[1],y[2],h,_,k;elseif p<=105 then
        local p,h,P,m=G[115](l,3+W),2097152*(_-128),128*(k-128),w-128;
        local w,Q=p%128*16384,2097152*(p-p%128);
        local p,o=h+m+(P+(w+Q)),4+W;
        return 122,y[1],y[2],o,p,k;
    else
        local w=G[115](l,W+1);
        return w<128 and 280 or 148,y[1],y[2],W,_,w;
    end;
end,p=function(G,y,W,w,_,k,p,l,h,P)
    if l<=38 then
        local m=G[115](p,_+2);
        return not(128>m)and 60 or 78,w[1],w[2],h,_,P,m;elseif l<=39 then
        local l,m,Q,o=G[115](p,3),(h-128)*2097152,(_-128)*128,y-128;
        local y,D=16384*(l%128),2097152*(l-l%128);
        l=m+(o+Q)+D+y;
        return 190,w[1],w[2],l,4,P,W;
    else
        local y,l,m,Q=G[115](p,3+_),(P-128)*2097152,(W-128)*128,k-128;
        local G,k=y%128*16384,(y-y%128)*2097152;
        local y,p=m+G+(k+(Q+l)),4+_;
        return 318,w[1],w[2],h,p,y,W;
    end;
end,[41]=coroutine.isyieldable,Uk=function(G,y,W,w,_,k,p,l,h,P,m,Q)
    if l<=325 then
        local o,D=W+(Q-128)*128,w+2;
        return 1,m[1],m[2],D,o;elseif l<=326 then
        local l,o,D,s=G[115](h,3+w),2097152*(Q-128),128*(W-128),k-128;
        local W,k=16384*(l%128),(l-l%128)*2097152;
        local l,v=D+s+k+(o+W),4+w;
        return 89,m[1],m[2],v,l;
    else
        local W,k=G[115](h,w),1+w;
        G[105](P,_+y,W,p);
        return m[1][4]and 274 or 324,m[1],m[2],w,Q;
    end;
end,ZR=function(G,y,W,w,_,k,p,l,h,P,m,Q,o)
    if W<=19 then
        local W=G[115](o,Q+1);
        return not(128>W)and 62 or 201,W,l,_;
    else
        p(h,l,(G[5](w,k)));
        local W,w=7,(o*_+m)%256;
        G[123](h,W,(G[5](w,k,(G[115](P,W+Q)))));
        W=8;
        local _=(m+w*o)%256;
        G[123](h,W,(G[5](G[115](P,Q+W),_,k)));
        return 128,y,9,(o*_+m)%256;
    end;
end,[37]=string.rep,ek=function(G,y,W,w,_,k,p,l,h,P)
    if p<=230 then
        local p=G[115](l,_);
        return not(p>=128)and 238 or 246,y[1],y[2],k,W,P,p;
    else
        y[2]=y[1][6];
        local W,_=y[2][w],y[1][5];
        local w=1+W;
        W=G[115](_,w);
        return not not(W>=128)and 141 or 181,y[1],y[2],_,w,W,h;
    end;
end,ck=function(G,y,W,w,_,k,p,l)
    if y<=236 then
        if y<=235 then
            local h,P=w-128,16384*(k-128);
            local m,Q=l*128+P+h,3+_;
            return 195,p[1],p[2],Q,m,k;
        else
            local l=G[115](W,1+_);
            return not(l>=128)and 162 or 286,p[1],p[2],_,w,l;
        end;elseif y<=237 then
        local l=_+1;
        return 103,p[1],p[2],l,w,k;elseif y<=238 then
        local y=1+_;
        return 268,p[1],p[2],y,w,k;
    else
        local y=G[115](W,_+2);
        return not not(y>=128)and 86 or 55,p[1],p[2],_,w,y;
    end;
end,[58]=bit32.lrotate,xR=function(G,y,W,w,_,k,p,l,h)
    if y<=11 then
        if y<=10 then
            local P,m,Q=l[4],l[5],l[3];
            local o,D=P+m,m<=0;
            local m,s,v=not D,o>=Q,o<=Q;
            P=D and s or m and v;
            l[4]=o;
            if P then
                return 53,k,h,w,o;
            else
                return 167,k,h,w,p;
            end;
        else
            local l=1+h;
            local P=G[115](W,l);
            return not not(128<=P)and 96 or 33,k,l,P,p;
        end;elseif y<=12 then
        return not(51~=_)and 194 or 178,k,h,w,p;
    else
        local G,y=h-128,(w-128)*16384;
        local _=128*W+G+y;
        return 186,3+k,_,w,p;
    end;
end,zk=function(G,y,W,w,_,k,p,l,h)
    if p<=1 then
        if p<=0 then
            local P=G[115](h,k+2);
            return not(P>=128)and 5 or 14,W,k,w,P,l;
        else
            return 28,W,k+1,w,y,l;
        end;elseif p<=2 then
        local p=w-71223;
        local P=G[33](p);
        _[6]=P;
        local _=1+0;
        return 6,{W,1-_,nil,_,p+0},k,P,y,l;
    else
        local _=G[115](h,k+1);
        return not not(128<=_)and 23 or 12,W,k,w,y,_;
    end;
end,ok=function(G,y,W,w,_,k,p,l,h,P,m,Q)
    if _ then
        if p<=184 then
            local _=P+1;
            return 197,k[1],k[2],_,l,w,m;
        else
            local _,o,D,s=G[115](Q,P+3),(l-128)*2097152,(w-128)*128,h-128;
            local h,v=_%128*16384,2097152*(_-_%128);
            local _,b=s+h+D+(o+v),P+4;
            return 309,k[1],k[2],b,_,w,m;
        end;elseif p<=186 then
        local _=G[115](Q,2+W);
        return _<128 and 199 or 31,k[1],k[2],P,l,w,_;elseif p<=187 then
        y[l]=w;
        local _=G[115](Q,W);
        return not(_<128)and 66 or 96,k[1],k[2],P,4,_,m;
    else
        y[l]=w;
        local y=G[115](Q,W);
        return not(y<128)and 196 or 104,k[1],k[2],P,7,y,m;
    end;
end,dk=function(G,y,W,w,_,k,p,l,h,P,m)
    if m<=272 then
        if m<=271 then
            l[_]=k;
            l[l[1]]=p[1];
            local Q,o=G[33](P),G[33](P);
            l[l[14]]=Q;
            l[l[13]]=o;
            o=1+0;
            local D=1-o;
            return 7,{P+0,D,o,nil,h},p[1],p[2],w,Q,W;
        else
            local Q=G[115](y,_+2);
            return 128>Q and 214 or 56,h,p[1],p[2],w,_,Q;
        end;elseif m<=273 then
        local Q,o,D,s=G[115](y,3+_),(w-128)*2097152,128*(P-128),k-128;
        local y,k=Q%128*16384,2097152*(Q-Q%128);
        local P,Q=o+(y+s)+(k+D),_+4;
        return 138,h,p[1],p[2],P,Q,W;elseif m<=274 then
        G[106](l,p[1]);
        return 29,h,p[1],p[2],w,_,W;
    else
        local G=1+_;
        return 118,h,p[1],p[2],w,G,W;
    end;
end,f="n",TR=function(G,y,W,w,_,k,p,l,h,P,m,Q,o,D)
    if w<=52 then
        if w<=51 then
            local s,v,b,M,V,Y=1+h,77,129,(233+k)%256,G[3](4),0;
            local T=(b+v*M)%256;
            G[123](V,Y,(G[5](G[115](o,s+Y),233,T)));
            Y=1;
            return 17,s,233,v,b,V,Y,(b+T*v)%256,G[123],G[115],Y+s;
        else
            local s,v=y-128,16384*(o-128);
            local b=128*p+(s+v);
            return 209,k,h+3,b,p,D,Q,W,P,m,l;
        end;elseif w<=53 then
        local w=(D+k*p)%256;
        G[123](Q,W,(G[5](G[115](_,h+W),w,y)));
        return 10,w,h,y,p,D,Q,W,P,m,l;
    else
        return o==149 and 148 or 126,k,h,y,p,D,Q,W,P,m,l;
    end;
end,vI=function(G,y,W,w,_,k,p,l)
    if l<=228 then
        if l<=227 then
            local h=(W-1)*2;
            k[1+h]=G[77](3,_);
            k[2+h]=G[4](_,2);
            return 177,y,W,_;
        else
            local h,P=W-128,(w-128)*16384;
            local m=h+p*128+P;
            return 72,3+y,m,_;
        end;elseif l<=229 then
        local p=G[115](w,2+k);
        return not(128>p)and 136 or 139,y,W,p;
    else
        local G=w+(W-128)*128;
        return 7,2+y,G,_;
    end;
end,F=function(G,y,W,w,_,k,p,l,h,P)
    if P<=7 then
        local m,Q,o=_[2],_[3],_[1];
        local D,s=m+Q,Q<=0;
        local Q,v,b=not s,D>=o,D<=o;
        m=s and v or Q and b;
        _[2]=D;
        if m then
            return 97,W[1],W[2],y,D,k,w;
        else
            return 210,W[1],W[2],y,p,k,w;
        end;elseif P<=8 then
        local _,P=(k-128)*128+l,y+2;
        return 299,W[1],W[2],P,p,_,w;
    else
        local w=G[115](h,y+2);
        return w<128 and 166 or 112,W[1],W[2],y,p,k,w;
    end;
end,hk="string",[112]=coroutine.status,[113]=Vector3.new,bI=function(G,y,W,w,_,k,p,l)
    if w<=173 then
        local w,h,P,m=G[115](W,3+_),(y-128)*2097152,(k-128)*128,l-128;
        local k,l=16384*(w%128),(w-w%128)*2097152;
        w=P+(k+m+h)+l;
        return 165,W,p,_+4,w;
    else
        local w=1+W;
        local W=G[115](_,w);
        return not(W>=128)and 233 or 159,w,W,_,y;
    end;
end,LI=function(G,y,W,w,_,k,p,l,h,P,m,Q,o)
    if h<=198 then
        if h<=197 then
            return not(252>p)and 100 or 121,m,W,_,l,P,o;
        else
            local D,s,v=w[4],w[3],w[2];
            local b,M=D+s,s<=0;
            local D,V,Y=not M,b>=v,b<=v;
            s=M and V or D and Y;
            w[4]=b;
            if s then
                return 189,m,W,_,l,b,o;
            else
                return 222,m,W,_,l,P,o;
            end;
        end;elseif h<=199 then
        local w=(W-128)*128+y;
        return 149,2+m,w,_,l,P,o;
    else
        P(Q,_,(G[5](W,l,(G[115](p,m+_)))));
        local w,_=2,(k+l*y)%256;
        G[123](Q,w,(G[5](W,_,(G[115](p,w+m)))));
        w=3;
        local l=(_*y+k)%256;
        return 90,m,W,w,l,G[123],(G[5](W,l,(G[115](p,w+m))));
    end;
end,k=function(G,y,W,w,_,k,p,l,h,P,m)
    if p<=150 then
        local Q,o=P-128,16384*(l-128);
        local l,D=128*k+(Q+o),3+y;
        return 327,W,_[1],_[2],m,D,l,w;elseif p<=151 then
        local k,p,l=W[2],W[3],W[5];
        local Q,o=k+p,p<=0;
        local k,p,D=not o,Q>=l,Q<=l;
        l=o and p or k and D;
        W[2]=Q;
        if l then
            return 74,W,_[1],_[2],m,y,P,Q;
        else
            return 30,W,_[1],_[2],m,y,P,w;
        end;
    else
        local k,p=G[33](m),G[33](m);
        h[h[8]]=k;
        h[h[9]]=p;
        p=1+0;
        return 215,{p,nil,1-p,W,m+0},_[1],_[2],k,y,P,w;
    end;
end,DI=function(G,y,W,w,_,k,p)
    if _<=224 then
        local l=G[115](W,2+k);
        return 128>l and 171 or 111,p,l;elseif _<=225 then
        return 9<y and 71 or 231,p,y;
    else
        local W=G[3](k);
        G[52](W,0,w,p,k);
        local G=k+p;
        return 210,W,y;
    end;
end,l=function(G,y,W,w,_,k,p,l,h,P,m,Q,o)
    if W<=108 then
        if W<=107 then
            local D,s=G[33](p),G[33](p);
            k[k[15]]=D;
            k[k[10]]=s;
            s=1+0;
            local v=1-s;
            return 154,{p+0,v,y,nil,s},_[1],_[2],k,h,D,l,m;
        else
            local D,s=m-128,16384*(P-128);
            local v,b=D+128*o+s,3+w;
            return 187,y,_[1],_[2],k,h,b,l,v;
        end;elseif W<=109 then
        local o,D=(m-128)*128+P,2+w;
        return 188,y,_[1],_[2],k,h,D,l,o;elseif W<=110 then
        k[l]=m;
        local W,P=k[6],G[115](Q,w);
        return not not(P>=128)and 98 or 317,y,_[1],_[2],k,h,w,W,P;
    else
        local G,W=h-128,16384*(w-128);
        local h,P=128*p+(W+G),k+3;
        return 301,y,_[1],_[2],P,h,w,l,m;
    end;
end,[123]=buffer.writeu8,[67]=vector.create,[62]=bit32.bnot,jR=function(G,y,W,w,_,k,p,l,h,P,m,Q,o,D)
    if p<=37 then
        if p<=36 then
            return not(138<h)and 46 or 54,m,k,P;
        else
            local s=G[115](k,2+W);
            if s<128 then
                return 169,m,s,P;
            else
                return 160,m,k,s;
            end;
        end;elseif p<=38 then
        local p=k+1;
        return 74,m,k,P;
    else
        w(P,o,(G[5](y,k,(Q(h,D)))));
        local w=1;
        G[123](P,w,(G[5]((l+y*_)%256,k,(G[115](h,m+w)))));
        return 210,G[54](P,W),k,P;
    end;
end,GR=function(G,y,W,w,_,k,p,l)
    if _<=26 then
        if _<=25 then
            return 2,1+p,k,W;
        else
            local h,P=W-128,16384*(l-128);
            local m=h+(y*128+P);
            return 10,3+p,k,m;
        end;elseif _<=27 then
        local y=(W-128)*128+l;
        return 24,p+2,k,y;
    else
        local y=G[115](w,p);
        return not not(128<=y)and 3 or 21,p,5,y;
    end;
end,qR=function(G,y,W,w,_,k,p)
    if p<=29 then
        local p=(k-128)*128+W;
        return 28,y+2,p,_;
    else
        local W=G[115](w,2+y);
        return W<128 and 8 or 9,y,k,W;
    end;
end,o=function(G,y,W)
    local w={[1]=y};
    local _,k,p,l,h,P,m,Q,o,D,s,v,b,M=G:b(w);
    local V,Y=k,p;
    y=w[1];
    local k,T,J,U,d,E,n,N,z,X,i,K,O=w[2],W,l,h,P,m,Q,o,D,s,v,b,M;
    while _ do
        if V<=163 then
            if V<=81 then
                if V<=40 then
                    if V<=19 then
                        if V<=9 then
                            if V<=4 then
                                if V<=1 then
                                    V,Y,y,k,d,E,z,X=G:a(d,w,E,V,U,z,N,X,K,Y,i);
                                    continue;
                                else
                                    V,y,k,E,z,i=G:t(E,z,N,V,i,w,X,U,T);
                                    continue;
                                end;elseif V<=6 then
                                V,y,k,E,X,i=G:W(V,K,N,w,E,X,O,i);
                                continue;
                            else
                                V,y,k,E,n,X,K=G:F(E,w,K,Y,X,n,i,N,V);
                                continue;
                            end;elseif V<=14 then
                            V,y,k,E,z,X=G:n(z,V,i,K,U,w,X,N,E,d);
                            continue;elseif V<=16 then
                            V,y,k,E,X=G:E(V,X,i,E,w);
                            continue;
                        else
                            V,y,k,E,n,X=G:x(n,i,X,w,K,z,N,E,V);
                            continue;
                        end;elseif V<=29 then
                        if V<=24 then
                            V,y,k,E,X=G:L(i,K,N,E,V,w,X);
                            continue;elseif V<=26 then
                            V,y,k,E,n,X=G:e(n,V,X,w,Y,E,z);
                            continue;
                        else
                            m,b,P,p,v,s,o=G:Z(N,X,V,w,E,z,K,i);
                            if m==2 then
                                V,y,k,E,z,K=b,P,p,v,s,o;
                                continue;elseif m==1 then
                                return U;
                            end;
                        end;elseif V<=34 then
                        V,Y,y,k,d,E,z,X,i=G:c(z,V,N,K,i,w,E,Y,X,d);
                        continue;elseif V<=37 then
                        V,y,k,E,z,X,i=G:g(z,V,K,w,N,E,O,X,i);
                        continue;
                    else
                        V,y,k,d,E,X,i=G:p(n,i,w,E,K,N,V,d,X);
                        continue;
                    end;elseif V<=60 then
                    if V<=50 then
                        if V<=45 then
                            V,Y,y,k,d,E,n,X,i=G:J(i,n,X,V,d,N,z,w,Y,E);
                            continue;
                        else
                            V,y,k,E,n,z,X,i=G:j(w,n,E,z,d,V,U,i,X,N);
                            continue;
                        end;elseif V<=55 then
                        V,Y,y,k,E,n,z,i=G:D(N,z,E,n,w,Y,X,V,i);
                        continue;elseif V<=57 then
                        V,y,k,d,E,X=G:v(X,n,z,N,V,w,K,d,E,i);
                        continue;
                    else
                        V,Y,y,k,T,U,d,E,z=G:K(X,z,E,d,V,N,w,U,Y,T,i);
                        continue;
                    end;elseif V<=70 then
                    if V<=65 then
                        V,y,k,d,E,z,X,K=G:T(V,K,E,d,X,i,w,z,U,N);
                        continue;
                    else
                        V,y,k,E,n,X,i=G:d(N,w,V,i,n,E,z,U,X);
                        continue;
                    end;elseif V<=75 then
                    V,y,k,E,z,X,K=G:A(n,i,N,X,K,T,w,d,V,E,J,U,z);
                    continue;
                else
                    V,y,k,d,E,z,i,K=G:i(E,w,i,K,N,n,X,d,z,V);
                    continue;
                end;elseif V<=122 then
                if V<=101 then
                    if V<=91 then
                        if V<=86 then
                            if V<=83 then
                                V,y,k,E,X,i=G:I(i,K,N,w,d,V,X,E);
                                continue;
                            else
                                V,y,k,E,z,K=G:N(z,i,E,K,N,w,X,V);
                                continue;
                            end;
                        else
                            V,y,k,E,z,X=G:H(X,w,d,N,i,z,K,V,E,n);
                            continue;
                        end;elseif V<=96 then
                        V,y,k,E,z,X=G:s(T,Y,U,z,i,V,E,w,K,X,N);
                        continue;
                    else
                        V,y,k,n,z,X,i=G:w(i,U,V,w,d,N,z,n,X,E);
                        continue;
                    end;elseif V<=111 then
                    if V<=106 then
                        if V<=103 then
                            V,y,k,d,z,X=G:B(w,V,d,U,z,E,N,X);
                            continue;
                        else
                            V,y,k,E,n,z=G:_(w,E,X,n,z,V,N);
                            continue;
                        end;
                    else
                        V,Y,y,k,U,d,E,z,X=G:l(Y,V,E,w,U,n,z,d,i,X,N,K);
                        continue;
                    end;elseif V<=116 then
                    V,y,k,E,X=G:m(E,V,i,N,X,w,K);
                    continue;elseif V<=119 then
                    V,y,k,T,E,n,z=G:U(n,z,w,T,J,d,N,X,i,E,U,V);
                    continue;
                else
                    V,y,k,d,E,n,z=G:Q(w,z,V,d,E,N,n,U);
                    continue;
                end;elseif V<=142 then
                if V<=132 then
                    if V<=127 then
                        V,y,k,J,d,E,n,N,z,X,i=G:M(U,N,z,J,n,E,d,i,w,K,X,V);
                        continue;elseif V<=129 then
                        V,y,k,i=G:C(V,E,N,w);
                        continue;
                    else
                        V,y,k,X,K=G:h(K,N,w,V,X,E,Y);
                        continue;
                    end;elseif V<=137 then
                    V,y,k,E,z,X,O=G:y(X,i,O,w,K,n,N,E,V,d,z,U);
                    continue;
                else
                    V,y,k,T,E,n,z,X=G:R(w,E,N,i,J,T,U,X,V,n,z);
                    continue;
                end;elseif V<=152 then
                if V<=147 then
                    if V<=144 then
                        V,y,k,E,n,X=G:z(w,V,z,E,N,n,X);
                        continue;
                    else
                        V,y,k,E,n,z,X,i=G:P(E,n,X,w,z,N,V,i);
                        continue;
                    end;elseif V<=149 then
                    V,y,k,X=G:X(N,E,w,V);
                    continue;
                else
                    V,Y,y,k,d,E,n,i=G:k(E,Y,i,w,X,V,z,U,n,d);
                    continue;
                end;elseif V<=157 then
                V,y,k,d,n,z,X=G:r(z,E,N,U,n,X,w,V,d,i,Y,V<=154);
                continue;elseif V<=160 then
                V,y,k,E,n,X=G:Ok(V,w,N,X,n,J,E,K,U,z,i);
                continue;
            else
                V,y,k,E,n,z,X=G:Sk(N,z,V,n,w,i,E,X);
                continue;
            end;elseif V<=245 then
            if V<=204 then
                if V<=183 then
                    if V<=173 then
                        if V<=168 then
                            V,Y,y,k,E,X,i=G:Yk(N,V,d,K,E,Y,i,X,w);
                            continue;
                        else
                            V,y,k,d,E,n,z=G:Gk(N,d,n,X,V<=170,Y,w,V,E,z);
                            continue;
                        end;elseif V<=178 then
                        if V<=175 then
                            V,y,k,E,X=G:qk(V,w,N,i,X,K,E);
                            continue;
                        else
                            V,y,k,E,z,X,K=G:Vk(K,N,E,i,X,z,w,V);
                            continue;
                        end;
                    else
                        V,y,k,U,d,E,z,X,K=G:uk(z,K,X,V,w,U,E,N,d);
                        continue;
                    end;elseif V<=193 then
                    if V<=188 then
                        V,y,k,d,z,X,K=G:ok(U,E,X,V<=185,w,V,z,i,d,K,N);
                        continue;
                    else
                        V,y,k,E,X,K=G:fk(V,i,K,w,U,X,N,E,d);
                        continue;
                    end;elseif V<=198 then
                    V,y,k,E,n,z,X,i=G:bk(z,N,E,w,U,X,n,V,i);
                    continue;elseif V<=201 then
                    V,y,k,E,z,X=G:ak(i,w,E,V,z,X,N,K);
                    continue;
                else
                    V,y,k,E,i=G:tk(N,i,E,V,w);
                    continue;
                end;elseif V<=224 then
                if V<=214 then
                    if V<=209 then
                        V,Y,y,k,d,E,z,X,i=G:Wk(K,X,d,i,E,V,Y,w,U,z,N);
                        continue;
                    else
                        V,Y,y,k,E,X,i=G:Fk(V,Y,X,K,w,E,N,i);
                        continue;
                    end;elseif V<=219 then
                    if V<=216 then
                        V,y,k,n=G:nk(Y,w,N,V,E,n);
                        continue;
                    else
                        V,y,k,d,n,z,X=G:Ek(X,w,U,d,N,V,E,n,z);
                        continue;
                    end;
                else
                    V,Y,y,k,E,z,X,i=G:xk(w,z,V,O,K,i,U,X,Y,N,E);
                    continue;
                end;elseif V<=234 then
                if V<=229 then
                    V,y,k,d,E,z,X,i=G:Lk(d,w,K,E,z,X,V,i,N);
                    continue;elseif V<=231 then
                    V,y,k,J,U,d,i=G:ek(w,U,T,E,J,V,N,i,d);
                    continue;
                else
                    V,y,k,d,E,z,i=G:Zk(d,X,N,i,z,w,V,E);
                    continue;
                end;elseif V<=239 then
                V,y,k,E,X,i=G:ck(V,N,X,E,i,w,K);
                continue;
            else
                V,y,k,d,E,X,K=G:gk(E,V,K,i,d,z,w,X,N);
                continue;
            end;elseif V<=286 then
            if V<=265 then
                if V<=255 then
                    if V<=250 then
                        V,y,k,d,E,z,i,K=G:pk(n,w,d,N,z,V,E,i,K);
                        continue;elseif V<=252 then
                        V,y,k,d,n,z=G:Jk(z,w,U,E,V,d,N,n);
                        continue;
                    else
                        V,y,k,E,X,K=G:jk(w,X,V,i,K,N,E);
                        continue;
                    end;elseif V<=260 then
                    if V<=257 then
                        V,y,k,E,X=G:Dk(V,E,N,X,w,i,K);
                        continue;
                    else
                        V,Y,y,k,d,E,z=G:vk(n,N,d,E,V,U,X,z,w,Y);
                        continue;
                    end;
                else
                    V,y,k,E,n,X,i=G:Kk(X,d,w,V,n,U,E,N,i);
                    continue;
                end;elseif V<=275 then
                if V<=270 then
                    V,y,k,d,E,n,X,i=G:Tk(n,d,E,z,V,i,X,N,w);
                    continue;
                else
                    V,Y,y,k,d,E,K=G:dk(N,K,d,E,z,w,U,Y,n,V);
                    continue;
                end;elseif V<=280 then
                V,y,k,E,n,z,X,K=G:Ak(i,N,X,w,E,z,n,d,K,V);
                continue;elseif V<=283 then
                V,y,k,U,d,E,z,O=G:ik(O,z,J,n,X,N,U,E,d,i,w,V);
                continue;
            else
                V,y,k,d,E,z,X,K=G:Ik(E,X,z,K,V,i,N,d,w);
                continue;
            end;elseif V<=306 then
            if V<=296 then
                if V<=291 then
                    V,y,k,E,z,X,i,K=G:Nk(V,X,U,E,i,N,K,w,z);
                    continue;
                else
                    V,y,k,d,E,n,z,X=G:Hk(N,d,E,z,U,V,X,w,n);
                    continue;
                end;elseif V<=301 then
                V,Y,y,k,T,d,E,n,N,z,X=G:sk(N,U,T,n,X,Y,V,z,d,E,w);
                continue;
            else
                V,y,k,d,E,n,z,i=G:wk(d,N,O,i,X,K,n,z,V,w,E);
                continue;
            end;elseif V<=316 then
            if V<=311 then
                V,Y,y,k,d,E,n,z,i=G:Bk(V,n,U,z,N,d,w,X,E,i,Y);
                continue;
            else
                V,y,k,d,E,X=G:_k(K,N,w,E,d,V,i,X);
                continue;
            end;elseif V<=321 then
            V,y,k,d,E,n,z,X,i=G:lk(i,V,d,N,w,n,E,X,U,z);
            continue;elseif V<=324 then
            V,y,k,T,z,X=G:mk(E,T,w,X,N,z,V);
            continue;
        else
            V,y,k,E,z=G:Uk(T,X,E,d,i,n,V,N,J,w,z);
            continue;
        end;
        y,k=w[1],w[2];
    end;
    w[2]=k;
    w[1]=y;
end,[5]=bit32.bxor,[28]=Vector2.new,v=function(G,y,W,w,_,k,p,l,h,P,m)
    if k<=56 then
        local k,Q,o,D=G[115](_,3+P),(y-128)*2097152,128*(m-128),l-128;
        local G=k%128*16384;
        local _,l=2097152*(k-k%128)+G+(o+D+Q),4+P;
        return 219,p[1],p[2],h,l,_;
    else
        local G=h-128;
        local _,k=(W-128)*16384+w*128+G,P+3;
        return 152,p[1],p[2],_,k,y;
    end;
end,KR=function(G,y,W,w,_,k,p,l,h,P,m,Q,o)
    if l<=48 then
        if l<=47 then
            local D,s,v,b=y+1,(24+w)%256,G[3](1),0;
            local M=(129+77*s)%256;
            G[123](v,b,(G[5](G[115](h,D+b),M,24)));
            return 210,-G[115](v,o),W,p,_,m;
        else
            return 210,G:o(k,w),W,p,_,m;
        end;elseif l<=49 then
        local k=p%256;
        G[123](P,W,(G[5](G[115](o,W+w),k,y)));
        local l,D=5,(Q+h*k)%256;
        G[123](P,l,(G[5](y,G[115](o,l+w),D)));
        l=6;
        k=(h*D+Q)%256;
        return 20,w,l,k,G[123],(G[5](G[115](o,l+w),k));
    else
        return 2147483648<=y and 175 or 221,w,W,p,_,m;
    end;
end,fk=function(G,y,W,w,_,k,p,l,h,P)
    if y<=190 then
        if y<=189 then
            return not(k[k[2]]~=0)and 95 or 29,_[1],_[2],h,p,w;
        else
            return not(P==2)and 209 or 54,_[1],_[2],h,p,w;
        end;elseif y<=191 then
        local k=h+1;
        return 64,_[1],_[2],k,p,w;elseif y<=192 then
        local y,k=(p-128)*128+W,2+h;
        return 318,_[1],_[2],k,y,w;
    else
        local y=G[115](l,2+h);
        return not(128<=y)and 108 or 5,_[1],_[2],h,p,y;
    end;
end,[117]=bit32.countlz,[25]=buffer.readi8,O={13895,2688996276,3365227432,2415386927,615645534,1342381972,941879689,1394157682,4083186127},[80]=bit32.countrz,r=function(G,y,W,w,_,k,p,l,h,P,m,Q,o)
    if o then
        if h<=153 then
            y[W]=p-p%1;
            return 113,l[1],l[2],P,k,y,p;
        else
            local o,D,s=Q[2],Q[5],Q[1];
            local v,b=o+D,D<=0;
            local o,M,V=not b,v>=s,v<=s;
            D=b and M or o and V;
            Q[2]=v;
            if D then
                return 293,l[1],l[2],P,k,v,p;
            else
                return 52,l[1],l[2],P,k,y,p;
            end;
        end;elseif h<=155 then
        local Q,o=y-128,(p-128)*16384;
        local D,s=128*m+o+Q,3+P;
        return 309,l[1],l[2],s,k,D,p;elseif h<=156 then
        _[y]=p;
        local h=G[115](w,W);
        return not not(h>=128)and 203 or 114,l[1],l[2],P,k,5,h;
    else
        _[k]=y;
        local _=G[115](w,W);
        return not(128>_)and 248 or 316,l[1],l[2],P,_,y,p;
    end;
end,RR=function(G,y,W,w,_,k,p,l,h,P,m,Q)
    if y<=126 then
        local y=k+1;
        local o=G[115](P,y);
        return not(128>o)and 29 or 153,y,o,h,W,w;
    else
        local y=(m+h*l)%256;
        G[123](p,W,(G[5](y,k,(G[115](Q,W+_)))));
        local W,w=7,(l*y+m)%256;
        G[123](p,W,(G[5](k,w,(G[115](Q,W+_)))));
        return 163,k,l,8,m+w*l,256;
    end;
end,Ik=function(G,y,W,w,_,k,p,l,h,P)
    if k<=284 then
        local m,Q,o=G[115](l,h+3),2097152*(W-128),128*(p-128);
        local p,D=_-128+(m%128*16384+2097152*(m-m%128))+(o+Q),4+h;
        return 197,P[1],P[2],D,y,w,p,_;elseif k<=285 then
        local k,p=W+128*(w-128),2+y;
        return 157,P[1],P[2],h,p,k,W,_;
    else
        local _=G[115](l,y+2);
        return not not(_>=128)and 174 or 228,P[1],P[2],h,y,w,W,_;
    end;
end,JI=function(G,y,W,w,_,k,p,l,h,P,m)
    if y<=217 then
        if y<=216 then
            return 210,l[1],w,k;
        else
            local Q=G[115](p,w+2);
            return 128>Q and 190 or 182,l,_,Q;
        end;elseif y<=218 then
        local y=(m*_+k)%256;
        G[123](P,h,(G[5](y,W,(G[115](p,w+h)))));
        return 40,l,y,k;
    else
        return not(186<W)and 188 or 147,l,_,k;
    end;
end,g=function(G,y,W,w,_,k,p,l,h,P)
    if W<=35 then
        local m=P-128;
        local Q,o=(w-128)*16384+128*l+m,3+p;
        return 268,_[1],_[2],o,y,h,Q;elseif W<=36 then
        local W,l,m,Q=G[115](k,p+3),2097152*(y-128),128*(h-128),P-128;
        local G,k=16384*(W%128),2097152*(W-W%128);
        local W,o=G+m+(Q+l)+k,p+4;
        return 251,_[1],_[2],o,W,h,P;
    else
        local G=h-128;
        local W,k=16384*(P-128)+(G+w*128),p+3;
        return 318,_[1],_[2],k,y,W,P;
    end;
end,[81]=buffer.writef32,vk=function(G,y,W,w,_,k,p,l,h,P,m)
    if k<=258 then
        local Q,o,D,s=G[115](W,3+_),2097152*(w-128),(y-128)*128,h-128;
        local W,v=Q%128*16384,2097152*(Q-Q%128);
        local Q,b=s+o+(D+(W+v)),4+_;
        return 152,m,P[1],P[2],Q,b,h;elseif k<=259 then
        p[h]=l;
        local W,k=G[33](y),G[33](y);
        p[p[9]]=W;
        p[p[12]]=k;
        k=1+0;
        local G=1-k;
        return 94,{nil,k,y+0,G,m},P[1],P[2],w,_,W;
    else
        local G,y=(h-128)*128+l,2+_;
        return 99,m,P[1],P[2],w,y,G;
    end;
end,c=function(G,y,W,w,_,k,p,l,h,P,m)
    if W<=31 then
        if W<=30 then
            return 113,h[1],p[1],p[2],P,m,y,P,k;
        else
            local Q,o,D,s=G[115](w,3+l),(P-128)*2097152,(k-128)*128,_-128;
            local _,v=16384*(Q%128),2097152*(Q-Q%128);
            local Q,b=D+(_+s)+(o+v),l+4;
            return 188,h,p[1],p[2],m,b,y,Q,k;
        end;elseif W<=32 then
        local _,Q=P+128*(y-128),l+2;
        return 217,h,p[1],p[2],m,Q,_,P,k;elseif W<=33 then
        local W=G[115](w,l+2);
        return not(W<128)and 200 or 222,h,p[1],p[2],m,l,y,P,W;
    else
        local y=G[115](w,1+m);
        return not(y>=128)and 266 or 164,h,p[1],p[2],m,l,y,P,k;
    end;
end,jk=function(G,y,W,w,_,k,p,l)
    if w<=253 then
        local h=G[115](p,1+l);
        return not(h<128)and 265 or 260,y[1],y[2],l,h,k;elseif w<=254 then
        local w=G[115](p,2+l);
        return not(128<=w)and 235 or 134,y[1],y[2],l,W,w;
    else
        local w,h,P,m=G[115](p,l+3),(W-128)*2097152,(_-128)*128,k-128;
        local G,W=16384*(w%128),(w-w%128)*2097152;
        local w,_=m+G+W+(P+h),l+4;
        return 259,y[1],y[2],_,w,k;
    end;
end,u=function(G,...)
    return(...)();
end,cR=function(G,y,W,w,_,k,p,l,h,P,m,Q,o)
    if k<=22 then
        if k<=21 then
            G[123](P,l,(G[5](p,G[115](y,h+l),Q)));
            local D,s=2,(_+Q*o)%256;
            G[123](P,D,(G[5](G[115](y,D+h),s,p)));
            D=3;
            return 80,W,D,(_+o*s)%256,G[123],(G[115](y,h+D));
        else
            local o,D=y-128,(_-128)*16384;
            local s,v=o+128*W+D,p+3;
            return 74,s,l,Q,w,m;
        end;elseif k<=23 then
        local k=(l*y+_)%256;
        G[123](P,Q,(G[5](k,G[115](W,h+Q),p)));
        local o,D=7,(k*y+_)%256;
        G[123](P,o,(G[5](D,G[115](W,o+h),p)));
        return 104,W,8,y*D+_,256,m;
    else
        return _>38 and 12 or 51,W,l,Q,w,m;
    end;
end,U=function(G,y,W,w,_,k,p,l,h,P,m,Q,o)
    if o<=117 then
        local D=(_*m+y)%256;
        G[123](l,W,(G[5](G[115](k,Q+W),p,D)));
        return 169,w[1],w[2],D,m,y,W;elseif o<=118 then
        Q[y]=W;
        local k=G[115](l,m);
        return not not(128<=k)and 322 or 121,w[1],w[2],_,m,1,k;
    else
        local G,k=W-128+(16384*(h-128)+P*128),3+m;
        return 99,w[1],w[2],_,k,y,G;
    end;
end,OI=function(G,y,W,w,_,k,p,l,h,P,m)
    if p<=146 then
        if p<=145 then
            return not(152<y)and 86 or 112,W,P,k,y,w,h,m,l;
        else
            local Q=y+128*(k-128);
            return 72,W,2+P,Q,y,w,h,m,l;
        end;elseif p<=147 then
        return 212<y and 45 or 131,W,P,k,y,w,h,m,l;
    else
        local y,w,p,l,h,m=P+1,77,129,(W+13)%256,G[3](12),0;
        local W=(p+l*w)%256;
        G[123](h,m,(G[5](13,G[115](_,y+m),W)));
        return 68,y,13,k,w,p,h,1,(W*w+p)%256;
    end;
end,MR=function(G,y,W,w,_,k,p,l,h,P,m,Q,o,D)
    if h<=108 then
        if h<=107 then
            local s=128*(W-128)+Q;
            return 93,k,w,2+_,s,Q,y;
        else
            local s=G[115](Q,_+2);
            if not not(128<=s)then
                return 232,k,w,_,W,Q,s;
            else
                return 22,k,w,_,W,s,y;
            end;
        end;elseif h<=109 then
        local h=1+0;
        local s=1-h;
        return 157,{k,Q+0,h,nil,s},w,0,W,Q,y;
    else
        m(y,p,(G[5](_,l(P,w+p),o)));
        local p,l=11,(D+W*o)%256;
        G[123](y,p,(G[5](G[115](P,w+p),l,_)));
        return 210,k,G[113](G[84](y,Q),G[84](y,4),(G[84](y,8))),_,W,Q,y;
    end;
end,Lk=function(G,y,W,w,_,k,p,l,h,P)
    if l<=226 then
        if l<=225 then
            local m=G[115](P,1+_);
            return not(m<128)and 178 or 213,W[1],W[2],y,_,k,p,m;
        else
            local m=G[115](P,1+_);
            return not(128<=m)and 73 or 38,W[1],W[2],y,_,k,m,h;
        end;elseif l<=227 then
        local G,P=h+128*(p-128),2+_;
        return 110,W[1],W[2],y,P,k,G,h;elseif l<=228 then
        local G,l=p-128+((h-128)*16384+128*w),_+3;
        return 310,W[1],W[2],y,l,k,G,h;
    else
        local G,w=p+128*(k-128),2+y;
        return 309,W[1],W[2],w,_,G,p,h;
    end;
end,[116]=coroutine.running,KI=function(G,y,W,w,_,k,p,l,h,P,m,Q)
    if Q<=232 then
        if Q<=231 then
            return W<=5 and 95 or 196,P,h,k;
        else
            local o,D,s,v=G[115](k,h+3),(p-128)*2097152,128*(W-128),y-128;
            local b,M=o%128*16384,2097152*(o-o%128);
            local o,V=v+b+(s+(M+D)),h+4;
            return 74,P,h,o;
        end;elseif Q<=233 then
        return 209,P,1+h,k;
    else
        local Q=m%l;
        G[123](y,w,(G[5](h,Q,(G[115](p,P+w)))));
        local w=7;
        G[123](y,w,(G[5](h,(Q*_+W)%256,(G[115](p,P+w)))));
        w,Q=G[9](y,k),G[9](y,4);
        if not(Q==0)then
            return 50,w,Q,k;
        else
            return 210,w,h,k;
        end;
    end;
end,H=function(G,y,W,w,_,k,p,l,h,P,m)
    if h<=88 then
        if h<=87 then
            local Q,o,D,s=G[115](_,P+3),(y-128)*2097152,128*(k-128),l-128;
            local G,_=16384*(Q%128),(Q-Q%128)*2097152;
            local l,Q=G+s+(_+D+o),4+P;
            return 292,W[1],W[2],Q,p,l;
        else
            local G=P+1;
            return 92,W[1],W[2],G,p,y;
        end;elseif h<=89 then
        w[m]=p;
        return 215,W[1],W[2],P,p,y;elseif h<=90 then
        local G,w=p-128,(y-128)*16384;
        local _,l=G+(128*k+w),P+3;
        return 251,W[1],W[2],l,_,y;
    else
        local G=1+P;
        return 307,W[1],W[2],G,p,y;
    end;
end,xI=function(G,y,W,w,_,k,p,l)
    if p<=194 then
        local h,P=W[5],W[6][w]+1;
        local W=G[115](h,P);
        return not not(W>=128)and 124 or 140,h,P,W;elseif p<=195 then
        local G=y+128*(l-128);
        return 227,_+2,G,y;
    else
        return not not(k==9)and 47 or 44,_,l,y;
    end;
end,BR=function(G,y,W,w,_,k,p,l,h)
    if w<=86 then
        if w<=85 then
            local P,m=p-128,16384*(h-128);
            local Q=P+(_*128+m);
            return 97,3+l,Q,_,k,W;
        else
            local P=1+p;
            local m=G[115](_,P);
            return not(128<=m)and 61 or 101,P,m,_,k,W;
        end;elseif w<=87 then
        local w=G[115](_,2+h);
        if not not(128<=w)then
            return 15,l,p,_,w,W;
        else
            return 67,l,p,w,k,W;
        end;
    else
        local G,w,h=y[5],y[2],y[3];
        local P,m=G+w,w<=0;
        local G,w,Q=not m,P>=h,P<=h;
        h=m and w or G and Q;
        y[5]=P;
        if h then
            return 237,l,p,_,k,P;
        else
            return 161,l,p,_,k,W;
        end;
    end;
end,[19]=next,Ek=function(G,y,W,w,_,k,p,l,h,P)
    if p<=217 then
        w[h]=P;
        local m,Q=w[4],G[115](k,l);
        return not(128<=Q)and 194 or 220,W[1],W[2],_,m,Q,y;elseif p<=218 then
        local p=_+1;
        return 136,W[1],W[2],p,h,P,y;
    else
        w[P]=y;
        local y=G[115](k,l);
        return not(128>y)and 128 or 270,W[1],W[2],_,h,14,y;
    end;
end,CR=function(G,y,W,w,_,k,p,l,h,P,m,Q,o,D)
    if W<=112 then
        if W<=111 then
            local s,v,b,M=G[115](h,y+3),(m-128)*2097152,128*(o-128),k-128;
            local V=16384*(s%128);
            local Y=2097152*(s-s%128)+(V+(b+M)+v);
            return 93,l,y+4,Y;
        else
            return not(h<186)and 151 or 66,l,y,m;
        end;elseif W<=113 then
        return 227,l,1+y,m;
    else
        D(P,Q,(G[5](w,y,(p(h,_)))));
        local W,_=2,(m*w+k)%256;
        G[123](P,W,(G[5](G[115](h,W+l),y,_)));
        W=3;
        local w=(_*m+k)%256;
        G[123](P,W,(G[5](G[115](h,W+l),y,w)));
        return 210,G[84](P,o),y,m;
    end;
end,qk=function(G,y,W,w,_,k,p,l)
    if y<=174 then
        local y,h,P,m=G[115](w,3+l),2097152*(k-128),128*(_-128),p-128;
        local Q=y%128*16384;
        local o,D=h+(y-y%128)*2097152+(P+Q)+m,l+4;
        return 310,W[1],W[2],D,o;
    else
        local y,h,P,m=G[115](w,l+3),(k-128)*2097152,128*(_-128),p-128;
        local G=y%128*16384;
        local w,_=(y-y%128)*2097152+(G+m+(h+P)),4+l;
        return 290,W[1],W[2],_,w;
    end;
end,[24]=rawget,TI=function(G,y,W,w,_,k,p,l,h,P,m,Q,o)
    if y<=236 then
        if y<=235 then
            w(m,l,(G[5](h(W,o),k,_)));
            local h,o=2,(P*_+Q)%256;
            G[123](m,h,(G[5](o,k,(G[115](W,p+h)))));
            h=3;
            local D=(Q+P*o)%256;
            G[123](m,h,(G[5](G[115](W,h+p),D,k)));
            return 49,p,Q,4,D*P+Q;
        else
            local h=G[115](W,k+1);
            return not(h>=128)and 152 or 217,p,h,l,_;
        end;elseif y<=237 then
        local y=(l+m*p)%256;
        G[123](_,w,(G[5](y,G[115](P,w+k),W)));
        return 88,y,Q,l,_;
    else
        return not(Q>36)and 225 or 69,p,Q,l,_;
    end;
end,[40]=buffer.readstring,[114]=table.pack,[61]=string.char,n=function(G,y,W,w,_,k,p,l,h,P,m)
    if W<=11 then
        if W<=10 then
            local Q=G[115](h,P+2);
            return Q<128 and 296 or 273,p[1],p[2],P,Q,l;
        else
            local Q=P+1;
            return 219,p[1],p[2],Q,y,l;
        end;elseif W<=12 then
        local Q,o=k[11],G[115](h,m);
        return not(128<=o)and 241 or 50,p[1],p[2],Q,o,l;elseif W<=13 then
        local W,k,m,Q=G[115](h,3+P),(l-128)*2097152,(w-128)*128,_-128;
        local G=16384*(W%128);
        local h,o=(W-W%128)*2097152+(k+(G+m)+Q),4+P;
        return 110,p[1],p[2],o,y,h;
    else
        local G,W=l-128,16384*(w-128);
        local w,k=128*_+W+G,3+P;
        return 92,p[1],p[2],k,y,w;
    end;
end,[4]=bit32.rshift,x=function(G,y,W,w,_,k,p,l,h,P)
    if P<=17 then
        local m,Q,o,D=G[115](l,3+h),2097152*(w-128),128*(W-128),k-128;
        local s,v=16384*(m%128)+(o+(m-m%128)*2097152)+(D+Q),h+4;
        return 103,_[1],_[2],v,y,s;elseif P<=18 then
        local P,m=w-128,(W-128)*16384;
        local W,Q=P+(128*k+m),3+h;
        return 292,_[1],_[2],Q,y,W;
    else
        local W,k,P,m=G[115](l,3+h),(y-128)*2097152,(p-128)*128,w-128;
        local G,y=16384*(W%128),2097152*(W-W%128);
        local W,p=G+m+y+(P+k),h+4;
        return 307,_[1],_[2],p,W,w;
    end;
end,Jk=function(G,y,W,w,_,k,p,l,h)
    if k<=251 then
        w[h]=y;
        w[w[2]]=p;
        local w=G[115](l,_);
        return not not(128<=w)and 252 or 91,W[1],W[2],3,w,y;
    else
        local y=G[115](l,1+_);
        return not(y>=128)and 70 or 116,W[1],W[2],p,h,y;
    end;
end,WI=function(G,y,W,w,_,k,p,l,h,P,m,Q,o)
    if o<=182 then
        local o,D,s,v=G[115](m,3+y),(k-128)*2097152,(_-128)*128,w-128;
        local k=o%128*16384;
        local m=(o-o%128)*2097152+(v+k)+(s+D);
        return 214,P,4+y,m,_,w,Q,W,p,l,h;
    else
        local W,w,_,k,p=y+1,77,129,(178+P)%256,0;
        return 192,W,178,w,_,G[3](2),p,(_+k*w)%256,G[123],G[115],W+p;
    end;
end,yk="?",[2]=coroutine.yield},{}):dI(...);