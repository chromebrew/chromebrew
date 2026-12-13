require 'buildsystems/pip'

class Py3_docx2txt < Pip
  description 'Docx2txt is a pure python based utility to extract text and images from docx files.'
  homepage 'https://github.com/ankushshah89/python-docx2txt/'
  version "0.10-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '3e958292e91dabaed8ec6d4c9931881b3fc6d94c05f55c328c9baa3a26a0eef8',
     armv7l: '3e958292e91dabaed8ec6d4c9931881b3fc6d94c05f55c328c9baa3a26a0eef8',
       i686: 'b9c1a69b859792f1ff0b7b2405058ec81dec1c91eab086fe2656a7d4b6600870',
     x86_64: 'a1d08693232562079230f87398f71792d0752b4081007e6ffa456ec214f0cb81'
  })

  depends_on 'python3' => :logical

  no_source_build
end
