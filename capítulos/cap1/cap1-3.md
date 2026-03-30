<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

## Criando um Sistema de Arquivos na Partição

Uma partição é apenas um intervalo de setores em uma unidade de disco, delimitados por fronteiras configuradas em uma tabela de partição. Antes do sistema operacional conseguir usar uma partição para armazenar quaisquer arquivos, a partição precisa estar formatada para conter um sistema de arquivos, tipicamente consistindo de um rótulo, blocos de diretório, blocos de dados e um esquema de indexação para localizar um arquivo em particular mediante demanda. O sistema de arquivos também auxilia o SO a manter rastreio do espaço livre na partição; reservar os setores necessários quando um arquivo novo for criado ou um arquivo existente for estendido; e reciclar os segmentos de dados livres criados quando arquivos são deletados. Possivelmente também forneça suporte para redundância de dados e para recuperação dos erros.

Esse sistema consegue usar qualquer sistema de arquivos reconhecido pelo kernel Linux, com adaptações mínimas no fluxo de construção do sistema, mas os tipos mais comuns são *ext3* e *ext4*. A escolha do sistema de arquivos certo pode ser complexa; depende das características dos arquivos e do tamanho da partição. Por exemplo:

- ext2
é adequado para partições pequenas que são atualizadas com pouca frequência tais como /boot.

- ext3
é uma atualização do ext2 que inclui um diário para ajudar a recuperar a situação da partição no caso de desligamento inadequado. É comumente usada como sistema de arquivos de propósito geral.

- ext4
é a versão mais recente da família ext de sistemas de arquivos. Ela fornece várias capacidades novas incluindo carimbos de tempo em nano segundos; criação e uso de arquivos muito grandes (até 16 TB); e melhoramentos de velocidade.

Outros sistemas de arquivos, incluindo *FAT32*, *NTFS*, *JFS* e *XFS* são úteis para propósitos especializados. Mais informação a respeito desses sistemas de arquivos, e de muitos outros, pode ser encontrada em https://wiki.archlinux.org/title/File_systems_(Portugu%C3%AAs).

Esse guia assume que o sistema de arquivos raiz (/) é do tipo *ext4*. Para criar um sistema de arquivos *ext4* na partição que será usada, emita o seguinte comando:

```bash
mkfs -v -t ext4 /dev/xxx
```

Substitua `xxx` pelo nome da partição utilizada.

O guia também assume que o sistema de arquivos da pasta EFI (/boot/efi) seja do tipo *FAT32*. Para criar um sistema de arquivos *FAT32* em uma partição que será utilizado, emita o seguinte comando:

```bash
mkfs -v -t vfat /dev/xxx
```

Substitua `xxx` pelo nome da partição utilizada.

Se você estiver usando uma partição swap existente, então não há necessidade de formatá-la. Se uma nova partição *swap* foi criada, ela precisará ser inicializada com este comando:

```bash
mkswap /dev/yyy
```

Substitua `yyy` pelo nome da partição *swap*.

<div style="display: flex; justify-content: space-between;">
  <a href="cap1-2.md">← Voltar</a>
  <a href="cap1-4.md">Próximo →</a>
</div>