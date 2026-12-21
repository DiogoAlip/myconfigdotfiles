return {
  "laytan/cloak.nvim",
  event = "VeryLazy",
  enabled = true,
  opts = {
    cloak_character = "*",
    highlight_group = "Comment", -- The applied highlight group (colors) on the cloaking, see `:h highlight`.
    -- Applies the length of the replacement characters for all matched
    -- patterns, defaults to the length of the matched pattern.
    cloak_length = nil, -- Provide a number if you want to hide the true length of the value.
    -- Whether it should try every pattern to find the best fit or stop after the first.
    try_all_patterns = true,
    cloak_telescope = false, -- Set to true to cloak Telescope preview buffers.
    cloak_on_leave = false, -- Re-enable cloak when a matched buffer leaves the window.
    patterns = {
      {
        -- Match any file starting with '.env'.
        -- This can be a table to match multiple file patterns.
        file_pattern = ".env*",
        -- Match an equals sign and any character after it.
        -- This can also be a table of patterns to cloak,
        -- example: cloak_pattern = { ':.+', '-.+' } for yaml files.
        cloak_pattern = "=.+",
        -- A function, table or string to generate the replacement.
        -- The actual replacement will contain the 'cloak_character'
        -- where it doesn't cover the original text.
        -- If left empty the legacy behavior of keeping the first character is retained.
        replace = nil,
      },
    },
  },
  keys = {
    { "<leader>ck", "<cmd>CloakToggle<cr>", desc = "Cloak Toggle" },
  },
}
