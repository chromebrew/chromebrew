require 'buildsystems/meson'

class Megatools < Meson
  description 'Megatools is a collection of programs for accessing Mega.nz service from a command line of your desktop or server.'
  homepage 'https://megatools.megous.com/'
  version '1.12.3.20261204'
  license 'GPL-2'
  compatibility 'all'
  source_url "https://xff.cz/megatools/builds/megatools-#{version}.tar.gz"
  source_sha256 '9b3ce406c2aa2bad1dd73619cd08289e71521a71a6ffeb067c85eb525b4823cd'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '40b57a22e418094abf9b0878dfe228d53a5adaa6449274afec84bf052ce7fd13',
     armv7l: '40b57a22e418094abf9b0878dfe228d53a5adaa6449274afec84bf052ce7fd13',
       i686: '4d444d40402b2085e7e4cfc35a9dcebce4c1cc76770d2ced6df1534cb4719c6d',
     x86_64: '87c2a48ccdb0da6d2cf69284d7e2d2d68c6d1a4874ca3e47c440056fbe45eefa'
  })

  depends_on 'curl' => :executable
  depends_on 'glib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'openssl' => :executable
  depends_on 'txt2man' => :build

  print_source_bashrc

  meson_install_extras do
    FileUtils.install 'contrib/bash-completion/megatools', "#{CREW_DEST_PREFIX}/etc/bash.d/10-megatools", mode: 0o644
    Dir["#{CREW_DEST_PREFIX}/bin/*"].each do |binary|
      bin = File.basename(binary)
      man = "#{bin}.1"
      system "#{binary} -h | txt2man -r #{bin}-#{version} -s 1 -t #{bin} > #{man}"
      FileUtils.install man, "#{CREW_DEST_MAN_PREFIX}/man1/#{man}", mode: 0o644
    end
    Dir.chdir 'docs' do
      system "txt2man -r megarc-#{version} -s 5 -t megarc megarc.txt > megarc.5"
      FileUtils.install 'megarc.5', "#{CREW_DEST_MAN_PREFIX}/man5/megarc.5", mode: 0o644
    end
  end
end
