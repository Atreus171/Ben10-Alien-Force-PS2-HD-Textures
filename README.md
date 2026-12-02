# Ben 10: Alien Force (PS2) — HD Texture Pack

> **Status: WIP / WORK IN PROGRESS** 🚧
>
> **Cobertura atual:**
> - 🟢 **HUD e menus** — remasterizados (valem para o jogo inteiro)
> - 🟢 **Fase 1** — completa
> - 🟢 **Fase 2** — completa
> - 🟢 **Fase 3** — completa
> - 🟡 **Fase 4** — início
> - ⬜ **Fases 5+** — texturas originais
>
> Ou seja: a interface fica consistente em todo o jogo, as fases 1–3 já estão em HD e a fase 4 está em andamento.

Pacote de texturas em alta definição para **Ben 10: Alien Force** do PlayStation 2, feito para o emulador **PCSX2**.

| | |
|---|---|
| **Jogo** | Ben 10: Alien Force (2008) |
| **Plataforma** | PlayStation 2 |
| **Serial (NTSC-U)** | `SLUS-21815` |
| **Serial (PAL)** | `SLES-55440` |
| **Emulador** | PCSX2 1.7.x / 2.x |
| **Formato** | PNG |
| **Upscale** | Upscayl — modelo **UltraSharp** |
| **Prompts de botão** | PlayStation (padrão, upscale) · Xbox (extra, modelo 3D + edição assistida) |
| **Texturas no pack** | 3.275 arquivos (1.365 texturas + 1.910 mipmaps) |
| **Tamanho** | ~1.061 MB |

---

## 📥 Instalação

1. Baixe o pack (**recomendado**, ~1,04 GB) ou clone o repositório:

   - **Download direto:** [Ben10-Alien-Force-PS2-HD-Textures-v0.3.zip](https://github.com/Atreus171/Ben10-Alien-Force-PS2-HD-Textures/releases/download/v0.3/Ben10-Alien-Force-PS2-HD-Textures-v0.3.zip)
   - **Todas as versões:** [Releases](https://github.com/Atreus171/Ben10-Alien-Force-PS2-HD-Textures/releases)

   ```bash
   git clone https://github.com/Atreus171/Ben10-Alien-Force-PS2-HD-Textures.git
   ```

2. Copie a pasta `SLUS-21815` para a pasta `textures` do PCSX2.

   - **Modo portable:** `PCSX2\textures\SLUS-21815\replacements\*.png`
   - **Modo normal:** `Documentos\PCSX2\textures\SLUS-21815\replacements\*.png`

   A estrutura final precisa ficar exatamente assim:

   ```
   textures/
   └── SLUS-21815/
       └── replacements/
           ├── 12a854fdc54b60fe-2519bc45e4a71b32-00001993.png
           ├── 12bfbe3a3c718443-1ae1f94bfd66fce3-00001d93.png
           └── ...
   ```

3. No PCSX2, clique com o botão direito no jogo → **Properties** (Propriedades) → **Graphics** (Gráficos) → aba **Texture Replacement** e marque:

   - ✅ **Load Textures**
   - ✅ **Asynchronous Texture Loading** (recomendado)

4. Ainda em **Graphics**, aumente a **Internal Resolution** para pelo menos **2x Native** e ative **Anti-Blur** na aba *Display*.

5. Inicie o jogo.

> ⚠️ **Importante:** o pack foi gerado para a versão **NTSC-U (`SLUS-21815`)**. Na versão PAL (`SLES-55440`) os hashes das texturas são diferentes — renomear a pasta **não** faz o pack funcionar corretamente.

### Solução de problemas

| Problema | Causa provável / solução |
|---|---|
| Nenhuma textura carrega | Nome da pasta diferente do serial do jogo; `Load Textures` desmarcado; estrutura de pastas errada |
| Textura invisível ou transparente | Textura corrompida no upscale — remova o PNG específico e abra uma issue |
| Travamentos / stutter | Desative *Asynchronous Texture Loading* e ative *Precache Textures* (usa mais RAM) |
| Visual "borrado" | Aumente a Internal Resolution para 3x ou mais |

---

## 📸 Comparações

**Fase 1 — docas** (água, madeira, casco do barco)

![Comparação: docas](docs/screenshots/01-gameplay-docks.png)

**Fase 1 — parque** (placas "MILK JUG TOSS" / "DARTS", pilares do Omnitrix)

![Comparação: parque](docs/screenshots/02-gameplay-carnival.png)

**Fase 2 — cânion**

![Comparação: fase 2 cânion](docs/screenshots/05-gameplay-level-2-canyon.png)

**Fase 2 — base**

![Comparação: fase 2 base](docs/screenshots/06-gameplay-level-2-base.png)

**Prompts de botão — Xbox vs PlayStation**

![Comparação: tela de controles](docs/screenshots/03-control-layout-buttons.png)

![Comparação: pause menu](docs/screenshots/04-pause-menu-buttons.png)

> As imagens são geradas por [`tools/make-comparisons.ps1`](tools/make-comparisons.ps1) a partir de prints do PCSX2.

---

## 🎮 Layout de botões — PlayStation (padrão) ou Xbox (extra)

O pack vem com o **layout de botões do PlayStation**, upscale das texturas originais do PS2:

| Ação | PlayStation (padrão) |
|---|---|
| Botões de ação | ✕ / ○ / △ / □ |
| Gatilhos | L1 / L2 / R1 / R2 |
| Analógicos | L3 / R3 |

Se preferir o **layout do Xbox** (A/B/X/Y, LB/LT/RB/RT, LS/RS), use a variante incluída em
[`extras/buttons-xbox/`](extras/buttons-xbox/): copie os dois PNGs de lá para
`SLUS-21815/replacements/`, sobrescrevendo os arquivos de mesmo nome, e reinicie o jogo.

> **Sobre a variante Xbox:** o novo diagrama do controle foi criado em **1536×1536 a
> partir de uma captura de um modelo 3D**, com acabamento/edição assistida. A folha de
> prompts A/B/X/Y foi editada com o ChatGPT usando a textura original do PS2 como base.
> Ela fica em `extras/` porque o pack padrão permanece 100% upscale das texturas originais.

---

## 🔧 Como foi feito

1. **Dump** das texturas no PCSX2 (`Texture Replacement → Texture Dumping`), incluindo mipmaps
2. **Upscale** no **Upscayl** com o modelo **UltraSharp**
3. Mipmaps exportados junto das texturas principais (`-mip1`, `-mip2`, ...)
4. Teste in-game área por área, removendo texturas que quebraram no upscale

Resoluções no pack: 96×96 até 1536×1536 (escala dobrando: 96 → 192 → 384 → 768 → 1536).

---

## 📋 Progresso

| Área | Status |
|---|---|
| HUD | 🟢 Remasterizado |
| Menus e telas de loading | 🟢 Remasterizado |
| Fontes | ❔ A confirmar |
| Fase 1 | 🟢 Completa |
| Fase 2 | 🟢 Completa |
| Fase 3 | 🟢 Completa |
| Fase 4 | 🟡 Início |
| Fases 5+ | ⬜ Não iniciado |
| Efeitos e partículas | ⬜ Não iniciado |

O jogo tem um problema conhecido de *dump* infinito de texturas repetidas, o que torna o processo lento — por isso o pack é atualizado em etapas, uma área por vez.

---

## 🤝 Contribuindo

Sugestões, texturas faltando ou texturas com defeito são bem-vindas:

1. Abra uma **Issue** descrevendo o problema (de preferência com print do local no jogo).
2. Ou envie um **Pull Request** com os PNGs novos/corrigidos dentro de `SLUS-21815/replacements/`.

Ao upscalar, evite mover pixels entre os canais de cor e alpha — isso quebra a textura no jogo.

---

## ⚖️ Aviso legal / Disclaimer

Projeto **feito por fãs, sem fins lucrativos**. Não é afiliado à Cartoon Network, à D3Publisher ou à Bandai Namco.

- **Nenhum arquivo de jogo original é distribuído aqui** — apenas texturas modificadas/upscaladas, que exigem que você possua uma cópia legítima do jogo.
- **Ben 10** e todos os personagens relacionados são marcas de seus respectivos proprietários.
- Se você é detentor de direitos e deseja a remoção do conteúdo, abra uma issue e o repositório será retirado.

---

## 🇺🇸 English

HD texture pack for **Ben 10: Alien Force** (PS2) for use with **PCSX2**.

**Status: work in progress.** **HUD and menus are fully remastered** (they apply to the whole game). **Levels 1 and 2 are complete**, and level 3 has just started — the remaining levels still use original textures. 2,306 files so far (967 textures + 1,339 mipmaps).

**Install:** copy the `SLUS-21815` folder into your PCSX2 `textures` directory, then enable **Load Textures** and **Asynchronous Texture Loading** under *Properties → Graphics → Texture Replacement*. Set Internal Resolution to at least 2x Native.

Built for the **NTSC-U** release (`SLUS-21815`). The PAL release (`SLES-55440`) uses different texture hashes and is not supported.

Fan-made, non-commercial. No original game files are included; you must own a legitimate copy of the game.
