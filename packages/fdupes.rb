require 'buildsystems/autotools'

class Fdupes < Autotools
  description 'Program for identifying or deleting duplicate files residing within specified directories.'
  homepage 'https://github.com/adrianlopezroche/fdupes'
  version '2.5.2'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/adrianlopezroche/fdupes.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '9b265d5be3e0151d8e9ea4bf0ff84d8147562fff8b0ddfbe572442610cfeb9c6',
     armv7l: '9b265d5be3e0151d8e9ea4bf0ff84d8147562fff8b0ddfbe572442610cfeb9c6',
       i686: '18a64fa35f5581e4467019d417d8d635e2cba43e94c2f07508a907eda5865e8a',
     x86_64: 'b07b7c3bd00f472d2d629ee54ab9f9d84f8b30d8ef1b4a56034a6a29dd662ee6'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'ncurses' => :executable
  depends_on 'pcre2' => :executable
  depends_on 'sqlite' => :executable

  run_tests
end
