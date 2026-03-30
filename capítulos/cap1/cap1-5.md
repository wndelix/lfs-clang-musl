<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

## Montando a Nova Partição

Agora que temos um sistema de arquivos criado, a partição precisa ser montada, de forma que o sistema anfitrião consiga acessá-la. Este guia presume que o sistema de arquivos esteja montado no diretório `/mnt/linuxdozero`.

Crie o ponto de montagem e monte o sistema de arquivos do sistema com estes comandos:

```bash
mkdir -pv $ROOTFS
mount -v -t ext4 /dev/xxx $ROOTFS
```

Substitua `xxx` pelo nome da partição do `ROOTFS`.

Se estiver usando múltiplas partições para `ROOTFS` (por exemplo, uma para / e outra para /home), então monte-as como nesse exemplo:

```bash
mkdir -pv $ROOTFS
mount -v -t ext4 /dev/xxx $ROOTFS
mkdir -v $ROOTFS/home
mount -v -t ext4 /dev/yyy $ROOTFS/home
```

Substitua `xxx` e `yyy` pelos nomes apropriados das partições.

Configure o dono e o modo de permissão do diretório `$ROOTFS` como `root` e `755` caso a distribuição anfitriã tenha sido configurada para usar um padrão diferente para mkfs:

```bash
chown root:root $ROOTFS
chmod 755 $ROOTFS
```

Assegure-se de que essa nova partição não esteja montada com permissões que sejam restritivas demais (tais como as opções nosuid ou nodev). Execute o comando mount sem quaisquer parâmetros para ver quais opções estão configuradas para a partição montada. Se nosuid e (ou) nodev estiverem configuradas, a partição precisa ser remontada.

<div style="display: flex; justify-content: space-between;">
  <a href="cap1-4.md">← Voltar</a>
  <a href="cap1-6.md">Próximo →</a>
</div>