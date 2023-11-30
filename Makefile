all: test.c
	gcc -O0 -g -Wall test.c -o out 

asm: test.c
	gcc -O0 -g -Wall test.c -S -o out.S

run: all
	./out

clean:
	rm out
	rm *.S
	rm *.asm
