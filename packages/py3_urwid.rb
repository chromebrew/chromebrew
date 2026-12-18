require 'buildsystems/pip'

class Py3_urwid < Pip
  description 'Urwid is a full-featured console user interface library.'
  homepage 'http://urwid.org/'
  version "5.4.0-#{CREW_PY_VER}"
  license 'LGPL-2.1'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'a2e12f8adfc9c8fdf77ba680241bf114306e8f43e555f7ecf01ce7910dccc9e9',
     armv7l: 'a2e12f8adfc9c8fdf77ba680241bf114306e8f43e555f7ecf01ce7910dccc9e9',
       i686: '4f6c0e2919f39823d201d4aecc1768c0b10405520f0b5f0b270f9d37a7c7b376',
     x86_64: 'bf5e9fa758463df516771ffd56818daa9a704476b296a3fee6f6345d117ff637'
  })

  depends_on 'glibc' # R
  depends_on 'python3' => :logical

  no_source_build
end
