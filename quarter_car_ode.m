function dzdt = quarter_car_ode(t,z,params)
x  = z(1);  xd = z(2);
y  = z(3);  yd = z(4);

m1 = params.m1;  m2 = params.m2;
kw = params.kw;  ks = params.ks;
b  = params.b;

r = 1; % unit step road input

xdd = (-kw*(x - r) - ks*(x - y) - b*(xd - yd)) / m1;
ydd = ( ks*(x - y) + b*(xd - yd)) / m2;

dzdt = [xd; xdd; yd; ydd];
end
