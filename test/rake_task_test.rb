require "test_helper"
require "rake"

class RakeTaskTest < Minitest::Test

  RAKE_FILE = File.expand_path("../lib/tasks/fontawesome_subsetter.rake", __dir__)

  def setup
    @original_application = Rake.application
    Rake.application = Rake::Application.new
    Rake::Task.define_task("assets:precompile")
    load RAKE_FILE
  end

  def teardown
    Rake.application = @original_application
  end

  def test_subset_loads_the_environment
    assert_includes Rake::Task["fontawesome:subset"].prerequisites, "environment"
  end

  def test_precompile_runs_subset
    assert_includes Rake::Task["assets:precompile"].prerequisites, "fontawesome:subset"
  end

end
