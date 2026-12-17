require 'buildsystems/python'

class Gyp_next < Python
  description 'GYP is a fork of the GYP build system for use in the Node.js projects.'
  homepage 'https://github.com/nodejs/gyp-next/'
  version '0.23.0'
  license 'BSD-3'
  compatibility 'all'
  source_url 'https://github.com/nodejs/gyp-next.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '24439f0f93877cc65e0996afa373bbcb99330b4bc446bdce2aabe58ce5ea1b6e',
     armv7l: '24439f0f93877cc65e0996afa373bbcb99330b4bc446bdce2aabe58ce5ea1b6e',
       i686: 'ac0a119bb08e3da945245dcbf0962cd028110cdcd4ecd294291ebb5b88b9c355',
     x86_64: 'e7f96e25e9e709ceaffbe5fd5e3f522d953696c5f091e70ef8063b185390ceeb'
  })

  depends_on 'python3' => :logical

  def self.postinstall
    ExitMessage.add "\nType 'gyp -h' to get started.\n"
  end
end
