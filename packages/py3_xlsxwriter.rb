require 'buildsystems/pip'

class Py3_xlsxwriter < Pip
  description 'XlsxWriter is a Python module for creating Excel XLSX files.'
  homepage 'https://xlsxwriter.readthedocs.io/'
  version "3.3.8-#{CREW_PY_VER}"
  license 'BSD'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '2f1444702423599a945c85de3132e474b53a1d9723a2a351cd16f806e143f338',
     armv7l: '2f1444702423599a945c85de3132e474b53a1d9723a2a351cd16f806e143f338',
       i686: '97717afc8fd4a1511a26527771c9120fcc1a5532946ce373cbfde054230be5e2',
     x86_64: '9c98dffe99228037081a97cdbf946547038be4f108597733937377c2cfb48dbb'
  })

  depends_on 'python3' => :logical

  no_source_build
end
