<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

# • Bash 5.3

Shell de linha de comando Bourne-Again SHell. Oferece linguagem de script completa com histórico interativo, aliases, arrays e expressões aritméticas. Shell padrão em sistemas Linux modernos.

A compilação cruzada do script de configuração não determina os valores corretos para o seguinte. Defina os valores manualmente:

```bash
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
```

Prepare o Bash para compilação:

```bash
CFLAGS_FOR_BUILD="-std=gnu17" \
AS=clang \
CC=clang \
CFLAGS="--target=$SYSTARGET --sysroot=$ROOTFS -std=gnu17" \
CXX=clang++ \
CXXFLAGS="--target=$SYSTARGET --sysroot=$ROOTFS -stdlib=libc++ -rtlib=compiler-rt -unwindlib=libunwind" \
AR=llvm-ar LD=ld.lld NM=llvm-nm \
READELF=llvm-readelf RANLIB=llvm-ranlib \
SIZE=llvm-size STRIP=llvm-strip \
OBJCOPY=llvm-objcopy OBJDUMP=llvm-objdump \
./configure --prefix=/usr                      \
            --build=$(sh support/config.guess) \
            --host=$SYSTARGET                  \
            --without-bash-malloc              \
            --cache-file=config.cache
```

Compile e instale:

```bash
make
make DESTDIR=$ROOTFS install
```

Faça um link para os aplicativos que usam `sh` para um shell:

```
ln -sv bash $ROOTFS/bin/sh
```

<div style="display: flex; justify-content: space-between;">
  <a href="cap3-4.md">← Voltar</a>
  <a href="cap3-6.md">Próximo →</a>
</div>