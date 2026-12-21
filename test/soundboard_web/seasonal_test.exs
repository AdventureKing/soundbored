defmodule SoundboardWeb.SeasonalTest do
  use ExUnit.Case, async: true

  alias SoundboardWeb.Seasonal

  describe "holiday_season?/1" do
    test "is on for every day of December" do
      assert Seasonal.holiday_season?(~D[2026-12-01])
      assert Seasonal.holiday_season?(~D[2026-12-25])
      assert Seasonal.holiday_season?(~D[2026-12-31])
    end

    test "is on for New Year's Day" do
      assert Seasonal.holiday_season?(~D[2027-01-01])
    end

    test "is off just outside the window" do
      refute Seasonal.holiday_season?(~D[2026-11-30])
      refute Seasonal.holiday_season?(~D[2027-01-02])
    end

    test "is off mid-year" do
      refute Seasonal.holiday_season?(~D[2026-07-04])
    end

    test "defaults to today's date" do
      assert Seasonal.holiday_season?() == Seasonal.holiday_season?(Date.utc_today())
    end
  end
end
