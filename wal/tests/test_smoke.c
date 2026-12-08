/* M0 smoke test: proves a plain C11 test can link libwal and reach its public
 * header through the include path the `wal` target publishes. */
#include <stdio.h>
#include <string.h>

#include <wal.h> /* angle brackets: found only via -I, never next to this file */

/* do { } while (0) makes the macro one statement, so `if (x) CHECK(y); else`
 * parses the way it reads. */
#define CHECK(cond)                                                                                \
    do {                                                                                           \
        if (!(cond)) {                                                                             \
            fprintf(stderr, "%s:%d: CHECK failed: %s\n", __FILE__, __LINE__, #cond);               \
            return 1;                                                                              \
        }                                                                                          \
    } while (0)

int main(void) {
    const char *v = wal_version();
    CHECK(v != NULL);
    CHECK(strcmp(v, "0.0.1") == 0);
    puts("wal_smoke: ok");
    return 0;
}
