# Adapted from Arch Linux maturin PKGBUILD at:
# https://gitlab.archlinux.org/archlinux/packaging/packages/maturin/-/blob/main/PKGBUILD?ref_type=heads

require 'buildsystems/python'

class Py3_maturin < Python
  description 'Build and publish crates with pyo3, rust-cpython and cffi bindings'
  homepage 'https://github.com/PyO3/maturin'
  version "1.17.1-#{CREW_PY_VER}"
  license 'Apache-2.0 OR MIT'
  compatibility 'all'
  source_url 'https://github.com/PyO3/maturin.git'
  git_hashtag "v#{version.split('-').first}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '242d5dea53b1e8d76cd3775090c6a10bb5993988413355b408b9a91f7737fb73',
     armv7l: '242d5dea53b1e8d76cd3775090c6a10bb5993988413355b408b9a91f7737fb73',
       i686: '25adb9f6d3330802114e6aafac9f76dd02bbc39e43ea61db0c444d650fef1681',
     x86_64: '799c8b866e729ef8eb19d2dd3759efe323d4c1d78ec577f3f5ca19443ae2b996'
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
