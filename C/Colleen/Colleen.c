#include <stdio.h>

/*
Outside multiline
comment
*/

static char *get_payload(void)
{
	return "#include <stdio.h>%1$c%1$c/*%1$cOutside multiline%1$ccomment%1$c*/%1$c%1$cstatic char *get_payload(void)%1$c{%1$c%2$creturn %3$c%4$s%3$c;%1$c}%1$c%1$cint main(void)%1$c{%1$c%2$c// Inside inline comment%1$c%2$cchar%2$c*payload = get_payload();%1$c%2$cprintf(payload, 10, 9, 34, payload);%1$c}%1$c";
}

int main(void)
{
	// Inside inline comment
	char	*payload = get_payload();
	printf(payload, 10, 9, 34, payload);
}
