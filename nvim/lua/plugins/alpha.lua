return {
  "goolord/alpha-nvim",
  event = "VimEnter",
  enabled = true,
  init = false,
  opts = function()
    local utils = require("alpha.utils")
    local dashboard = require("alpha.themes.dashboard")
    local logo = [[
                                                
       ███████                 █████      ██
      ███████                   █████ 
      █████       ███████ ███████████ ███   ███████
     █████      ███████ ████████████ █████ ██████████████
    █████      ████████████████████ █████ █████ ████ █████
  ████████████████████████████████████ █████ █████ ████ █████
 █████████████ █████████████████ ████ █████ █████ ████ ██████
 █████████████  ███████████████   ██ █████████████████    ]]
    local logo1 = [[
                                                
       ███████████           █████      ██
      ███████████             █████ 
      ████████████████ ███████████ ███   ███████
     ████████████████ ████████████ █████ ██████████████
    █████████████████████████████ █████ █████ ████ █████
  ██████████████████████████████████ █████ █████ ████ █████
 ██████  ███ █████████████████ ████ █████ █████ ████ ██████
 ██████   ██  ███████████████   ██ █████████████████    ]]
    local logo2 = [[
                                              
       ███████████  ██       █████      ██
      █████████████             █████ 
      █████  ████████    ███████████ ███   ███████
     █████   ██████████   ████████████ █████ ██████████████
    █████   █████ █████ █████████████ █████ █████ ████ █████
  ████████████████  ████████████████████ █████ █████ ████ █████
 ████████████████   ██████████████ ████ █████ █████ ████ ██████
 ████████████████   ███████████   ██ █████████████████    ]]
    local header_hl = {}
    table.insert(header_hl, { { "AlphaHeader0_0", 48, 50 } })

    table.insert(header_hl, {
      { "AlphaHeader1_0", 7, 22 },
      { "AlphaHeader1_1", 33, 40 },
      { "AlphaHeader1_2", 40, 50 },
    })

    table.insert(header_hl, {
      { "AlphaHeader2_0", 6, 21 },
      { "AlphaHeader2_1", 33, 45 },
    })

    table.insert(header_hl, {
      { "AlphaHeader3_0", 6, 19 },
      { "AlphaHeader3_1", 19, 20 },
      { "AlphaHeader3_2", 20, 35 },
      { "AlphaHeader3_3", 35, 45 },
      { "AlphaHeader3_4", 45, 90 },
    })

    table.insert(header_hl, {
      { "AlphaHeader4_0", 5, 18 },
      { "AlphaHeader4_1", 18, 36 },
      { "AlphaHeader4_2", 36, 45 },
      { "AlphaHeader4_3", 45, 90 },
    })

    table.insert(header_hl, {
      { "AlphaHeader5_0", 4, 17 },
      { "AlphaHeader5_1", 17, 24 },
      { "AlphaHeader5_2", 24, 28 },
      { "AlphaHeader5_3", 28, 37 },
      { "AlphaHeader5_4", 37, 46 },
      { "AlphaHeader5_5", 46, 90 },
    })

    table.insert(header_hl, {
      { "AlphaHeader6_0", 2, 17 },
      { "AlphaHeader6_1", 17, 38 },
      { "AlphaHeader6_2", 38, 45 },
      { "AlphaHeader6_3", 46, 90 },
    })

    table.insert(header_hl, {
      { "AlphaHeader7_0", 1, 17 },
      { "AlphaHeader7_1", 17, 38 },
      { "AlphaHeader7_2", 38, 45 },
      { "AlphaHeader7_3", 46, 90 },
    })

    table.insert(header_hl, {
      { "AlphaHeader8_0", 1, 37 },
      { "AlphaHeader8_1", 37, 91 },
    })

    dashboard.section.header.val = vim.split(logo2, "\n")

    dashboard.section.buttons.val = {
      dashboard.button("f", " " .. " Find file", "<cmd> lua LazyVim.pick()() <cr>"),
      dashboard.button("n", " " .. " New file", [[<cmd> ene <BAR> startinsert <cr>]]),
      dashboard.button("r", " " .. " Recent files", [[<cmd> lua LazyVim.pick("oldfiles")() <cr>]]),
      dashboard.button("g", " " .. " Find text", [[<cmd> lua LazyVim.pick("live_grep")() <cr>]]),
      dashboard.button("c", " " .. " Config", "<cmd> lua LazyVim.pick.config_files()() <cr>"),
      dashboard.button("s", " " .. " Restore Session", [[<cmd> lua require("persistence").load() <cr>]]),
      dashboard.button("x", " " .. " Lazy Extras", "<cmd> LazyExtras <cr>"),
      dashboard.button("l", "󰒲 " .. " Lazy", "<cmd> Lazy <cr>"),
      dashboard.button("q", " " .. " Quit", "<cmd> qa <cr>"),
    }
    for _, button in ipairs(dashboard.section.buttons.val) do
      button.opts.hl = "AlphaButtons"
      button.opts.hl_shortcut = "AlphaShortcut"
    end
    dashboard.section.header.opts.hl = utils.charhl_to_bytehl(header_hl, dashboard.section.header.val, false)
    dashboard.section.buttons.opts.hl = "AlphaButtons"
    dashboard.section.footer.opts.hl = "AlphaFooter"
    dashboard.opts.layout[1].val = 8 --assigns the number of empty lines before the header
    dashboard.opts.layout[3].val = 4 --assigns the number of empty lines after the buttons
    return dashboard
  end,
  config = function(_, dashboard)
    local function set_alpha_highlights()
      vim.api.nvim_set_hl(0, "AlphaHeader0_0", { fg = "#79c1f7" }) --im
      vim.api.nvim_set_hl(0, "AlphaHeader1_0", { fg = "#ff966c" }) --N
      vim.api.nvim_set_hl(0, "AlphaHeader1_1", { fg = "#8ede68" }) --V
      vim.api.nvim_set_hl(0, "AlphaHeader1_2", { fg = "#79c1f7" }) --im
      vim.api.nvim_set_hl(0, "AlphaHeader2_0", { fg = "#ff9f7b" }) --N
      vim.api.nvim_set_hl(0, "AlphaHeader2_1", { fg = "#99e376" }) --V
      vim.api.nvim_set_hl(0, "AlphaHeader3_0", { fg = "#ffa98a" }) --N
      vim.api.nvim_set_hl(0, "AlphaHeader3_1", { fg = "#2D3048" })
      vim.api.nvim_set_hl(0, "AlphaHeader3_2", { fg = "#ffeecb" }) --eo
      vim.api.nvim_set_hl(0, "AlphaHeader3_3", { fg = "#a4e884" }) --V
      vim.api.nvim_set_hl(0, "AlphaHeader3_4", { fg = "#99d6ff" }) --im
      vim.api.nvim_set_hl(0, "AlphaHeader4_0", { fg = "#ffb299" }) --N
      vim.api.nvim_set_hl(0, "AlphaHeader4_1", { fg = "#fff1d5" }) --eo
      vim.api.nvim_set_hl(0, "AlphaHeader4_2", { fg = "#afed92" }) --V
      vim.api.nvim_set_hl(0, "AlphaHeader4_3", { fg = "#baddff" }) --im
      vim.api.nvim_set_hl(0, "AlphaHeader5_0", { fg = "#ffbca8" }) --N
      vim.api.nvim_set_hl(0, "AlphaHeader5_1", { fg = "#fff5df" }) --eo
      vim.api.nvim_set_hl(0, "AlphaHeader5_2", { fg = "#2D3048" })
      vim.api.nvim_set_hl(0, "AlphaHeader5_3", { fg = "#fff5df" }) --eo
      vim.api.nvim_set_hl(0, "AlphaHeader5_4", { fg = "#baf2a0" }) --V
      vim.api.nvim_set_hl(0, "AlphaHeader5_5", { fg = "#dbeef9" }) --im
      vim.api.nvim_set_hl(0, "AlphaHeader6_0", { fg = "#ffc5b7" }) --N
      vim.api.nvim_set_hl(0, "AlphaHeader6_1", { fg = "#fff8e9" }) --eo
      vim.api.nvim_set_hl(0, "AlphaHeader6_2", { fg = "#c5f7ae" }) --V
      vim.api.nvim_set_hl(0, "AlphaHeader6_3", { fg = "#e8f7fc" }) --im
      vim.api.nvim_set_hl(0, "AlphaHeader7_0", { fg = "#ffcfc6" }) --N
      vim.api.nvim_set_hl(0, "AlphaHeader7_1", { fg = "#fffcf3" }) --eo
      vim.api.nvim_set_hl(0, "AlphaHeader7_2", { fg = "#d0fcbc" }) --V
      vim.api.nvim_set_hl(0, "AlphaHeader7_3", { fg = "#f3fcff" }) --im
      vim.api.nvim_set_hl(0, "AlphaHeader8_0", { fg = "#2D3048" })
      vim.api.nvim_set_hl(0, "AlphaHeader8_1", { fg = "#2D3048" })
    end

    set_alpha_highlights()

    local alpha_hl_group = vim.api.nvim_create_augroup("AlphaHighlights", { clear = true })

    vim.api.nvim_create_autocmd("ColorScheme", {
      group = alpha_hl_group,
      pattern = "*",
      callback = function()
        vim.schedule(function()
          set_alpha_highlights()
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
