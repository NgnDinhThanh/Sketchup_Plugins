require "sketchup.rb"
require "extensions.rb"

module HelloToolbar
  PLUGIN_NAME = "Hello Toolbar"
  PLUGIN_VERSION = "1.0.0"
  PLUGIN_PATH = File.join(File.dirname(__FILE__), "hello_toolbar")

  unless file_loaded?(__FILE__)
    ex = SketchupExtension.new(PLUGIN_NAME, "hello_toolbar/main")
    ex.description = "Flugin demo has toolbar and menu."
    ex.version = PLUGIN_VERSION
    ex.creator = "ThanhND"
    Sketchup.register_extension(ex, true)
    file_loaded(__FILE__)
  end
end
