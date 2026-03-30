<p align="center">
  <a href="../índice.md">← Voltar ao Índice</a>
</p>

## Introdução

Neste capítulo, vamos verificar se o seu sistema anfitrião possui todas as dependências necessárias para construir o sistema. Também prepararemos o ambiente de construção: criaremos uma partição dedicada com um sistema de arquivos próprio, a montaremos, e configuraremos um usuário não-privilegiado para isolar a construção do sistema anfitrião.

### Exigências do Sistema Anfitrião

Seu sistema anfitrião (host) precisa contar com os programas listados a seguir, em versões iguais ou superiores às indicadas. Alguns desses programas são ferramentas padrão em qualquer sistema de desenvolvimento. No entanto, este guia requer requisitos específicos para o ecossistema LLVM/Clang + musl que você estará usando aqui.

**Ferramentas Básicas:**
 
- Bash 3.2 (/bin/sh deveria ser um link simbólico ou real para bash)
- Binutils 2.13.1 (Versões maiores que 2.46.0 não são recomendadas pois não foram testadas)
- Bison 2.7 (/usr/bin/yacc deveria ser um link para bison ou um script que execute bison)
- Coreutils 8.1
- Diffutils 2.8.1
- Findutils 4.2.31
- Gawk 4.0.1 (/usr/bin/awk deveria ser um link para gawk)
- Grep 2.5.1a
- Gzip 1.3.12
- M4 1.4.10
- Make 4.0
- Patch 2.5.4
- Perl 5.8.8
- Python 3.4
- Sed 4.1.5
- Tar 1.22
- Texinfo 5.0
- Xz 5.0.0
 
**Toolchain LLVM:**
 
- LLVM 13.0.0
- Clang 13.0.0
- LLD 13.0.0
- CMake 3.29.0
- Ninja 1.11.0
- Git 2.18.0
 
**Sistema:**
 
- Kernel Linux 5.4

Para verificar se o seu sistema anfitrião tem todas as versões apropriadas e a habilidade de compilar aplicativos, execute todo esse comando no shell, e sim, o script a seguir é adaptado do livro `Linux From Scratch`.

```bash
cat > version-check.sh << "EOF"
#!/bin/bash
# Um conjunto sequencial de comandos para listar os números de versão de ferramentas críticas de desenvolvimento

LC_ALL=C 
PATH=/usr/bin:/bin

bail() { echo "FATAL: $1"; exit 1; }
grep --version > /dev/null 2> /dev/null || bail "grep não funciona"
sed '' /dev/null || bail "sed não funciona"
sort   /dev/null || bail "sort não funciona"

ver_check()
{
   if ! type -p $2 &>/dev/null
   then 
     echo "ERRO: Não conseguiu encontrar $2 ($1)"; return 1; 
   fi
   v=$($2 --version 2>&1 | grep -E -o '[0-9]+\.[0-9\.]+[a-z]*' | head -n1)
   if printf '%s\n' $3 $v | sort --version-sort --check &>/dev/null
   then 
     printf "OK:    %-9s %-6s >= $3\n" "$1" "$v"; return 0;
   else 
     printf "ERRO:  %-9s é MUITO ANTIGO ($3 ou posterior exigido)\n" "$1"; 
     return 1; 
   fi
}

ver_kernel()
{
   kver=$(uname -r | grep -E -o '^[0-9\.]+')
   if printf '%s\n' $1 $kver | sort --version-sort --check &>/dev/null
   then 
     printf "OK:    kernel Linux $kver >= $1\n"; return 0;
   else 
     printf "ERRO:  kernel Linux ($kver) é MUITO ANTIGO ($1 ou posterior exigido)\n" "$kver"; 
     return 1; 
   fi
}

ver_check Coreutils      sort        8.1 || bail "Coreutils muito antigo, pare"
ver_check Bash           bash        3.2
ver_check Bison          bison       2.7
ver_check Diffutils      diff        2.8.1
ver_check Findutils      find        4.2.31
ver_check Gawk           gawk        4.0.1
ver_check Grep           grep        2.5.1a
ver_check Gzip           gzip        1.3.12
ver_check M4             m4          1.4.10
ver_check Make           make        4.0
ver_check Patch          patch       2.5.4
ver_check Perl           perl        5.8.8
ver_check Python         python3     3.4
ver_check Sed            sed         4.1.5
ver_check Tar            tar         1.22
ver_check Texinfo        texi2any    5.0
ver_check Xz             xz          5.0.0
ver_check LLVM           llvm-config 13.0.0
ver_check Clang          clang       13.0.0
ver_check LLD            ld.lld      13.0.0
ver_check CMake          cmake       3.29.0
ver_check Ninja          ninja       1.11.0
ver_check Git            git         2.18.0
ver_kernel 5.4

if mount | grep -q 'devpts on /dev/pts' && [ -e /dev/ptmx ]
then echo "OK:    kernel Linux suporta PTY do UNIX 98";
else echo "ERRO:  kernel Linux NÃO suporta PTY do UNIX 98"; fi

alias_check() {
   if $1 --version 2>&1 | grep -qi $2
   then printf "OK:    %-4s is $2\n" "$1";
   else printf "ERRO:  %-4s is NOT $2\n" "$1"; fi
}
echo "Aliases:"
alias_check awk GNU
alias_check yacc Bison
alias_check sh Bash

if [ "$(nproc)" = "" ]; then
   echo "ERRO: nproc não está disponível ou ele produz saída gerada vazia"
else
   echo "OK:   nproc informa que $(nproc) núcleos lógicos estão disponíveis"
fi
EOF

bash version-check.sh
```

### O Que Fazer se Falhar
 
Se a verificação reportar erros, você terá algumas opções dependendo de qual ferramenta está faltando:
 
- **Ferramentas LLVM (llvm-config, clang, ld.lld)**: Estas são as mais críticas. Você precisará instalar a toolchain LLVM do repositório da sua distribuição ou compilá-la manualmente.
  
- **Outras ferramentas**: A maioria das distribuições modernas as possui. Se não tiver, procure em seu gerenciador de pacotes (apt, pacman, dnf, etc).
 
- **Aliasing correto**: Se `awk`, `yacc` ou `sh` não apontarem para as ferramentas corretas, crie links simbólicos no `/usr/bin` ou `/bin`:
  ```bash
  ln -sf $(which gawk) /usr/bin/awk
  ln -sf $(which bison) /usr/bin/yacc
  ln -sf /bin/bash /bin/sh
  ```

<div style="display: flex; justify-content: flex-end;">
  <a href="cap1-2.md">Próximo →</a>
</div>