# PersonMobile

Arquivos pessoais para manter wallpapers, músicas e configurações de aplicativos
de linha de comando em um só lugar.

## Estrutura

```text
config/       Configurações que normalmente ficam em ~/.config/
home/         Arquivos que ficam diretamente na sua pasta pessoal, como .bashrc
wallpapers/   Wallpapers
music/        Músicas
install.sh    Cria links das configurações para os locais esperados
```

## Como usar

Clone o repositório e execute o instalador:

```sh
git clone <URL-DO-REPOSITORIO> ~/PersonMobile
cd ~/PersonMobile
./install.sh
```

Você também pode clonar em outro caminho; o instalador localiza os arquivos a
partir do próprio script.

Coloque em `config/` o conteúdo que iria para `~/.config/`. Por exemplo,
`config/nvim/` será ligado a `~/.config/nvim/`, e `config/starship.toml` a
`~/.config/starship.toml`.

Coloque em `home/` arquivos que ficam diretamente na sua pasta pessoal. Por
exemplo, `home/.bashrc` será ligado a `~/.bashrc`.

O instalador não move nem sobrescreve arquivos existentes. Se um destino já
existir, ele avisa e deixa o arquivo como está; resolva o conflito e execute
`./install.sh` novamente.

Wallpapers e músicas permanecem dentro do repositório, sem serem copiados para
outras pastas. Se os arquivos forem grandes, considere usar Git LFS ou manter
as mídias fora do Git para evitar clones pesados. Não armazene senhas, tokens
ou chaves privadas neste repositório.

## Sistemas suportados

O instalador requer Bash e funciona em Linux e macOS. No Windows, execute-o por
WSL ou Git Bash.
