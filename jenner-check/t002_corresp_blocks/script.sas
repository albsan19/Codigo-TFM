/* Stand-in for the merged sode_ptep table the original builds from the
   saved cluster datasets: 60 respondents, one cluster_* column per block. */
data sode_ptep;
  do ID = 1 to 60;
    cluster_relaciones = mod(ID + floor(ID / 5), 7) + 1;
    cluster_rrss       = mod(ID + floor(ID / 5), 10) + 1;
    cluster_politica   = mod(ID + floor(ID / 5), 9) + 1;
    cluster_europa     = mod(ID + floor(ID / 5), 7) + 1;
    cluster_pandemia   = mod(ID + floor(ID / 5), 8) + 1;
    cluster_educacion  = mod(ID + floor(ID / 5), 10) + 1;
    cluster_social     = mod(ID + floor(ID / 5), 4) + 1;
    cluster_trabajo    = mod(ID + floor(ID / 5), 10) + 1;
    cluster_planeta    = mod(ID + floor(ID / 5), 2) + 1;
    cluster_futuro     = mod(ID + floor(ID / 5), 7) + 1;
    cluster_sode       = mod(ID * 3 + floor(ID / 4), 5) + 1;
    output;
  end;
run;

data sode_ptep;
set sode_ptep;
select (cluster_relaciones);
when(1) c_relaciones = 're_1'; when(2) c_relaciones = 're_2';
when(3) c_relaciones = 're_3'; when(4) c_relaciones = 're_4';
when(5) c_relaciones = 're_5'; when(6) c_relaciones = 're_6';
when(7) c_relaciones = 're_7'; 
otherwise;
end;

data sode_ptep;
set sode_ptep;
select (cluster_rrss);
when(1) c_rrss = 'rs_1'; when(2) c_rrss = 'rs_2';
when(3) c_rrss = 'rs_3'; when(4) c_rrss = 'rs_4';
when(5) c_rrss = 'rs_5'; when(6) c_rrss = 'rs_6';
when(7) c_rrss = 'rs_7'; when(8) c_rrss = 'rs_8';
when(9) c_rrss = 'rs_9'; when(10) c_rrss = 'rs_10';
otherwise;
end;

select (cluster_politica);
when(1) c_politica = 'po_1'; when(2) c_politica = 'po_2';
when(3) c_politica = 'po_3'; when(4) c_politica = 'po_4';
when(5) c_politica = 'po_5'; when(6) c_politica = 'po_6';
when(7) c_politica = 'po_7'; when(8) c_politica = 'po_8';
when(9) c_politica = 'po_9';when(10) c_politica = 'po_10'; 
otherwise;
end; run;


data sode_ptep;
set sode_ptep;
select (cluster_europa);
when(1) c_europa = 'eu_1'; when(2) c_europa = 'eu_2';
when(3) c_europa = 'eu_3'; when(4) c_europa = 'eu_4';
when(5) c_europa = 'eu_5'; when(6) c_europa = 'eu_6';
when(7) c_europa = 'eu_7'; otherwise;
end;



data sode_ptep;
set sode_ptep;
select (cluster_pandemia);
when(1) c_pandemia = 'pa_1'; when(2) c_pandemia = 'pa_2';
when(3) c_pandemia = 'pa_3'; when(4) c_pandemia = 'pa_4';
when(5) c_pandemia = 'pa_5'; when(6) c_pandemia = 'pa_6';
when(7) c_pandemia = 'pa_7'; when(8) c_pandemia = 'pa_8';
otherwise;
end;

select (cluster_educacion);
when(1) c_educacion = 'ed_1'; when(2) c_educacion = 'ed_2';
when(3) c_educacion = 'ed_3'; when(4) c_educacion = 'ed_4';
when(5) c_educacion = 'ed_5'; when(6) c_educacion = 'ed_6';
when(7) c_educacion = 'ed_7'; when(8) c_educacion = 'ed_8';
when(9) c_educacion = 'ed_9'; when(10) c_educacion = 'ed_10'; 
otherwise;
end;

select (cluster_social);
when(1) c_social = 'so_1'; when(2) c_social = 'so_2';
when(3) c_social = 'so_3'; when(4) c_social = 'so_4';
 otherwise;
end;

select (cluster_trabajo);
when(1) c_trabajo = 'tr_1'; when(2) c_trabajo = 'tr_2';
when(3) c_trabajo = 'tr_3'; when(4) c_trabajo = 'tr_4';
when(5) c_trabajo = 'tr_5'; when(6) c_trabajo = 'tr_6';
when(7) c_trabajo = 'tr_7'; when(8) c_trabajo = 'tr_8';
when(9) c_trabajo = 'tr_9'; when(10) c_trabajo = 'tr_10';  
otherwise;
end;

select (cluster_planeta);
when(1) c_planeta = 'pl_1'; when(2) c_planeta = 'pl_2';
otherwise;
end;

select (cluster_futuro);
when(1) c_futuro = 'ft_16'; when(2) c_futuro = 'ft_2';
when(3) c_futuro = 'ft_3'; when(4) c_futuro = 'ft_4';
when(5) c_futuro = 'ft_5'; when(6) c_futuro = 'ft_6';
when(7) c_futuro = 'ft_7';
otherwise;
end;

run;


/*Relacion Bloques*/

proc corresp data=sode_ptep all chi2p print=both dim=2;
ods output cellchisq = aport; tables cluster_sode, c_relaciones;
run;

proc corresp data=sode_ptep all chi2p print=both dim=2;
ods output cellchisq = aport; tables cluster_sode, c_rrss;
run;

proc corresp data=sode_ptep all chi2p print=both dim=2;
ods output cellchisq = aport; tables cluster_sode, c_politica;
run;

proc corresp data=sode_ptep all chi2p print=both dim=2;
ods output cellchisq = aport; tables cluster_sode, c_europa;
run; 

proc corresp data=sode_ptep all chi2p print=both dim=2;
ods output cellchisq = aport; tables cluster_sode, c_pandemia;
run;

proc corresp data=sode_ptep all chi2p print=both dim=2;
ods output cellchisq = aport; tables cluster_sode, c_educacion;
run;

proc corresp data=sode_ptep all chi2p print=both dim=2;
ods output cellchisq = aport; tables cluster_sode, c_social;
run;

proc corresp data=sode_ptep all chi2p print=both dim=2;
ods output cellchisq = aport; tables cluster_sode, c_trabajo;
run;

/*proc corresp data=sode_ptep all chi2p print=both dim=2;
ods output cellchisq = aport; tables cluster_sode, c_planeta;
run;*/

proc corresp data=sode_ptep all chi2p print=both dim=2;
ods output cellchisq = aport; tables cluster_sode, c_futuro;
run;





/*Todos a la vez*/
proc corresp data=sode_ptep all chi2p print=both dim=2;
ods output cellchisq = aport;
tables cluster_sode, c_educacion c_politica  c_trabajo;
run;

