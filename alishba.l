%{
#include <stdio.h>
#include <stdlib.h>
FILE *output;
%}
%option yylineno
%%
"gino"|"taro"|"harf"|"je"|"nahin"|"tak"|"ruk"|"challo"|"wapsi"|"dekha"|"sir"|"khali"|"dora"|"theek"|"ghalat"  {fprintf(output,"Line %d: Keyword= %s\n",yylineno,yytext);}
[a-zA-Z]+[a-zA-Z0-9_]*		{fprintf(output,"Line %d: Identifier= %s\n",yylineno,yytext);}
[0-9]+(.[0-9]+)?		{fprintf(output,"Line %d: Number=%s\n",yylineno,yytext);}
"//".*				{}
\"[^\"]*\"|\'[^\']*\'             {fprintf(output,"Line %d: String= %s\n",yylineno,yytext);}
"=="|"="|"+"|"<"|">"		{fprintf(output,"Line %d: Operator= %s\n",yylineno,yytext);}
[();{},?]                     {fprintf(output,"Line %d: Punctuation= %s\n",yylineno,yytext);}
[ \t]+|\n				{}				
.				{fprintf(output,"Line %d: invalid/error-> %s\n",yylineno,yytext);}

%%


int main(int argc,char **argv){
if (argc<3){
fprintf(stderr,"Usage: %s <input> <output>\n",argv[0]);
return 1;}

FILE *input =fopen(argv[1],"r");
output = fopen(argv[2],"w");
yyin=input;
yylex();
return 0;
}
