require 'buildsystems/pip'

class Py3_xlsxwriter < Pip
  description 'XlsxWriter is a Python module for creating Excel XLSX files.'
  homepage 'https://xlsxwriter.readthedocs.io/'
  version "3.3.6-#{CREW_PY_VER}"
  license 'BSD'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '5575e01db0fcf449c3c534daabbb3182bb5c61e30fcd602a245e007cd460a442',
     armv7l: '5575e01db0fcf449c3c534daabbb3182bb5c61e30fcd602a245e007cd460a442',
       i686: '5ee4776ce39072d3f52d4f81e63e472fc386b5d0663d6f49ce4ab827be5f48d9',
     x86_64: 'a9ad48d963eeeb019041c0fe47ea79abbe905cad1e1b7be5f5b93b4906646ec5'
  })

  depends_on 'python3' => :logical

  no_source_build
end
