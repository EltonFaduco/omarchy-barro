<div align="center">

# Barro

[Português](#português) · [English](#english)

**Um tema para [Omarchy](https://omarchy.org): preto quente, cal e terracota, numa casa que vai sendo pintada ao longo do dia.**

![Barro Noite com dois terminais em vidro fosco](docs/vitrine/noite-2-terminais.jpg)

</div>

## Português

### A história

> Sou pintor profissional há mais de seis anos, moçambicano a viver na África do Sul, e construo sistemas de inteligência artificial. As duas coisas vêm do mesmo sítio: gosto de trabalho bem preparado, feito por camadas e que dura.
>
> O Barro nasceu das aplicações que construo para pintores: o **Coatwise**, de cotações, nascido da minha experiência em obra, e o **Rolobook** (*Roll it. Book it. Get paid.*), para medir, dar o preço e enviar a cotação antes de sair da obra. Este tema leva esse mundo para o ecrã: de manhã prepara-se a parede, à tarde pinta-se, à noite arrumam-se as latas.

![Manhã, tarde e noite](docs/fundos.jpg)

### Dois temas

| Barro Noite | Barro Cal |
| :---: | :---: |
| ![Fundo](docs/vitrine/noite-1-fundo.jpg) | ![Fundo](docs/vitrine/cal-1-fundo.jpg) |
| ![Menu](docs/vitrine/noite-3-menu.jpg) | ![Menu](docs/vitrine/cal-3-menu.jpg) |
| ![Aplicativos](docs/vitrine/noite-7-aplicativos.jpg) | ![Aplicativos](docs/vitrine/cal-7-aplicativos.jpg) |
| ![Calendário](docs/vitrine/noite-6-calendario.jpg) | ![Calendário](docs/vitrine/cal-6-calendario.jpg) |
| ![Aviso](docs/vitrine/noite-4-aviso.jpg) | ![Aviso](docs/vitrine/cal-4-aviso.jpg) |
| ![Bloqueio](docs/vitrine/noite-5-bloqueio.jpg) | ![Bloqueio](docs/vitrine/cal-5-bloqueio.jpg) |

![Barro Cal com dois terminais](docs/vitrine/cal-2-terminais.jpg)

### O que traz

- **Fundos em 4K** que acompanham a manhã, a tarde e a noite.
- **Vidro fosco** na barra, nos menus, nos avisos e nos terminais, pensado para pesar pouco.
- **Holofote**: um halo suave mostra a janela activa.
- **Movimento com molas** ao abrir, fechar e reorganizar janelas.
- **Extras opcionais**: relógio no bloqueio, avisos a deslizar, fundido lento entre fundos e saudação no terminal.

As capturas mostram a barra e o calendário do autor, com plugins que não vêm no tema.

### Instalar

```bash
git clone https://github.com/EltonFaduco/omarchy-barro.git
cd omarchy-barro
./install.sh --horas
omarchy theme set "Barro Noite"
```

Sem `--horas`, o fundo só muda quando tu o mudares. Uma versão anterior do tema é guardada, nunca apagada. Com `--horas`: manhã das 06:00 às 11:59, tarde das 12:00 às 17:59, noite das 18:00 às 05:59. Para desligar só a troca por horas: `./uninstall.sh --horas`.

### Extras

```bash
extras/instalar.sh            # todos
extras/instalar.sh terminal   # só um: terminal, bloqueio, avisos ou fundo
extras/remover.sh             # desfaz
```

**Antes de instalares:** o bloqueio, os avisos e o fundo passam a ser cópias tuas de peças do Omarchy. Deixam de receber actualizações, incluindo correcções de segurança, até as removeres. Testa o bloqueio com `omarchy-shell lock preview` antes de o usares.

### Actualizar

Dentro da pasta `omarchy-barro`:

```bash
git pull
./install.sh --horas          # sem --horas se não usas a troca por horas
omarchy theme set "Barro Noite"   # ou "Barro Cal"
```

A versão anterior fica guardada em `~/.config/omarchy/themes-antigos/`. Se instalaste extras, actualiza-os também, tirando e voltando a pôr:

```bash
extras/remover.sh
extras/instalar.sh            # ou só os que usas
```

### Desinstalar

Dentro da pasta `omarchy-barro`:

```bash
./uninstall.sh
```

Desliga a troca por horas, retira os extras, muda para o tema Tokyo Night se estiveres a usar o Barro e tira o Barro da lista de temas. Nada dos temas é apagado: fica uma cópia em `~/.config/omarchy/themes-antigos/`.

## English

### The story

> I have been a professional painter for more than six years, a Mozambican living in South Africa, and I build AI systems. Both come from the same place: I like work that is well prepared, built in layers, and made to last.
>
> Barro grew out of the apps I build for painters: **Coatwise**, a quoting tool born from my experience on site, and **Rolobook** (*Roll it. Book it. Get paid.*), to measure, price and send the quote before leaving the job. This theme brings that world to the screen: in the morning the wall is prepared, in the afternoon it is painted, at night the tins are put away.

### What you get

- **Two themes**: Barro Noite (dark) and Barro Cal (light).
- **4K wallpapers** that follow morning, afternoon and night.
- **Frosted glass** on the bar, menus, notifications and terminals, designed to stay light.
- **Spotlight**: a soft glow marks the focused window.
- **Spring animations** when windows open, close and rearrange.
- **Optional extras**: a clock on the lock screen, sliding notifications, a slow wallpaper fade and a terminal greeting (in Portuguese).

The screenshots show the author's bar and calendar, with plugins that are not part of the theme.

### Install

```bash
git clone https://github.com/EltonFaduco/omarchy-barro.git
cd omarchy-barro
./install.sh --horas
omarchy theme set "Barro Noite"
```

Without `--horas` the wallpaper only changes when you change it. A previous version of the theme is kept, never deleted. To stop only the time-of-day switching: `./uninstall.sh --horas`.

### Extras

```bash
extras/instalar.sh            # all
extras/instalar.sh terminal   # just one: terminal, bloqueio (lock), avisos (notifications) or fundo (wallpaper)
extras/remover.sh             # undo
```

**Before you install:** the lock screen, notifications and wallpaper extras turn Omarchy shell plugins into your own copies. They stop receiving upstream updates, including security fixes, until you remove them. Test the lock screen with `omarchy-shell lock preview` before relying on it.

### Update

Inside the `omarchy-barro` folder:

```bash
git pull
./install.sh --horas          # leave out --horas if you don't use time-of-day switching
omarchy theme set "Barro Noite"   # or "Barro Cal"
```

The previous version is kept in `~/.config/omarchy/themes-antigos/`. If you installed extras, update them too by removing and installing again:

```bash
extras/remover.sh
extras/instalar.sh            # or just the ones you use
```

### Uninstall

Inside the `omarchy-barro` folder:

```bash
./uninstall.sh
```

It stops the time-of-day switching, removes the extras, switches to Tokyo Night if Barro is active and takes Barro out of the theme list. The themes are not deleted: a copy is kept in `~/.config/omarchy/themes-antigos/`.

## Licença · License

[MIT](LICENSE): podes usar, alterar e partilhar tudo, imagens incluídas. You can use, change and share everything, images included.
