require 'package'

class Ld_default < Package
  description "Select the default ld executable and check for libraries in #{CREW_LIB_PREFIX} first"
  homepage 'https://github.com/chromebrew/chromebrew/wiki/FAQ'
  version '1.6'
  license 'GPL-3+'
  compatibility 'all'
  source_url 'SKIP'

  depends_on 'llvm_dev'

  no_compile_needed

  def self.build
    File.write 'ld_default', <<~EOF
      #!/bin/bash
      set -euo pipefail

      BIN_DIR=#{CREW_PREFIX}/bin
      LIB_DIR=#{CREW_LIB_PREFIX}

      cd "$BIN_DIR"

      current=Unknown
      if [[ -L ld ]]; then
        # ld is a symlink, e.g. ld -> ld.gold
        current=$(basename "$(readlink ld)")
      elif [[ -f ld ]]; then
        case "$(file -b ld)" in
          ELF*)
            # ld is the real binary; find a hard link named ld.* with the same inode
            inode=$(stat -c %i ld)
            current=$(find . -maxdepth 1 -inum "$inode" -name 'ld.*' -printf '%f\n' | head -n1)
            current=${current:-Unknown}
            ;;
          *"shell script"*)
            # ld is our wrapper; the last line looks like: ld.gold --library-path ...
            last=$(tail -n1 ld | awk '{print $2}')
            [ "$last" == "--library-path" ] && last=$(tail -n1 ld | awk '{print $1}')
            current=$(basename "${last:-Unknown}")
            ;;
        esac
      fi

      letter_for() {
        case "$3" in
          ld.bfd)  echo b ;;
          ld.gold) echo g ;;
          ld.lld)  echo l ;;
          mold)    echo m ;;
          *)     echo '?' ;;
        esac
      }

      if [[ $# -eq 0 ]]; then
        echo
        echo "  Current default linker: ${current}"
        echo
        echo '  b = ld.bfd'
        echo '  g = ld.gold'
        echo '  l = ld.lld'
        echo '  m = mold'
        echo '  0 = Cancel'
        echo
        read -r -n1 -p '  Select the default [0]: ' choice
        echo
      else
        choice=$1
      fi

      choice=${choice:-0}

      case "$choice" in
        b) new=ld.bfd ;;
        g) new=ld.gold ;;
        l) new=ld.lld ;;
        m) new=mold ;;
        0) exit 0 ;;
        *)
          echo
          echo "  Invalid linker selection: ${choice}" >&2
          exit 1
          ;;
      esac

      if ! command -v "$new" >/dev/null 2>&1; then
        echo
        echo "Error: ${new} is not installed or not in PATH." >&2
        exit 1
      fi

      tmpdir=$(mktemp -d)
      trap 'rm -rf "$tmpdir"' EXIT

      cat > "$tmpdir/ld" <<EO
      #!/bin/bash
      exec ${new} --library-path ${LIB_DIR} -rpath ${LIB_DIR} "\$@"
      EO

      install -Dm755 "$tmpdir/ld" "$BIN_DIR/ld"
      echo
      echo "  Default linker set to ${new}."
    EOF
  end

  def self.install
    FileUtils.install 'ld_default', "#{CREW_DEST_PREFIX}/bin/ld_default", mode: 0o755
  end

  def self.postinstall
    ExitMessage.add <<~EOM

      To change the default linker, execute `ld_default`.

      To change the default linker without any user interaction,
      execute `ld_default <letter>` where '<letter>' is b, g, l or m
      for BFD, Gold, LLD or Mold, respectively.
    EOM
  end
end
