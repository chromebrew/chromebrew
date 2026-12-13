require 'buildsystems/pip'

class Py3_docx2txt < Pip
  description 'Docx2txt is a pure python based utility to extract text and images from docx files.'
  homepage 'https://github.com/ankushshah89/python-docx2txt/'
  version "0.9-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '611001b970631057f48f46be72a1768c723cca057c32747cbf25dc87ffdbf8be',
     armv7l: '611001b970631057f48f46be72a1768c723cca057c32747cbf25dc87ffdbf8be',
       i686: '50a0cf67b99e61bd182cf28883abf9c6dd9c85276d73e4d9a267a9c3842380a7',
     x86_64: '5efed2906b4b0f1601c629213f44d809f5f7fc9239fcfca2422480731ee296bf'
  })

  depends_on 'python3' => :logical

  no_source_build
end
