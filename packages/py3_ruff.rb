require 'buildsystems/pip'

class Py3_ruff < Pip
  description 'An extremely fast Python linter, written in Rust.'
  homepage 'https://docs.astral.sh/ruff'
  version "0.17.7-#{CREW_PY_VER}"
  license 'GPL-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'b37f0423bbd14edc8f66c78e47b5db428226fab4594d49b301717d4ad8561d3d',
     armv7l: 'b37f0423bbd14edc8f66c78e47b5db428226fab4594d49b301717d4ad8561d3d',
       i686: '20a096247a0b6d1e6232ff5a9c2a58c9cf5e4541a9b5062928c074dd7e1af6d0',
     x86_64: 'eb9fcb297aa3b3b508a288f288ad4e6b1d6b8035f78de67c9cba10b79a0d69a9'
  })

  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'llvm_dev' => :build
  depends_on 'py3_maturin' => :build
  depends_on 'python3' => :logical
  depends_on 'rust' => :build

  no_env_options
  no_lto
  no_source_build
  ENV['RUSTFLAGS'] = '-Clinker-plugin-lto -Clinker=clang -Clto=off -Clink-arg=-fuse-ld=lld'
end
