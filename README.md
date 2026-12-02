# Homebrew Tap for ClipFlow

Gestor nativo de historial de portapapeles para macOS (Sonoma 14.0+ / Sequoia).

## Instalación

```bash
brew tap alexgmatosc/clipflow
brew trust alexgmatosc/clipflow
brew install --cask clipflow
open /Applications/ClipFlow.app && open "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility"
```

> Activa el interruptor junto a **ClipFlow** en *Ajustes del Sistema → Privacidad y seguridad → Accesibilidad* para habilitar el pegado automático con `⌘V`.

## Actualización

```bash
brew upgrade --cask clipflow
```

## Desinstalación

```bash
pkill -x ClipFlow || true
brew uninstall --cask clipflow
```
