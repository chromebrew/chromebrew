require 'buildsystems/cmake'

class Utfcpp < CMake
  description 'UTF-8 with C++ in a Portable Way'
  homepage 'https://github.com/nemtrif/utfcpp'
  version '5.0.2'
  license 'BSL-1.0'
  compatibility 'all'
  source_url 'https://github.com/nemtrif/utfcpp.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'd9cecd062193c09323c512f81e48157e8f523dee9435f8e84a431232773a8104',
     armv7l: 'd9cecd062193c09323c512f81e48157e8f523dee9435f8e84a431232773a8104',
       i686: 'f5907dc0e96e91f3f66f83a4e9e39866d451c2ad341cb0f0fedbb9af7b0edf67',
     x86_64: '79f70c9b5eb94de05b49ebaa84a227287a8fd0b332052d598204684891e07e89'
  })
end
