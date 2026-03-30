<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

# • File 5.46

Examina arquivos consultando base de dados de "magic numbers" para determinar tipo real. Identifica executáveis, imagens, arquivos comprimidos e textos independente da extensão do nome.

O comando file no anfitrião precisa ser da mesma versão que estamos construindo com a finalidade de criar o arquivo de assinatura. Execute os seguintes comandos para produzir uma cópia temporária do comando file:

```bash
mkdir build
pushd build
  ../configure --disable-bzlib      \
               --disable-libseccomp \
               --disable-xzlib      \
               --disable-zlib
  make
popd
```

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
            --build=$(./config.guess)
```

Compile e instale:

```bash
make FILE_COMPILE=$(pwd)/build/src/file
make DESTDIR=$ROOTFS install
```

Remova o arquivo de arquivamento do libtool pois ele é danoso para compilação cruzada:

```bash
rm -v $ROOTFS/usr/lib/libmagic.la
```

<div style="display: flex; justify-content: space-between;">
  <a href="cap3-8.md">← Voltar</a>
  <a href="cap3-10.md">Próximo →</a>
</div>