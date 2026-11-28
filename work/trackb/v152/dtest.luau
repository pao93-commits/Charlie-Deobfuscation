-- standalone test: the v15.2 D handler called as p(N, k)
local D = function(T,D,h,x,J,u,Q,S,E,m)if u<=50 then x[S]=D-D%1;return 46,h,Q;else local D=T[0](m,h+3);local T,x,u,S=16384*(Q-128),(E-128)*2097152,J-128,128*(D%128);local J=2097152*(D-D%128)+u+S+(x+T);return 101,h+4,J;end;end
print("pcall(D, 3712633891, 29):", pcall(D, 3712633891, 29))
print("nil<=50:", pcall(function() return nil<=50 end))
