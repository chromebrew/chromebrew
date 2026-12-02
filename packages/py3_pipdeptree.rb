require 'buildsystems/pip'

class Py3_pipdeptree < Pip
  description 'Displays a dependency tree of the installed Python packages.'
  homepage 'https://github.com/naiquevin/pipdeptree/'
  version "4.2.17-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '7c39000599ee661d781a8eae29baf967560deea229ba07c866c554794a644bc5',
     armv7l: '7c39000599ee661d781a8eae29baf967560deea229ba07c866c554794a644bc5',
       i686: 'f2282f6c5789007506f25b0cf2a52d6edca2fc1dac67bae6079133f224eb98b6',
     x86_64: '7b55913c1e154a29f27fac58114e11ff0a3ef1ce030af76cb9c0a6edf11df798'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'python3' => :logical

  no_source_build
end
