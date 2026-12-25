require 'package'

class Edit < Package
  description 'A simple editor for simple needs.'
  homepage 'https://github.com/microsoft/edit'
  version '2.1.0'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/microsoft/edit.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '999376fbe830814077ad2b8d92ecb278c3fa3a0c7a32c1f383083b852cc905d6',
     armv7l: '999376fbe830814077ad2b8d92ecb278c3fa3a0c7a32c1f383083b852cc905d6',
       i686: 'ba41df119a83cb7dedf12f47657b9dfc986a6a56eb6967ff04cfe7a675781037',
     x86_64: '8e0cdc82d697d751ab95387e6dcf945a7e13c0c3f9f073f9d0ed3487080238c0'
  })

  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'rust' => :build

  def self.build
    system "curl --proto '=https' --tlsv1.2 -sSf https://raw.githubusercontent.com/microsoft/edit/main/assets/install.sh -o install.sh"
    system "sed -i 's,\$tmpdir/edit-src,.,' install.sh"
    system "sed -i '165,203d' install.sh"
    system "sed -i '141d' install.sh"
    system "sed -i '71,72d' install.sh"
    system "sed -i '34,37d' install.sh"
  end

  def self.install
    system 'sh ./install.sh'
    FileUtils.install 'target/release/edit', "#{CREW_DEST_PREFIX}/bin/edit", mode: 0o755
    FileUtils.ln_s "#{CREW_PREFIX}/bin/edit", "#{CREW_DEST_PREFIX}/bin/msedit"
    FileUtils.install 'assets/manpage/edit.1', "#{CREW_DEST_MAN_PREFIX}/man1/edit.1", mode: 0o644
    FileUtils.install 'assets/edit.ico', "#{CREW_DEST_PREFIX}/share/icons/edit.ico", mode: 0o644
    FileUtils.install 'assets/com.microsoft.edit.desktop', "#{CREW_DEST_PREFIX}/share/applications/com.microsoft.edit.desktop", mode: 0o644
  end
end
