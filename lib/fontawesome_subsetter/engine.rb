module FontawesomeSubsetter

  class Engine < ::Rails::Engine

    initializer "fontawesome_subsetter.helpers" do
      ActiveSupport.on_load(:action_view) do
        include FontawesomeSubsetter::IconHelper
      end
    end

  end

end
