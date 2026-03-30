<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

## Introdução

Este capítulo mostra como compilar cruzadamente utilitários básicos usando o recém construído conjunto de ferramentas cruzados. Esses utilitários são instalados no local final deles, porém ainda não podem ser usados. Tarefas básicas ainda dependem das ferramentas do anfitrião. Apesar disso, as bibliotecas instaladas são usadas quando da vinculação.

Usar os utilitários será possível no próximo capítulo após entrada no ambiente `chroot`. Porém, todos os pacotes construídos no presente capítulo precisam ser construídos antes que façamos isso. Dessa forma nós ainda não podemos ficar independentes do sistema anfitrião.

Tome nota, que uma configuração inapropriada da variável `ROOTFS` junto a construção como usuário `root` pode tornar seu sistema inutilizável. Este capítulo por inteiro precisa ser feito como usuário `builder`, com o ambiente conforme descrito na [Capítulo 1.8 - Configurando o Ambiente](../cap1/cap1-8.md)

<div style="display: flex; justify-content: space-between;">
  <a href="../cap2/cap2-8.md">← Voltar ao Capítulo Anterior</a>
  <a href="cap3-2.md">Próximo →</a>
</div>