/* libwal: crash-safe write-ahead log (C11). Public API. */
#ifndef RWND_WAL_H
#define RWND_WAL_H

/* C++ mangles function names (it encodes parameter types into the symbol);
 * C does not. extern "C" makes a C++ caller look up the plain C symbol. */
#ifdef __cplusplus
extern "C" {
#endif

/**
 * wal_version - libwal's version string, e.g. "0.0.1".
 *
 * Returns a pointer to a static, NUL-terminated string. The caller must not
 * free or modify it. Never fails; safe to call from any thread.
 */
const char *wal_version(void);

#ifdef __cplusplus
}
#endif

#endif /* RWND_WAL_H */
