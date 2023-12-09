all: main.c hugepagecheck.c tlbmisscheck.c
	gcc -O0 -g -Wall -c hugepagecheck.c
	gcc -O0 -g -Wall -c tlbmisscheck.c
	gcc -O0 -g -Wall -c main.c
	gcc -o out main.o hugepagecheck.o tlbmisscheck.o

asm: tlbmisscheck.c
	gcc -O0 -g -Wall tlbmisscheck.c -S

hp:
	gcc -O0 -g -Wall -c hugepagecheck.c
	gcc -O0 -g -Wall -c main.c
	gcc -o out main.o hugepagecheck.o tlbmisscheck.o

run: all
	./out

clean:
	rm -f out
	rm -f *.s
	rm -f *.o
	rm -f *.dSYM
