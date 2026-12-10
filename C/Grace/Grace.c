#define FTARGET "Grace_kid.c"
#define PAYLOAD "#define FTARGET %2$c%3$s%2$c%1$c#define PAYLOAD %2$c%4$s%2$c%1$c#define PROCESS() int main(void){FILE*f=fopen(FTARGET,%2$cw%2$c);if(f==NULL)return 1;fprintf(f,PAYLOAD,10,34,FTARGET,PAYLOAD);fclose(f);}%1$c%1$c#include <stdio.h>%1$c%1$c/* Comment */%1$c%1$cPROCESS()%1$c"
#define PROCESS() int main(void){FILE*f=fopen(FTARGET,"w");if(f==NULL)return 1;fprintf(f,PAYLOAD,10,34,FTARGET,PAYLOAD);fclose(f);}

#include <stdio.h>

/* Comment */

PROCESS()
