<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

# • Coreutils 9.10

Conjunto de utilitários fundamentais para operação de sistemas Unix-like. Inclui ferramentas para manipulação de arquivos (cp, mv, rm), exibição (cat, less), processamento de texto (cut, sort) e controle (chmod, chown).

Prepare para compilação:

```bash
AS=clang \
CC="clang --target=$SYSTARGET --sysroot=$ROOTFS" \
CXX="clang++ --target=$SYSTARGET --sysroot=$ROOTFS -stdlib=libc++ -rtlib=compiler-rt -unwindlib=libunwind" \
AR=llvm-ar LD=ld.lld NM=llvm-nm \
READELF=llvm-readelf RANLIB=llvm-ranlib \
SIZE=llvm-size STRIP=llvm-strip \
OBJCOPY=llvm-objcopy OBJDUMP=llvm-objdump \
./configure --prefix=/usr                     \
            --host=$SYSTARGET                 \
            --build=$(build-aux/config.guess) \
            --enable-install-program=hostname \
            --enable-no-install-program=kill,uptime
```

Compile e instale:

```bash
make
make DESTDIR=$ROOTFS install
```

<div style="display: flex; justify-content: space-between;">
  <a href="cap3-6.md">← Voltar</a>
  <a href="cap3-8.md">Próximo →</a>
</div>