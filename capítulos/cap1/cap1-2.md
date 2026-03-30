<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

## Criando uma Nova Partição

Como a maioria dos sistemas operacionais, esse geralmente é instalado em uma partição dedicada. A abordagem recomendada para construir um sistema como este é a de usar uma partição vazia.

Um sistema mínimo exige uma partição com cerca de dez *gigabytes*. Uma boa parte dessa exigência é para destinar o armazenamento temporário livre suficiente para o processo de compilação. É fato que a compilação de pacotes pode exigir bastante espaço de disco que será recuperado após o pacote ser instalado.

Nem sempre existe Memória de Acesso Aleatório (RAM) suficiente disponível para processos de compilação, é uma boa ideia usar uma pequena partição de disco como espaço de *swap*. Ele é usado pelo kernel para armazenar dados raramente usados e deixa mais memória disponível para processos ativos. Uma partição usada pelo sistema anfitrião pode ser usada por esse sistema, eliminando a necessidade de criar outra.

### Partições de Conveniência

Existem várias partições que não são exigidas, porém deveriam ser consideradas ao desenhar um layout de disco. A lista a seguir não é abrangente, mas é entendida como um guia.

- /boot – Use essa partição para armazenar os kerneis e outras informações de inicialização. Para minimizar potenciais problemas de inicialização com discos maiores, torne essa a primeira partição física na sua primeira unidade de disco. Um tamanho de partição de duzentos megabytes é adequado.

- /boot/efi – A Partição do Sistema EFI, a qual é necessária para inicializar o sistema com UEFI.

- /home - Compartilhe seu diretório home e personalizações de usuário(a) entre múltiplas distribuições. O tamanho geralmente é bastante grande e depende do espaço de disco disponível.

- /usr – Nesse sistema, /bin, /lib e /sbin são links simbólicos para seus homólogos em /usr. Assim /usr contém todos os binários necessários para o sistema executar. 

<div style="display: flex; justify-content: space-between; width: 100%;">
  <div><a href="cap1-1.md">← Voltar</a></div>
  <div><a href="cap1-3.md">Próximo →</a></div>
</div>
