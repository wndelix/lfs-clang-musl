<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

## Observações do Conjunto de Ferramentas

Esta seção explica algumas das razões e detalhes por trás do método de construção adotado neste guia. Não tente entender tudo nesta seção por enquanto. A maior parte desta informação ficará mais clara depois de realizar uma construção real. Volte e releia este capítulo a qualquer tempo durante o processo de construção.

### Filosofia Geral do Processo de Construção

O objetivo geral dos [Capítulo 2 - Compilando um Conjunto Cruzado de Ferramentas](../cap2/cap2-1.md) e [Capítulo 3 - Compilando Cruzadamente Ferramentas Temporárias](../cap3/cap3-1.md) é o de produzir uma área temporária contendo um conjunto de ferramentas iniciais que estejam isoladas do sistema anfitrião. Usando o comando `chroot`, as compilações nos capítulos subsequentes estarão isoladas naquele ambiente, assegurando uma construção limpa e livre de problemas do sistema alvo.

Diferentemente de um sistema tradicional baseado em GCC/glibc, este guia utiliza o ecossistema **LLVM/Clang** combinado com a biblioteca C **musl**. Esta escolha traz várias vantagens:

- **Toolchain Modular**: LLVM oferece componentes independentes (clang, lld, compiler-rt, libcxxabi, libcxx) que podem ser construídos incrementalmente sem dependências circulares complexas.
- **Compatibilidade com musl**: A biblioteca musl é mais enxuta que glibc, resultando em binários menores e sistemas mais eficientes.
- **Linker Moderno**: O lld é um linker contemporâneo, mais rápido e com suporte melhor a otimizações modernas.

O processo de construção é baseado em compilação cruzada. Compilação cruzada normalmente é usada para construir um compilador e o conjunto de ferramentas associadas dele para uma máquina diferente daquela que é usada para a construção. Isso não é estritamente necessário aqui, pois a máquina onde o novo sistema executará é a mesma que aquela usada para a construção. Porém, a compilação cruzada tem a grande vantagem: tudo o que for compilado cruzadamente não pode depender do ambiente do anfitrião.

> [!WARNING]
> Este guia não contém um tutorial geral para construir um conjunto cruzado, ou nativo, de ferramentas. Não use os comandos deste guia para um conjunto cruzado de ferramentas para algum outro propósito que não seja o de construir um sistema ensinado por esse guia, a menos que você realmente entenda o que está fazendo.

### Conceitos de Compilação Cruzada

Uma compilação cruzada envolve alguns conceitos que merecem uma seção por si próprios. Embora esta seção possivelmente seja omitida em uma primeira leitura, retornar até ela posteriormente te ajudará a ganhar um entendimento mais completo do processo.

Definiremos alguns termos para serem usados nesse contexto:

**Construtor (Build)**
- É a máquina onde nós construímos os programas. Neste guia, é seu sistema anfitrião.

**Anfitrião (Host)**
- É a máquina/sistema onde os programas construídos executarão.

**Alvo (Target)**
- É usado somente para compiladores. Ele é a máquina para a qual o compilador produz código. Em uma compilação nativa, o alvo é o mesmo que o anfitrião.

### Exemplo Prático: Compilação Canadense

Como um exemplo, permita-nos imaginar o seguinte cenário (ocasionalmente referenciado como "Cruzado Canadense"). Nós temos um compilador somente em uma máquina lenta, vamos chamá-la de máquina A, e o compilador de ccA. Nós também temos uma máquina rápida (B), porém nenhum compilador para (B), e nós queremos produzir código para uma terceira máquina lenta (C). Nós construiremos um compilador para a máquina C em três fases.

| Fase | Construtor | Anfitrião | Alvo | Ação |
|:----:|:----------:|:---------:|:----:|:--:|
| 1 | A | A | B | Construir compilador cruzado cc1 usando ccA na máquina A |
| 2 | A | B | C | Construir compilador cruzado cc2 usando cc1 na máquina A |
| 3 | B | C | C | Construir compilador ccC usando cc2 na máquina B |

Então, todos os programas necessários para a máquina C podem ser compilados usando cc2 na rápida B. Observe que a menos que B consiga executar programas produzidos por C, não existe maneira de testar os programas recém construídos até que a própria máquina C esteja executando. Por exemplo, para executar uma suíte de teste em ccC, nós possivelmente queiramos adicionar um quarto estágio:

| Fase | Construtor | Anfitrião | Alvo | Ação |
|:----:|:----------:|:---------:|:----:|:--:|
| 4 | C | C | C | Reconstruir e testar ccC usando ccC na máquina C |

No exemplo acima, somente cc1 e cc2 são compiladores cruzados, isto é, eles produzem código para uma máquina diferente daquela na qual estão executando. Os outros compiladores, ccA e ccC, produzem código para a máquina na qual estão executando. Tais compiladores são chamados de **compiladores nativos**.

### Arquitetura Específica do LinuxDoZero

Este guia segue uma abordagem em **duas fases principais**:

#### Fase 1: Compilação Cruzada do Toolchain (Capítulo 2)

Nesta fase, construímos a partir do sistema anfitrião (que pode ser qualquer distribuição Linux) um conjunto de ferramentas cruzadas:

1. **LLVM/Clang (Fase 1)**: Um compilador inicial com suporte apenas aos componentes essenciais (clang, lld). Este compilador executa no anfitrião mas produz código para o alvo.

2. **Bibliotecas Fundamentais**:
   - **Cabeçalhos do Musl**: Permitem que o compilador saiba qual é a ABI do alvo.
   - **compiler-rt**: Runtime básico do Clang, fornecendo funções de baixo nível necessárias para geração de código.
   - **Cabeçalhos do Kernel**: Definem a interface do sistema operacional.
   - **Musl Completo**: Biblioteca C do alvo.
   - **libatomic-chimera**: Operações atômicas otimizadas.
   - **Runtimes do Clang** (libunwind, libcxxabi, libcxx): Suporte a C++ e tratamento de exceções.

Após esta fase, temos um **compilador cruzado completo e autossuficiente** que não depende mais do sistema anfitrião.

#### Fase 2: Cross-Compilação de Ferramentas Temporárias (Capítulo 3)

Usando o toolchain construído na Fase 1, compilamos cruzadamente os utilitários básicos do sistema (Bison, Flex, etc.). Esses utilitários ainda executam no anfitrião durante a compilação, mas são construídos especificamente para o alvo.

### O Papel do `SYSTARGET` (Target Triple)

O identificador `SYSTARGET` é fundamental em todo este processo. Ele segue um formato padronizado que descreve a plataforma alvo:

```
x86_64-pc-linux-musl
```

Onde:
- **x86_64**: Arquitetura do processador
- **pc**: Identificador do fornecedor (vendor), geralmente irrelevante e opcional
- **linux**: Núcleo/sistema operacional alvo
- **musl**: ABI utilizada (neste caso, a biblioteca C musl)

Apesar do nome "target triple", esse identificador pode conter três ou quatro componentes. Originalmente, o formato era `cpu-vendor-os`, porém, com o tempo, o campo `os` foi dividido em dois (`kernel` e `abi`) para diferenciar sistemas que compartilham o mesmo núcleo, mas possuem ambientes de execução distintos.

Por exemplo, os identificadores:

```
aarch64-unknown-linux-gnu
aarch64-unknown-linux-android
```

Representam sistemas completamente diferentes, apesar de utilizarem a mesma arquitetura (ARM64) e o mesmo kernel (Linux). Isso ocorre porque cada um possui uma ABI distinta, tornando-os incompatíveis entre si sem uma camada de compatibilidade.

Uma maneira confiável de descobrir o target triple do sistema anfitrião é utilizando ferramentas como:

```bash
gcc -dumpmachine
```

ou, em sistemas baseados em LLVM:

```bash
clang -print-target-triple
```

Essas informações são importantes pois o target triple influencia diretamente como o compilador gera código, quais convenções de chamada são utilizadas e quais bibliotecas serão vinculadas durante a construção dos programas.

<div style="display: flex; justify-content: space-between;">
  <a href="cap1-8.md">← Voltar</a>
  <a href="../cap2/cap2-1.md">Próximo Capítulo →</a>
</div>