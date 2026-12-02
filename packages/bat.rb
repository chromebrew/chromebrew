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

  print_source_bashrc

  rust_install_extras do
    arch = %w[aarch64 armv7l].include?(ARCH) ? 'arm' : ARCH
    download_file_base = "bat-v#{version}-#{arch}-unknown-linux-gnu"
    download_url_base = "https://github.com/sharkdp/bat/releases/download/v#{version}/#{download_file_base}"
    case ARCH
    when 'aarch64', 'armv7l'
      download_url = "#{download_url_base}eabihf.tar.gz"
      download_sha256 = '5f448534ecf1175da040c03313b2734932971cee868c9f5f49ac57920e041513'
      download_file = "#{download_file_base}eabihf.tar.gz"
    when 'i686'
      download_url = "#{download_url_base}.tar.gz"
      download_sha256 = 'cf806c9d2f5fc7d0597abbd692b763842ebfa27fdf7be1ae880aedd9439d0d58'
      download_file = "#{download_file_base}.tar.gz"
    when 'x86_64'
      download_url = "#{download_url_base}.tar.gz"
      download_sha256 = '0ac86f417ef02d5dc07ac641c84ee979d3781a6482656fa957b3803737955223'
      download_file = "#{download_file_base}.tar.gz"
    end
    download_dir = File.basename(download_file, '.tar.gz')
    downloader download_url, download_sha256
    system "tar xvf #{download_file}"
    FileUtils.install "#{download_dir}/bat.1", "#{CREW_DEST_MAN_PREFIX}/man1/bat.1", mode: 0o644
    FileUtils.install "#{download_dir}/autocomplete/bat.bash", "#{CREW_DEST_PREFIX}/etc/bash.d/10-bat", mode: 0o644
  end
end
