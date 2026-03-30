<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

## Configurando a Variável $ROOTFS e Umask

Para evitar digitação repetitiva de caminhos absolutos durante o processo de construção, você utilizará uma variável de ambiente chamada `ROOTFS`. Esta variável encurta referências ao diretório raiz do seu sistema em construção.
 
Configure-a apontando para o diretório onde você estará construindo o sistema. Se estiver usando uma partição separada, este será o ponto de montagem dessa partição. Você é livre para escolher qualquer local, mas exemplificaremos com `/mnt/linuxdozero`:

```bash
export ROOTFS=/mnt/linuxdozero
```

Ter essa variável configurada é benéfico nos comandos usados. O shell substituirá `$ROOTFS` por `/mnt/linuxdozero` automaticamente, ou para o que a variável foi configurada, quando processar a linha de comando.

Agora configure a máscara de criação do modo de arquivo (umask) para `022` caso a distribuição anfitriã use um padrão diferente:

```bash
umask 022
```
>[!NOTE]
>### Como o Umask Funciona
> 
>O umask é uma máscara que **remove** permissões das permissões padrão do sistema. Ele funciona através de operação de subtração em notação octal:
> 
>#### Permissões máximas iniciais:
>- Diretórios: `777` (rwxrwxrwx - todos podem ler, escrever e entrar)
>- Arquivos: `666` (rw-rw-rw- - todos podem ler e escrever)
> 
>#### O cálculo com umask 022:
> 
>Subtraímos o umask das permissões máximas:
> 
>```
>Arquivo:
>  Máximo:   666
>  Umask:  - 022
>  Resultado: 644 (rw-r--r--)
>  
>Diretório:
>  Máximo:   777
>  Umask:  - 022
>  Resultado: 755 (rwxr-xr-x)
>```
> 
>#### Entendendo dígito por dígito:
>
> - Exemplo de arquivo com resultado 644
>```
>Posição: [Dono] [Grupo] [Outros]
>Octal:      6      4       4
>Binário:   110    100     100
>          
>Dono (6):   110 → rw- (leitura=1, escrita=1, execução=0)
>Grupo (4):  100 → r-- (leitura=1, escrita=0, execução=0)
>Outros (4): 100 → r-- (leitura=1, escrita=0, execução=0)
>```
> 
> - Exemplo de diretório com resultado 755:
> 
>```
>Posição: [Dono] [Grupo] [Outros]
>Octal:      7      5       5
>Binário:   111    101     101
>          
>Dono (7):   111 → rwx (leitura=1, escrita=1, execução=1)
>Grupo (5):  101 → r-x (leitura=1, escrita=0, execução=1)
>Outros (5): 101 → r-x (leitura=1, escrita=0, execução=1)
>```

Configurar o umask para `022` garante que os arquivos e diretórios recém-criados sejam escrevíveis somente pelos donos deles, mas sejam legíveis e pesquisáveis por qualquer usuário no sistema.

<div style="display: flex; justify-content: space-between;">
  <a href="cap1-3.md">← Voltar</a>
  <a href="cap1-5.md">Próximo →</a>
</div>