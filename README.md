<div align="center">

# 🎮 Shader do Game Boy para Batocera

![Batocera v44](https://img.shields.io/badge/Batocera-v44-17698f?style=flat-square)
![Núcleo Gambatte](https://img.shields.io/badge/N%C3%BAcleo-Gambatte-596b2f?style=flat-square)
![OpenGL e GLSL](https://img.shields.io/badge/OpenGL-GLSL-35546b?style=flat-square&logo=opengl&logoColor=white)

---

[![Baixar instalador para Windows](https://img.shields.io/badge/Windows-Baixar%20instalador-1666ae?style=for-the-badge)](./Instalador-GB-CorujaGames.exe?raw=true)
[![Baixar pacote manual](https://img.shields.io/badge/Batocera-Instala%C3%A7%C3%A3o%20manual-48652f?style=for-the-badge&logo=linux&logoColor=white)](./GB-Batocera-CorujaGames.zip?raw=true)

</div>

O shader **gb-corujagames** foi feito do zero para jogos do Game Boy que rodam no Batocera da Raspberry Pi. Ele recria o visual do portátil deixando o mais realista possível. Foram feitas centenas de testes de cores comparando com o original, até conseguir chegar nessa versão. A borda dinâmica Espero que gostem!

---

**NOVIDADE!** <br>
**Bordas Dinâmicas** <br>
Imagens do jogo em tempo real, com transparência muito suave, são mostradas no lugar da borda amarela em volta do jogo.

---

**Game Boy Original / Screenshot no Retroarch do Batocera** <br>
(O brilho vai depender de cada tv ou tela utilizada)

<img width="550" height="243" alt="Shader" src="https://github.com/user-attachments/assets/6d5cfe89-4380-4c24-8e4d-c22457572c99" />

---


> **Primeira instalação?** Se você usa Windows, [baixe o instalador](./Instalador-GB-CorujaGames.exe?raw=true), extraia o ZIP e siga o [guia de instalação pelo Windows](#windows). O programa já inclui o shader. Você pode fazer tudo pelos botões, sem usar o terminal.

---

## 🧭 Índice

[Downloads](#downloads) · [Requisitos](#requisitos) · [Instalação Windows](#windows) · [Instalação Manual](#manual) · [Restaurar](#restaurar)

---

<a id="downloads"></a>

## 📦 Como fazer?

Escolha **um método**. Os dois instalam a mesma versão do shader e ativam a configuração **GB Colorization → Off** no Gambatte.

| Método | Download | O que você vai usar |
|---|---|---|
| 🖱️ Instalador gráfico | [Instalador-GB-CorujaGames.exe](./Instalador-GB-CorujaGames.exe?raw=true) | Windows 10 ou 11 de 64 bits e acesso à pasta compartilhada |
| ⌨️ Instalação manual | [GB-CorujaGames.zip](./GB-CorujaGames.zip?raw=true) | A pasta do shader e um comando no terminal do Batocera |

Se você baixou o repositório inteiro pelo botão **Code → Download ZIP**, extraia primeiro o arquivo do repositório. Depois extraia o ZIP do método escolhido.

---

<a id="requisitos"></a>

## 📋 Antes de começar

- [ ] Feche o jogo e deixe o Batocera no menu principal.
- [ ] Confira se os jogos de **Game Boy** usam o núcleo **Gambatte** e o vídeo **OpenGL**.
- [ ] Para instalar pela rede, conecte os dois aparelhos à mesma rede de confiança e confira o acesso a pasta `SHARE`.
- [ ] Se já personalizou os arquivos de `gb-corujagames`, guarde uma cópia antes de atualizar.

O shader foi preparado para rodar no **Batocera v44**, com Raspberry Pi 3.

---

<a id="windows"></a>

## 🖱️ Método 1 · Instalador para Windows

### 1. Abra o instalador

Clique e execute o [instalador](./Instalador-GB-CorujaGames.exe?raw=true).

### 2. Selecione a pasta do Batocera

| Opção | O que selecionar |
|---|---|
| Nome na rede | Mantenha `BATOCERA` se esse for o nome que aparece na rede. |
| Endereço IP | Substitua pelo IP exibido nas configurações de rede do Batocera. Exemplo de formato — `192.168.1.50`. |
| Escolher pasta | Selecione a pasta `SHARE` que contém `system` e `roms`. Se você já está dentro de `system`, volte um nível. |

### 3. Instale e reinicie

1. Clique em **Instalar shader**.
2. Confira a mensagem e confirme a instalação.
3. Aguarde a mensagem **Shader instalado com sucesso!** antes de fechar o programa.
4. Reinicie o Batocera pelo menu e rode qualquer jogo de Game Boy.

---

<a id="manual"></a>

## ⌨️ Método 2 · Instalação manual

### 1. Copie a pasta completa

Extraia o arquivo [GB-CorujaGames.zip](./GB-CorujaGames.zip?raw=true). Copie a pasta **`gb-corujagames`** inteira para o destino correspondente.

| Onde você está | Destino |
|---|---|
| Explorador de Arquivos do Windows | `\\BATOCERA\share\system\` |
| Gerenciador de arquivos do Batocera | `/userdata/system/` |

Ao terminar, confira se o script está em `/userdata/system/gb-corujagames/install.sh`. O nome da pasta deve aparecer uma única vez no caminho.

### 2. Acesse o terminal

Se já estiver no terminal do Batocera, vá para o passo 3. Para conectar pelo PowerShell do Windows, use o comando abaixo com o **IP do seu aparelho**. O acesso SSH precisa estar disponível.

```powershell
ssh root@192.168.1.50
```

Use a senha configurada no seu Batocera. É normal que os caracteres da senha não apareçam durante a digitação.

### 3. Execute o script no Batocera

```sh
sh /userdata/system/gb-corujagames/install.sh
```

Aguarde a mensagem **Shader instalado com sucesso!** e reinicie o Batocera pelo menu.

---

<a id="restaurar"></a>

## ↩️ Restaurar a configuração anterior

**Pelo Windows** — Abra o instalador e clique em **Restaurar configuração**.

**Pelo terminal do Batocera** — Execute o comando abaixo se a pasta da instalação manual estiver em `/userdata/system/`.

```sh
sh /userdata/system/gb-corujagames/install.sh restore
```

---

> A restauração recupera as opções de Game Boy que o instalador alterou. O shader permanece disponível no menu. O backup é removido após a restauração e não inclui cópias dos arquivos do shader.

