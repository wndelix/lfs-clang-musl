<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

# • Cabeçalhos do Musl 1.2.6

São arquivos fornecidos pela própria biblioteca musl, que permitem aos programas C acessar as funções da libc.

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