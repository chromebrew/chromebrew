require 'package'

class Kimi_cli < Package
  description 'Kimi Code is an intelligent programming service for developers'
  homepage 'https://www.kimi.com/code'
  version '2.10.0'
  license 'MIT'
  compatibility 'x86_64'
  min_glibc '2.28'
  source_url "https://github.com/MoonshotAI/kimi-code/releases/download/%40moonshot-ai%2Fkimi-code%40#{version}/kimi-code-linux-x64.tar.gz"
  git_hashtag "@moonshot-ai/kimi-code@#{version}"

  no_compile_needed

  def self.install
    FileUtils.install 'kimi', "#{CREW_DEST_PREFIX}/bin/kimi", mode: 0o755
  end

  def self.postinstall
    ExitMessage.add "\nType 'kimi' to get started.\n"
  end

  def self.postremove
    Package.agree_to_remove("#{HOME}/.kimi-code")
  end
end
