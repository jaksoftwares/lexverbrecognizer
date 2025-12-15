%{
#include <stdio.h>
%}

%%
(is|am|are|were|was|be|being|been|do|does|did|will|would|should|can|could|has|have|had|go) {
    printf("VERB: %s\n", yytext);
}

[ \t\n]+    ;   /* ignore whitespace */
.           ;   /* ignore everything else */
%%

int main(void) {
    yylex();
    return 0;
}
