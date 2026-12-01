-- Custom Kanagawa (wave) colorscheme, self-contained: no plugin needed.
-- Generated from rebelot/kanagawa.nvim with the custom palette from the old lua/plugins/colorscheme.lua.
-- Edit hex values directly; loaded via `:colorscheme kanagawa-custom` (see init.lua).
vim.cmd("hi clear")
vim.g.colors_name = "kanagawa-custom"
vim.o.termguicolors = true

local highlights = {
  ["@attribute"] = {
    link = "Constant"
  },
  ["@comment.error"] = {
    bg = "#E82424",
    bold = true,
    fg = "#FFFBF0"
  },
  ["@comment.note"] = {
    bg = "#7FB4CA",
    bold = true,
    fg = "#223249"
  },
  ["@comment.warning"] = {
    bg = "#FF9E3B",
    bold = true,
    fg = "#223249"
  },
  ["@constructor"] = {
    fg = "#FFB855"
  },
  ["@constructor.lua"] = {
    fg = "#C7A8FF"
  },
  ["@diff.delta"] = {
    fg = "#DCA561"
  },
  ["@diff.minus"] = {
    fg = "#C34043"
  },
  ["@diff.plus"] = {
    fg = "#76A56A"
  },
  ["@keyword.exception"] = {
    bold = true,
    fg = "#FF5D62"
  },
  ["@keyword.import"] = {
    link = "PreProc"
  },
  ["@keyword.luap"] = {
    link = "@string.regex"
  },
  ["@keyword.operator"] = {
    bold = true,
    fg = "#D8BA83"
  },
  ["@keyword.return"] = {
    fg = "#FF5D62",
    italic = true
  },
  ["@lsp.mod.readonly"] = {
    link = "Constant"
  },
  ["@lsp.mod.typeHint"] = {
    link = "Type"
  },
  ["@lsp.type.bitwise"] = {
    link = "Operator"
  },
  ["@lsp.type.builtinConstant"] = {
    link = "@constant.builtin"
  },
  ["@lsp.type.comment"] = {
    link = "Comment"
  },
  ["@lsp.type.comparison"] = {
    link = "Operator"
  },
  ["@lsp.type.const"] = {
    link = "Constant"
  },
  ["@lsp.type.decorator.rust"] = {
    link = "PreProc"
  },
  ["@lsp.type.lifetime"] = {
    link = "Operator"
  },
  ["@lsp.type.macro"] = {
    link = "Macro"
  },
  ["@lsp.type.magicFunction"] = {
    link = "@function.builtin"
  },
  ["@lsp.type.method"] = {
    link = "@function.method"
  },
  ["@lsp.type.namespace"] = {
    link = "@module"
  },
  ["@lsp.type.parameter"] = {
    link = "@variable.parameter"
  },
  ["@lsp.type.punctuation"] = {
    link = "Delimiter"
  },
  ["@lsp.type.selfParameter"] = {
    link = "@variable.builtin"
  },
  ["@lsp.type.variable"] = {
    fg = "none"
  },
  ["@lsp.typemod.function.builtin"] = {
    link = "@function.builtin"
  },
  ["@lsp.typemod.function.defaultLibrary"] = {
    link = "@function.builtin"
  },
  ["@lsp.typemod.function.readonly"] = {
    bold = true,
    fg = "#D3C1FF"
  },
  ["@lsp.typemod.keyword.documentation"] = {
    link = "Special"
  },
  ["@lsp.typemod.method.defaultLibrary"] = {
    link = "@function.builtin"
  },
  ["@lsp.typemod.operator.controlFlow"] = {
    link = "@keyword.exception"
  },
  ["@lsp.typemod.variable.defaultLibrary"] = {
    link = "Special"
  },
  ["@lsp.typemod.variable.global"] = {
    link = "Constant"
  },
  ["@lsp.typemod.variable.injected"] = {
    link = "@variable"
  },
  ["@lsp.typemod.variable.static"] = {
    link = "Constant"
  },
  ["@markup.environment"] = {
    link = "Keyword"
  },
  ["@markup.heading"] = {
    link = "Function"
  },
  ["@markup.italic"] = {
    italic = true
  },
  ["@markup.link.url"] = {
    link = "@string.special.url"
  },
  ["@markup.math"] = {
    link = "Constant"
  },
  ["@markup.quote"] = {
    link = "@variable.parameter"
  },
  ["@markup.raw"] = {
    link = "String"
  },
  ["@markup.strikethrough"] = {
    strikethrough = true
  },
  ["@markup.strong"] = {
    bold = true
  },
  ["@markup.underline"] = {
    underline = true
  },
  ["@operator"] = {
    link = "Operator"
  },
  ["@punctuation.bracket"] = {
    fg = "#FF6B70"
  },
  ["@punctuation.delimiter"] = {
    fg = "#FF6B70"
  },
  ["@punctuation.special"] = {
    fg = "#FFB855"
  },
  ["@string.escape"] = {
    bold = true,
    fg = "#FFFF66"
  },
  ["@string.regexp"] = {
    fg = "#FFFF66"
  },
  ["@string.special.symbol"] = {
    fg = "#E6C384"
  },
  ["@string.special.url"] = {
    fg = "#FFB855",
    undercurl = true
  },
  ["@tag"] = {
    fg = "#FF99B8"
  },
  ["@tag.attribute"] = {
    fg = "#FF7A8C"
  },
  ["@tag.delimiter"] = {
    fg = "#FF6B70"
  },
  ["@variable"] = {
    fg = "#FFFBF0"
  },
  ["@variable.builtin"] = {
    fg = "#FF7A8C",
    italic = true
  },
  ["@variable.member"] = {
    fg = "#E6C384"
  },
  ["@variable.parameter"] = {
    fg = "#ABC8E8"
  },
  AerialArrayIcon = {
    link = "Type"
  },
  AerialBooleanIcon = {
    link = "Boolean"
  },
  AerialClassIcon = {
    link = "Type"
  },
  AerialConstantIcon = {
    link = "Constant"
  },
  AerialConstructorIcon = {
    link = "@constructor"
  },
  AerialEnumIcon = {
    link = "Type"
  },
  AerialEnumMemberIcon = {
    link = "Constant"
  },
  AerialEventIcon = {
    link = "Structure"
  },
  AerialFieldIcon = {
    link = "@variable.member"
  },
  AerialFileIcon = {
    link = "Directory"
  },
  AerialFunctionIcon = {
    link = "Function"
  },
  AerialInterfaceIcon = {
    link = "Type"
  },
  AerialKeyIcon = {
    link = "Identifier"
  },
  AerialMethodIcon = {
    link = "@function.method"
  },
  AerialModuleIcon = {
    link = "@module"
  },
  AerialNamespaceIcon = {
    link = "@module"
  },
  AerialNullIcon = {
    link = "Type"
  },
  AerialNumberIcon = {
    link = "Number"
  },
  AerialObjectIcon = {
    link = "Type"
  },
  AerialOperatorIcon = {
    link = "Operator"
  },
  AerialPackageIcon = {
    link = "@module"
  },
  AerialPropertyIcon = {
    link = "@property"
  },
  AerialStringIcon = {
    link = "String"
  },
  AerialStructIcon = {
    link = "Structure"
  },
  AerialTypeParameterIcon = {
    link = "Type"
  },
  AerialVariableIcon = {
    link = "@variable"
  },
  BlinkCmpDoc = {
    link = "NormalFloat"
  },
  BlinkCmpDocBorder = {
    link = "FloatBorder"
  },
  BlinkCmpDocCursorLine = {
    link = "Visual"
  },
  BlinkCmpGhostText = {
    fg = "#A8DD6C"
  },
  BlinkCmpKind = {
    fg = "#E8E5D4"
  },
  BlinkCmpKindClass = {
    link = "Type"
  },
  BlinkCmpKindColor = {
    link = "Special"
  },
  BlinkCmpKindConstant = {
    link = "Constant"
  },
  BlinkCmpKindConstructor = {
    link = "@constructor"
  },
  BlinkCmpKindCopilot = {
    link = "String"
  },
  BlinkCmpKindEnum = {
    link = "Type"
  },
  BlinkCmpKindEnumMember = {
    link = "Constant"
  },
  BlinkCmpKindEvent = {
    link = "Type"
  },
  BlinkCmpKindField = {
    link = "@variable.member"
  },
  BlinkCmpKindFile = {
    link = "Directory"
  },
  BlinkCmpKindFolder = {
    link = "Directory"
  },
  BlinkCmpKindFunction = {
    link = "Function"
  },
  BlinkCmpKindInterface = {
    link = "Type"
  },
  BlinkCmpKindKeyword = {
    link = "Keyword"
  },
  BlinkCmpKindMethod = {
    link = "@function.method"
  },
  BlinkCmpKindModule = {
    link = "@module"
  },
  BlinkCmpKindOperator = {
    link = "Operator"
  },
  BlinkCmpKindProperty = {
    link = "@property"
  },
  BlinkCmpKindReference = {
    link = "Special"
  },
  BlinkCmpKindSnippet = {
    link = "Special"
  },
  BlinkCmpKindStruct = {
    link = "Type"
  },
  BlinkCmpKindText = {
    fg = "#FFFBF0"
  },
  BlinkCmpKindTypeParameter = {
    link = "Type"
  },
  BlinkCmpKindUnit = {
    link = "Number"
  },
  BlinkCmpKindValue = {
    link = "String"
  },
  BlinkCmpKindVariable = {
    fg = "#E8E5D4"
  },
  BlinkCmpLabel = {
    fg = "#DCD7BA"
  },
  BlinkCmpLabelDeprecated = {
    fg = "#A8DD6C",
    strikethrough = true
  },
  BlinkCmpLabelDetails = {
    fg = "#A8DD6C"
  },
  BlinkCmpLabelMatch = {
    fg = "#D3C1FF"
  },
  BlinkCmpMenu = {
    link = "Pmenu"
  },
  BlinkCmpMenuBorder = {
    bg = "#322C47",
    fg = "#4c4464"
  },
  BlinkCmpMenuSelection = {
    link = "PmenuSel"
  },
  BlinkCmpScrollBarGutter = {
    link = "PmenuSbar"
  },
  BlinkCmpScrollBarThumb = {
    link = "PmenuThumb"
  },
  BlinkCmpSignatureHelp = {
    link = "NormalFloat"
  },
  BlinkCmpSignatureHelpActiveParameter = {
    link = "LspSignatureActiveParameter"
  },
  BlinkCmpSignatureHelpBorder = {
    link = "FloatBorder"
  },
  Bold = {
    bold = true
  },
  Boolean = {
    bold = true,
    fg = "#B3996E"
  },
  Character = {
    link = "String"
  },
  CmpCompletion = {
    link = "Pmenu"
  },
  CmpCompletionBorder = {
    bg = "#322C47",
    fg = "#4c4464"
  },
  CmpCompletionSbar = {
    link = "PmenuSbar"
  },
  CmpCompletionSel = {
    link = "PmenuSel"
  },
  CmpCompletionThumb = {
    link = "PmenuThumb"
  },
  CmpDocumentation = {
    link = "NormalFloat"
  },
  CmpDocumentationBorder = {
    link = "FloatBorder"
  },
  CmpGhostText = {
    fg = "#A8DD6C"
  },
  CmpItemAbbr = {
    fg = "#DCD7BA"
  },
  CmpItemAbbrDeprecated = {
    fg = "#A8DD6C",
    strikethrough = true
  },
  CmpItemAbbrMatch = {
    fg = "#D3C1FF"
  },
  CmpItemAbbrMatchFuzzy = {
    link = "CmpItemAbbrMatch"
  },
  CmpItemKindClass = {
    link = "Type"
  },
  CmpItemKindColor = {
    link = "Special"
  },
  CmpItemKindConstant = {
    link = "Constant"
  },
  CmpItemKindConstructor = {
    link = "@constructor"
  },
  CmpItemKindCopilot = {
    link = "String"
  },
  CmpItemKindDefault = {
    fg = "#E8E5D4"
  },
  CmpItemKindEnum = {
    link = "Type"
  },
  CmpItemKindEnumMember = {
    link = "Constant"
  },
  CmpItemKindEvent = {
    link = "Type"
  },
  CmpItemKindField = {
    link = "@variable.member"
  },
  CmpItemKindFile = {
    link = "Directory"
  },
  CmpItemKindFolder = {
    link = "Directory"
  },
  CmpItemKindFunction = {
    link = "Function"
  },
  CmpItemKindInterface = {
    link = "Type"
  },
  CmpItemKindKeyword = {
    link = "Keyword"
  },
  CmpItemKindMethod = {
    link = "@function.method"
  },
  CmpItemKindModule = {
    link = "@module"
  },
  CmpItemKindOperator = {
    link = "Operator"
  },
  CmpItemKindProperty = {
    link = "@property"
  },
  CmpItemKindReference = {
    link = "Special"
  },
  CmpItemKindSnippet = {
    link = "Special"
  },
  CmpItemKindStruct = {
    link = "Type"
  },
  CmpItemKindText = {
    fg = "#FFFBF0"
  },
  CmpItemKindTypeParameter = {
    link = "Type"
  },
  CmpItemKindUnit = {
    link = "Number"
  },
  CmpItemKindValue = {
    link = "String"
  },
  CmpItemKindVariable = {
    fg = "#E8E5D4"
  },
  CmpItemMenu = {
    fg = "#E8E5D4"
  },
  ColorColumn = {
    bg = "#2A2A2A"
  },
  Comment = {
    fg = "#A8DD6C",
    italic = true
  },
  Conceal = {
    bold = true,
    fg = "#A599C7"
  },
  Constant = {
    fg = "#B3996E"
  },
  CurSearch = {
    bg = "#4c4464",
    bold = true,
    fg = "#FFFBF0"
  },
  Cursor = {
    bg = "#FFFBF0",
    fg = "#181818"
  },
  CursorColumn = {
    link = "CursorLine"
  },
  CursorIM = {
    link = "Cursor"
  },
  CursorLine = {
    bg = "#363636"
  },
  CursorLineNr = {
    bg = "#181818",
    bold = true,
    fg = "#FF9E3B"
  },
  DapUIBreakpointsCurrentLine = {
    bold = true,
    fg = "#E6C384"
  },
  DapUIBreakpointsDisabledLine = {
    link = "Comment"
  },
  DapUIBreakpointsInfo = {
    fg = "#7E9CD8"
  },
  DapUIBreakpointsPath = {
    link = "Directory"
  },
  DapUIDecoration = {
    fg = "#F9E7C0"
  },
  DapUIFloatBorder = {
    fg = "#F9E7C0"
  },
  DapUILineNumber = {
    fg = "#FFB855"
  },
  DapUIModifiedValue = {
    bold = true,
    fg = "#FFB855"
  },
  DapUIPlayPause = {
    fg = "#8FD4FF"
  },
  DapUIRestart = {
    fg = "#8FD4FF"
  },
  DapUIScope = {
    link = "Special"
  },
  DapUISource = {
    fg = "#FF7A8C"
  },
  DapUIStepBack = {
    fg = "#FFB855"
  },
  DapUIStepInto = {
    fg = "#FFB855"
  },
  DapUIStepOut = {
    fg = "#FFB855"
  },
  DapUIStepOver = {
    fg = "#FFB855"
  },
  DapUIStop = {
    fg = "#E82424"
  },
  DapUIStoppedThread = {
    fg = "#FFB855"
  },
  DapUIThread = {
    fg = "#E6C384"
  },
  DapUIType = {
    link = "Type"
  },
  DapUIUnavailable = {
    fg = "#A8DD6C"
  },
  DapUIWatchesEmpty = {
    fg = "#E82424"
  },
  DapUIWatchesError = {
    fg = "#E82424"
  },
  DapUIWatchesValue = {
    fg = "#E6C384"
  },
  DashboardCenter = {
    fg = "#E6C384"
  },
  DashboardDesc = {
    fg = "#E6C384"
  },
  DashboardFooter = {
    fg = "#A8DD6C"
  },
  DashboardHeader = {
    fg = "#C34043"
  },
  DashboardIcon = {
    fg = "#A599C7"
  },
  DashboardKey = {
    fg = "#FFB855"
  },
  DashboardShortCut = {
    fg = "#FFB855"
  },
  Delimiter = {
    fg = "#FF6B70"
  },
  DiagnosticError = {
    fg = "#E82424"
  },
  DiagnosticFloatingError = {
    fg = "#E82424"
  },
  DiagnosticFloatingHint = {
    fg = "#7FB4CA"
  },
  DiagnosticFloatingInfo = {
    fg = "#7E9CD8"
  },
  DiagnosticFloatingOk = {
    fg = "#98BB6C"
  },
  DiagnosticFloatingWarn = {
    fg = "#FF9E3B"
  },
  DiagnosticHint = {
    fg = "#7FB4CA"
  },
  DiagnosticInfo = {
    fg = "#7E9CD8"
  },
  DiagnosticOk = {
    fg = "#98BB6C"
  },
  DiagnosticSignError = {
    bg = "#181818",
    fg = "#E82424"
  },
  DiagnosticSignHint = {
    bg = "#181818",
    fg = "#7FB4CA"
  },
  DiagnosticSignInfo = {
    bg = "#181818",
    fg = "#7E9CD8"
  },
  DiagnosticSignWarn = {
    bg = "#181818",
    fg = "#FF9E3B"
  },
  DiagnosticUnderlineError = {
    sp = "#E82424",
    undercurl = true,
    underline = false
  },
  DiagnosticUnderlineHint = {
    sp = "#7FB4CA",
    undercurl = true,
    underline = false
  },
  DiagnosticUnderlineInfo = {
    sp = "#7E9CD8",
    undercurl = true,
    underline = false
  },
  DiagnosticUnderlineWarn = {
    sp = "#FF9E3B",
    undercurl = true,
    underline = false
  },
  DiagnosticVirtualTextError = {
    link = "DiagnosticError"
  },
  DiagnosticVirtualTextHint = {
    link = "DiagnosticHint"
  },
  DiagnosticVirtualTextInfo = {
    link = "DiagnosticInfo"
  },
  DiagnosticVirtualTextWarn = {
    link = "DiagnosticWarn"
  },
  DiagnosticWarn = {
    fg = "#FF9E3B"
  },
  DiffAdd = {
    bg = "#005500",
    fg = "#00FF00"
  },
  DiffChange = {
    bg = "#555555",
    fg = "#CCCCCC"
  },
  DiffDelete = {
    bg = "#550000",
    fg = "#FF0000"
  },
  DiffText = {
    bg = "#005500",
    fg = "#00FF00"
  },
  Directory = {
    fg = "#D3C1FF"
  },
  EndOfBuffer = {
    fg = "#181818"
  },
  Error = {
    fg = "#E82424"
  },
  ErrorMsg = {
    fg = "#E82424"
  },
  Exception = {
    fg = "#FF7A8C"
  },
  Float = {
    link = "Number"
  },
  FloatBorder = {
    bg = "#1F1F1F",
    fg = "#F9E7C0"
  },
  FloatFooter = {
    bg = "#1F1F1F",
    fg = "#545454"
  },
  FloatTitle = {
    bg = "#1F1F1F",
    bold = true,
    fg = "#A599C7"
  },
  FloatermBorder = {
    bg = "#181818",
    fg = "#F9E7C0"
  },
  FoldColumn = {
    bg = "#181818",
    fg = "#545454"
  },
  Folded = {
    bg = "#2A2A2A",
    fg = "#A599C7"
  },
  Function = {
    fg = "#D3C1FF"
  },
  GitSignsAdd = {
    bg = "#181818",
    fg = "#76A56A"
  },
  GitSignsChange = {
    bg = "#181818",
    fg = "#DCA561"
  },
  GitSignsDelete = {
    bg = "#181818",
    fg = "#C34043"
  },
  IblIndent = {
    fg = "#545454"
  },
  IblScope = {
    fg = "#A599C7"
  },
  IblWhitespace = {
    fg = "#545454"
  },
  Identifier = {
    fg = "#E6C384"
  },
  Ignore = {
    link = "NonText"
  },
  IncSearch = {
    bg = "#FF9E3B",
    fg = "#223249"
  },
  IndentBlanklineChar = {
    fg = "#545454"
  },
  IndentBlanklineContextChar = {
    fg = "#A599C7"
  },
  IndentBlanklineContextStart = {
    sp = "#A599C7",
    underline = true
  },
  IndentBlanklineSpaceChar = {
    fg = "#545454"
  },
  IndentBlanklineSpaceCharBlankline = {
    fg = "#545454"
  },
  Italic = {
    italic = true
  },
  Keyword = {
    fg = "#C7A8FF",
    italic = true
  },
  LazyProgressTodo = {
    fg = "#545454"
  },
  LineNr = {
    bg = "#181818",
    fg = "#545454"
  },
  LspCodeLens = {
    fg = "#A8DD6C"
  },
  LspReferenceRead = {
    link = "LspReferenceText"
  },
  LspReferenceText = {
    bg = "#49443C"
  },
  LspReferenceWrite = {
    bg = "#49443C",
    underline = true
  },
  LspSignatureActiveParameter = {
    fg = "#FF9E3B"
  },
  MatchParen = {
    bold = true,
    fg = "#FF9E3B"
  },
  MiniAnimateCursor = {
    nocombine = true,
    reverse = true
  },
  MiniAnimateNormalFloat = {
    link = "NormalFloat"
  },
  MiniClueBorder = {
    link = "FloatBorder"
  },
  MiniClueDescGroup = {
    link = "DiagnosticFloatingWarn"
  },
  MiniClueDescSingle = {
    link = "NormalFloat"
  },
  MiniClueNextKey = {
    link = "DiagnosticFloatingHint"
  },
  MiniClueNextKeyWithPostkeys = {
    link = "DiagnosticFloatingError"
  },
  MiniClueSeparator = {
    link = "DiagnosticFloatingInfo"
  },
  MiniClueTitle = {
    link = "FloatTitle"
  },
  MiniCompletionActiveParameter = {
    underline = true
  },
  MiniCursorword = {
    underline = true
  },
  MiniCursorwordCurrent = {
    underline = true
  },
  MiniDepsChangeAdded = {
    link = "diffAdded"
  },
  MiniDepsChangeRemoved = {
    link = "diffRemoved"
  },
  MiniDepsHint = {
    fg = "#7FB4CA"
  },
  MiniDepsInfo = {
    fg = "#7E9CD8"
  },
  MiniDepsMsgBreaking = {
    fg = "#FF9E3B"
  },
  MiniDepsPlaceholder = {
    link = "Comment"
  },
  MiniDepsTitle = {
    link = "Title"
  },
  MiniDepsTitleError = {
    link = "DiffDelete"
  },
  MiniDepsTitleSame = {
    link = "DiffText"
  },
  MiniDepsTitleUpdate = {
    link = "DiffAdd"
  },
  MiniDiffOverAdd = {
    link = "DiffAdd"
  },
  MiniDiffOverChange = {
    link = "DiffText"
  },
  MiniDiffOverContext = {
    link = "DiffChange"
  },
  MiniDiffOverDelete = {
    link = "DiffDelete"
  },
  MiniDiffSignAdd = {
    bg = "#181818",
    fg = "#76A56A"
  },
  MiniDiffSignChange = {
    bg = "#181818",
    fg = "#DCA561"
  },
  MiniDiffSignDelete = {
    bg = "#181818",
    fg = "#C34043"
  },
  MiniFilesBorder = {
    link = "FloatBorder"
  },
  MiniFilesBorderModified = {
    link = "DiagnosticFloatingWarn"
  },
  MiniFilesCursorLine = {
    link = "CursorLine"
  },
  MiniFilesDirectory = {
    link = "Directory"
  },
  MiniFilesFile = {
    fg = "#FFFBF0"
  },
  MiniFilesNormal = {
    link = "NormalFloat"
  },
  MiniFilesTitle = {
    bg = "#1F1F1F",
    bold = true,
    fg = "#A599C7"
  },
  MiniFilesTitleFocused = {
    bg = "#1F1F1F",
    bold = true,
    fg = "#FFFBF0"
  },
  MiniHipatternsFixme = {
    bg = "#E82424",
    bold = true,
    fg = "#181818"
  },
  MiniHipatternsHack = {
    bg = "#FF9E3B",
    bold = true,
    fg = "#181818"
  },
  MiniHipatternsNote = {
    bg = "#7E9CD8",
    bold = true,
    fg = "#181818"
  },
  MiniHipatternsTodo = {
    bg = "#7FB4CA",
    bold = true,
    fg = "#181818"
  },
  MiniIconsAzure = {
    fg = "#FFB855"
  },
  MiniIconsBlue = {
    fg = "#D3C1FF"
  },
  MiniIconsCyan = {
    fg = "#9BC6FF"
  },
  MiniIconsGreen = {
    fg = "#8FD4FF"
  },
  MiniIconsGrey = {
    fg = "#FFFBF0"
  },
  MiniIconsOrange = {
    fg = "#B3996E"
  },
  MiniIconsPurple = {
    fg = "#C7A8FF"
  },
  MiniIconsRed = {
    fg = "#FF5D62"
  },
  MiniIconsYellow = {
    fg = "#E6C384"
  },
  MiniIndentscopePrefix = {
    nocombine = true
  },
  MiniIndentscopeSymbol = {
    fg = "#FFB855"
  },
  MiniJump = {
    link = "SpellRare"
  },
  MiniJump2dDim = {
    link = "Comment"
  },
  MiniJump2dSpot = {
    bold = true,
    fg = "#B3996E",
    nocombine = true
  },
  MiniJump2dSpotAhead = {
    bg = "#161616",
    fg = "#7FB4CA",
    nocombine = true
  },
  MiniJump2dSpotUnique = {
    bold = true,
    fg = "#FFB855",
    nocombine = true
  },
  MiniMapNormal = {
    link = "NormalFloat"
  },
  MiniMapSymbolCount = {
    link = "Special"
  },
  MiniMapSymbolLine = {
    link = "Title"
  },
  MiniMapSymbolView = {
    link = "Delimiter"
  },
  MiniNotifyBorder = {
    link = "FloatBorder"
  },
  MiniNotifyNormal = {
    link = "NormalFloat"
  },
  MiniNotifyTitle = {
    link = "FloatTitle"
  },
  MiniOperatorsExchangeFrom = {
    link = "IncSearch"
  },
  MiniPickBorder = {
    link = "FloatBorder"
  },
  MiniPickBorderBusy = {
    link = "DiagnosticFloatingWarn"
  },
  MiniPickBorderText = {
    link = "FloatTitle"
  },
  MiniPickHeader = {
    link = "DiagnosticFloatingHint"
  },
  MiniPickIconDirectory = {
    link = "Directory"
  },
  MiniPickIconFile = {
    link = "MiniPickNormal"
  },
  MiniPickMatchCurrent = {
    link = "CursorLine"
  },
  MiniPickMatchMarked = {
    link = "Visual"
  },
  MiniPickMatchRanges = {
    link = "DiagnosticFloatingHint"
  },
  MiniPickNormal = {
    link = "NormalFloat"
  },
  MiniPickPreviewLine = {
    link = "CursorLine"
  },
  MiniPickPreviewRegion = {
    link = "IncSearch"
  },
  MiniPickPrompt = {
    bg = "#1F1F1F",
    fg = "#D3C1FF"
  },
  MiniStarterCurrent = {
    nocombine = true
  },
  MiniStarterFooter = {
    fg = "#8A9999"
  },
  MiniStarterHeader = {
    link = "Title"
  },
  MiniStarterInactive = {
    link = "Comment"
  },
  MiniStarterItem = {
    link = "Normal"
  },
  MiniStarterItemBullet = {
    link = "Delimiter"
  },
  MiniStarterItemPrefix = {
    fg = "#FF9E3B"
  },
  MiniStarterQuery = {
    fg = "#7E9CD8"
  },
  MiniStarterSection = {
    fg = "#98BB6C"
  },
  MiniStatuslineDevinfo = {
    bg = "#2A2A2A",
    fg = "#E8E5D4"
  },
  MiniStatuslineFileinfo = {
    bg = "#2A2A2A",
    fg = "#E8E5D4"
  },
  MiniStatuslineFilename = {
    bg = "#161616",
    fg = "#E8E5D4"
  },
  MiniStatuslineInactive = {
    link = "StatusLineNC"
  },
  MiniStatuslineModeCommand = {
    bg = "#D8BA83",
    bold = true,
    fg = "#181818"
  },
  MiniStatuslineModeInsert = {
    bg = "#98BB6C",
    bold = true,
    fg = "#181818"
  },
  MiniStatuslineModeNormal = {
    bg = "#D3C1FF",
    bold = true,
    fg = "#161616"
  },
  MiniStatuslineModeOther = {
    bg = "#9BC6FF",
    bold = true,
    fg = "#181818"
  },
  MiniStatuslineModeReplace = {
    bg = "#B3996E",
    bold = true,
    fg = "#181818"
  },
  MiniStatuslineModeVisual = {
    bg = "#C7A8FF",
    bold = true,
    fg = "#181818"
  },
  MiniSurround = {
    link = "IncSearch"
  },
  MiniTablineCurrent = {
    bg = "#2A2A2A",
    bold = true,
    fg = "#E8E5D4"
  },
  MiniTablineFill = {
    link = "TabLineFill"
  },
  MiniTablineHidden = {
    bg = "#161616",
    fg = "#A599C7"
  },
  MiniTablineModifiedCurrent = {
    bg = "#E8E5D4",
    bold = true,
    fg = "#2A2A2A"
  },
  MiniTablineModifiedHidden = {
    bg = "#A599C7",
    fg = "#161616"
  },
  MiniTablineModifiedVisible = {
    bg = "#A599C7",
    bold = true,
    fg = "#161616"
  },
  MiniTablineTabpagesection = {
    bg = "#4c4464",
    bold = true,
    fg = "#FFFBF0"
  },
  MiniTablineVisible = {
    bg = "#161616",
    bold = true,
    fg = "#A599C7"
  },
  MiniTestEmphasis = {
    bold = true
  },
  MiniTestFail = {
    bold = true,
    fg = "#E82424"
  },
  MiniTestPass = {
    bold = true,
    fg = "#98BB6C"
  },
  MiniTrailspace = {
    bg = "#C34043"
  },
  ModeMsg = {
    bold = true,
    fg = "#FF9E3B"
  },
  MoreMsg = {
    fg = "#7E9CD8"
  },
  MsgArea = {
    fg = "#E8E5D4"
  },
  MsgSeparator = {
    bg = "#161616"
  },
  NavicIconsArray = {
    link = "Type"
  },
  NavicIconsBoolean = {
    link = "Boolean"
  },
  NavicIconsClass = {
    link = "Type"
  },
  NavicIconsConstant = {
    link = "Constant"
  },
  NavicIconsConstructor = {
    link = "@constructor"
  },
  NavicIconsEnum = {
    link = "Type"
  },
  NavicIconsEnumMember = {
    link = "Constant"
  },
  NavicIconsEvent = {
    link = "Structure"
  },
  NavicIconsField = {
    link = "@variable.member"
  },
  NavicIconsFile = {
    link = "Directory"
  },
  NavicIconsFunction = {
    link = "Function"
  },
  NavicIconsInterface = {
    link = "Type"
  },
  NavicIconsKey = {
    link = "Identifier"
  },
  NavicIconsMethod = {
    link = "@function.method"
  },
  NavicIconsModule = {
    link = "@module"
  },
  NavicIconsNamespace = {
    link = "@module"
  },
  NavicIconsNull = {
    link = "Type"
  },
  NavicIconsNumber = {
    link = "Number"
  },
  NavicIconsObject = {
    link = "Type"
  },
  NavicIconsOperator = {
    link = "Operator"
  },
  NavicIconsPackage = {
    link = "@module"
  },
  NavicIconsProperty = {
    link = "@property"
  },
  NavicIconsString = {
    link = "String"
  },
  NavicIconsStruct = {
    link = "Structure"
  },
  NavicIconsTypeParameter = {
    link = "Type"
  },
  NavicIconsVariable = {
    link = "@variable"
  },
  NavicSeparator = {
    fg = "#FFFBF0"
  },
  NavicText = {
    fg = "#FFFBF0"
  },
  NeoTreeGitAdded = {
    fg = "#76A56A"
  },
  NeoTreeGitConflict = {
    fg = "#E82424"
  },
  NeoTreeGitDeleted = {
    fg = "#C34043"
  },
  NeoTreeGitModified = {
    fg = "#DCA561"
  },
  NeoTreeGitStaged = {
    fg = "#76A56A"
  },
  NeoTreeGitUnstaged = {
    default = true,
    link = "NeoTreeGitModified"
  },
  NeoTreeGitUntracked = {
    default = true,
    link = "NeoTreeGitModified"
  },
  NeoTreeIndentMarker = {
    link = "NonText"
  },
  NeoTreeModified = {
    link = "String"
  },
  NeoTreeRootName = {
    bold = true,
    fg = "#E6C384"
  },
  NeoTreeTabActive = {
    link = "TabLineSel"
  },
  NeoTreeTabInactive = {
    link = "TabLine"
  },
  NeoTreeTabSeparatorActive = {
    link = "NeoTreeTabActive"
  },
  NeoTreeTabSeparatorInactive = {
    link = "NeoTreeTabInactive"
  },
  NeogitDiffAddHighlight = {
    bg = "#2B3328"
  },
  NeogitDiffContextHighlight = {
    bg = "#252535"
  },
  NeogitDiffDeleteHighlight = {
    bg = "#43242B"
  },
  NeogitHunkHeader = {
    fg = "#D3C1FF"
  },
  NeogitHunkHeaderHighlight = {
    bg = "#252535",
    fg = "#B3996E"
  },
  NeotestAdapterName = {
    fg = "#FF5D62"
  },
  NeotestDir = {
    fg = "#D3C1FF"
  },
  NeotestExpandMarker = {
    bold = true,
    fg = "#FF6B70"
  },
  NeotestFailed = {
    fg = "#E82424"
  },
  NeotestFile = {
    fg = "#D3C1FF"
  },
  NeotestFocused = {
    bold = true,
    underline = true
  },
  NeotestIndent = {
    bold = true,
    fg = "#A599C7"
  },
  NeotestMarked = {
    fg = "#FF9E3B",
    italic = true
  },
  NeotestNamespace = {
    fg = "#D3C1FF"
  },
  NeotestPassed = {
    fg = "#98BB6C"
  },
  NeotestRunning = {
    fg = "#DCA561"
  },
  NeotestSkipped = {
    fg = "#FFB855"
  },
  NeotestTarget = {
    fg = "#FF5D62"
  },
  NeotestTest = {
    fg = "#F9E7C0"
  },
  NeotestUnknown = {
    fg = "#8A9999"
  },
  NeotestWatching = {
    fg = "#DCA561"
  },
  NeotestWinSelect = {
    fg = "#7FB4CA"
  },
  NonText = {
    fg = "#545454"
  },
  Normal = {
    bg = "#181818",
    fg = "#FFFBF0"
  },
  NormalFloat = {
    bg = "#1F1F1F",
    fg = "#F9E7C0"
  },
  NormalNC = {
    link = "Normal"
  },
  NotifyBackground = {
    bg = "#181818"
  },
  NotifyDEBUGBorder = {
    link = "Debug"
  },
  NotifyDEBUGIcon = {
    link = "Debug"
  },
  NotifyDEBUGTitle = {
    link = "Debug"
  },
  NotifyERRORBorder = {
    link = "DiagnosticError"
  },
  NotifyERRORIcon = {
    link = "DiagnosticError"
  },
  NotifyERRORTitle = {
    link = "DiagnosticError"
  },
  NotifyHINTBorder = {
    link = "DiagnosticHint"
  },
  NotifyHINTIcon = {
    link = "DiagnosticHint"
  },
  NotifyHINTTitle = {
    link = "DiagnosticHint"
  },
  NotifyINFOBorder = {
    link = "DiagnosticInfo"
  },
  NotifyINFOIcon = {
    link = "DiagnosticInfo"
  },
  NotifyINFOTitle = {
    link = "DiagnosticInfo"
  },
  NotifyTRACEBorder = {
    link = "Comment"
  },
  NotifyTRACEIcon = {
    link = "Comment"
  },
  NotifyTRACETitle = {
    link = "Comment"
  },
  NotifyWARNBorder = {
    link = "DiagnosticWarn"
  },
  NotifyWARNIcon = {
    link = "DiagnosticWarn"
  },
  NotifyWARNTitle = {
    link = "DiagnosticWarn"
  },
  Number = {
    fg = "#88CCFF"
  },
  NvimTreeExecFile = {
    bold = true,
    fg = "#8FD4FF"
  },
  NvimTreeFolderName = {
    link = "Directory"
  },
  NvimTreeGitDeleted = {
    fg = "#C34043"
  },
  NvimTreeGitDirty = {
    fg = "#DCA561"
  },
  NvimTreeGitNew = {
    fg = "#76A56A"
  },
  NvimTreeGitStaged = {
    fg = "#76A56A"
  },
  NvimTreeImageFile = {
    fg = "#FF7A8C"
  },
  NvimTreeNormal = {
    link = "Normal"
  },
  NvimTreeNormalNC = {
    link = "NvimTreeNormal"
  },
  NvimTreeOpenedFile = {
    fg = "#FFB855",
    italic = true
  },
  NvimTreeRootFolder = {
    bold = true,
    fg = "#E6C384"
  },
  NvimTreeSpecialFile = {
    fg = "#FFB855"
  },
  NvimTreeSymlink = {
    link = "Type"
  },
  NvimTreeWinSeparator = {
    link = "WinSeparator"
  },
  NvimTreeWindowPicker = {
    bg = "#1a1a1a",
    bold = true,
    fg = "#FFB855"
  },
  Operator = {
    fg = "#D8BA83"
  },
  Pmenu = {
    bg = "#322C47",
    fg = "#DCD7BA"
  },
  PmenuExtra = {
    bg = "#322C47",
    fg = "#A599C7"
  },
  PmenuExtraSel = {
    bg = "#4c4464",
    fg = "#A599C7"
  },
  PmenuKind = {
    bg = "#322C47",
    fg = "#E8E5D4"
  },
  PmenuKindSel = {
    bg = "#4c4464",
    fg = "#E8E5D4"
  },
  PmenuSbar = {
    bg = "#322C47"
  },
  PmenuSel = {
    bg = "#4c4464",
    fg = "none"
  },
  PmenuThumb = {
    bg = "#4c4464"
  },
  PreProc = {
    fg = "#E46876"
  },
  Question = {
    link = "MoreMsg"
  },
  QuickFixLine = {
    bg = "#2A2A2A"
  },
  Search = {
    bg = "#4c4464",
    fg = "#FFFBF0"
  },
  SignColumn = {
    bg = "#181818",
    fg = "#A599C7"
  },
  Special = {
    fg = "#FFB855"
  },
  SpecialKey = {
    fg = "#A599C7"
  },
  SpellBad = {
    sp = "#E82424",
    undercurl = true,
    underline = false
  },
  SpellCap = {
    sp = "#FF9E3B",
    undercurl = true,
    underline = false
  },
  SpellLocal = {
    sp = "#FF9E3B",
    undercurl = true,
    underline = false
  },
  SpellRare = {
    sp = "#FF9E3B",
    undercurl = true,
    underline = false
  },
  Statement = {
    bold = true,
    fg = "#C7A8FF"
  },
  StatusLine = {
    bg = "#161616",
    fg = "#E8E5D4"
  },
  StatusLineNC = {
    bg = "#161616",
    fg = "#545454"
  },
  String = {
    fg = "#8FD4FF"
  },
  Substitute = {
    bg = "#C34043",
    fg = "#FFFBF0"
  },
  TabLine = {
    bg = "#161616",
    fg = "#A599C7"
  },
  TabLineFill = {
    bg = "#181818"
  },
  TabLineSel = {
    bg = "#2A2A2A",
    fg = "#E8E5D4"
  },
  TelescopeBorder = {
    bg = "#181818",
    fg = "#F9E7C0"
  },
  TelescopeResultsClass = {
    link = "Structure"
  },
  TelescopeResultsField = {
    link = "@field"
  },
  TelescopeResultsMethod = {
    link = "Function"
  },
  TelescopeResultsStruct = {
    link = "Structure"
  },
  TelescopeResultsVariable = {
    link = "@variable"
  },
  TelescopeSelection = {
    link = "CursorLine"
  },
  TelescopeSelectionCaret = {
    link = "CursorLineNr"
  },
  TelescopeTitle = {
    fg = "#A599C7"
  },
  Title = {
    bold = true,
    fg = "#D3C1FF"
  },
  Todo = {
    bg = "#7E9CD8",
    bold = true,
    fg = "#223249"
  },
  TreesitterContext = {
    link = "Folded"
  },
  TreesitterContextLineNumber = {
    bg = "#181818",
    fg = "#A599C7"
  },
  TroubleIndent = {
    fg = "#545454"
  },
  TroublePos = {
    fg = "#A599C7"
  },
  Type = {
    fg = "#9BC6FF"
  },
  Underlined = {
    fg = "#FFB855",
    underline = true
  },
  VertSplit = {
    link = "WinSeparator"
  },
  Visual = {
    bg = "#322C47"
  },
  VisualNOS = {
    link = "Visual"
  },
  WarningMsg = {
    fg = "#FF9E3B"
  },
  Whitespace = {
    fg = "#545454"
  },
  WildMenu = {
    link = "Pmenu"
  },
  WinBar = {
    bg = "NONE",
    fg = "#E8E5D4"
  },
  WinBarNC = {
    bg = "NONE",
    fg = "#E8E5D4"
  },
  WinSeparator = {
    bg = "NONE",
    fg = "#161616"
  },
  debugBreakpoint = {
    bg = "#181818",
    fg = "#FFB855"
  },
  debugPC = {
    bg = "#43242B"
  },
  diffAdded = {
    fg = "#76A56A"
  },
  diffChanged = {
    fg = "#DCA561"
  },
  diffDeleted = {
    fg = "#C34043"
  },
  diffNewFile = {
    fg = "#76A56A"
  },
  diffOldFile = {
    fg = "#C34043"
  },
  diffRemoved = {
    fg = "#C34043"
  },
  healthError = {
    fg = "#E82424"
  },
  healthSuccess = {
    fg = "#98BB6C"
  },
  healthWarning = {
    fg = "#FF9E3B"
  },
  lCursor = {
    link = "Cursor"
  },
  markdownCode = {
    fg = "#8FD4FF"
  },
  markdownCodeBlock = {
    fg = "#8FD4FF"
  },
  markdownEscape = {
    fg = "NONE"
  },
  qfFileName = {
    link = "Directory"
  },
  qfLineNr = {
    link = "lineNr"
  }
}

for name, spec in pairs(highlights) do
  vim.api.nvim_set_hl(0, name, spec)
end

local term = { "#16161D", "#C34043", "#76946A", "#C0A36E", "#7E9CD8", "#957FB8", "#6A9589", "#C8C093", "#727169", "#E82424", "#98BB6C", "#E6C384", "#7FB4CA", "#938AA9", "#7AA89F", "#DCD7BA", "#FFA066", "#FF5D62" }
for i, c in ipairs(term) do
  vim.g["terminal_color_" .. (i - 1)] = c
end
