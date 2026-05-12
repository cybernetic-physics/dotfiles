" ============================================
"   FRIEZA - Vim Colorscheme
"   Emperor of the Universe Theme
"   Dragon Ball Z Inspired
" ============================================

set background=dark
highlight clear

if exists("syntax_on")
    syntax reset
endif

let g:colors_name = "frieza"

" ============================================
" Frieza Color Palette
" ============================================
" Russian Violet (darkest):  #381A4C / 54
" Eminence (dark purple):    #633183 / 93
" Amethyst (purple):         #9A67BD / 135
" Pink:                      #FF79C6 / 213
" Magenta:                   #FF00FF / 201
" White:                     #EFF8F3 / 255
" Light Pink:                #FFAFD7 / 218
" Golden Frieza:             #FFD700 / 220

" ============================================
" UI Elements
" ============================================
hi Normal           ctermfg=255     ctermbg=NONE    cterm=NONE
hi NonText          ctermfg=54      ctermbg=NONE    cterm=NONE
hi EndOfBuffer      ctermfg=54      ctermbg=NONE    cterm=NONE
hi LineNr           ctermfg=93      ctermbg=NONE    cterm=NONE
hi CursorLineNr     ctermfg=213     ctermbg=NONE    cterm=bold
hi CursorLine       ctermfg=NONE    ctermbg=234     cterm=NONE
hi CursorColumn     ctermfg=NONE    ctermbg=234     cterm=NONE
hi ColorColumn      ctermfg=NONE    ctermbg=234     cterm=NONE
hi SignColumn       ctermfg=135     ctermbg=NONE    cterm=NONE
hi VertSplit        ctermfg=93      ctermbg=NONE    cterm=NONE
hi StatusLine       ctermfg=255     ctermbg=93      cterm=bold
hi StatusLineNC     ctermfg=146     ctermbg=54      cterm=NONE
hi TabLine          ctermfg=146     ctermbg=54      cterm=NONE
hi TabLineFill      ctermfg=NONE    ctermbg=54      cterm=NONE
hi TabLineSel       ctermfg=255     ctermbg=135     cterm=bold
hi Title            ctermfg=213     ctermbg=NONE    cterm=bold
hi Visual           ctermfg=NONE    ctermbg=93      cterm=NONE
hi VisualNOS        ctermfg=NONE    ctermbg=93      cterm=NONE
hi Pmenu            ctermfg=255     ctermbg=54      cterm=NONE
hi PmenuSel         ctermfg=54      ctermbg=213     cterm=bold
hi PmenuSbar        ctermfg=NONE    ctermbg=93      cterm=NONE
hi PmenuThumb       ctermfg=NONE    ctermbg=135     cterm=NONE
hi WildMenu         ctermfg=54      ctermbg=213     cterm=bold
hi Folded           ctermfg=135     ctermbg=234     cterm=NONE
hi FoldColumn       ctermfg=135     ctermbg=NONE    cterm=NONE
hi MatchParen       ctermfg=220     ctermbg=NONE    cterm=bold,underline
hi Search           ctermfg=54      ctermbg=220     cterm=bold
hi IncSearch        ctermfg=54      ctermbg=213     cterm=bold

" ============================================
" Syntax Highlighting
" ============================================
hi Comment          ctermfg=93      ctermbg=NONE    cterm=italic
hi Constant         ctermfg=213     ctermbg=NONE    cterm=NONE
hi String           ctermfg=218     ctermbg=NONE    cterm=NONE
hi Character        ctermfg=218     ctermbg=NONE    cterm=NONE
hi Number           ctermfg=201     ctermbg=NONE    cterm=NONE
hi Boolean          ctermfg=201     ctermbg=NONE    cterm=NONE
hi Float            ctermfg=201     ctermbg=NONE    cterm=NONE
hi Identifier       ctermfg=255     ctermbg=NONE    cterm=NONE
hi Function         ctermfg=135     ctermbg=NONE    cterm=bold
hi Statement        ctermfg=213     ctermbg=NONE    cterm=bold
hi Conditional      ctermfg=213     ctermbg=NONE    cterm=bold
hi Repeat           ctermfg=213     ctermbg=NONE    cterm=bold
hi Label            ctermfg=213     ctermbg=NONE    cterm=NONE
hi Operator         ctermfg=201     ctermbg=NONE    cterm=NONE
hi Keyword          ctermfg=213     ctermbg=NONE    cterm=bold
hi Exception        ctermfg=201     ctermbg=NONE    cterm=bold
hi PreProc          ctermfg=135     ctermbg=NONE    cterm=NONE
hi Include          ctermfg=135     ctermbg=NONE    cterm=NONE
hi Define           ctermfg=135     ctermbg=NONE    cterm=NONE
hi Macro            ctermfg=135     ctermbg=NONE    cterm=NONE
hi PreCondit        ctermfg=135     ctermbg=NONE    cterm=NONE
hi Type             ctermfg=220     ctermbg=NONE    cterm=NONE
hi StorageClass     ctermfg=220     ctermbg=NONE    cterm=NONE
hi Structure        ctermfg=220     ctermbg=NONE    cterm=NONE
hi Typedef          ctermfg=220     ctermbg=NONE    cterm=NONE
hi Special          ctermfg=201     ctermbg=NONE    cterm=NONE
hi SpecialChar      ctermfg=201     ctermbg=NONE    cterm=NONE
hi Tag              ctermfg=213     ctermbg=NONE    cterm=NONE
hi Delimiter        ctermfg=255     ctermbg=NONE    cterm=NONE
hi SpecialComment   ctermfg=93      ctermbg=NONE    cterm=bold,italic
hi Debug            ctermfg=201     ctermbg=NONE    cterm=NONE
hi Underlined       ctermfg=135     ctermbg=NONE    cterm=underline
hi Error            ctermfg=255     ctermbg=201     cterm=bold
hi Todo             ctermfg=54      ctermbg=220     cterm=bold

" ============================================
" Diff
" ============================================
hi DiffAdd          ctermfg=255     ctermbg=22      cterm=NONE
hi DiffChange       ctermfg=255     ctermbg=93      cterm=NONE
hi DiffDelete       ctermfg=255     ctermbg=124     cterm=NONE
hi DiffText         ctermfg=255     ctermbg=201     cterm=bold

" ============================================
" Spelling
" ============================================
hi SpellBad         ctermfg=201     ctermbg=NONE    cterm=undercurl
hi SpellCap         ctermfg=220     ctermbg=NONE    cterm=undercurl
hi SpellLocal       ctermfg=135     ctermbg=NONE    cterm=undercurl
hi SpellRare        ctermfg=213     ctermbg=NONE    cterm=undercurl

" ============================================
" Messages
" ============================================
hi ErrorMsg         ctermfg=255     ctermbg=201     cterm=bold
hi WarningMsg       ctermfg=220     ctermbg=NONE    cterm=bold
hi MoreMsg          ctermfg=135     ctermbg=NONE    cterm=bold
hi ModeMsg          ctermfg=213     ctermbg=NONE    cterm=bold
hi Question         ctermfg=135     ctermbg=NONE    cterm=bold
hi Directory        ctermfg=135     ctermbg=NONE    cterm=bold

" ============================================
" Neovim specific
" ============================================
if has('nvim')
    hi NormalFloat      ctermfg=255     ctermbg=234     cterm=NONE
    hi FloatBorder      ctermfg=135     ctermbg=234     cterm=NONE
    hi DiagnosticError  ctermfg=201     ctermbg=NONE    cterm=NONE
    hi DiagnosticWarn   ctermfg=220     ctermbg=NONE    cterm=NONE
    hi DiagnosticInfo   ctermfg=135     ctermbg=NONE    cterm=NONE
    hi DiagnosticHint   ctermfg=213     ctermbg=NONE    cterm=NONE
endif
