# Adapted from Arch Linux python-sphinx-rtd-theme PKGBUILD at:
# https://aur.archlinux.org/cgit/aur.git/plain/PKGBUILD?h=python-sphinx-rtd-theme

require 'buildsystems/pip'

class Py3_sphinx_rtd_theme < Pip
  description 'Sphinx theme for readthedocs.org'
  homepage 'https://github.com/readthedocs/sphinx_rtd_theme'
  version "3.1.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'd36ccb267bf1227057b0c1cc295de6b0c5727d6046ee4ab54deaee6269967078',
     armv7l: 'd36ccb267bf1227057b0c1cc295de6b0c5727d6046ee4ab54deaee6269967078',
       i686: 'c83bf0de3b6b41ef52a6cc3c79526db29a63d52b1c7169f5d04da3f4b5418fce',
     x86_64: '6b48235648daa2af16debcf2f537e3f0596832de994768dac43f233c9bf6bddc'
  })

  depends_on 'python3'
  depends_on 'python3' => :logical
  depends_on 'sphinx' # R
  no_source_build
end
