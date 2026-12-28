defmodule Loupey.Bindings.BlueprintsTest do
  use ExUnit.Case, async: true

  alias Loupey.Bindings.Blueprints

  describe "instantiate/2" do
    test "instantiates a shipped blueprint" do
      assert {:ok, yaml} =
               Blueprints.instantiate("light_toggle", %{"entity" => "light.living_room"})

      assert yaml =~ "light.living_room"
    end

    test "rejects IDs that are not shipped blueprints" do
      assert {:error, :unknown_blueprint} = Blueprints.instantiate("does_not_exist", %{})
    end

    test "rejects path traversal in the blueprint ID" do
      assert {:error, :unknown_blueprint} =
               Blueprints.instantiate("../blueprints/light_toggle", %{})

      assert {:error, :unknown_blueprint} = Blueprints.instantiate("../../../../etc/x", %{})
    end
  end
end
