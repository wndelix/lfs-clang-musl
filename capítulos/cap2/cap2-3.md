<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

# • Cabeçalhos do Musl 1.2.6

Arquivos de interface que permitem programas C acessar funções da libc. Necessários como requisito mínimo para compilar compiler-rt e posterior compilação completa do musl.

Para posteriormente compilar compiler-rt, devemos instalar os cabeçalhos do musl para atender seus requirementos mínimos: 

Configure a compilação:

```bash
CC=clang ./configure --prefix=/usr --syslibdir=/lib --target=$SYSTARGET --disable-gcc-wrapper
```

Compile os cabeçalhos e os instale na raiz do sistema que estamos construindo:

```bash
make DESTDIR=$ROOTFS install-headers
```

Não remova a árvore de diretórios por enquanto pois ainda compilaremos o musl por completo, limpe somente nossa compilação:

```bash
make clean
```

<div style="display: flex; justify-content: space-between;">
  <a href="cap2-2.md">← Voltar</a>
  <a href="cap2-4.md">Próximo →</a>
</div>