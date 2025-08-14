        -- ~/.config/nvim/colors/mycolors.lua
vim.cmd('highlight clear')
vim.o.background = 'dark'
vim.g.colors_name = 'mycolors'

local highlights = {

  Number     = {fg = '#00aa00'},
  String     = { fg = '#b95e1e' },  
  Character  = { fg = '#b95e1e' },  
  Special    = { fg = '#000044' ,bg = '#004444' },

  UnderLined = {fg = '#ff0000'},
  Title = {fg = '#ff0000'},
  DiagnosticUnderlineError   = {fg = '#ff0000'},
  DiagnosticUnderlineWarn    = {fg = '#ff0000'},
  DiagnosticUnderlineInfo    = {fg = '#ff0000'},
  DiagnosticUnderlineHint    = {fg = '#ff0000'},
  DiagnosticUnderlineOk      = {fg = '#ff0000'},
  Error      = { fg = '#ff0000' },
  variable      = { fg = '#ff0000' },
  LspDiagnosticsDefaultError = { fg = '#ff0000' },
  DiagnosticError = { fg = '#ff0000' },
  EndOfBuffer  = { fg = '#00ff00' , bg = '#002000'},
  NonText  = { fg = '#ff0000' },
  Normal     = { fg = '#208020', bg = '#001000' },
  Comment    = { fg = '#005500',bg = '#223322', italic = true },
  Constant   = { fg = '#909000' }, -- 0 1  '0' 'a'
  Identifier = { fg = '#00ff00' },
  Statement  = { fg = '#c678dd' },
  Type       = { fg = '#458bff' }, --int ,char , ...
  Todo       = { fg = '#ffffff', bg = '#ff0000', bold = true },
  Visual     = { bg = '#005000' },  -- <---- This line sets the visual selection background color
  Function   = { fg = '#d5dcaa' },
  Variable   = { fg = '#ff0000' },  -- you can set same or different color
  cVariable   = { fg = '#ff0000' },  -- you can set same or different color
  Delimiter  = { fg = '#00ff00' },  -- brackets and punctuation color
  PreProc    = { fg = '#003cff', bg = '#000000' },
  Block = { fg = '#ff0000' },  -- Set your desired color for variables highlighted as cBlock
  Cursor = { fg = '#ff0000', bg='#ff0000' },  -- Set your desired color for variables highlighted as cBlock
  cIncluded = { fg = '#00a000', bg='#000000' },  -- Set your desired color for variables highlighted as cBlock
}

for group, opts in pairs(highlights) do
  local cmd = 'highlight ' .. group
  if opts.fg then cmd = cmd .. ' guifg=' .. opts.fg end
  if opts.bg then cmd = cmd .. ' guibg=' .. opts.bg end
  if opts.bold then cmd = cmd .. ' gui=bold' end
  if opts.italic then cmd = cmd .. ' gui=italic' end
  vim.cmd(cmd)
end

