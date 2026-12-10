# Adapted from Arch Linux python-pylint PKGBUILD at:
# https://gitlab.archlinux.org/archlinux/packaging/packages/python-pylint/-/blob/main/PKGBUILD?ref_type=heads

require 'buildsystems/pip'

class Py3_pylint < Pip
  description 'Analyzes Python code looking for bugs and signs of poor quality'
  homepage 'https://pylint.pycqa.org'
  version "4.2.0-#{CREW_PY_VER}"
  license 'GPL'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'fd65119503c676db09f1846c3e5144609af64aa4936d496f337c41c5771d2054',
     armv7l: 'fd65119503c676db09f1846c3e5144609af64aa4936d496f337c41c5771d2054',
       i686: '25a06c2c3b89b7ff2b9a1339284a714005ec96ccc3a51f82554573a8ead9cdbc',
     x86_64: 'da8ed8a115b680efa5f8bbdf0fee6347b5c89c3dce104732e0fdebf7ed8dc429'
  })

  depends_on 'python3' => :logical

  no_source_build
end
