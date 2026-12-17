require 'buildsystems/pip'

class Py3_pyparsing < Pip
  description 'The pyparsing module is an alternative approach to creating and executing simple grammars, vs. the traditional lex/yacc approach, or the use of regular expressions.'
  homepage 'https://github.com/pyparsing/pyparsing/'
  version "3.3.4-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '03f9f942ed3c56745b50cbaf1777eaea2c5d6930e37e6887e68ce348c6bebfcd',
     armv7l: '03f9f942ed3c56745b50cbaf1777eaea2c5d6930e37e6887e68ce348c6bebfcd',
       i686: '43abd3679dc4f773373ddc0ff8a7fd6d045ac6c5366e6c48671b64ebf69ac311',
     x86_64: '3adc668b25612493fa5c6708fcbb4d2f2261dfd8cba81ac3b1f7ea3c03837d46'
  })

  depends_on 'py3_flit_core'
  depends_on 'python3' => :logical

  no_source_build
end
