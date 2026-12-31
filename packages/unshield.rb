require 'buildsystems/cmake'

class Unshield < CMake
  description 'Tool and library to extract CAB files from InstallShield installers.'
  homepage 'https://github.com/twogood/unshield'
  version '1.8.0'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/twogood/unshield.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '193719219ac48f0caf4418e64672594f86499016d486aa317fc29f1835925d32',
     armv7l: '193719219ac48f0caf4418e64672594f86499016d486aa317fc29f1835925d32',
       i686: '0cf8ff13a7b0e85cd8e7287fc3a3a6c320b52d1a60592971087bfa900fe9823d',
     x86_64: 'b7279f6a291c8080e20b97de2757cb45a221afa6241483699936c7564410ba00'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'openssl' => :library
  depends_on 'zlib' => :library
end
