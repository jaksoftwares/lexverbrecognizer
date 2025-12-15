1. Problem Description

This program uses LEX/Flex to recognize a predefined set of English verbs from input text.

The verbs recognized are:

is, am, are, were,
was, be, being, been,
do, does, did, will,
would, should, can, could,
has, have, had, go


Whenever one of these verbs is found in the input, the program prints it as a VERB token.

2. File Used

This project uses one LEX file only:

verbs.l


No additional header or source files are required.

3. Tools Required

Make sure the following tools are installed:

flex (LEX implementation)

gcc (C compiler)

To install them on Linux (Kali/Ubuntu):

sudo apt update
sudo apt install flex gcc

4. LEX Source Code (verbs.l)
%{
#include <stdio.h>
%}

%%
(is|am|are|were|was|be|being|been|do|does|did|will|would|should|can|could|has|have|had|go) {
    printf("VERB: %s\n", yytext);
}

[ \t\n]+    ;   /* Ignore whitespace */
.           ;   /* Ignore all other characters */
%%

int main(void) {
    yylex();
    return 0;
}

5. How the Program Works

yylex() reads input from standard input (stdin)

When a word matches one of the listed verbs:

It prints VERB: <word>

Whitespace is ignored

All other characters are ignored

6. How to Compile the Program
Step 1: Generate C code using Flex
flex verbs.l


This creates:

lex.yy.c

Step 2: Compile the generated C file
gcc lex.yy.c -o verbs -lfl


This creates the executable:

verbs

7. How to Run the Program
Option 1: Manual Input
./verbs


Type a sentence, for example:

I am ready and will go home


Press Ctrl + D to end input.

Output:
VERB: am
VERB: will
VERB: go

Option 2: Using an Input File (Recommended)

Create a text file:

nano input.txt


Add:

was being done but could have been better


Run:

./verbs < input.txt

Output:
VERB: was
VERB: being
VERB: could
VERB: have
VERB: been

8. Notes

The program recognizes lowercase verbs only

Input ends when EOF (Ctrl + D) is entered

This is a standalone LEX program (no YACC/Bison)

9. Course Context

This program demonstrates:

Token recognition using LEX

Regular expression patterns

Basic lexical analysis concepts

Suitable for Compiler Construction – 4th Year, Semester 1.
