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
    aarch64: '5a154b14dacfad47a10f61e86dd732724262a83d055550e53a0a3f2643f12655',
     armv7l: '5a154b14dacfad47a10f61e86dd732724262a83d055550e53a0a3f2643f12655',
       i686: '304dd22cefbbb0312460214011418ac0f6df3860a09562073e16fafb6bebae36',
     x86_64: 'a5e23da938364cbc91f4420c2a9b08e965655890e757a03c1d7f836db8cc4544'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'openssl' => :library
  depends_on 'zlib' => :library
end
