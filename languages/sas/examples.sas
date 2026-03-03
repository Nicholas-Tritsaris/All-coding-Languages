proc print data=sashelp.class;
run;

data work.students;
  input name $ age score;
  datalines;
John 20 85
Jane 21 92
Bob 19 78
;
run;

proc means data=work.students;
  var age score;
run;

proc sort data=sashelp.cars out=cars_sorted;
  by Origin;
run;

data new_data;
  set work.students;
  grade_level = floor(score / 10);
run;

proc sql;
  select * from work.students where age > 20;
quit;