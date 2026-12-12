# Adapted from Arch Linux tex-fmt PKGBUILD at:
# https://aur.archlinux.org/cgit/aur.git/plain/PKGBUILD?h=tex-fmt

require 'buildsystems/rust'

class Tex_fmt < RUST
  description 'An extremely fast LaTeX formatter written in Rust'
  homepage 'https://github.com/WGUNDERWOOD/tex-fmt'
  version '0.5.8'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/WGUNDERWOOD/tex-fmt.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'b01918e5db63443df89778c5dd486b4842f200d6f74d831c2a4c6cc521fee22a',
     armv7l: 'b01918e5db63443df89778c5dd486b4842f200d6f74d831c2a4c6cc521fee22a',
       i686: '3f3662f3e6f979d2ded4730c5f8b2cf65f71749cf235cb682dd086d9655ca126',
     x86_64: '20f100c26772e53ba3f81127ff3d6edf19773451de9b6f124aa896340d42f561'
  })

  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'rust' => :build
end
