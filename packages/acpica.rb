require 'package'

class Acpica < Package
  description 'ACPI tools, including Intel ACPI Source Language compiler'
  homepage 'https://www.intel.com/content/www/us/en/developer/topic-technology/open/acpica/overview.html'
  version '20261217'
  license 'GPL-2'
  compatibility 'x86_64'
  source_url 'https://github.com/acpica/acpica.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
     x86_64: '28613074f7a592bdabbd03159a8f58ab770e417c27b3b480f59fc20a1d541e9e'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable

  def self.build
    system 'make'
  end

  def self.install
    system "make PREFIX=#{CREW_PREFIX} DESTDIR=#{CREW_DEST_DIR} install"
  end
end
