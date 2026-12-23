/*  VERSION : 23.12.2026  */
#include <string.h>
#include <time.h>
/*
 * Current date as "dd.mm.yy". Returns 0, or 1 (and blanks) on failure.
 * From C: dt must hold 9 characters, including the final null.
 */
int date2(char *dt)
{
     time_t s;
     struct tm *t;
     time(&s);
     t = localtime(&s);
     if (t == NULL || strftime(dt, 9, "%d.%m.%y", t) != 8) {
          strcpy(dt, "        ");
          return 1;
     }
     return 0;
}
/* From Fortran: dt is character*8, so the final null is not copied. */
int date2_(char *dt)
{
     char buf[9];
     int irt;
     irt = date2(buf);
     memcpy(dt, buf, 8);
     return irt;
}
