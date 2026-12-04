require 'buildsystems/pip'

class Py3_mercurial < Pip
  description 'Mercurial is a free, distributed source control management tool. It efficiently handles projects of any size and offers an easy and intuitive interface.'
  homepage 'https://www.mercurial-scm.org/'
  version "7.2.6-#{CREW_PY_VER}"
  license 'GPL-2+'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '283469408981a242d703d82d147e9c4fb0c91384eceafe7fb2e4bf3530fc894e',
     armv7l: '283469408981a242d703d82d147e9c4fb0c91384eceafe7fb2e4bf3530fc894e',
     x86_64: '64c3e4eb142f286f6ee4f9e7c0016c2c99ebd8e0de14ccdd034bc268b5915ee3'
  })

  depends_on 'buildessential' => :build
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'py3_docutils' => :build
  depends_on 'python3' => :logical
  depends_on 'texinfo' => :build

  no_source_build
end
