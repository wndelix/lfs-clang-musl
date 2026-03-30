<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

## Criando um Layout Limitado de Diretório no Sistema de Arquivos

Crie o layout exigido de diretório emitindo os seguintes comandos como `root`:

```bash
mkdir -pv $ROOTFS/{etc,var} $ROOTFS/usr/{bin,lib,sbin}

for i in bin lib sbin; do
  ln -sv usr/$i $ROOTFS/$i
done

case $(uname -m) in
  x86_64) mkdir -pv $ROOTFS/lib64 ;;
esac
```

Os programas criado no capítulo 3 serão compilados por um compilador cruzado. Esse compilador cruzado será instalado em um diretório a parte para separá-lo de outros programas.

Como `root`, crie esse diretório com o seguinte comando:

```bash
mkdir -pv $ROOTFS/tools
```

Enquanto logado como `root`, até mesmo um único erro pode danificar ou até destruir seu sistema. Por conta disso, iremos adicionar um usuário desprivilegiado no sistema anfitrião. Você pode usar até o seu usuário, mas para tornar a configuração de um ambiente limpo e funcional mais fácil é aconselhado criar um novo usuário. Para criar esse usuário, execute o seguinte comando como `root`:

```bash
groupadd builder
useradd -s /bin/bash -g builder -m -k /dev/null builder
```

Se quiser logar no usuário `builder` por um usuário desprivilegiado ou por uma interface de usuário (DE), adicione uma senha ao usuário `builder` com o seguinte comando:

```bash
passwd builder
```

>[!IMPORTANT]
>
>Algumas distribuições carregam automaticamente o arquivo `/etc/bash.bashrc` ao iniciar o Bash. Esse arquivo pode modificar o ambiente do usuário `builder`, interferindo na compilação de pacotes e comprometendo a reprodutibilidade do sistema. Para garantir um ambiente limpo para o usuário `builder`, como `root`, verifique se esse arquivo existe e desative-o temporariamente:
>
> ```bash
> [ ! -e /etc/bash.bashrc ] || mv -v /etc/bash.bashrc /etc/bash.bashrc.NOUSE
> ```
>
> Quando o usuário `builder` não ser mais necessário (no início do [Capítulo 4 - Entrando no Chroot e Construindo Ferramentas Temporárias Adicionais](../cap4/cap4-2.md)), você pode restaurar `/etc/bash.bashrc` sem problema algum.

Conceda a `builder` acesso total a todos os diretórios sob $ROOTFS tornando `builder` dono do diretório:

```bash
chown -Rv builder $ROOTFS/{usr,var,etc,tools,sources}

case $(uname -m) in
  x86_64) chown -v builder $ROOTFS/lib64 ;;
esac
```

Agora entre com o novo usuário:

```bash
su - builder
```

<div style="display: flex; justify-content: space-between;">
  <a href="cap1-6.md">← Voltar</a>
  <a href="cap1-8.md">Próximo →</a>
</div>