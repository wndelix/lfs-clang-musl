<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

## Pacotes e Remendos

Os pacotes e patches precisam ser armazenados em alguma partição conveniente durante a construção inteira. Além disso um diretório de trabalho é exigido para desempacotar os pacotes e construí-los.

Para criar esse diretório, execute o seguinte comando:

```bash
mkdir -pv $ROOTFS/sources/{patches,pkgs}
```

Torne esse diretório escrevível e *sticky*. *Sticky* significa que, mesmo que múltiplos usuários tiverem permissão de escrita sobre um diretório, apenas o dono conseguirá manipular o arquivo dentro de um diretório *sticky*. 

O seguinte comando habilitará os modos escrita e *sticky*:

```bash
chmod -v a+wt $ROOTFS/sources
```

Baixe o repositório do guia e copie os patches e a lista de pacotes para dentro do diretório de trabalho:

```bash
cd "$ROOTFS/sources"
git clone https://github.com/wende1xp/linuxdozero.git
cp -rv linuxdozero/patches/* patches
cp linuxdozero/sources.list pkgs
```

Sinta-se a vontade para remover o repositório, pois não será mais necessário:

```bash
rm -rf linuxdozero
```

Use o arquivo `sources.list` para baixar todos os pacotes necessários:

```bash
wget --input-file=$ROOTFS/sources/pkgs/sources.list --continue --directory-prefix=$ROOTFS/sources/pkgs
```

<div style="display: flex; justify-content: space-between;">
  <a href="cap1-5.md">← Voltar</a>
  <a href="cap1-7.md">Próximo →</a>
</div>