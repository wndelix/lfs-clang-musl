<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

# • M4 1.4.21

Processador de macros de propósito geral. Expande macros por substituição textual parametrizada. Amplamente usado internamente por Autotools para gerar scripts de configuração.

Prepare para compilação:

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

Compile e instale:

```bash
make
make DESTDIR=$ROOTFS install
```

<div style="display: flex; justify-content: space-between;">
  <a href="cap3-5.md">← Voltar</a>
  <a href="cap3-7.md">Próximo →</a>
</div>