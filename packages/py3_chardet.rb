require 'buildsystems/pip'

class Py3_chardet < Pip
  description 'Chardet is a universal encoding detector.'
  homepage 'https://github.com/chardet/chardet/'
  version "7.8.0-#{CREW_PY_VER}"
  license 'LGPL-2.1'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'b34220be8e8f8ccc1ed529c9b3cb2143525266623e0080d475df53d6870462bf',
     armv7l: 'b34220be8e8f8ccc1ed529c9b3cb2143525266623e0080d475df53d6870462bf',
       i686: '14664578148ce5590fb139187523c9ac98c320fe4ce78baca9bc5d5af5dcc4ce',
     x86_64: '116b21b50cf170c5b3674a39bf24dbf627d20bdbbef612300311bf782d48f7ef'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'python3' => :logical

  no_source_build
end
