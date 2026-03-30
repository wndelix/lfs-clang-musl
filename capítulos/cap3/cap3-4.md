<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

# • Ncurses 6.6

Biblioteca para construir interfaces de texto portáveis em modo caractere. Abstrai diferenças entre terminais, fornecendo controle de cores, posicionamento de cursor e gerenciamento de janelas.

Primeiro, execute os seguintes comandos para construir o programa tic no anfitrião de construção. Nós o instalamos em $ROOTFS/tools de forma que ele seja encontrado no PATH quando necessário:

```bash
mkdir build
pushd build
  ../configure --prefix=$ROOTFS/tools AWK=gawk
  make -C include
  make -C progs tic
  install progs/tic $ROOTFS/tools/bin
popd
```

Prepare-o para compilação:

```bash
AS=clang \
CC=clang \
CFLAGS="--target=$SYSTARGET --sysroot=$ROOTFS" \
CXX=clang++ \
CXXFLAGS="--target=$SYSTARGET --sysroot=$ROOTFS -stdlib=libc++ -rtlib=compiler-rt -unwindlib=libunwind" \
AR=llvm-ar LD=ld.lld NM=llvm-nm \
READELF=llvm-readelf RANLIB=llvm-ranlib \
SIZE=llvm-size STRIP=llvm-strip \
OBJCOPY=llvm-objcopy OBJDUMP=llvm-objdump \
./configure --prefix=/usr                \
            --enable-overwrite           \
            --host=$SYSTARGET            \
            --build=$(./config.guess)    \
            --with-shared                \
            --without-normal             \
            --with-cxx-shared            \
            --without-debug              \
            --without-ada                \
            --disable-stripping          \
            AWK=gawk
```

Compile e instale o Bison:

```bash
make
make DESTDIR=$ROOTFS install
```

```bash
ln -sv libncursesw.so $ROOTFS/lib/libncurses.so
ln -sv libncurses.so $ROOTFS/lib/libtinfo.so
ln -sv libncurses.so $ROOTFS/lib/libtinfow.so
```

<div style="display: flex; justify-content: space-between;">
  <a href="cap3-3.md">← Voltar</a>
  <a href="cap3-5.md">Próximo →</a>
</div>