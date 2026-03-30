<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

# • Cabeçalhos do Kernel Linux 6.19.9

Expõem a API do kernel para uso pela libc. Interfaces necessárias para que musl acesse funcionalidades do sistema operacional.

Certifique-se de que não existem arquivos obsoletos embutidos no pacote: 

```bash
make mrproper
```

Compile os cabeçalhos e os instale na raiz do sistema que estamos construindo:

```bash
make headers
find usr/include -type f ! -name '*.h' -delete
cp -rv usr/include $ROOTFS/usr
```

<div style="display: flex; justify-content: space-between;">
  <a href="cap2-4.md">← Voltar</a>
  <a href="cap2-6.md">Próximo →</a>
</div>