require 'buildsystems/meson'

class Libnvme < Meson
  description 'C Library for NVM Express on Linux'
  homepage 'https://github.com/linux-nvme/libnvme'
  version '1.17.1'
  license 'LGPL-2.1+'
  compatibility 'all'
  source_url 'https://github.com/linux-nvme/libnvme.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '5f279b4aac21ba2740f9a8a7f0df60dee0510c20ed20a62fe0f8d266142da308',
     armv7l: '5f279b4aac21ba2740f9a8a7f0df60dee0510c20ed20a62fe0f8d266142da308',
       i686: 'a63ae92800e95e4e3701fbe6aceeb43083ce860d4f27aed2295ff957af4172d5',
     x86_64: 'f3a59e3a43d3ab302daafc496126d93c6a8781b91d2c429f1c9f0d064eb8885a'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'json_c' => :library
  depends_on 'keyutils' => :library
  depends_on 'ninja' => :build
  depends_on 'openssl' => :library
  depends_on 'swig' => :build
end
