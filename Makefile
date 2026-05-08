CC     = clang
TARGET = aarch64-linux-android
LINKER = /system/bin/linker64
LIBDIR = /system/lib64
DEST   = /sdcard/Android/data/com.termux

CFLAGS = -target $(TARGET) \
         -Wl,--dynamic-linker,$(LINKER) \
         -L$(LIBDIR) -lc

SRC = statd.c
BIN = statd
SCRIPT = script.sh

.PHONY: all install uninstall clean

all: $(BIN)

$(BIN): $(SRC)
	$(CC) $(CFLAGS) -o $(BIN) $(SRC)

install: $(BIN)
	cp $(BIN) $(DEST)/$(BIN)
	cp $(SCRIPT) $(DEST)/$(SCRIPT)

uninstall:
	rm -f $(DEST)/$(BIN)
	rm -f $(DEST)/$(SCRIPT)

clean:
	rm -f $(BIN)
