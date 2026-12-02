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
    aarch64: 'c979b418f8507fe26716ca6ee7a3b7bddb5d6fee276e34da27d23f77e282fa3a',
     armv7l: 'c979b418f8507fe26716ca6ee7a3b7bddb5d6fee276e34da27d23f77e282fa3a',
       i686: 'd246fff1e8435f65a7198fbcbd380dcbe5292ab5e007235e4fe823ef63e9e89c',
     x86_64: '3a07dccc489b9d090ae50a8b91233ac5773e254723299fbb04e24980df3d5dee'
  })

  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'rust' => :build

  # This is how the bat CI does it, although alternatively we could just search for one of the copies created in target/release/build/bat-*
  pre_rust_options 'BAT_ASSETS_GEN_DIR=generated'
  rust_install_extras do
    FileUtils.install 'generated/assets/manual/bat.1', "#{CREW_DEST_MAN_PREFIX}/man1", mode: 0o644
  end
end
