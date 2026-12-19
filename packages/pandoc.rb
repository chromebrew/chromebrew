require 'package'

class Pandoc < Package
  description 'Universal markup converter'
  homepage 'https://github.com/jgm/pandoc/'
  version '3.15'
  license 'GPL-2+'
  compatibility 'x86_64'
  source_url "https://github.com/jgm/pandoc/releases/download/#{version}/pandoc-#{version}-linux-amd64.tar.gz"
  source_sha256 'b1b952cf00581713d9141f571b1855bc40fc766061ea97e51bba6f48efa0ddac'

  no_compile_needed

  def self.install
    FileUtils.mkdir_p CREW_DEST_PREFIX
    FileUtils.mv 'bin', CREW_DEST_PREFIX
    FileUtils.mv 'share', CREW_DEST_PREFIX
  end
end
