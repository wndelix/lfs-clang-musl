<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

Nesta fase, construiremos os runtimes mínimos do ecossistema do Clang, necessários para suportar programas em C++ e permitir a construção de uma toolchain mais completa e independente do sistema anfitrião. Os componentes instalados aqui formam a base do suporte a C++ no ambiente e substituem dependências típicas do GCC, como libstdc++ e libgcc.

# • Runtimes do Clang 21.1.8

Bibliotecas mínimas de suporte a C++ do ecossistema LLVM: libunwind (tratamento de exceções e stack unwinding), libcxxabi (suporte ABI para C++) e libcxx (implementação da stdlib C++). Substituem dependências típicas do GCC.

Configure a compilação:

```bash
cmake -G Ninja -S runtimes -B build \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_INSTALL_PREFIX=/usr \
  -DCMAKE_SYSROOT=$ROOTFS \
  -DCMAKE_C_COMPILER=$ROOTFS/tools/bin/clang \
  -DCMAKE_CXX_COMPILER=$ROOTFS/tools/bin/clang++ \
  -DCMAKE_AR=$ROOTFS/tools/bin/llvm-ar \
  -DCMAKE_RANLIB=$ROOTFS/tools/bin/llvm-ranlib \
  -DCMAKE_C_COMPILER_TARGET=$SYSTARGET \
  -DCMAKE_CXX_COMPILER_TARGET=$SYSTARGET \
  -DCMAKE_C_FLAGS="-fPIC -ftls-model=initial-exec" \
  -DCMAKE_CXX_FLAGS="-fPIC -stdlib=libc++ -ftls-model=initial-exec" \
  -DCMAKE_FIND_ROOT_PATH=$ROOTFS \
  -DCMAKE_FIND_ROOT_PATH_MODE_LIBRARY=ONLY \
  -DCMAKE_FIND_ROOT_PATH_MODE_INCLUDE=ONLY \
  -DLLVM_ENABLE_RUNTIMES="libunwind;libcxxabi;libcxx" \
  -DLIBUNWIND_USE_COMPILER_RT=ON \
  -DLIBUNWIND_ENABLE_SHARED=OFF \
  -DLIBUNWIND_ENABLE_STATIC=ON \
  -DLIBUNWIND_ENABLE_THREADS=OFF \
  -DLIBCXXABI_USE_COMPILER_RT=ON \
  -DLIBCXXABI_USE_LLVM_UNWINDER=ON \
  -DLIBCXXABI_HAS_CXA_THREAD_ATEXIT_IMPL=OFF \
  -DLIBCXXABI_ENABLE_SHARED=OFF \
  -DLIBCXXABI_ENABLE_STATIC=ON \
  -DLIBCXX_USE_COMPILER_RT=ON \
  -DLIBCXX_HAS_MUSL_LIBC=ON \
  -DLIBCXX_ENABLE_SHARED=OFF \
  -DLIBCXX_ENABLE_STATIC=ON \
  -DCMAKE_TRY_COMPILE_TARGET_TYPE=STATIC_LIBRARY
```

Compile e instale:

```bash
ninja -C build
DESTDIR=$ROOTFS ninja -C build install
```

<div style="display: flex; justify-content: space-between;">
  <a href="cap2-7.md">← Voltar</a>
  <a href="../cap3/cap3-1.md">Próximo Capítulo →</a>
</div>