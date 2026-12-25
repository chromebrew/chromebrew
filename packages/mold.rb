# Adapted from Arch Linux mold PKGBUILD at:
# https://github.com/archlinux/svntogit-community/raw/packages/mold/trunk/PKGBUILD

require 'buildsystems/rust'

class Mold < RUST
  description 'A Modern Linker'
  homepage 'https://github.com/rui314/mold'
  version '3.1.0'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/rui314/mold.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '7833997f5fbde6238aeeb847f820bf972f02eaaa0f9d67fd2e2f087a069d0844',
     armv7l: '7833997f5fbde6238aeeb847f820bf972f02eaaa0f9d67fd2e2f087a069d0844',
       i686: '91adc0974c67f3490e3b9fbdb67260ff19ad31b4c9a8f86205452e3e9965ce90',
     x86_64: '5f9e23af8834fad134b988d9d914bf9c0807c40c84fae2d07eac75d7bb0cfe53'
  })

  depends_on 'gcc_lib' => :executable
  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'xxhash' => :build
  depends_on 'zlib' => :executable
  depends_on 'zlib' => :library
  depends_on 'zstd' => :executable
  depends_on 'zstd' => :library

  print_source_bashrc

  pre_rust_options "MOLD_LIBDIR=#{CREW_LIB_PREFIX}"

  def self.install
    system "DESTDIR=#{CREW_DEST_DIR} MOLD_LIBDIR=#{CREW_LIB_PREFIX} PREFIX=#{CREW_PREFIX} ./install-mold.sh"
    File.write 'moldenv', <<~MOLD_ENV_EOF
      # See https://github.com/rui314/mold/commit/36fc0655489eb96e1be15b03b3f5e227cd97a22e
      if [[ $(free | head -n 2 | tail -n 1 | awk '{print $4}') -gt '4096000' ]]; then
        unset MOLD_JOBS
      else
        MOLD_JOBS=1
      fi
    MOLD_ENV_EOF
    FileUtils.install 'moldenv', "#{CREW_DEST_PREFIX}/etc/env.d/mold", mode: 0o644
  end
end
