CC = gcc
CFLAGS = -lm
FOPENMP = -fopenmp -O3
POSIX = -lpthread

PROGRAMAS = MM_Fork MM_Posix MM_OpenMP MM_FilasOpenMP

all: $(PROGRAMAS)

MM_Fork: mmClasicaFork.c
	$(CC) $(CFLAGS) $< -o $@

MM_Posix: mmClasicaPosix.c
	$(CC) $(CFLAGS) $< -o $@ $(POSIX)

MM_OpenMP: mmClasicaOpenMP.c
	$(CC) $(CFLAGS) $< -o $@ $(FOPENMP)

MM_FilasOpenMP: mmFilasOpenMP.c
	$(CC) $(CFLAGS) $< -o $@ $(FOPENMP)

clean:
	rm -f $(PROGRAMAS)

