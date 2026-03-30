<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

## Introdução

Este capítulo mostra como construir um compilador cruzado e as ferramentas associadas usando o ambiente do sistema host. Os programas compilados neste capítulo serão instalados em um diretório dedicado para mantê-los separados dos arquivos instalados nos capítulos seguintes. Entretanto, as bibliotecas serão instaladas em seu diretório final.

Aqui estão algumas coisas que você deve saber a respeito de construir cada pacote.

- Alguns pacotes são remendados antes da compilação, porém somente quando for necessário para contornar um problema. Porém às vezes, quando o mesmo pacote for construído mais que uma vez, o remendo não é necessário imediatamente. Portanto, não se preocupe se as instruções para um remendo baixado pareçam estar ausentes.

- Durante a compilação da maioria dos pacotes, alguns avisos aparecerão na tela. Esses são normais e seguramente podem ser ignorados. Esses alertas usualmente são a respeito do uso de flags não usadas ou do uso de sintaxe C ou C++ obsoleta, porém não inválida.

Certifique-se pela última vez se a variável de ambiente `ROOTFS` está configurada corretamente:

```bash
echo $ROOTFS
```

Lembre-se que as instruções de construção assumem que as exigências do sistema anfitrião, incluindo links simbólicos, tenham sido configuradas adequadamente.

Por último, aqui está um pequeno guia do processo de construção.

1. Assumindo que todos os pacotes e remendos (patches) estejam em `$ROOTFS/sources/pkgs` e `$ROOTFS/sources/patches`, entre no diretório `$ROOTFS/sources/pkgs`.

2. Para cada pacote:
    - Usando o programa *tar*, extraia o pacote para ser construído. Nesse capítulo e no [Capítulo 3 - Compilando Cruzadamente Ferramentas Temporárias](../cap3/cap3-1.md), certifique de que esteja como usuário `builder` quando extrair o pacote. E não use nenhum método, exceto o comando *tar* para extrair o conteúdo do pacote. Notadamente, usar o comando `cp -R` para copiar a árvore do código fonte para outro lugar pode destruir carimbos de tempo na árvore do fonte e causar falha de construção.

    Exemplo de extração de pacote: `tar -xf foo-bar.tar.xz`

    - Mude para o diretório criado quando o pacote foi extraído.

    - Siga as instruções para construir o pacote. Exceto se você sabe do que está fazendo.

    - Mude de volta para o diretório das fontes quando a construção estiver completa.

    - Delete o diretório da fonte extraída, a menos que instruído o contrário.

Por fim, entre no diretório das fontes com o comando a seguir, ou se você mudou o caminho do diretório das fontes, modifique o caminho do comando para o diretório adequado:

```bash
cd $ROOTFS/sources/pkgs
```

<div style="display: flex; justify-content: space-between;">
  <a href="../cap1/cap1-9.md">← Voltar ao Capítulo Anterior</a>
  <a href="cap2-2.md">Próximo →</a>
</div>