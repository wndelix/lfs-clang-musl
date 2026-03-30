<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

## Configurando o Ambiente

Configure um bom ambiente de trabalho criando dois novos arquivos de inicialização para o shell bash:

```bash
cat > ~/.bash_profile << "EOF"
exec env -i HOME=$HOME TERM=$TERM PS1='\u:\w\$ ' /bin/bash
EOF
```

> [!NOTE]
> Definiremos uma variável de ambiente contendo o identificador da plataforma alvo (*target triple*). Esse identificador segue um formato padronizado que descreve arquitetura, fornecedor, sistema operacional e ABI (Application Binary Interface) utilizada. Aqui vai uma explicação sobre cada elemento do identificador:
>
> `x86_64-pc-linux-musl`
>
> *x86_64* → arquitetura do processador  
> *pc* → identificador do fornecedor (*vendor*), geralmente irrelevante e opcional  
> *linux* → núcleo/sistema operacional alvo  
> *musl* → ABI utilizada (neste caso, a biblioteca C musl)  
>
> Apesar do nome *target triple*, esse identificador pode conter três ou quatro componentes. Originalmente, o formato era `cpu-vendor-os`, porém, com o tempo, o campo *os* foi dividido em dois (*kernel* e *abi*) para diferenciar sistemas que compartilham o mesmo núcleo, mas possuem ambientes de execução distintos.
>
> Por exemplo, os identificadores:
>
> `aarch64-unknown-linux-gnu`  
> `aarch64-unknown-linux-android`
>
> Representam sistemas completamente diferentes, apesar de utilizarem a mesma arquitetura (ARM64) e o mesmo kernel (Linux). Isso ocorre porque cada um possui uma ABI distinta, o que os torna incompatíveis entre si sem uma camada de compatibilidade.
>
> Você pode trocar o identificador do fornecedor pelo seu próprio, como no exemplo:
>
> `x86_64-pardal-linux-musl`
>
> Se desejar personalizar o *vendor*, substitua `pc` pelo identificador de sua preferência. Caso esteja compilando para outra arquitetura, ajuste o primeiro campo conforme necessário.
>
> Essas informações são importantes pois o *target triple* influencia diretamente como o compilador gera código, quais convenções de chamada são utilizadas e quais bibliotecas serão vinculadas durante a construção dos programas.

O comando `exec env -i ... /bin/bash` no arquivo `.bash_profile` substitui o shell atual por uma nova instância com um ambiente completamente limpo, preservando apenas as variáveis `HOME`, `TERM` e `PS1`. Isso evita que variáveis do sistema anfitrião interfiram no processo de compilação, garantindo um ambiente controlado e reproduzível.
Essa nova instância é um shell não-login, ou seja, não lê arquivos como `/etc/profile` ou `~/.bash_profile`. Em vez disso, ele executa o arquivo `~/.bashrc`, que será usado para configurar o ambiente de construção.

```bash
cat > ~/.bashrc << "EOF"
set +h
umask 022
ROOTFS=/mnt
LC_ALL=POSIX
SYSTARGET=## Insira o identificador aqui(Ex.: x86_64-pc-linux-musl)
PATH=/usr/bin
if [ ! -L /bin ]; then PATH=/bin:$PATH; fi
PATH=$ROOTFS/tools/bin:$PATH
CONFIG_SITE=$ROOTFS/usr/share/config.site
export ROOTFS LC_ALL SYSTARGET PATH CONFIG_SITE
EOF
```

Caso deseje deixar o uso de todos os núcleos explícito, execute o seguinte comando:

Substitua `$(nproc)` pelo número de núcleos lógicos que você deseja usar se não quiser usar todos os núcleos lógicos.

```bash
cat >> ~/.bashrc << "EOF"
export MAKEFLAGS=-j$(nproc)
EOF
```

Finalmente, para garantir que o ambiente esteja totalmente preparado para a construção das ferramentas temporárias, force o shell bash a ler o perfil do novo usuário:

```bash
source ~/.bash_profile
```

<div style="display: flex; justify-content: space-between;">
  <a href="cap1-7.md">← Voltar</a>
  <a href="cap1-9.md">Próximo →</a>
</div>