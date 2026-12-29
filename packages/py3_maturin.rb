# Adapted from Arch Linux maturin PKGBUILD at:
# https://gitlab.archlinux.org/archlinux/packaging/packages/maturin/-/blob/main/PKGBUILD?ref_type=heads

require 'buildsystems/python'

class Py3_maturin < Python
  description 'Build and publish crates with pyo3, rust-cpython and cffi bindings'
  homepage 'https://github.com/PyO3/maturin'
  version "1.17.3-#{CREW_PY_VER}"
  license 'Apache-2.0 OR MIT'
  compatibility 'all'
  source_url 'https://github.com/PyO3/maturin.git'
  git_hashtag "v#{version.split('-').first}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '449cc268917d0001aa0a74888988095fcee54eaf395876c1a18a4accc3a01128',
     armv7l: '449cc268917d0001aa0a74888988095fcee54eaf395876c1a18a4accc3a01128',
       i686: 'a76047940d5a97421a3cb09c06bc34811e21acfe774f21ad09ab4a66e6c236ea',
     x86_64: 'bee10232b7705154e709b6e615d4de728bfc27dcb9ee8aa8afb883dee83ed2cd'
  })

  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'py3_semantic_version' => :build
  depends_on 'py3_setuptools'
  depends_on 'py3_setuptools_rust'
  depends_on 'python3'
  depends_on 'python3' => :executable
  depends_on 'python3' => :logical
  depends_on 'rust'

  def self.postinstall
    ExitMessage.add "\nType 'maturin' to get started.\n"
  end
end
