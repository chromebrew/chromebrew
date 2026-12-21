# Adapted from Arch Linux python-pylint PKGBUILD at:
# https://gitlab.archlinux.org/archlinux/packaging/packages/python-pylint/-/blob/main/PKGBUILD?ref_type=heads

require 'buildsystems/pip'

class Py3_pylint < Pip
  description 'Analyzes Python code looking for bugs and signs of poor quality'
  homepage 'https://pylint.pycqa.org'
  version "4.2.1-#{CREW_PY_VER}"
  license 'GPL'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '08cbb97c70493b0dc09e3f5b662fb01a1185e95feaca630c3d91f2d6e3206694',
     armv7l: '08cbb97c70493b0dc09e3f5b662fb01a1185e95feaca630c3d91f2d6e3206694',
       i686: 'bb9a29b66a96fc41cc647b5fd6fa68e462ae2bf6cfb8dd8cd083feba358af88e',
     x86_64: 'aa79b694ed4ddf85906721cca72aa869b893830ee8c6fb23f43ed6666549ec8b'
  })

  depends_on 'python3' => :logical

  no_source_build
end
