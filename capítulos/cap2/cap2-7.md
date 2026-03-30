<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

# • libatomic-chimera 0.90.0

Compile e instale:

```bash
make CC="clang --target=$SYSTARGET --sysroot=$ROOTFS -rtlib=compiler-rt -fuse-ld=lld -nostdlib -nodefaultlibs" PREFIX=/usr LIBDIR=/usr/lib
make CC="clang --target=$SYSTARGET --sysroot=$ROOTFS -rtlib=compiler-rt -fuse-ld=lld -nostdlib -nodefaultlibs" PREFIX=/usr LIBDIR=/usr/lib DESTDIR=$ROOTFS install
```

<div style="display: flex; justify-content: space-between;">
  <a href="cap2-6.md">← Voltar</a>
  <a href="cap2-8.md">Próximo →</a>
</div>