require 'buildsystems/meson'
# build order: harfbuzz => freetype => fontconfig => cairo => pango

class Freetype < Meson
  description 'FreeType is a freely available software library to render fonts.'
  homepage 'https://freetype.org/'
  version '2.15.0'
  license 'FTL or GPL-2+'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://gitlab.freedesktop.org/freetype/freetype.git'
  git_hashtag "VER-#{version.tr('.', '-')}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'afb7511ca7387960c9a0654260ab4174a101b9d421ccb21d0a2847b4556a0ccc',
     armv7l: 'afb7511ca7387960c9a0654260ab4174a101b9d421ccb21d0a2847b4556a0ccc',
     x86_64: 'edd1c1c56ce736e8914f15d2ddae1c58bd9070a9d74f53c6c58d419dfa63b8ec'
  })

  depends_on 'brotli' => :library
  depends_on 'bzip2' => :library
  depends_on 'expat' => :build
  depends_on 'gcc_lib' # R
  depends_on 'glib' => :build
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'graphite' => :build
  depends_on 'harfbuzz' => :logical
  depends_on 'libpng' => :library
  depends_on 'pcre' => :build
  depends_on 'py3_docwriter' => :build
  depends_on 'zlib' => :library

  conflicts_ok # Allow overwriting of harfbuzz freetype files.

  meson_options '-Dharfbuzz=dynamic'
end
