" ============================================
"   CUBONIKS - Vim Colorscheme
"   macOS / Apple-Silicon · Xenofeminist neon abstraction
"   Matches dot_config/shell/themes/cuboniks.{bash,zsh} + starship.toml
"   (cuboniks = anagram of "Nicolas Bourbaki")
" ============================================

set background=dark
highlight clear

if exists("syntax_on")
    syntax reset
endif

let g:colors_name = "cuboniks"

" ============================================
" CUBONIKS Color Palette (gui hex / cterm 256)
" ============================================
" Magenta (primary):  #E040FB / 177
" Pink (accent):      #FF80FF / 213
" Cyan (info):        #00E5FF / 45
" Mint (success):     #00FFAA / 49
" Spring green:       #69F0AE / 84
" Yellow (warn):      #FFEA00 / 226
" Sky blue:           #00B0FF / 39
" Alert red:          #FF1744 / 197
" Deep violet:        #6A1B9A / 54
" Soft violet:        #B388FF / 141
" Void BG:            #0A0010 / 233
" Mid BG:             #1A0A2E / 235
" Foreground:         #F5E8FF / 255

" ============================================
" UI Elements
" ============================================
hi Normal           guifg=#F5E8FF guibg=NONE    ctermfg=255 ctermbg=NONE  cterm=NONE
hi NonText          guifg=#1A0A2E guibg=NONE    ctermfg=235 ctermbg=NONE  cterm=NONE
hi EndOfBuffer      guifg=#1A0A2E guibg=NONE    ctermfg=235 ctermbg=NONE  cterm=NONE
hi LineNr           guifg=#6A1B9A guibg=NONE    ctermfg=54  ctermbg=NONE  cterm=NONE
hi CursorLineNr     guifg=#E040FB guibg=NONE    ctermfg=177 ctermbg=NONE  cterm=bold
hi CursorLine       guifg=NONE    guibg=#15071F ctermfg=NONE ctermbg=233  cterm=NONE
hi CursorColumn     guifg=NONE    guibg=#15071F ctermfg=NONE ctermbg=233  cterm=NONE
hi ColorColumn      guifg=NONE    guibg=#15071F ctermfg=NONE ctermbg=233  cterm=NONE
hi SignColumn       guifg=#00E5FF guibg=NONE    ctermfg=45  ctermbg=NONE  cterm=NONE
hi VertSplit        guifg=#6A1B9A guibg=NONE    ctermfg=54  ctermbg=NONE  cterm=NONE
hi StatusLine       guifg=#00FFAA guibg=#1A0A2E ctermfg=49  ctermbg=54   cterm=bold
hi StatusLineNC     guifg=#B388FF guibg=#15071F ctermfg=141 ctermbg=235  cterm=NONE
hi TabLine          guifg=#B388FF guibg=#1A0A2E ctermfg=141 ctermbg=235  cterm=NONE
hi TabLineFill      guifg=NONE    guibg=#1A0A2E ctermfg=NONE ctermbg=235  cterm=NONE
hi TabLineSel       guifg=#0A0010 guibg=#E040FB ctermfg=233 ctermbg=177  cterm=bold
hi Title            guifg=#E040FB guibg=NONE    ctermfg=177 ctermbg=NONE  cterm=bold
hi Visual           guifg=NONE    guibg=#2A1A4A ctermfg=NONE ctermbg=235  cterm=NONE
hi VisualNOS        guifg=NONE    guibg=#2A1A4A ctermfg=NONE ctermbg=235  cterm=NONE
hi Pmenu            guifg=#F5E8FF guibg=#1A0A2E ctermfg=255 ctermbg=235  cterm=NONE
hi PmenuSel         guifg=#0A0010 guibg=#E040FB ctermfg=233 ctermbg=177  cterm=bold
hi PmenuSbar        guifg=NONE    guibg=#00E5FF ctermfg=NONE ctermbg=45   cterm=NONE
hi PmenuThumb       guifg=NONE    guibg=#00FFAA ctermfg=NONE ctermbg=49   cterm=NONE
hi WildMenu         guifg=#0A0010 guibg=#00E5FF ctermfg=233 ctermbg=45   cterm=bold
hi Folded           guifg=#00E5FF guibg=#15071F ctermfg=45  ctermbg=233  cterm=NONE
hi FoldColumn       guifg=#00E5FF guibg=NONE    ctermfg=45  ctermbg=NONE  cterm=NONE
hi MatchParen       guifg=#FFEA00 guibg=NONE    ctermfg=226 ctermbg=NONE  cterm=bold,underline
hi Search           guifg=#0A0010 guibg=#E040FB ctermfg=233 ctermbg=177  cterm=bold
hi IncSearch        guifg=#0A0010 guibg=#00FFAA ctermfg=233 ctermbg=49   cterm=bold
hi Cursor           guifg=#0A0010 guibg=#00FFAA ctermfg=233 ctermbg=49   cterm=NONE

" ============================================
" Syntax Highlighting
" ============================================
hi Comment          guifg=#6A1B9A guibg=NONE ctermfg=54  cterm=italic
hi Constant         guifg=#00E5FF guibg=NONE ctermfg=45  cterm=NONE
hi String           guifg=#FFEA00 guibg=NONE ctermfg=226 cterm=NONE
hi Character        guifg=#FFEA00 guibg=NONE ctermfg=226 cterm=NONE
hi Number           guifg=#69F0AE guibg=NONE ctermfg=84  cterm=NONE
hi Boolean          guifg=#69F0AE guibg=NONE ctermfg=84  cterm=NONE
hi Float            guifg=#69F0AE guibg=NONE ctermfg=84  cterm=NONE
hi Identifier       guifg=#FF80FF guibg=NONE ctermfg=213 cterm=NONE
hi Function         guifg=#E040FB guibg=NONE ctermfg=177 cterm=bold
hi Statement        guifg=#00E5FF guibg=NONE ctermfg=45  cterm=bold
hi Conditional      guifg=#00E5FF guibg=NONE ctermfg=45  cterm=bold
hi Repeat           guifg=#00E5FF guibg=NONE ctermfg=45  cterm=bold
hi Label            guifg=#00FFAA guibg=NONE ctermfg=49  cterm=NONE
hi Operator         guifg=#FF80FF guibg=NONE ctermfg=213 cterm=NONE
hi Keyword          guifg=#E040FB guibg=NONE ctermfg=177 cterm=bold
hi Exception        guifg=#FF1744 guibg=NONE ctermfg=197 cterm=bold
hi PreProc          guifg=#00FFAA guibg=NONE ctermfg=49  cterm=NONE
hi Include          guifg=#00FFAA guibg=NONE ctermfg=49  cterm=NONE
hi Define           guifg=#00FFAA guibg=NONE ctermfg=49  cterm=NONE
hi Macro            guifg=#00FFAA guibg=NONE ctermfg=49  cterm=NONE
hi PreCondit        guifg=#00FFAA guibg=NONE ctermfg=49  cterm=NONE
hi Type             guifg=#00B0FF guibg=NONE ctermfg=39  cterm=NONE
hi StorageClass     guifg=#00B0FF guibg=NONE ctermfg=39  cterm=NONE
hi Structure        guifg=#00B0FF guibg=NONE ctermfg=39  cterm=NONE
hi Typedef          guifg=#00B0FF guibg=NONE ctermfg=39  cterm=NONE
hi Special          guifg=#FF80FF guibg=NONE ctermfg=213 cterm=NONE
hi SpecialChar      guifg=#FF80FF guibg=NONE ctermfg=213 cterm=NONE
hi Tag              guifg=#00E5FF guibg=NONE ctermfg=45  cterm=NONE
hi Delimiter        guifg=#F5E8FF guibg=NONE ctermfg=255 cterm=NONE
hi SpecialComment   guifg=#B388FF guibg=NONE ctermfg=141 cterm=bold,italic
hi Debug            guifg=#FF1744 guibg=NONE ctermfg=197 cterm=NONE
hi Underlined       guifg=#00E5FF guibg=NONE ctermfg=45  cterm=underline
hi Error            guifg=#F5E8FF guibg=#FF1744 ctermfg=255 ctermbg=197 cterm=bold
hi Todo             guifg=#0A0010 guibg=#FFEA00 ctermfg=233 ctermbg=226 cterm=bold

" ============================================
" Diff
" ============================================
hi DiffAdd          guifg=#0A0010 guibg=#00FFAA ctermfg=233 ctermbg=49  cterm=NONE
hi DiffChange       guifg=#0A0010 guibg=#00B0FF ctermfg=233 ctermbg=39  cterm=NONE
hi DiffDelete       guifg=#F5E8FF guibg=#FF1744 ctermfg=255 ctermbg=197 cterm=NONE
hi DiffText         guifg=#0A0010 guibg=#E040FB ctermfg=233 ctermbg=177 cterm=bold

" ============================================
" Spelling
" ============================================
hi SpellBad         guifg=#FF1744 guibg=NONE ctermfg=197 cterm=undercurl
hi SpellCap         guifg=#FFEA00 guibg=NONE ctermfg=226 cterm=undercurl
hi SpellLocal       guifg=#00E5FF guibg=NONE ctermfg=45  cterm=undercurl
hi SpellRare        guifg=#FF80FF guibg=NONE ctermfg=213 cterm=undercurl

" ============================================
" Messages
" ============================================
hi ErrorMsg         guifg=#F5E8FF guibg=#FF1744 ctermfg=255 ctermbg=197 cterm=bold
hi WarningMsg       guifg=#FFEA00 guibg=NONE ctermfg=226 cterm=bold
hi MoreMsg          guifg=#00FFAA guibg=NONE ctermfg=49  cterm=bold
hi ModeMsg          guifg=#E040FB guibg=NONE ctermfg=177 cterm=bold
hi Question         guifg=#00E5FF guibg=NONE ctermfg=45  cterm=bold
hi Directory        guifg=#00B0FF guibg=NONE ctermfg=39  cterm=bold

" ============================================
" Neovim specific
" ============================================
if has('nvim')
    hi NormalFloat      guifg=#F5E8FF guibg=#15071F ctermfg=255 ctermbg=233 cterm=NONE
    hi FloatBorder      guifg=#E040FB guibg=#15071F ctermfg=177 ctermbg=233 cterm=NONE
    hi DiagnosticError  guifg=#FF1744 guibg=NONE ctermfg=197 cterm=NONE
    hi DiagnosticWarn   guifg=#FFEA00 guibg=NONE ctermfg=226 cterm=NONE
    hi DiagnosticInfo   guifg=#00E5FF guibg=NONE ctermfg=45  cterm=NONE
    hi DiagnosticHint   guifg=#00FFAA guibg=NONE ctermfg=49  cterm=NONE
endif
