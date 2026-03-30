<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

# • Musl 1.2.6

Configure a compilação:

```bash
CC="clang --target=$SYSTARGET --sysroot=$ROOTFS" \
AR="llvm-ar" \
RANLIB="llvm-ranlib" \
CFLAGS="--target=$SYSTARGET --sysroot=$ROOTFS -fPIC" \
LDFLAGS="--target=$SYSTARGET --sysroot=$ROOTFS" \
./configure --prefix=/usr --syslibdir=/lib --target=$SYSTARGET --disable-gcc-wrapper
```

Compile e instale:

```bash
make
make DESTDIR=$ROOTFS install
```

<div style="display: flex; justify-content: space-between;">
  <a href="cap2-5.md">← Voltar</a>
  <a href="cap2-7.md">Próximo →</a>
</div>