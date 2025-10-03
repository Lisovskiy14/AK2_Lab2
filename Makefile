CC = g++
CFLAGS = -Wall -g

all: main

main: main.o libcalc.a
	$(CC) main.o -L. -lcalc -o main

main.o: main.cpp calc.h
	$(CC) $(CFLAGS) -c main.cpp

libcalc.a: calc.o
	ar rcs libcalc.a calc.o

calc.o: calc.cpp calc.h
	$(CC) $(CFLAGS) -c calc.cpp

clean:
	rm -f *.o *.a main