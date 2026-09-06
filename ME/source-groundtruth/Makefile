#
# makefile for MicroEMACS on the Atari ST series of machine.
#
CFLAGS =-O -I. -DGEMDOS
LDFLAGS=
OBJ=ansi.o basic.o buffer.o display.o file.o fileio.o line.o main.o \
	random.o region.o search.o spawn.o tcap.o termio.o vt52.o \
	window.o word.o

me.tos:	$(OBJ)
	$(CC) $(LDFLAGS) -o me.tos $(OBJ)

$(OBJ):	ed.h
