/* Stand-in survey data: the original reads cluster assignments saved in
   C:\Users\USUARIO\Documents\TFM. Each block gets 60 respondents and a
   cluster label in the range the script's SELECT statements expect. */
libname TFM '.';

%macro mk(ds, k);
data TFM.&ds;
  do var1 = 1 to 60;
    cluster = mod(var1 * 7, &k) + 1;
    output;
  end;
run;
%mend;
%mk(Relaciones_2, 7);
%mk(rrss_2, 10);
%mk(Politica_2, 9);
%mk(europa_2, 7);
%mk(pandemia_2, 8);
%mk(Educacion_2, 10);
%mk(Social_2, 4);
%mk(Trabajo_2, 10);
%mk(Planeta_2, 2);
%mk(Futuro_2, 7);
%mk(SD_2, 5);

data TFM.Encuesta_imp;
  do i = 1 to 60;
    tu_genero = mod(i, 2);
    output;
  end;
run;

libname TFM '.';

proc contents data = TFM.Encuesta_imp;
run;

data TFM.Relaciones_Cl;
set TFM.Relaciones_2;
cluster_relaciones = cluster;
drop cluster var1;
run;

data TFM.rrss_Cl;
set TFM.rrss_2;
cluster_rrss = cluster;
drop cluster var1;
run;

data TFM.Politica_Cl;
set TFM.Politica_2;
cluster_politica = cluster;
drop cluster var1;
run;

data TFM.europa_Cl;
set TFM.europa_2;
cluster_europa = cluster;
drop cluster var1;
run;

data TFM.Pandemia_Cl;
set TFM.pandemia_2;
cluster_pandemia=cluster;
drop cluster var1;
run;

data TFM.Educacion_Cl;
set TFM.Educacion_2;
cluster_educacion = cluster;
drop cluster var1;
run;

data TFM.Social_Cl;
set TFM.Social_2;
cluster_social = cluster;
drop cluster var1;
run;

data TFM.Trabajo_Cl;
set TFM.Trabajo_2;
cluster_trabajo = cluster;
drop cluster var1;
run;

data TFM.Planeta_Cl;
set TFM.Planeta_2;
cluster_planeta= cluster;
drop cluster var1;
run;

data TFM.Futuro_Cl;
set TFM.Futuro_2;
cluster_futuro= cluster;
drop cluster var1;
run;

data TFM.Sode_Cl;
set TFM.SD_2;
cluster_sode=cluster;
drop cluster var1;
run;

proc contents data=TFM.Sode_CL;run;
