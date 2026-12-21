# Adapted from Arch Linux tex-fmt PKGBUILD at:
# https://aur.archlinux.org/cgit/aur.git/plain/PKGBUILD?h=tex-fmt

require 'buildsystems/rust'

class Tex_fmt < RUST
  description 'An extremely fast LaTeX formatter written in Rust'
  homepage 'https://github.com/WGUNDERWOOD/tex-fmt'
  version '0.6.0'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/WGUNDERWOOD/tex-fmt.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '2f7f2fcd7bf023cdfba287e569b61581aa1249b5400f2135168dd1b29244d824',
     armv7l: '2f7f2fcd7bf023cdfba287e569b61581aa1249b5400f2135168dd1b29244d824',
       i686: '89d2bbe40b22b6f0e567af4e0fdf07623929d8cac8cc2ef955dbc4ff45825445',
     x86_64: 'd4d9a974315923c8babb69154abce941aa24baa0b27a5643dc3d23c12f33acf6'
  })

  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'rust' => :build
end
