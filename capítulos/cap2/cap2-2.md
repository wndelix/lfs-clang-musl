<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

Nesta fase, construiremos uma versão inicial do LLVM/Clang que será utilizada, de forma temporária, como base para todo o restante do sistema. A configuração utilizada constrói apenas os componentes essenciais:

- *clang*: o compilador C/C++
- *lld*: o linker do LLVM

Outros componentes e runtimes não serão incluídos neste momento, para evitar dependências circulares e simplificar o ambiente inicial. Nos próximos passos, essa toolchain será utilizada para compilar bibliotecas fundamentais como a libc (musl) e os runtimes do próprio LLVM, eliminando gradualmente qualquer dependência do sistema anfitrião.

# • LLVM 21.1.8 (Fase 1)

Coleção modular de tecnologias de compiladores e ferramentas. Constrói componentes essenciais iniciais: clang (compilador C/C++) e lld (linker). Será base temporária para compilar bibliotecas fundamentais.

Aplique as correções necessárias usando esse loop que aplica todas elas automaticamente:

```bash
for patch in $ROOTFS/sources/patches/llvm/*.patch; do
    echo "Aplicando $patch..."
    patch -Np1 --quiet < "$patch" || exit 1
done
```

Agora prepare o LLVM para compilação:

```bash
cmake -G Ninja -S llvm -B build \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_INSTALL_PREFIX=$ROOTFS/tools \
  -DCMAKE_C_COMPILER=clang \
  -DCMAKE_CXX_COMPILER=clang++ \
  -DLLVM_ENABLE_PROJECTS="clang;lld" \
  -DLLVM_TARGETS_TO_BUILD="X86" \
  -DLLVM_ENABLE_RUNTIMES="" \
  -DLLVM_DEFAULT_TARGET_TRIPLE=$SYSTARGET \
  -DLLVM_USE_LINKER=lld \
  -DCLANG_DEFAULT_LINKER=lld \
  -DCLANG_DEFAULT_RTLIB=compiler-rt \
  -DCLANG_DEFAULT_UNWINDLIB=libunwind \
  -DLLVM_INCLUDE_TESTS=OFF \
  -DLLVM_INCLUDE_EXAMPLES=OFF \
  -DLLVM_INCLUDE_BENCHMARKS=OFF \
  -DLLVM_ENABLE_BINDINGS=OFF \
  -DLLVM_BUILD_TOOLS=ON \
  -DLLVM_BUILD_UTILS=ON
```

Compile e instale o pacote:

```bash
ninja -C build
ninja -C build install/strip
```

Não remova a árvore de diretórios, pois ainda vamos utilizá-la para compilar os subprojetos compiler-rt, libunwind, libcxxabi e libcxx, e futuramente o LLVM (Fase 2). Remova apenas o diretório de compilação:

```bash
rm -rf build
```

<div style="display: flex; justify-content: space-between;">
  <a href="cap2-1.md">← Voltar</a>
  <a href="cap2-3.md">Próximo →</a>
</div>