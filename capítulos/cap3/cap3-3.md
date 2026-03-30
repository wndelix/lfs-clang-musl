<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

# • Flex 2.6.4

Gerador de analisadores léxicos (scanners) para tokenização de texto. Complementa Bison ao processar fluxos de caracteres e produzir tokens a partir de expressões regulares.

Faça umas correções usando o comando a seguir para não termos problemas de compilação:

```bash
sed -i 's/void \*malloc ();//' lib/malloc.c
sed -i '/#include <sys\/types.h>/a #include <stdlib.h>' lib/malloc.c

sed -i 's/void \*realloc ();//' lib/realloc.c
sed -i '/#include <sys\/types.h>/a #include <stdlib.h>' lib/realloc.c
```

Prepare-o para compilação:

```bash
ac_cv_func_malloc_0_nonnull=yes \
ac_cv_func_realloc_0_nonnull=yes \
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

Compile e instale:

```bash
make
make DESTDIR=$ROOTFS install
```

Crie um link simbólico para manter compatibilidade com programas mais antigos:

```bash
ln -sv flex $ROOTFS/bin/lex
```

<div style="display: flex; justify-content: space-between;">
  <a href="cap3-2.md">← Voltar</a>
  <a href="cap3-4.md">Próximo →</a>
</div>