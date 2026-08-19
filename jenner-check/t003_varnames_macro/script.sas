%macro VarNames(Data);
	/*Generates the complete list of column names in a SAS dataset */
	%local VarList CurrentVar DSID NumVars;
	%let DSID = %sysfunc(open(&Data));
	%let NumVars = %sysfunc(attrn(&DSID, nvars));

	/* loop through all variables and get their names */
	%let CurrentVar = 1;
	%do %while(&CurrentVar <= &NumVars);
		%let VarList = &VarList %sysfunc(varname(&DSID, &CurrentVar));
		/* append current variable's name to output list */
		%let CurrentVar = %eval(&CurrentVar + 1);
	%end;

	%let DSID = %sysfunc(close(&DSID));
	&VarList 
%mend VarNames;

/* ---------------------------------------------------------------------
   Driver (jenner-check bundle) exercising %VarNames, one of the small
   dataset-introspection utility macros MultiStrat.sas builds its
   stratification pipeline on top of (BuildPart/Allocation resolve
   variable and strata-count lists the same way). Mock survey-style
   population in place of any real respondent data.
   --------------------------------------------------------------------- */

data sample_pop;
	input unit_id region $ income;
	datalines;
1 north 42000
2 south 38500
3 east 51200
4 west 29900
5 north 46700
;
run;

%put NOTE: Columns in sample_pop = %VarNames(sample_pop);

proc print data=sample_pop noobs;
run;
