require 'buildsystems/pip'

class Py3_imapclient < Pip
  description 'IMAPclient is an easy-to-use, complete IMAP client library.'
  homepage 'https://imapclient.readthedocs.io/'
  version "5.0.0-#{CREW_PY_VER}"
  license 'BSD'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '31376c7542c468db6a3cee13b3cf50f20dba7ad6f4ddb916c1e5a3a8440a7679',
     armv7l: '31376c7542c468db6a3cee13b3cf50f20dba7ad6f4ddb916c1e5a3a8440a7679',
       i686: 'd117a9870e09a75dcaf02514e4c10ccfe9f9d071f38f7e9ca9dd961c0998b423',
     x86_64: '6ac066eaf73d782f97d7fe6af9c515bd6daf82ee8094a7e1f361b0f0fae6a1a6'
  })

  depends_on 'py3_six'
  depends_on 'python3' => :logical

  no_source_build
end
