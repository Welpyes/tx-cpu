# CPU stat in Termux

`/proc/stat` is normally not available for Termux to see.
But using some ADB magic and some tinkering htop(or any system monitoring tool) can work without heavy patching or emulating cpu usage!

## Pre-requisites

* Shizuku app
* USB debugging enabled in Shizuku
* Termux
* git

## Setting up 

### Shizuku and/or rish setup

> [!WARNING]
> If you dont havent gave USB debugging perms to the Shizuku please follow [this guide](https://shizuku.rikka.app/guide/setup/#start-shizuku).

Now to start. export the necessary files from Shizuku to somewhere termux can access.

![image here](shizuku1.jpg)
![image here](shizuku2.jpg)

You can export it either to the `Downloads`(Make sure termux have storage permissions) directory or to Termux directly.

![image here](export-files.jpg)

After you exported those files, you **NEED** to edit the `"PKG"` value to `"com.termux"` in the `rish` file.

![image here](edit-name.jpg)

and place them to where termux can execute them freely(AKA `$PATH` directories)

```sh
cp /sdcard/Download/rish* $PREFIX/bin
chmod +x $PREFIX/rish
```

### Termux and htop setup

> [!WARNING]
> This is not a guide on how to setup termux completely!!!

#### (OPTIONAL) C based daemon

Why this is a nicer alternative to shell based forwarding:
- No sleep subprocess spawned every iteration, the C program uses sleep() syscall directly
- No shell overhead per iteration
- fread/fwrite is faster than cat forking a new process each second
- More stable as a daemon

first, install `base-devel` package to get the C program compiled
```
pkg i base-devel -y
```

then just clone this repo compile and install the binary and the script
```
git clone https://github.com/welpyes/tx-cpu.git
cd tx-cpu
make install
```

#### Htop setup

clone the Htop repository
```
git clone https://github.com/htop-dev/htop
cd htop
```

then run this patch command

```diff
patch -p1 << 'EOF'
diff --git a/linux/LinuxMachine.h b/linux/LinuxMachine.h
index c575a4fd..84aaf85b 100644
--- a/linux/LinuxMachine.h
+++ b/linux/LinuxMachine.h
@@ -110,7 +110,7 @@ typedef struct LinuxMachine_ {
 #endif
 
 #ifndef PROCSTATFILE
-#define PROCSTATFILE PROCDIR "/stat"
+#define PROCSTATFILE "/data/local/tmp/stat"
 #endif
 
 #ifndef PROCMEMINFOFILE
EOF
```

dependency install:
```
pkg i base-devel libandroid-support ncurses
```
after that just build the project:
```
./autogen.sh
./configure --prefix=$PREFIX
make install
```

## Running the cpu stat & htop

**If you used C program, Skip step 1 step**
1. Download the script 
```
curl -L -A "curl" -o /sdcard/Android/data/com.termux/script.sh https://github.com/Welpyes/tx-cpu/raw/refs/heads/dev/script.sh
```
2. run `rish -c "/sdcard/Android/data/com.termux/filename"` and make sure to keep it in foreground. open up another termux tab and put it there if possible.
3. run htop
