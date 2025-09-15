module HelloToolbar
  def self.say_hello
    UI.messagebox("Hello, this is demo plugin")
  end

  unless file_loaded?(__FILE__)
    menu = UI.menu("Plugins")
    menu.add_item("Hello Toolbar") {
      self.say_hello
    }

    toolbar = UI::Toolbar.new("Hello Toolbar")

    cmd = UI::Command.new("Say Hello") {
      self.say_hello
    }
    cmd.small_icon = File.join(__dir__, "icons", "hello_small.png")
    cmd.large_icon = File.join(__dir__, "icons", "hello.png")
    cmd.tooltip = "Hello from plugin"
    cmd.status_bar_text = "click to hello"
    cmd.menu_text = "Say Hello"

    toolbar.add_item(cmd)
    toolbar.show

    file_loaded(__FILE__)
  end
end
