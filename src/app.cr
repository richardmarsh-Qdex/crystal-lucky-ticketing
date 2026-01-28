require "lucky"
require "./app_database"
require "./models/**"
require "./queries/**"
require "./operations/**"
require "./serializers/**"
require "./actions/**"
require "./pages/**"

class App < Lucky::BaseApp
end

Lucky::Session::Store.configure do
  settings.secret = App.settings.secret_key_base
end

Lucky::AssetHelpers.load_manifest "public/mix-manifest.json"

AppDatabase.setup
