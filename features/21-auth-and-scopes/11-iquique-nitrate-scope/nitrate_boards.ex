# Auth and scopes · 11 · Iquique nitrate scope
#
# Teaches:
# - Scoped PubSub topic "iquique:#{station_id}:nitrate"
# - subscribe/1 and broadcast helpers for notes and logout

defmodule PhoenixMultivitaminWeb.NitrateBoards do
  @moduledoc false

  alias PhoenixMultivitaminWeb.NitrateScope

  @pubsub PhoenixMultivitamin.PubSub

  # region: phoenix-pubsub-subscribe-2
  # focus: topic(scope)
  def topic(%NitrateScope{station_id: station_id}), do: topic(station_id)

  def topic(station_id) when is_binary(station_id) do
    "iquique:#{station_id}:nitrate"
  end

  def subscribe(%NitrateScope{} = scope) do
    Phoenix.PubSub.subscribe(@pubsub, topic(scope))
  end

  # endregion: phoenix-pubsub-subscribe-2

  def subscribe(station_id) when is_binary(station_id) do
    Phoenix.PubSub.subscribe(@pubsub, topic(station_id))
  end

  def unsubscribe(%NitrateScope{} = scope) do
    Phoenix.PubSub.unsubscribe(@pubsub, topic(scope))
  end

  # region: phoenix-pubsub-broadcast-3
  # focus: :nitrate_note
  def broadcast_note(%NitrateScope{} = scope, body) when is_binary(body) do
    Phoenix.PubSub.broadcast(@pubsub, topic(scope), {:nitrate_note, scope.station_id, body})
  end

  def broadcast_logout(%NitrateScope{} = scope) do
    Phoenix.PubSub.broadcast(
      @pubsub,
      topic(scope),
      {:nitrate_logout, scope.station_id}
    )

    # endregion: phoenix-pubsub-broadcast-3
  end
end
