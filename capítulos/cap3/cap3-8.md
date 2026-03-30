<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

# • Diffutils 3.12

Utilitários para comparação de arquivos e diretórios. Identifica e exibe diferenças em vários formatos, gerando listas de mudanças aplicáveis entre versões de arquivo.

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
            gl_cv_func_strcasecmp_works=y
```

Compile e instale:

```bash
make
make DESTDIR=$ROOTFS install
```

<div style="display: flex; justify-content: space-between;">
  <a href="cap3-7.md">← Voltar</a>
  <a href="cap3-9.md">Próximo →</a>
</div>