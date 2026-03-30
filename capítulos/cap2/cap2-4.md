<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

# • compiler-rt 21.1.8

Biblioteca de tempo de execução (runtime) desenvolvida como parte do projeto LLVM. O compiler-rt fornece implementações altamente otimizadas de funções de baixo nível essenciais para a infraestrutura do compilador, especialmente para o Clang.

Para preservar a integridade da árvore de diretórios que estamos usando para compilar o clang e seus runtimes, faça uma cópia da pasta compiler-rt pois vamos modificar-la para esquivar da dependência circular entre compiler-rt e libcxxabi e libcxx:

```bash
cp -r compiler-rt compiler-rt.bak
```

Configure a compilação:

```bash
cmake -G Ninja -S compiler-rt -B build \
 -DCMAKE_BUILD_TYPE=Release \
 -DCMAKE_INSTALL_PREFIX=/usr/lib/clang/21 \
 -DCMAKE_SYSROOT=$ROOTFS \
 -DCMAKE_C_COMPILER=$ROOTFS/tools/bin/clang \
 -DCMAKE_AR=$ROOTFS/tools/bin/llvm-ar \
 -DCMAKE_RANLIB=$ROOTFS/tools/bin/llvm-ranlib \
 -DCMAKE_C_COMPILER_TARGET=$SYSTARGET \
 -DCMAKE_FIND_ROOT_PATH=$ROOTFS \
 -DCMAKE_FIND_ROOT_PATH_MODE_LIBRARY=ONLY \
 -DCMAKE_FIND_ROOT_PATH_MODE_INCLUDE=ONLY \
 -DCMAKE_TRY_COMPILE_TARGET_TYPE=STATIC_LIBRARY \
 -DCOMPILER_RT_BUILD_BUILTINS=ON \
 -DCOMPILER_RT_BUILD_CRT=ON \
 -DCOMPILER_RT_BUILD_SANITIZERS=OFF \
 -DCOMPILER_RT_BUILD_XRAY=OFF \
 -DCOMPILER_RT_BUILD_LIBFUZZER=OFF \
 -DCOMPILER_RT_BUILD_PROFILE=OFF \
 -DCOMPILER_RT_DEFAULT_TARGET_ONLY=ON \
 -DCOMPILER_RT_EXCLUDE_ATOMIC_BUILTIN=OFF \
 -DLLVM_ENABLE_PER_TARGET_RUNTIME_DIR=ON
```

Há um arquivo `gcc_personality_v0.c` no compiler-rt que contém código de tratamento de exceções herdado do GCC. Ele depende de uma libc completa, que não temos ainda neste estágio. Para evitar falhas de compilação, omita-o com o comando a seguir:

```bash
sed -i '/gcc_personality_v0.c/d' compiler-rt/lib/builtins/CMakeLists.txt
```

Compile e instale:

```bash
DESTDIR=$ROOTFS ninja -C build install-builtins
DESTDIR=$ROOTFS ninja -C build install-crt
```

Remova o diretório que modificamos e renomeie o backup anteriormente feito com o nome do diretório original:

```bash
rm -rf compiler-rt
mv compiler-rt.bak compiler-rt
```

Remova o diretório de compilação:

```bash
rm -rf build
```

Quando você compila algo com Clang, ele procura os runtimes em seu **resource directory** (encontrado com `clang -print-resource-dir`). Os arquivos que compilamos estão em `$ROOTFS/usr/lib/clang/21/lib/$SYSTARGET/`, mas esse Clang procura os arquivos em `$ROOTFS/tools/usr/lib/clang/21/lib/$SYSTARGET/` Crie links simbólicos apontando para os arquivos que acabamos de instalar executando o comando a seguir. 

```bash
RESOURCE_DIR=$(clang -print-resource-dir)
SYSTARGET=$(clang -print-target-triple)

mkdir -p "$RESOURCE_DIR/lib/$SYSTARGET"

ln -sv "$ROOTFS/usr/lib/clang/21/lib/$SYSTARGET/libclang_rt.builtins.a" "$RESOURCE_DIR/lib/$SYSTARGET/libclang_rt.builtins.a"
ln -sv "$ROOTFS/usr/lib/clang/21/lib/$SYSTARGET/clang_rt.crtbegin.o" "$RESOURCE_DIR/lib/$SYSTARGET/clang_rt.crtbegin.o"
ln -sv "$ROOTFS/usr/lib/clang/21/lib/$SYSTARGET/clang_rt.crtend.o" "$RESOURCE_DIR/lib/$SYSTARGET/clang_rt.crtend.o"
```

Isso é necessário para que o Clang (Fase 1) possa compilar binários com exito.

<div style="display: flex; justify-content: space-between;">
  <a href="cap2-3.md">← Voltar</a>
  <a href="cap2-5.md">Próximo →</a>
</div>