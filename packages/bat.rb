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
    aarch64: 'e448a498e63bb7e4068a0c225a4b7ef8997842677c870a7dee569533e9e1527b',
     armv7l: 'e448a498e63bb7e4068a0c225a4b7ef8997842677c870a7dee569533e9e1527b',
       i686: 'bcf3e94f4087a7fde15fe79c6da888239be66abbe176ed9b6c34b77cc5a08f28',
     x86_64: 'acd7e2158df18ad5f4a6ad056c5d2fb4006e55cc21c87ca34e1651f20611f733'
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
