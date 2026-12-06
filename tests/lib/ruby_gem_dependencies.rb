require 'minitest/autorun'
require 'tmpdir'
require_relative '../../lib/const'
require_relative '../../lib/package'
require_relative '../../lib/package_utils'
require_relative '../../lib/buildsystems/ruby'

class RubyGemDependenciesTest < Minitest::Test
  FakePackage = Struct.new(:name, :version, :upstream_name)

  def setup
    @original_load_package = Package.method(:load_package)
    @original_installed = PackageUtils.method(:installed?)
    @original_file = File.method(:file?)
    @package = FakePackage.new('ruby_dep_gem', '2.0.0', 'dep-gem')
    package = @package
    Package.define_singleton_method(:load_package) { |_path| package }
    PackageUtils.define_singleton_method(:installed?) { |_name| true }
    File.define_singleton_method(:file?) do |path|
      path.to_s.end_with?('/packages/ruby_dep_gem.rb') || @original_file.call(path)
    end

    @tmp = Dir.mktmpdir('ruby-gem-deps-test')
    FileUtils.mkdir_p(File.join(@tmp, 'bin'))
    @call_log = File.join(@tmp, 'crew-calls.log')
    write_executable('gem', <<~SH)
      #!/bin/sh
      for last do :; done
      printf 'dep-gem (%s)\\n' "$FAKE_DEP_VERSION"
    SH
    write_executable('crew', <<~SH)
      #!/bin/sh
      printf '%s\\n' "$*" >> "$CREW_CALL_LOG"
    SH

    @old_path = ENV.fetch('PATH', nil)
    @old_call_log = ENV.fetch('CREW_CALL_LOG', nil)
    @old_dep_version = ENV.fetch('FAKE_DEP_VERSION', nil)
    ENV['PATH'] = "#{File.join(@tmp, 'bin')}:#{@old_path}"
    ENV['CREW_CALL_LOG'] = @call_log
  end

  def teardown
    ENV['PATH'] = @old_path
    ENV['CREW_CALL_LOG'] = @old_call_log
    ENV['FAKE_DEP_VERSION'] = @old_dep_version
    Package.define_singleton_method(:load_package, @original_load_package)
    PackageUtils.define_singleton_method(:installed?, @original_installed)
    File.define_singleton_method(:file?, @original_file)
    FileUtils.rm_rf(@tmp)
  end

  def test_current_dependency_is_not_reinstalled
    ENV['FAKE_DEP_VERSION'] = '2.0.0'

    install_gem_deps(['dep-gem'])

    refute_path_exists @call_log, 'an already-current dependency must not invoke crew install'
  end

  def test_outdated_dependency_is_reinstalled
    ENV['FAKE_DEP_VERSION'] = '1.0.0'

    install_gem_deps(['dep-gem'])

    assert_path_exists @call_log
    assert_includes File.read(@call_log), 'install -f ruby_dep_gem'
  end

  private

  def write_executable(name, body)
    path = File.join(@tmp, 'bin', name)
    File.write(path, body)
    File.chmod(0o755, path)
  end
end
