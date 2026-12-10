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
    aarch64: 'a7a6200f3689c50e7e078c4adf26ed39f9ad3a1a9bd72275a2c85c8dcce8d10b',
     armv7l: 'a7a6200f3689c50e7e078c4adf26ed39f9ad3a1a9bd72275a2c85c8dcce8d10b',
       i686: 'fed72455a275b0982d507b15eb94a0762f0811fae81d7b425dd3ad083051b612',
     x86_64: '3e1adc26fd122b8d0e06c2cba7cd7a421a660486be4418c228d2f8ae77974be0'
  })

  depends_on 'python3' => :logical

  no_source_build
end
