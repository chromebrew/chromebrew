require 'buildsystems/cmake'

class Ansifilter < CMake
  description 'Ansifilter parses common ANSI codes to remove them or to convert them to another colored text file format (HTML, TeX, LaTeX, RTF, Pango or BBCode).'
  homepage 'http://andre-simon.de/doku/ansifilter/en/ansifilter.php'
  version '2.25'
  license 'GPL-3+'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://gitlab.com/saalen/ansifilter.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'a9c5d4e071dbbe3680fad803d09645a044365da38e602b002f15d135e6f8b7dc',
     armv7l: 'a9c5d4e071dbbe3680fad803d09645a044365da38e602b002f15d135e6f8b7dc',
     x86_64: '4b9f3ba0e842e5bcf83aab55b4df91d3f443a600a968ea2900ed9fbfe856a551'
  })

  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'qt5_base' => :executable

  # For some reason, we are not able to set PREFIX.
  def self.patch
    system "sed -i 's,set(PREFIX /usr),set(PREFIX #{CREW_PREFIX}),' CMakeLists.txt"
  end
end
