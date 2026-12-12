CC = gcc
WINDRES = windres

CFLAGS = -O2 -Wall -Wextra

TARGET = dat.exe

CFILES = $(wildcard *.c)
OFILES = $(CFILES:.c=.o)

RESOURCE = resource.o

LIBS = -lcrypto

$(TARGET): $(OFILES) $(RESOURCE)
	$(CC) $(CFLAGS) $(OFILES) $(RESOURCE) -o $(TARGET) $(LIBS)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

$(RESOURCE): resource.rc
	$(WINDRES) resource.rc -o resource.o

clean:
	rm -f $(OFILES) $(RESOURCE)