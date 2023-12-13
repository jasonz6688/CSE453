default: build

run: build
	./numa

run-opt: build-opt
	./numa

build: numa.c
	gcc --std=c17 -Wall -O0 -o numa numa.c

build-opt: numa.c
	gcc --std=c17 -Wall -O3 -o numa numa.c

clean:
	rm -f numa *.d *.o *.s

asm:
	gcc --std=c17 -Wall -O0 -fverbose-asm -S -o numa.s numa.c

asm-opt:
	gcc --std=c17 -Wall -O3 -S -o numa.s numa.c
