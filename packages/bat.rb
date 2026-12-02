require 'buildsystems/rust'

class Bat < RUST
  description 'Clone of cat with syntax highlighting and Git integration'
  homepage 'https://github.com/sharkdp/bat'
  version '0.27.0'
  license 'Apache-2.0, MIT'
  compatibility 'all'
  source_url 'https://github.com/sharkdp/bat.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'a89a5f1914619857be9edb7cd87b876c3e2c02edb11d4dae3831731d1e050ec5',
     armv7l: 'a89a5f1914619857be9edb7cd87b876c3e2c02edb11d4dae3831731d1e050ec5',
       i686: '1214f46cb910292c4df5fe1d0b20f712b7ec9cbba55b1c509f81f9f216d90b55',
     x86_64: 'bdc532f332732187167c19d2bfbe86fd94644ede01e542e4e8b67f707d463d5f'
  })

  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'rust' => :build
end
