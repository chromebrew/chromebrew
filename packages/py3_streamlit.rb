require 'buildsystems/pip'

class Py3_streamlit < Pip
  description 'A faster way to build and share data apps'
  homepage 'https://streamlit.io/'
  version "1.69.0-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '74bbc688fc9c9d31b9ff69f3e22ebe38bedc8b16787d606455a8c1d34e3497ed',
     armv7l: '74bbc688fc9c9d31b9ff69f3e22ebe38bedc8b16787d606455a8c1d34e3497ed',
       i686: '5ee7b91be398590d8309e89c965b1a65831f6362d350e61b6553519be1d3fd2a',
     x86_64: '468bfaa24d3982fc450dee3fb9121522bf1f038f60900677443e9265f9fa3970'
  })

  depends_on 'python3' => :logical

  no_source_build
end
