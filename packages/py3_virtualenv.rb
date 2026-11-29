require 'buildsystems/pip'

class Py3_virtualenv < Pip
  description 'Virtualenv is a Virtual Environment builder for Python.'
  homepage 'https://virtualenv.pypa.io/'
  version "21.15.14-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'e93bf4341b423754a4e202efb2a245d60450ed4aded412f397a626ca6415541a',
     armv7l: 'e93bf4341b423754a4e202efb2a245d60450ed4aded412f397a626ca6415541a',
       i686: 'b86637fffba04419c356107de2868c43b8d07d53d8d007d3147fd5d1f117b078',
     x86_64: 'b6f0d586727ceabf070890a6ee593676edaf4c74ada0fb68553f1c2284aee579'
  })

  depends_on 'py3_distlib'
  depends_on 'py3_platformdirs'
  depends_on 'py3_six'
  depends_on 'python3' => :logical

  no_source_build
end
