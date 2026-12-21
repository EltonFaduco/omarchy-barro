<div align="center">

# Barro

**Um tema cinematográfico para [Omarchy](https://omarchy.org): preto quente, cal e terracota, numa casa que vai sendo pintada ao longo do dia.**

![Barro Noite com dois terminais em vidro fosco](docs/vitrine/noite-2-terminais.jpg)

</div>

## A história

> Sou pintor. Agora estou a estudar programação e agentes de IA, e a aprender a construir as minhas próprias ferramentas. O Barro nasceu do encontro das duas coisas: de manhã prepara-se a parede, à tarde pinta-se, à noite arrumam-se as latas. O meu ecrã acompanha o mesmo dia.

![Manhã, tarde e noite](docs/fundos.jpg)

## Dois temas

| Barro Noite | Barro Cal |
| :---: | :---: |
| ![Fundo da noite](docs/vitrine/noite-1-fundo.jpg) | ![Fundo da manhã](docs/vitrine/cal-1-fundo.jpg) |
| ![Menu no escuro](docs/vitrine/noite-3-menu.jpg) | ![Menu no claro](docs/vitrine/cal-3-menu.jpg) |
| ![Aviso no escuro](docs/vitrine/noite-4-aviso.jpg) | ![Aviso no claro](docs/vitrine/cal-4-aviso.jpg) |
| ![Bloqueio no escuro](docs/vitrine/noite-5-bloqueio.jpg) | ![Bloqueio no claro](docs/vitrine/cal-5-bloqueio.jpg) |

![Barro Cal com dois terminais](docs/vitrine/cal-2-terminais.jpg)

## O que traz

- **Fundos em 4K** que acompanham a manhã, a tarde e a noite.
- **Vidro fosco** na barra, nos menus, nos avisos e nos terminais, calculado sobre o papel de parede para pesar pouco.
- **Holofote**: um halo suave mostra a janela activa.
- **Movimento com molas** ao abrir, fechar e reorganizar janelas.
- **Extras opcionais**: relógio no bloqueio, avisos a deslizar, fundido lento entre fundos e saudação no terminal.

## Instalar

```bash
git clone https://github.com/EltonFaduco/omarchy-barro.git
cd omarchy-barro
./install.sh --horas
omarchy theme set "Barro Noite"
```

Sem `--horas`, o fundo só muda quando tu o mudares. Uma versão anterior do tema é guardada, nunca apagada.

| Horas | Fundo |
| --- | --- |
| 06:00 às 11:59 | manhã |
| 12:00 às 17:59 | tarde |
| 18:00 às 05:59 | noite |

Para desligar a troca pela hora: `./uninstall.sh`.

## Extras

```bash
extras/instalar.sh            # todos
extras/instalar.sh terminal   # só um: terminal, bloqueio, avisos ou fundo
extras/remover.sh             # desfaz
```

**Antes de instalares:** o bloqueio, os avisos e o fundo passam a ser cópias tuas de peças do Omarchy. Deixam de receber actualizações, incluindo correcções de segurança, até as removeres. Testa o bloqueio com `omarchy-shell lock preview` antes de o usares.

## English

Barro is a warm cinematic Omarchy theme, dark and light, with 4K wallpapers that follow the time of day, frosted glass, spring animations and a soft glow on the focused window. It was made by a painter who is learning programming and AI agents.

Install with `./install.sh --horas`, then `omarchy theme set "Barro Noite"`. Optional extras (lock screen clock, sliding notifications, slow wallpaper fade, terminal greeting) are in `extras/`; the first three clone Omarchy shell plugins, which then stop receiving upstream updates until removed with `extras/remover.sh`.

## Licença

Código e paletas: MIT. Imagens: ver [LICENSE](LICENSE).
