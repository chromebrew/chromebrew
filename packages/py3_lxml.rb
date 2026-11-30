require 'buildsystems/pip'

class Py3_lxml < Pip
  description 'LXML is a Python library for processing XML and HTML.'
  homepage 'https://lxml.de/'
  version "6.2.1-#{CREW_PY_VER}"
  license 'BSD-3'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c29555b9e1c98105adff0e0f38ec4be17ceaf3add0b57943aab6bc8d72fc34de',
     armv7l: 'c29555b9e1c98105adff0e0f38ec4be17ceaf3add0b57943aab6bc8d72fc34de',
       i686: '5f3d0e816188eb7323e677914eead72b391f6ffd69a73c07901675160efacd86',
     x86_64: 'c9f51a0b9a33b89b3f98bdc6c3f3f36ff6ca2cedc14290abbc6cc1860c77ebd3'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libxml2' => :library
  depends_on 'libxslt' => :library
  depends_on 'py3_cython' => :build
  depends_on 'python3' => :logical
  depends_on 'zlib' => :library

  no_source_build
end
