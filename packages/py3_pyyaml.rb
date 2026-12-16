require 'buildsystems/pip'

class Py3_pyyaml < Pip
  description 'PyYAML is a YAML parser and emitter for Python.'
  homepage 'https://pyyaml.org/'
  version "6.0.5-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '4542a632bce7ab11d95cb82cbecc9c6251d8097003948a3619026847e8757b9e',
     armv7l: '4542a632bce7ab11d95cb82cbecc9c6251d8097003948a3619026847e8757b9e',
       i686: '5892a4417b3562fe4a6d09bb6788f6e250687dd69aee7f6059082326e92fa5ef',
     x86_64: '558b41cb532cea894ea472a379c05c0663ad1683521563eb970243ee0629fc18'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libyaml' => :library
  depends_on 'python3' => :logical

  no_source_build
end
