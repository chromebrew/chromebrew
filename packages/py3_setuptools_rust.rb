require 'buildsystems/pip'

class Py3_setuptools_rust < Pip
  description 'Setuptools-rust provides rust support for setuptools.'
  homepage 'https://github.com/PyO3/setuptools-rust'
  version "1.14.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '64aa261bcf4e7bba35b6a5aea08858137a32a853bb2dc2213292ead727472355',
     armv7l: '64aa261bcf4e7bba35b6a5aea08858137a32a853bb2dc2213292ead727472355',
       i686: '1feb6f700212195cb651dd6bcbc3f146c5ee76e45359b3bb32062c4301510c55',
     x86_64: '7a504b1caca6eb5461d78c47c56b6dca7a566348fd64db948628663d09c2ff57'
  })

  depends_on 'py3_setuptools_scm' => :build
  depends_on 'py3_typing_extensions' => :build
  depends_on 'python3' => :logical
  depends_on 'rust'

  no_source_build
end
