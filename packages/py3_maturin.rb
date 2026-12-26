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
    aarch64: '8ac3ee940dfdee547485cffa0683f125b7a1f8976f00cbd6e889c27d7bc8cae3',
     armv7l: '8ac3ee940dfdee547485cffa0683f125b7a1f8976f00cbd6e889c27d7bc8cae3',
       i686: '57e713a1f4c8dc5a6e4d1f7474d8d1c7a6f4c2a41958dc5f41474b3424216994',
     x86_64: 'cf82a40603db88ab3d34bc1061b0b06bafb04a7e1757bf9494611bd3f66a0e48'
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
