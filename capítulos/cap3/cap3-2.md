<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

# • Bison 3.8.2

Gerador de analisadores sintáticos (parsers) compatível com yacc. Processa gramáticas e gera código C para análise sintática, fundamental para compiladores e interpretadores.

Prepare-o para compilação:

```bash
AS=clang \
CC="clang --target=$SYSTARGET --sysroot=$ROOTFS" \
CXX="clang++ --target=$SYSTARGET --sysroot=$ROOTFS -stdlib=libc++ -rtlib=compiler-rt -unwindlib=libunwind" \
AR=llvm-ar LD=ld.lld NM=llvm-nm \
READELF=llvm-readelf RANLIB=llvm-ranlib \
SIZE=llvm-size STRIP=llvm-strip \
OBJCOPY=llvm-objcopy OBJDUMP=llvm-objdump \
./configure --prefix=/usr \
            --host=$SYSTARGET \
            --build=$(build-aux/config.guess)
```

Compile e instale o Bison:

```bash
make
make DESTDIR=$ROOTFS install
```

<div style="display: flex; justify-content: space-between;">
  <a href="cap3-1.md">← Voltar</a>
  <a href="cap3-3.md">Próximo →</a>
</div>