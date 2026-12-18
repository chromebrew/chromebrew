require 'buildsystems/pip'

class Py3_ruff < Pip
  description 'An extremely fast Python linter, written in Rust.'
  homepage 'https://docs.astral.sh/ruff'
  version "0.17.8-#{CREW_PY_VER}"
  license 'GPL-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '0a8a999a477e758a27d53cdc12f848ce11f54a52b107b96cd422cfa0395aac24',
     armv7l: '0a8a999a477e758a27d53cdc12f848ce11f54a52b107b96cd422cfa0395aac24',
       i686: '574bdf6e121cc57bcc0fae396d88275234e54987b29948b9376509a6a627aa53',
     x86_64: '943091a5a5cea3a86f938e7bd3cb2ea71a8f079ca4a57294d61490500aaec0d5'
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
