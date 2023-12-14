default: build

GCC = gcc --std=c17 -Wall

run: build
	./numa

run-opt: build-opt
	./numa

build: numa.c
	$(GCC) -pthread -O0 -o numa numa.c

build-opt: numa.c
	$(GCC) -pthread -O3 -o numa numa.c

clean:
	rm -f numa *.d *.o *.s

asm:
	$(GCC) -pthread -O0 -fverbose-asm -S -o numa.s numa.c

asm-opt:
	$(GCC) -pthread -O3 -S -o numa.s numa.c
