local alpha_cache = vim.fn.stdpath("config") .. "/.last_alpha"

local preset_order = { "neovim", "diovim", "leovim" }

local presets = {
  neovim = {
    label = "NeoVim",
    logo = [[
                                                
       ███████████           █████      ██
      ███████████             █████ 
      ████████████████ ███████████ ███   ███████
     ████████████████ ████████████ █████ ██████████████
    █████████████████████████████ █████ █████ ████ █████
  ██████████████████████████████████ █████ █████ ████ █████
 ██████  ███ █████████████████ ████ █████ █████ ████ ██████
 ██████   ██  ███████████████   ██ █████████████████    ]],
    header_hl = {
      { { "AlphaHeader0_0", 48, 50 } },
      {
        { "AlphaHeader1_0", 7, 22 },
        { "AlphaHeader1_1", 33, 40 },
        { "AlphaHeader1_2", 40, 50 },
      },
      {
        { "AlphaHeader2_0", 6, 21 },
        { "AlphaHeader2_1", 33, 45 },
      },
      {
        { "AlphaHeader3_0", 6, 19 },
        { "AlphaHeader3_1", 19, 20 },
        { "AlphaHeader3_2", 20, 35 },
        { "AlphaHeader3_3", 35, 45 },
        { "AlphaHeader3_4", 45, 90 },
      },
      {
        { "AlphaHeader4_0", 5, 18 },
        { "AlphaHeader4_1", 18, 36 },
        { "AlphaHeader4_2", 36, 45 },
        { "AlphaHeader4_3", 45, 90 },
      },
      {
        { "AlphaHeader5_0", 4, 17 },
        { "AlphaHeader5_1", 17, 24 },
        { "AlphaHeader5_2", 24, 28 },
        { "AlphaHeader5_3", 28, 37 },
        { "AlphaHeader5_4", 37, 46 },
        { "AlphaHeader5_5", 46, 90 },
      },
      {
        { "AlphaHeader6_0", 2, 17 },
        { "AlphaHeader6_1", 17, 38 },
        { "AlphaHeader6_2", 38, 45 },
        { "AlphaHeader6_3", 46, 90 },
      },
      {
        { "AlphaHeader7_0", 1, 17 },
        { "AlphaHeader7_1", 17, 38 },
        { "AlphaHeader7_2", 38, 45 },
        { "AlphaHeader7_3", 46, 90 },
      },
      {
        { "AlphaHeader8_0", 1, 37 },
        { "AlphaHeader8_1", 37, 91 },
      },
    },
    set_highlights = function()
      vim.api.nvim_set_hl(0, "AlphaHeader0_0", { fg = "#79c1f7" }) -- im
      vim.api.nvim_set_hl(0, "AlphaHeader1_0", { fg = "#ff966c" }) -- N
      vim.api.nvim_set_hl(0, "AlphaHeader1_1", { fg = "#8ede68" }) -- V
      vim.api.nvim_set_hl(0, "AlphaHeader1_2", { fg = "#79c1f7" }) -- im
      vim.api.nvim_set_hl(0, "AlphaHeader2_0", { fg = "#ff9f7b" }) -- N
      vim.api.nvim_set_hl(0, "AlphaHeader2_1", { fg = "#99e376" }) -- V
      vim.api.nvim_set_hl(0, "AlphaHeader3_0", { fg = "#ffa98a" }) -- N
      vim.api.nvim_set_hl(0, "AlphaHeader3_1", { fg = "#2D3048" }) -- shadow
      vim.api.nvim_set_hl(0, "AlphaHeader3_2", { fg = "#ffeecb" }) -- eo
      vim.api.nvim_set_hl(0, "AlphaHeader3_3", { fg = "#a4e884" }) -- V
      vim.api.nvim_set_hl(0, "AlphaHeader3_4", { fg = "#99d6ff" }) -- im
      vim.api.nvim_set_hl(0, "AlphaHeader4_0", { fg = "#ffb299" }) -- N
      vim.api.nvim_set_hl(0, "AlphaHeader4_1", { fg = "#fff1d5" }) -- eo
      vim.api.nvim_set_hl(0, "AlphaHeader4_2", { fg = "#afed92" }) -- V
      vim.api.nvim_set_hl(0, "AlphaHeader4_3", { fg = "#baddff" }) -- im
      vim.api.nvim_set_hl(0, "AlphaHeader5_0", { fg = "#ffbca8" }) -- N
      vim.api.nvim_set_hl(0, "AlphaHeader5_1", { fg = "#fff5df" }) -- eo
      vim.api.nvim_set_hl(0, "AlphaHeader5_2", { fg = "#2D3048" }) -- shadow
      vim.api.nvim_set_hl(0, "AlphaHeader5_3", { fg = "#fff5df" }) -- eo
      vim.api.nvim_set_hl(0, "AlphaHeader5_4", { fg = "#baf2a0" }) -- V
      vim.api.nvim_set_hl(0, "AlphaHeader5_5", { fg = "#dbeef9" }) -- im
      vim.api.nvim_set_hl(0, "AlphaHeader6_0", { fg = "#ffc5b7" }) -- N
      vim.api.nvim_set_hl(0, "AlphaHeader6_1", { fg = "#fff8e9" }) -- eo
      vim.api.nvim_set_hl(0, "AlphaHeader6_2", { fg = "#c5f7ae" }) -- V
      vim.api.nvim_set_hl(0, "AlphaHeader6_3", { fg = "#e8f7fc" }) -- im
      vim.api.nvim_set_hl(0, "AlphaHeader7_0", { fg = "#ffcfc6" }) -- N
      vim.api.nvim_set_hl(0, "AlphaHeader7_1", { fg = "#fffcf3" }) -- eo
      vim.api.nvim_set_hl(0, "AlphaHeader7_2", { fg = "#d0fcbc" }) -- V
      vim.api.nvim_set_hl(0, "AlphaHeader7_3", { fg = "#f3fcff" }) -- im
      vim.api.nvim_set_hl(0, "AlphaHeader8_0", { fg = "#2D3048" }) -- shadow
      vim.api.nvim_set_hl(0, "AlphaHeader8_1", { fg = "#2D3048" }) -- shadow
    end,
  },

  diovim = {
    label = "DioVim",
    logo = [[
                                              
       ███████████  ██       █████      ██
      █████████████             █████ 
      █████  ████████    ███████████ ███   ███████
     █████   ██████████   ████████████ █████ ██████████████
    █████   █████ █████ █████████████ █████ █████ ████ █████
  ████████████████  ████████████████████ █████ █████ ████ █████
 ████████████████   ██████████████ ████ █████ █████ ████ ██████
 ████████████████   ███████████   ██ █████████████████    ]],
    header_hl = {
      {
        { "AlphaDioIO", 24, 26 },
        { "AlphaDioIM", 48, 50 },
      },
      {
        { "AlphaDioD", 7, 20 },
        { "AlphaDioIO", 22, 26 },
        { "AlphaDioV", 33, 40 },
        { "AlphaDioIM", 46, 50 },
      },
      {
        { "AlphaDioD", 6, 21 },
        { "AlphaDioV", 34, 43 },
      },
      {
        { "AlphaDioD", 6, 22 },
        { "AlphaDioIO", 22, 35 },
        { "AlphaDioV", 35, 45 },
        { "AlphaDioIM", 46, 66 },
      },
      {
        { "AlphaDioD", 5, 22 },
        { "AlphaDioIO", 22, 36 },
        { "AlphaDioV", 36, 45 },
        { "AlphaDioIM", 46, 68 },
      },
      {
        { "AlphaDioD", 4, 21 },
        { "AlphaDioIO", 22, 37 },
        { "AlphaDioV", 37, 45 },
        { "AlphaDioIM", 46, 68 },
      },
      {
        { "AlphaDioD", 2, 20 },
        { "AlphaDioIO", 22, 38 },
        { "AlphaDioV", 38, 45 },
        { "AlphaDioIM", 46, 69 },
      },
      {
        { "AlphaDioD", 1, 19 },
        { "AlphaDioIO", 22, 38 },
        { "AlphaDioV", 39, 45 },
        { "AlphaDioIM", 46, 70 },
      },
      {
        { "AlphaDioShadow", 1, 74 },
      },
    },
    set_highlights = function()
      vim.api.nvim_set_hl(0, "AlphaDioD", { fg = "#FB5607" }) -- D
      vim.api.nvim_set_hl(0, "AlphaDioIO", { fg = "#FBFF12" }) -- io
      vim.api.nvim_set_hl(0, "AlphaDioV", { fg = "#B6FF00" }) -- V
      vim.api.nvim_set_hl(0, "AlphaDioIM", { fg = "#41EAD4" }) -- im
      vim.api.nvim_set_hl(0, "AlphaDioShadow", { fg = "#222222" }) -- shadow
    end,
  },

  leovim = {
    label = "LeoVim",
    logo = [[
                                                
       ███████                 █████      ██
      ███████                   █████ 
      █████       ███████ ███████████ ███   ███████
     █████      ███████ ████████████ █████ ██████████████
    █████      ████████████████████ █████ █████ ████ █████
  ████████████████████████████████████ █████ █████ ████ █████
 █████████████ █████████████████ ████ █████ █████ ████ ██████
 █████████████  ███████████████   ██ █████████████████    ]],
    header_hl = {
      {
        { "AlphaLeoVim", 48, 50 },
      },
      {
        { "AlphaLeoLeo", 7, 16 },
        { "AlphaLeoVim", 33, 50 },
      },
      {
        { "AlphaLeoLeo", 6, 15 },
        { "AlphaLeoVim", 34, 43 },
      },
      {
        { "AlphaLeoLeo", 6, 35 },
        { "AlphaLeoVim", 35, 66 },
      },
      {
        { "AlphaLeoLeo", 5, 36 },
        { "AlphaLeoVim", 36, 68 },
      },
      {
        { "AlphaLeoLeo", 4, 24 },
        { "AlphaLeoShadow", 24, 28 },
        { "AlphaLeoLeo", 28, 37 },
        { "AlphaLeoVim", 37, 68 },
      },
      {
        { "AlphaLeoLeo", 2, 38 },
        { "AlphaLeoVim", 38, 69 },
      },
      {
        { "AlphaLeoLeo", 1, 38 },
        { "AlphaLeoVim", 39, 70 },
      },
      {
        { "AlphaLeoShadow", 1, 74 },
      },
    },
    set_highlights = function()
      vim.api.nvim_set_hl(0, "AlphaLeoLeo", { fg = "#2A0C62" }) -- Leo
      vim.api.nvim_set_hl(0, "AlphaLeoVim", { fg = "#FFCC00" }) -- Vim
      vim.api.nvim_set_hl(0, "AlphaLeoShadow", { fg = "#11012E" }) -- shadow
    end,
  },
}

local function load_saved_preset()
  local f = io.open(alpha_cache, "r")
  if f then
    local name = f:read("*all"):gsub("%s+", "")
    f:close()
    if presets[name] then
      return name
    end
  end
  return preset_order[1]
end

local function save_preset(name)
  local f = io.open(alpha_cache, "w")
  if f then
    f:write(name)
    f:close()
  end
end

local function set_all_alpha_highlights()
  for _, preset in pairs(presets) do
    preset.set_highlights()
  end
end

local current_preset = load_saved_preset()
local toggle_button

local function format_toggle_label(name)
  return "󰔡 " .. " Switch Logo (" .. presets[name].label .. ")"
end

return {
  "goolord/alpha-nvim",
  event = "VimEnter",
  enabled = true,
  init = false,
  opts = function()
    local utils = require("alpha.utils")
    local dashboard = require("alpha.themes.dashboard")
    local preset = presets[current_preset]

    dashboard.section.header.val = vim.split(preset.logo, "\n")

    toggle_button = dashboard.button("a", format_toggle_label(current_preset), "<cmd> AlphaToggle <cr>")

    dashboard.section.buttons.val = {
      dashboard.button("f", " " .. " Find file", "<cmd> lua LazyVim.pick()() <cr>"),
      dashboard.button("n", " " .. " New file", [[<cmd> ene <BAR> startinsert <cr>]]),
      dashboard.button("r", " " .. " Recent files", [[<cmd> lua LazyVim.pick("oldfiles")() <cr>]]),
      dashboard.button("g", " " .. " Find text", [[<cmd> lua LazyVim.pick("live_grep")() <cr>]]),
      dashboard.button("c", " " .. " Config", "<cmd> lua LazyVim.pick.config_files()() <cr>"),
      dashboard.button("s", " " .. " Restore Session", [[<cmd> lua require("persistence").load() <cr>]]),
      toggle_button,
      dashboard.button("x", " " .. " Lazy Extras", "<cmd> LazyExtras <cr>"),
      dashboard.button("l", "󰒲 " .. " Lazy", "<cmd> Lazy <cr>"),
      dashboard.button("q", " " .. " Quit", "<cmd> qa <cr>"),
    }
    for _, button in ipairs(dashboard.section.buttons.val) do
      button.opts.hl = "AlphaButtons"
      button.opts.hl_shortcut = "AlphaShortcut"
    end
    dashboard.section.header.opts.hl = utils.charhl_to_bytehl(preset.header_hl, dashboard.section.header.val, false)
    dashboard.section.buttons.opts.hl = "AlphaButtons"
    dashboard.section.footer.opts.hl = "AlphaFooter"
    dashboard.opts.layout[1].val = 8 -- assigns the number of empty lines before the header
    dashboard.opts.layout[3].val = 4 -- assigns the number of empty lines after the buttons
    return dashboard
  end,
  config = function(_, dashboard)
    local utils = require("alpha.utils")

    local function apply_preset(name, persist)
      local preset = presets[name]
      if not preset then
        vim.notify("Unknown Alpha logo: " .. tostring(name), vim.log.levels.ERROR)
        return
      end

      current_preset = name
      if persist then
        save_preset(name)
      end

      set_all_alpha_highlights()
      dashboard.section.header.val = vim.split(preset.logo, "\n")
      dashboard.section.header.opts.hl = utils.charhl_to_bytehl(preset.header_hl, dashboard.section.header.val, false)
      if toggle_button then
        toggle_button.val = format_toggle_label(name)
      end

      pcall(vim.cmd.AlphaRedraw)
      if vim.bo.filetype ~= "alpha" then
        vim.notify("Alpha logo switched to " .. preset.label, vim.log.levels.INFO)
      end
    end

    vim.api.nvim_create_user_command("AlphaToggle", function()
      local next_idx = 1
      for i, name in ipairs(preset_order) do
        if name == current_preset then
          next_idx = (i % #preset_order) + 1
          break
        end
      end
      apply_preset(preset_order[next_idx], true)
    end, { desc = "Cycle between Alpha dashboard logos (NeoVim, DioVim, LeoVim)" })

    vim.api.nvim_create_user_command("AlphaSelect", function(cmd_opts)
      local choice = cmd_opts.args
      if choice ~= "" then
        apply_preset(choice, true)
        return
      end
      vim.ui.select(preset_order, {
        prompt = "Select Alpha Logo:",
        format_item = function(item)
          local marker = item == current_preset and " (active)" or ""
          return presets[item].label .. marker
        end,
      }, function(selected)
        if selected then
          apply_preset(selected, true)
        end
      end)
    end, {
      nargs = "?",
      complete = function()
        return preset_order
      end,
      desc = "Select a specific Alpha dashboard logo",
    })

    set_all_alpha_highlights()

    local alpha_hl_group = vim.api.nvim_create_augroup("AlphaHighlights", { clear = true })

    vim.api.nvim_create_autocmd("ColorScheme", {
      group = alpha_hl_group,
      pattern = "*",
      callback = function()
        vim.schedule(function()
          set_all_alpha_highlights()
          pcall(vim.cmd.AlphaRedraw)
        end)
      end,
    })

    if vim.o.filetype == "lazy" then
      vim.cmd.close()
      vim.api.nvim_create_autocmd("User", {
        once = true,
        pattern = "AlphaReady",
        callback = function()
          require("lazy").show()
        end,
      })
    end

    require("alpha").setup(dashboard.opts)

    vim.api.nvim_create_autocmd("User", {
      once = true,
      pattern = "LazyVimStarted",
      callback = function()
        local stats = require("lazy").stats()
        local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)
        dashboard.section.footer.val = "⚡ Neovim loaded "
          .. stats.loaded
          .. "/"
          .. stats.count
          .. " plugins in "
          .. ms
          .. "ms"
        pcall(vim.cmd.AlphaRedraw)
      end,
    })
  end,
}
