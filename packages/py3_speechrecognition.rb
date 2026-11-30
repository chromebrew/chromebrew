require 'buildsystems/pip'

class Py3_speechrecognition < Pip
  description 'SpeechRecognition is a library for performing speech recognition, with support for several engines and APIs, online and offline.'
  homepage 'https://github.com/Uberi/speech_recognition/'
  version "3.18.0-#{CREW_PY_VER}"
  license 'BSD'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'd532d56c02affe4d2baef5bee6622e77126816d3a3d0738bcdd6fb38cd360791',
     armv7l: 'd532d56c02affe4d2baef5bee6622e77126816d3a3d0738bcdd6fb38cd360791',
       i686: '0fe9526ebca5f8f859e000cd3f6d8aa74e1bb3d42c550edc07365a23e2c3da50',
     x86_64: 'ee00576ff7809c96f57bb9990bd3c953dc8deba8671b0545c5ec1127f83ee54c'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :executable
  depends_on 'glibc_lib' => :library
  depends_on 'python3' => :logical

  no_source_build
end
