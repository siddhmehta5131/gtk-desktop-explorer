CC      = gcc
CFLAGS  = -std=c11 -O2 -Wall -Wextra \
           $(shell pkg-config --cflags gtk+-3.0) \
           $(shell pkg-config --cflags SDL2_mixer)
LDFLAGS = $(shell pkg-config --libs gtk+-3.0) \
           $(shell pkg-config --libs SDL2_mixer) \
           -Wl,--export-all-symbols \
           -lavformat -lavcodec -lavutil -lswresample
TARGET  = explorer
SRC     = src/main.c

.PHONY: all clean run

all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) $< -o $@ $(LDFLAGS)

run: all
	./$(TARGET)

clean:
	rm -f $(TARGET) *.exe
