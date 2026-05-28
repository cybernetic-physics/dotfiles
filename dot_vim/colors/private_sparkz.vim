" ============================================
"   SPARKZ - Vim Colorscheme
"   GB10 / DGX-Spark Electric Storm
"   Matches dot_config/shell/themes/sparkz.{bash,zsh}
" ============================================

set background=dark
highlight clear

if exists("syntax_on")
    syntax reset
endif

let g:colors_name = "sparkz"

" ============================================
" Sparkz Color Palette
" ============================================
" Bolt core (yellow):    #FFE600 / 226
" Inner glow (gold):     #FFCC00 / 220
" Arc edge (orange):     #FF8700 / 208
" Electric flicker (cyan): #00FFFF / 51
" Storm cloud (blue):    #1FA8FF / 39
" Flash (white):         #EEEEEE / 255
" Storm BG (deep navy):  #0B1020 / 233
" Storm mid:             #1B2A4A / 235
" Dim grey:              #5F5F5F / 239

" ============================================
" UI Elements
" ============================================
hi Normal           ctermfg=255     ctermbg=NONE    cterm=NONE
hi NonText          ctermfg=235     ctermbg=NONE    cterm=NONE
hi EndOfBuffer      ctermfg=235     ctermbg=NONE    cterm=NONE
hi LineNr           ctermfg=39      ctermbg=NONE    cterm=NONE
hi CursorLineNr     ctermfg=226     ctermbg=NONE    cterm=bold
hi CursorLine       ctermfg=NONE    ctermbg=233     cterm=NONE
hi CursorColumn     ctermfg=NONE    ctermbg=233     cterm=NONE
hi ColorColumn      ctermfg=NONE    ctermbg=233     cterm=NONE
hi SignColumn       ctermfg=51      ctermbg=NONE    cterm=NONE
hi VertSplit        ctermfg=39      ctermbg=NONE    cterm=NONE
hi StatusLine       ctermfg=233     ctermbg=226     cterm=bold
hi StatusLineNC     ctermfg=255     ctermbg=235     cterm=NONE
hi TabLine          ctermfg=255     ctermbg=235     cterm=NONE
hi TabLineFill      ctermfg=NONE    ctermbg=235     cterm=NONE
hi TabLineSel       ctermfg=233     ctermbg=226     cterm=bold
hi Title            ctermfg=226     ctermbg=NONE    cterm=bold
hi Visual           ctermfg=NONE    ctermbg=235     cterm=NONE
hi VisualNOS        ctermfg=NONE    ctermbg=235     cterm=NONE
hi Pmenu            ctermfg=255     ctermbg=235     cterm=NONE
hi PmenuSel         ctermfg=233     ctermbg=226     cterm=bold
hi PmenuSbar        ctermfg=NONE    ctermbg=39      cterm=NONE
hi PmenuThumb       ctermfg=NONE    ctermbg=51      cterm=NONE
hi WildMenu         ctermfg=233     ctermbg=51      cterm=bold
hi Folded           ctermfg=51      ctermbg=233     cterm=NONE
hi FoldColumn       ctermfg=51      ctermbg=NONE    cterm=NONE
hi MatchParen       ctermfg=226     ctermbg=NONE    cterm=bold,underline
hi Search           ctermfg=233     ctermbg=226     cterm=bold
hi IncSearch        ctermfg=233     ctermbg=51      cterm=bold

" ============================================
" Syntax Highlighting
" ============================================
hi Comment          ctermfg=39      ctermbg=NONE    cterm=italic
hi Constant         ctermfg=51      ctermbg=NONE    cterm=NONE
hi String           ctermfg=220     ctermbg=NONE    cterm=NONE
hi Character        ctermfg=220     ctermbg=NONE    cterm=NONE
hi Number           ctermfg=208     ctermbg=NONE    cterm=NONE
hi Boolean          ctermfg=208     ctermbg=NONE    cterm=NONE
hi Float            ctermfg=208     ctermbg=NONE    cterm=NONE
hi Identifier       ctermfg=255     ctermbg=NONE    cterm=NONE
hi Function         ctermfg=226     ctermbg=NONE    cterm=bold
hi Statement        ctermfg=51      ctermbg=NONE    cterm=bold
hi Conditional      ctermfg=51      ctermbg=NONE    cterm=bold
hi Repeat           ctermfg=51      ctermbg=NONE    cterm=bold
hi Label            ctermfg=51      ctermbg=NONE    cterm=NONE
hi Operator         ctermfg=208     ctermbg=NONE    cterm=NONE
hi Keyword          ctermfg=226     ctermbg=NONE    cterm=bold
hi Exception        ctermfg=208     ctermbg=NONE    cterm=bold
hi PreProc          ctermfg=51      ctermbg=NONE    cterm=NONE
hi Include          ctermfg=51      ctermbg=NONE    cterm=NONE
hi Define           ctermfg=51      ctermbg=NONE    cterm=NONE
hi Macro            ctermfg=51      ctermbg=NONE    cterm=NONE
hi PreCondit        ctermfg=51      ctermbg=NONE    cterm=NONE
hi Type             ctermfg=220     ctermbg=NONE    cterm=NONE
hi StorageClass     ctermfg=220     ctermbg=NONE    cterm=NONE
hi Structure        ctermfg=220     ctermbg=NONE    cterm=NONE
hi Typedef          ctermfg=220     ctermbg=NONE    cterm=NONE
hi Special          ctermfg=208     ctermbg=NONE    cterm=NONE
hi SpecialChar      ctermfg=208     ctermbg=NONE    cterm=NONE
hi Tag              ctermfg=51      ctermbg=NONE    cterm=NONE
hi Delimiter        ctermfg=255     ctermbg=NONE    cterm=NONE
hi SpecialComment   ctermfg=39      ctermbg=NONE    cterm=bold,italic
hi Debug            ctermfg=208     ctermbg=NONE    cterm=NONE
hi Underlined       ctermfg=51      ctermbg=NONE    cterm=underline
hi Error            ctermfg=255     ctermbg=208     cterm=bold
hi Todo             ctermfg=233     ctermbg=226     cterm=bold

" ============================================
" Diff
" ============================================
hi DiffAdd          ctermfg=233     ctermbg=22      cterm=NONE
hi DiffChange       ctermfg=233     ctermbg=39      cterm=NONE
hi DiffDelete       ctermfg=255     ctermbg=124     cterm=NONE
hi DiffText         ctermfg=233     ctermbg=226     cterm=bold

" ============================================
" Spelling
" ============================================
hi SpellBad         ctermfg=208     ctermbg=NONE    cterm=undercurl
hi SpellCap         ctermfg=226     ctermbg=NONE    cterm=undercurl
hi SpellLocal       ctermfg=51      ctermbg=NONE    cterm=undercurl
hi SpellRare        ctermfg=220     ctermbg=NONE    cterm=undercurl

" ============================================
" Messages
" ============================================
hi ErrorMsg         ctermfg=255     ctermbg=208     cterm=bold
hi WarningMsg       ctermfg=220     ctermbg=NONE    cterm=bold
hi MoreMsg          ctermfg=51      ctermbg=NONE    cterm=bold
hi ModeMsg          ctermfg=226     ctermbg=NONE    cterm=bold
hi Question         ctermfg=51      ctermbg=NONE    cterm=bold
hi Directory        ctermfg=39      ctermbg=NONE    cterm=bold

" ============================================
" Neovim specific
" ============================================
if has('nvim')
    hi NormalFloat      ctermfg=255     ctermbg=233     cterm=NONE
    hi FloatBorder      ctermfg=51      ctermbg=233     cterm=NONE
    hi DiagnosticError  ctermfg=208     ctermbg=NONE    cterm=NONE
    hi DiagnosticWarn   ctermfg=220     ctermbg=NONE    cterm=NONE
    hi DiagnosticInfo   ctermfg=51      ctermbg=NONE    cterm=NONE
    hi DiagnosticHint   ctermfg=39      ctermbg=NONE    cterm=NONE
endif
