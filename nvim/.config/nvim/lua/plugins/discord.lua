return {
  "vyfor/cord.nvim",
  build = ":Cord update",
  opts = {
    server = {
      auto_update = false,
    },
    hooks = {
      post_activity = function(opts, activity)
        activity.assets.small_text = "boymoder tidur besok hina Dr. Ray Blanchard lagi 😹"
      end,
    },
    display = {
      theme = "atom",
      flavor = "dark",
    },
  },
}
