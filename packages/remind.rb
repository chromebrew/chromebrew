require 'buildsystems/autotools'

class Remind < Autotools
  description 'Remind is a sophisticated calendar and alarm program.'
  homepage 'https://dianne.skoll.ca/projects/remind/'
  version '06.03.10'
  license 'GPL-2'
  compatibility 'all'
  source_url "https://dianne.skoll.ca/projects/remind/download/remind-#{version}.tar.gz"
  source_sha256 '92378bb7cf6bf3fbcadb619ba34393ebb5b8f9bc71f804384db88a026a8ebc0d'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '1f39f1c1306fbb7472c3eed5a8d44f671df0daedf999ab261a46a789777cb7f7',
     armv7l: '1f39f1c1306fbb7472c3eed5a8d44f671df0daedf999ab261a46a789777cb7f7',
       i686: 'f23a7b51a0514c7d64950530579e367c824b565e7af85c2dc1b1a5445a607005',
     x86_64: '6a5d43b87e2442e2c52cfc69aa9563d31945f73367f96d67d2c566db14317688'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'readline' => :executable
  depends_on 'tk' unless ARCH.eql?('i686') # Needed for tkremind.

  autotools_install_extras do
    FileUtils.mkdir_p CREW_DEST_HOME
    FileUtils.touch "#{CREW_DEST_HOME}/.reminders"
  end
end
