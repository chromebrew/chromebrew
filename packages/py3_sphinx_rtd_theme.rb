# Adapted from Arch Linux python-sphinx-rtd-theme PKGBUILD at:
# https://aur.archlinux.org/cgit/aur.git/plain/PKGBUILD?h=python-sphinx-rtd-theme

require 'buildsystems/pip'

class Py3_sphinx_rtd_theme < Pip
  description 'Sphinx theme for readthedocs.org'
  homepage 'https://github.com/readthedocs/sphinx_rtd_theme'
  version "3.1.1-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c8200db3a97efad7096bb62e620dad9b6e0292d76b080632b874138326417199',
     armv7l: 'c8200db3a97efad7096bb62e620dad9b6e0292d76b080632b874138326417199',
       i686: 'ccc139f8f8d2638385d9b1027d4747b336ef826e0b072b98a5418510b3c38957',
     x86_64: 'fa2aaa25818a6d0570988dd881aa86f71843518bd52bb0731aeb5d326d121c9c'
  })

  depends_on 'python3'
  depends_on 'python3' => :logical
  depends_on 'sphinx' # R
  no_source_build
end
