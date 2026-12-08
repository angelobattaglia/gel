# Makefile for gel.
#   make          builds the gel program
#   make clean    deletes gel and the .o files
#   make install  copies gel to /usr/local/bin (Linux and macOS, run it with sudo)
# On Windows with MinGW, type mingw32-make instead of make.
# Note: every command line below must start with a TAB, not with spaces.

# The C++ compiler and its options: all warnings, optimised code,
# and look for header files (solve.h) in the include folder
CXX = g++
CXXFLAGS = -Wall -Wextra -O2 -Iinclude

# The object files that make up gel: one for each .cpp file in src
OBJECTS = src/main.o src/solve.o

# On Windows the program is called gel.exe, the commands run in cmd.exe,
# and files are deleted with "del" (Windows has no "rm")
ifeq ($(OS),Windows_NT)
    SHELL = cmd.exe
    BINARY = gel.exe
    DELETE = del /Q gel.exe src\main.o src\solve.o
else
    BINARY = gel
    DELETE = rm -f gel $(OBJECTS)
endif

all: $(BINARY)

# Link the object files into the gel program
$(BINARY): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(BINARY)

# Compile a .cpp file into a .o file ($< is the .cpp file, $@ is the .o file).
# Every .o also depends on solve.h, so it is rebuilt when solve.h changes.
%.o: %.cpp include/solve.h
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	$(DELETE)

# Linux and macOS only
install: $(BINARY)
	cp $(BINARY) /usr/local/bin

# These targets are names of commands, not files to build
.PHONY: all clean install
