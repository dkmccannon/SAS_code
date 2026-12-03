/* cap input rows for the captured run */
options obs=100;
/* mock stand-in for the frailty library: 60 rows with the columns Table3 reads */
libname frailty ".";
data frailty.frail;
  call streaminit(42);
  do i=1 to 60;
    gender = ifc(mod(i,3)=0,"Male","Female");
    temp = 45 + mod(i*7+i*i,35);
    streetscape = mod(i*3,11) - 4;
    a_s = mod(i*i+3*i,5) - 1;
    steps = 4000 + 120*temp/10 + 150*streetscape + 200*(gender="Male") + 40*a_s + mod(i*37,900);
    output;
  end;
  drop i;
run;
