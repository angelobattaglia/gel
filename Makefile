CC = gcc
CFLAGS = -Wall -c
OBJECTS = main.o example.o library.o

all: gel

gel: main.o example.o library.o
    gcc main.o example.o library.o -o example

main.o: main.c
    gcc -c main.c -o main.o

library.o: library.c
    gcc -c library.c -o library.o

clean:
    rm *.o

install: gel
    cp gel /usr/bin

example: $(OBJECTS)
    $(CC) $(OBJECTS) -o $(BINARY)

clean:
    rm -f $(BINARY) $(OBJECTS)

install: example
    cp $(BINARY) /usr/bin

The above isn’t the most optimal Makefile possible for this project, 
but it provides a way to build and install a linked binary simply 
by typing make. Each target definition contains a list of the 
dependencies required for the command that follows; this means that
the definitions can appear in any order, and the call to make will
call the relevant commands in the appropriate order.
Much of the above is needlessly verbose or repetitive; for example,
if an object file is built directly from a single C file of the same
name, then we don’t need to include the target at all, and make will
sort things out for us. Similarly, it would make sense to put some of
the more repeated calls into variables so that we would not have to
change them individually if our choice of compiler or flags changed.
