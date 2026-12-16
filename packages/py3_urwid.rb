require 'buildsystems/pip'

class Py3_urwid < Pip
  description 'Urwid is a full-featured console user interface library.'
  homepage 'http://urwid.org/'
  version "5.3.1-#{CREW_PY_VER}"
  license 'LGPL-2.1'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'fbdef81ee261017158ba7249c9495b99ac93e31980cabe4fc65dfcbeb0650e54',
     armv7l: 'fbdef81ee261017158ba7249c9495b99ac93e31980cabe4fc65dfcbeb0650e54',
       i686: '277e78b41a74d9f8b7c917548a86418c8a759d16e3e26d0b4bdf9eb1ab17b94c',
     x86_64: '7f9696532e133a49474533b214e64ace347a2c100a2cf2946b916cb2de31300e'
  })

  depends_on 'glibc' # R
  depends_on 'python3' => :logical

  no_source_build
end
