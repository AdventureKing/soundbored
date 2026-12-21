defmodule SoundboardWeb.Seasonal do
  @moduledoc """
  Date checks for seasonal UI decorations.

  Holiday Mode is offered from December 1 through January 1 (UTC), so the
  decorations switch themselves on and off without a deploy.
  """

  @doc """
  Returns true when `date` falls in the holiday season (Dec 1 – Jan 1).
  """
  @spec holiday_season?(Date.t()) :: boolean()
  def holiday_season?(date \\ Date.utc_today())

  def holiday_season?(%Date{month: 12}), do: true
  def holiday_season?(%Date{month: 1, day: 1}), do: true
  def holiday_season?(%Date{}), do: false
end
