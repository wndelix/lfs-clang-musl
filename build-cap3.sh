#!/bin/bash
# =============================================================================
# build-cap3.sh — Compilação cruzada dos pacotes base (Capítulo 3)
# Projeto: LinuxDoZero  |  https://github.com/wende1xp/LinuxDoZero
#
# Execute como o usuário builder (ou equivalente ao lfs do LFS).
# Certifique-se de que $SYSTARGET e $ROOTFS estão definidos antes de rodar.
# =============================================================================

set -e  # Aborta se qualquer comando falhar
set -u  # Trata variáveis não definidas como erro

# --- Verificação de ambiente --------------------------------------------------

if [ -z "${SYSTARGET:-}" ] || [ -z "${ROOTFS:-}" ]; then
    echo "ERRO: As variáveis SYSTARGET e ROOTFS precisam estar definidas."
    echo "  Exemplo:"
    echo "    export SYSTARGET=x86_64-linux-musl"
    echo "    export ROOTFS=/mnt/rootfs"
    exit 1
fi

PKGS=/mnt/sources/pkgs
cd "$PKGS"

echo "=============================================="
echo " LinuxDoZero — Capítulo 3: Pacotes base"
echo " SYSTARGET : $SYSTARGET"
echo " ROOTFS    : $ROOTFS"
echo " PKGS      : $PKGS"
echo "=============================================="

# --- Funções auxiliares -------------------------------------------------------

# Extrai o tarball e entra no diretório resultante.
# Define a variável global SRCDIR com o nome do diretório extraído.
extract_and_enter() {
    local tarball="$1"
    echo ""
    echo ">>> Extraindo $tarball ..."
    tar -xf "$tarball"
    SRCDIR=$(tar -tf "$tarball" | head -1 | cut -d/ -f1)
    cd "$PKGS/$SRCDIR"
}

# Volta para $PKGS e apaga o diretório fonte para liberar espaço.
cleanup() {
    cd "$PKGS"
    echo ">>> Removendo $1 ..."
    rm -rf "$1"
}

# Flags de toolchain comuns — reutilizadas em quase todos os pacotes
COMMON_ENV=(
    AS=clang
    AR=llvm-ar
    LD=ld.lld
    NM=llvm-nm
    READELF=llvm-readelf
    RANLIB=llvm-ranlib
    SIZE=llvm-size
    STRIP=llvm-strip
    OBJCOPY=llvm-objcopy
    OBJDUMP=llvm-objdump
)
CC_CROSS="clang --target=$SYSTARGET --sysroot=$ROOTFS"
CXX_CROSS="clang++ --target=$SYSTARGET --sysroot=$ROOTFS -stdlib=libc++ -rtlib=compiler-rt -unwindlib=libunwind"

# =============================================================================
# 1. Bison 3.8.2
# =============================================================================
echo ""; echo "=============================="
echo " [1/18] Bison 3.8.2"; echo "=============================="
extract_and_enter bison-3.8.2.tar.xz

env "${COMMON_ENV[@]}" \
    CC="$CC_CROSS" \
    CXX="$CXX_CROSS" \
    ./configure --prefix=/usr \
                --host=$SYSTARGET \
                --build=$(build-aux/config.guess)

make
make DESTDIR=$ROOTFS install
cleanup bison-3.8.2

# =============================================================================
# 2. Flex 2.6.4
# =============================================================================
echo ""; echo "=============================="
echo " [2/18] Flex 2.6.4"; echo "=============================="
extract_and_enter flex-2.6.4.tar.gz

sed -i 's/void \*malloc ();//' lib/malloc.c
sed -i '/#include <sys\/types.h>/a #include <stdlib.h>' lib/malloc.c
sed -i 's/void \*realloc ();//' lib/realloc.c
sed -i '/#include <sys\/types.h>/a #include <stdlib.h>' lib/realloc.c

env "${COMMON_ENV[@]}" \
    ac_cv_func_malloc_0_nonnull=yes \
    ac_cv_func_realloc_0_nonnull=yes \
    CC="$CC_CROSS" \
    CXX="$CXX_CROSS" \
    ./configure --prefix=/usr \
                --host=$SYSTARGET \
                --build=$(build-aux/config.guess)

make
make DESTDIR=$ROOTFS install
ln -sv flex $ROOTFS/usr/bin/lex
cleanup flex-2.6.4

# =============================================================================
# 3. Ncurses 6.6
# =============================================================================
echo ""; echo "=============================="
echo " [3/18] Ncurses 6.6"; echo "=============================="
extract_and_enter ncurses-6.6.tar.gz

# Compila o tic nativo (necessário no host para instalar os terminfo)
mkdir build
pushd build
    ../configure --prefix=$ROOTFS/tools AWK=gawk
    make -C include
    make -C progs tic
    install progs/tic $ROOTFS/tools/bin
popd

env "${COMMON_ENV[@]}" \
    CC=clang \
    CFLAGS="--target=$SYSTARGET --sysroot=$ROOTFS" \
    CXX=clang++ \
    CXXFLAGS="--target=$SYSTARGET --sysroot=$ROOTFS -stdlib=libc++ -rtlib=compiler-rt -unwindlib=libunwind" \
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

make
make DESTDIR=$ROOTFS install

ln -sv libncursesw.so $ROOTFS/usr/lib/libncurses.so
ln -sv libncurses.so  $ROOTFS/usr/lib/libtinfo.so
ln -sv libncurses.so  $ROOTFS/usr/lib/libtinfow.so
cleanup ncurses-6.6

# =============================================================================
# 4. Bash 5.3
# =============================================================================
echo ""; echo "=============================="
echo " [4/18] Bash 5.3"; echo "=============================="
extract_and_enter bash-5.3.tar.gz

# Valores que o script de configuração não consegue determinar em cross-compile
cat > config.cache << "EOF"
ac_cv_func_mmap_fixed_mapped=yes
ac_cv_func_strcoll_works=yes
ac_cv_func_working_mktime=yes
bash_cv_func_sigsetjmp=present
bash_cv_getcwd_malloc=yes
bash_cv_job_control_missing=present
bash_cv_printf_a_format=yes
bash_cv_sys_named_pipes=present
bash_cv_ulimit_maxfds=yes
bash_cv_under_sys_siglist=yes
bash_cv_unusable_rtsigs=no
gt_cv_int_divbyzero_sigfpe=yes
EOF

env "${COMMON_ENV[@]}" \
    CFLAGS_FOR_BUILD="-std=gnu17" \
    CC=clang \
    CFLAGS="--target=$SYSTARGET --sysroot=$ROOTFS -std=gnu17" \
    CXX=clang++ \
    CXXFLAGS="--target=$SYSTARGET --sysroot=$ROOTFS -stdlib=libc++ -rtlib=compiler-rt -unwindlib=libunwind" \
    ./configure --prefix=/usr                      \
                --build=$(sh support/config.guess) \
                --host=$SYSTARGET                  \
                --without-bash-malloc              \
                --cache-file=config.cache

make
make DESTDIR=$ROOTFS install
cleanup bash-5.3

# =============================================================================
# 5. M4 1.4.21
# =============================================================================
echo ""; echo "=============================="
echo " [5/18] M4 1.4.21"; echo "=============================="
extract_and_enter m4-1.4.21.tar.xz

env "${COMMON_ENV[@]}" \
    CC="$CC_CROSS" \
    CXX="$CXX_CROSS" \
    ./configure --prefix=/usr \
                --host=$SYSTARGET \
                --build=$(build-aux/config.guess)

make
make DESTDIR=$ROOTFS install
cleanup m4-1.4.21

# =============================================================================
# 6. Coreutils 9.10
# =============================================================================
echo ""; echo "=============================="
echo " [6/18] Coreutils 9.10"; echo "=============================="
extract_and_enter coreutils-9.10.tar.xz

env "${COMMON_ENV[@]}" \
    CC="$CC_CROSS" \
    CXX="$CXX_CROSS" \
    ./configure --prefix=/usr                     \
                --host=$SYSTARGET                 \
                --build=$(build-aux/config.guess) \
                --enable-install-program=hostname \
                --enable-no-install-program=kill,uptime

make
make DESTDIR=$ROOTFS install
cleanup coreutils-9.10

# =============================================================================
# 7. Diffutils 3.12
# =============================================================================
echo ""; echo "=============================="
echo " [7/18] Diffutils 3.12"; echo "=============================="
extract_and_enter diffutils-3.12.tar.xz

env "${COMMON_ENV[@]}" \
    CC="$CC_CROSS" \
    CXX="$CXX_CROSS" \
    ./configure --prefix=/usr                     \
                --host=$SYSTARGET                 \
                --build=$(build-aux/config.guess) \
                gl_cv_func_strcasecmp_works=y

make
make DESTDIR=$ROOTFS install
cleanup diffutils-3.12

# =============================================================================
# 8. File 5.46
# =============================================================================
echo ""; echo "=============================="
echo " [8/18] File 5.46"; echo "=============================="
extract_and_enter file-5.46.tar.gz

# Compila uma cópia nativa do file — deve ser a mesma versão
mkdir build
pushd build
    ../configure --disable-bzlib      \
                 --disable-libseccomp \
                 --disable-xzlib      \
                 --disable-zlib
    make
popd

env "${COMMON_ENV[@]}" \
    CC="$CC_CROSS" \
    CXX="$CXX_CROSS" \
    ./configure --prefix=/usr     \
                --host=$SYSTARGET \
                --build=$(./config.guess)

make FILE_COMPILE=$(pwd)/build/src/file
make DESTDIR=$ROOTFS install
rm -v $ROOTFS/usr/lib/libmagic.la
cleanup file-5.46

# =============================================================================
# 9. Findutils 4.10.0
# =============================================================================
echo ""; echo "=============================="
echo " [9/18] Findutils 4.10.0"; echo "=============================="
extract_and_enter findutils-4.10.0.tar.xz

env "${COMMON_ENV[@]}" \
    CC="$CC_CROSS" \
    CXX="$CXX_CROSS" \
    ./configure --prefix=/usr                     \
                --localstatedir=/var/lib/locate   \
                --host=$SYSTARGET                 \
                --build=$(build-aux/config.guess)

make
make DESTDIR=$ROOTFS install
cleanup findutils-4.10.0

# =============================================================================
# 10. Gawk 5.3.2
# =============================================================================
echo ""; echo "=============================="
echo " [10/18] Gawk 5.3.2"; echo "=============================="
extract_and_enter gawk-5.3.2.tar.xz

sed -i 's/extras//' Makefile.in

env "${COMMON_ENV[@]}" \
    CC="$CC_CROSS" \
    CXX="$CXX_CROSS" \
    ./configure --prefix=/usr                     \
                --host=$SYSTARGET                 \
                --build=$(build-aux/config.guess)

make
make DESTDIR=$ROOTFS install
cleanup gawk-5.3.2

# =============================================================================
# 11. Grep 3.12
# =============================================================================
echo ""; echo "=============================="
echo " [11/18] Grep 3.12"; echo "=============================="
extract_and_enter grep-3.12.tar.xz

env "${COMMON_ENV[@]}" \
    CC="$CC_CROSS" \
    CXX="$CXX_CROSS" \
    ./configure --prefix=/usr                     \
                --host=$SYSTARGET                 \
                --build=$(build-aux/config.guess)

make
make DESTDIR=$ROOTFS install
cleanup grep-3.12

# =============================================================================
# 12. Gzip 1.14
# =============================================================================
echo ""; echo "=============================="
echo " [12/18] Gzip 1.14"; echo "=============================="
extract_and_enter gzip-1.14.tar.xz

env "${COMMON_ENV[@]}" \
    CC="$CC_CROSS" \
    CXX="$CXX_CROSS" \
    ./configure --prefix=/usr \
                --host=$SYSTARGET

make
make DESTDIR=$ROOTFS install
cleanup gzip-1.14

# =============================================================================
# 13. Xz 5.8.2
# =============================================================================
echo ""; echo "=============================="
echo " [13/17] Xz 5.8.2"; echo "=============================="
extract_and_enter xz-5.8.2.tar.xz

env "${COMMON_ENV[@]}" \
    CC="$CC_CROSS" \
    CXX="$CXX_CROSS" \
    ./configure --prefix=/usr                     \
                --host=$SYSTARGET                 \
                --build=$(build-aux/config.guess) \
                --disable-static                  \
                --docdir=/usr/share/doc/xz-5.8.2

make
make DESTDIR=$ROOTFS install
rm -v $ROOTFS/usr/lib/liblzma.la
cleanup xz-5.8.2

# =============================================================================
# 14. Make 4.4.1
# =============================================================================
echo ""; echo "=============================="
echo " [14/17] Make 4.4.1"; echo "=============================="
extract_and_enter make-4.4.1.tar.gz

env "${COMMON_ENV[@]}" \
    CC="$CC_CROSS" \
    CXX="$CXX_CROSS" \
    ./configure --prefix=/usr                     \
                --host=$SYSTARGET                 \
                --build=$(build-aux/config.guess)

make
make DESTDIR=$ROOTFS install
cleanup make-4.4.1

# =============================================================================
# 15. Patch 2.8
# =============================================================================
echo ""; echo "=============================="
echo " [15/17] Patch 2.8"; echo "=============================="
extract_and_enter patch-2.8.tar.xz

env "${COMMON_ENV[@]}" \
    CC="$CC_CROSS" \
    CXX="$CXX_CROSS" \
    ./configure --prefix=/usr                     \
                --host=$SYSTARGET                 \
                --build=$(build-aux/config.guess)

make
make DESTDIR=$ROOTFS install
cleanup patch-2.8

# =============================================================================
# 16. Sed 4.9
# =============================================================================
echo ""; echo "=============================="
echo " [16/17] Sed 4.9"; echo "=============================="
extract_and_enter sed-4.9.tar.xz

env "${COMMON_ENV[@]}" \
    CC="$CC_CROSS" \
    CXX="$CXX_CROSS" \
    ./configure --prefix=/usr                     \
                --host=$SYSTARGET                 \
                --build=$(build-aux/config.guess)

make
make DESTDIR=$ROOTFS install
cleanup sed-4.9

# =============================================================================
# 17. Tar 1.35
# =============================================================================
echo ""; echo "=============================="
echo " [17/17] Tar 1.35"; echo "=============================="
extract_and_enter tar-1.35.tar.xz

env "${COMMON_ENV[@]}" \
    CC="$CC_CROSS" \
    CXX="$CXX_CROSS" \
    ./configure --prefix=/usr                     \
                --host=$SYSTARGET                 \
                --build=$(build-aux/config.guess)

make
make DESTDIR=$ROOTFS install
cleanup tar-1.35

# =============================================================================
echo ""
echo "=============================================="
echo " Capítulo 3 concluído com sucesso!"
echo "=============================================="
