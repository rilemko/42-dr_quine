#define PAYLOAD "#define PAYLOAD %3$c%4$s%3$c%1$c%1$c#include <stdlib.h>%1$c#include <stdio.h>%1$c%1$cint main(void)%1$c{%1$c%2$cint i = %5$d;%1$c%2$c#ifdef FLAG%1$c%2$c--i;%1$c%2$c#endif%1$c%2$cif (i < 0)%1$c%2$c%2$creturn 0;%1$c%2$cchar tmp[1024];%1$c%2$csprintf(tmp, %3$cSully_%%d.c%3$c, i);%1$c%2$cFILE *f = fopen(tmp, %3$cw%3$c);%1$c%2$cif (f == NULL)%1$c%2$c%2$creturn 1;%1$c%2$cfprintf(f, PAYLOAD, 10, 9, 34, PAYLOAD, i);%1$c%2$cfclose(f);%1$c%2$csprintf(tmp, %3$cgcc -Wall -Wextra -Werror -D FLAG Sully_%%1$d.c -o Sully_%%1$d && ./Sully_%%1$d%3$c, i);%1$c%2$c(void)(system(tmp)+1);%1$c}%1$c"

#include <stdlib.h>
#include <stdio.h>

int main(void)
{
	int i = 5;
	#ifdef FLAG
	--i;
	#endif
	if (i < 0)
		return 0;
	char tmp[1024];
	sprintf(tmp, "Sully_%d.c", i);
	FILE *f = fopen(tmp, "w");
	if (f == NULL)
		return 1;
	fprintf(f, PAYLOAD, 10, 9, 34, PAYLOAD, i);
	fclose(f);
	sprintf(tmp, "gcc -Wall -Wextra -Werror -D FLAG Sully_%1$d.c -o Sully_%1$d && ./Sully_%1$d", i);
	(void)(system(tmp)+1);
}
