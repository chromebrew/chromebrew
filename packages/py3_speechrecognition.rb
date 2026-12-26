require 'buildsystems/pip'

class Py3_speechrecognition < Pip
  description 'SpeechRecognition is a library for performing speech recognition, with support for several engines and APIs, online and offline.'
  homepage 'https://github.com/Uberi/speech_recognition/'
  version "3.19.0-#{CREW_PY_VER}"
  license 'BSD'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'bad3ae26ddac4f2292f091409f78ddca41c88c9888edf62cc070b05b0332d454',
     armv7l: 'bad3ae26ddac4f2292f091409f78ddca41c88c9888edf62cc070b05b0332d454',
       i686: '20a8facef9f163cd1aa5d02060e25d3cffd2ddaa3ba2651b5177e0a3114c9ee6',
     x86_64: '135df8500c226af73ad8b253f8eaed6394d2b992a1bd4bfcbf202cd5ea6f9a81'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :executable
  depends_on 'glibc_lib' => :library
  depends_on 'python3' => :logical

  no_source_build
end
