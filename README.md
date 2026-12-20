# Marian’s Homebrew tap

macOS tools for tracking memory use, managing your workspace, and working with photos and video.

**[Memory and performance](#memory-and-performance) · [Workspace](#workspace) · [Menu bar apps](#menu-bar-apps) · [Photos and video](#photos-and-video) · [Native builds](#native-builds)**

## Getting started

Add the tap once to use the short install commands below.

```sh
brew tap marianposaceanu/tap
```

You can also install a single tool by its full name, such as `brew install marianposaceanu/tap/memlens`.

## Memory and performance

### [Memlens](https://github.com/marianposaceanu/memlens)

Watch memory pressure and compression in real time. Expand a process to see how much memory it uses together with its children.

```sh
brew install memlens
memlens
```

### [macOS Swapwho](https://github.com/marianposaceanu/macos-swapwho)

Check whether swapping is slowing down your Mac with `swapchurn`. Use `swapwho` to find the processes involved and `tabreport` to inspect Safari tabs.

```sh
brew install macos-swapwho
swapchurn --once
```

### [Apple GPU Wired Limit Poll](https://github.com/marianposaceanu/apple_gpu_limit_poll)

Measure how different GPU wired memory limits affect a repeatable Metal workload on Apple silicon.

```sh
brew install apple-gpu-limit-poll
gpu-limit-report --help
```

**Running a sweep changes a system setting and requires administrator access.** You can read saved results with `interpret-gpu-limit-report` without changing the limit.

## Workspace

### [rz](https://github.com/marianposaceanu/rz)

Save and restore Ghostty windows, tabs, working directories, and scrollback.

```sh
brew install rz
rz --help
```

### [mextdisplay](https://github.com/marianposaceanu/mextdisplay)

Turn external displays on or off from the terminal while keeping USB-C charging and hub access. Requires a Mac with Apple silicon.

```sh
brew install mextdisplay
mextdisplay
```

### [Colima Siesta](https://github.com/marianposaceanu/colima-siesta)

Stop idle Colima virtual machines with an hourly check. The formula is `colima-siesta` and the command is `siesta`.

```sh
brew install colima-siesta
siesta help
```

<details>
<summary>Upgrading from the old <code>siesta</code> formula</summary>

Run `brew update`. If Homebrew still lists the old formula, run `brew migrate siesta` before upgrading.

```sh
brew upgrade marianposaceanu/tap/colima-siesta
```

Your settings and scheduled checks carry over. If Homebrew asks you to trust the renamed formula, review [the formula](Formula/colima-siesta.rb), run `brew trust --formula marianposaceanu/tap/colima-siesta`, and retry the upgrade.

</details>

## Menu bar apps

Install the latest Command Line Tools first. Homebrew builds and signs both apps locally from tagged source. Each launcher opens the app inside Homebrew. Quit the app and its background core before upgrading.

### [Keyboard Handoff](https://github.com/marianposaceanu/keyboard-handoff)

Switch a Bluetooth Magic Keyboard between two Macs with one shortcut. Run these commands on both Macs, each running macOS 14 or later.

```sh
brew install keyboard-handoff
keyboard-handoff
```

### [Faux Fan](https://github.com/marianposaceanu/faux-fan)

Monitor CPU temperature from the menu bar and let your Mac switch to Low Power Mode when it gets hot. Requires a supported fanless MacBook Air with Apple silicon and macOS 26 or later.

```sh
brew install faux-fan
faux-fan
```

## Photos and video

### [Photos Cleaner](https://github.com/marianposaceanu/photos_cleaner)

Create smaller HEVC copies of SDR videos and verify their quality, capture time, and metadata in Apple Photos.

```sh
brew install photos-cleaner
photos-cleaner --help
```

### [AVIF Converter](https://github.com/marianposaceanu/avif-converter)

Convert a folder of images to AVIF. Choose a fast single pass or a slower search for the smallest file that meets your quality target.

```sh
brew install avif-converter
avif-converter --help
```

## Native builds

Build **Vim**, **Git**, **ripgrep**, and **Universal Ctags** from source for your Mac’s Apple silicon CPU. These formulae use `env :std` and ship without bottles.

> **Before you build**<br>
> `brew native` uninstalls existing copies of the selected tools, installs the native builds, and pins them. Installing the other tools in this tap leaves these four packages alone.

After adding the tap, run `brew update` and choose one of the following commands.

```sh
brew native vim ripgrep    # Build just Vim and ripgrep
brew native                # Build all four tools
```

See the [M1 Pro installation notes](native/INSTALLATION.md) for tested versions, compiler flags, and verification steps.

<details>
<summary>How the compiler flags work</summary>

The committed formulae use `-mcpu=native`. The build helper detects the local Apple CPU and selects a specific target. Set `NATIVE_CPU=apple-m1` to override the target when building or regenerating formulae.

ripgrep also uses `RUSTFLAGS=-C target-cpu=native` and the `release-lto` profile. Cargo logs the compiler flags in verbose mode. Git uses macOS Perl to preserve SSL module support.

</details>

<details>
<summary>Refresh the formulae without building</summary>

Run `brew native --formulas-only` to refresh the installed tap. The [Homebrew command](cmd/brew-native) delegates to [the build script](native/brew_native.sh), which copies the current Homebrew core formulae, removes their bottle blocks, and adds native compiler flags.

To prepare an update for publication, run these commands from a development checkout.

```sh
./native/brew_native.sh --help
./native/brew_native.sh --formulas-only
git diff -- Formula/
```

This mode defaults to `native` so the committed files work across machines. The helper also synchronizes the generated files to the installed tap. Review the diff before committing.

Once the update is published, run `brew update` and rebuild. To install one published formula manually, uninstall its existing keg first, then use its full name.

```sh
brew install --build-from-source marianposaceanu/tap/vim
```

</details>

<details>
<summary>Restore the standard Homebrew bottles</summary>

This replaces all four native builds. Shorten the list if you installed only some of them.

```sh
for tool in vim git ripgrep universal-ctags; do
  brew unpin "$tool"
  brew uninstall --ignore-dependencies "$tool"
  brew install "homebrew/core/$tool"
done
```

</details>

<details>
<summary>Legacy builds and benchmarks</summary>

The optional `native/compile_*_native.sh` scripts replace binaries directly and retain their profile-guided optimization options. Git, ripgrep, and Ctags use benchmarks from the dot-files repository for training and verification.

```sh
DOT_FILES_REPO=~/dot-files ./native/compile_ripgrep_native.sh --pgo
```

`DOT_FILES_REPO` defaults to `~/dot-files`. The dot-files compatibility launchers set it to their own repository. Set `NATIVE_TAP_ROOT` on those launchers to use a development checkout instead of the installed tap.

</details>
