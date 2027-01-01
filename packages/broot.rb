require 'buildsystems/rust'

class Broot < RUST
  description 'A new way to see and navigate directory trees'
  homepage 'https://dystroy.org/broot/'
  version '1.64.0'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/Canop/broot.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '105d0a5e3f8c3e53023294a2fd6e9614c18c2270efd4c7c45adf9dc623df4496',
     armv7l: '105d0a5e3f8c3e53023294a2fd6e9614c18c2270efd4c7c45adf9dc623df4496',
       i686: 'eaf9af4e9855dd5afe78b76ecf9ac609b7146cd99008a6c60804f73823a6c87f',
     x86_64: '9a2129f4668acf3dbbc77fa2c4b0afbc5435e6b2511cff599f90bdb159a903c4'
  })

  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'rust' => :build
  depends_on 'zlib' => :executable

  def self.postremove
    Package.agree_to_remove("#{CREW_PREFIX}/.config/broot")
  end
end
