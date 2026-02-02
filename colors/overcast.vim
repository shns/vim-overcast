if !has('gui_running') && &t_Co < 256
  finish
endif

set background=light
hi clear
if exists('syntax_on')
  syntax reset
endif

let g:colors_name = 'overcast'

let s:palette = overcast#palette()

function! s:hi(group, params)
  let keyargs = ''
  if has_key(a:params, 'fg')
    let p = a:params['fg']
    let keyargs ..= $' ctermfg={p.cterm} guifg={p.rgb}'
  endif

  if has_key(a:params, 'bg')
    let p = a:params['bg']
    let keyargs ..= $' ctermbg={p.cterm} guibg={p.rgb}'
  endif

  if has_key(a:params, 'attrs')
    let attr = a:params['attrs']
    let keyargs ..= $' cterm={attr} gui={attr}'
  endif

  if has_key(a:params, 'decor-color')
    let p = a:params['decor-color']
    let keyargs ..= $' ctermul={p.cterm} guisp={p.rgb}'
  endif

  execute 'highlight ' .. a:group .. keyargs
endfunction

call s:hi('Normal', { 'fg': s:palette.gray900, 'bg': s:palette.gray400, })

call s:hi('Cursor', { 'fg': s:palette.gray050, 'bg': s:palette.gray800, })
call s:hi('CursorLine', { 'fg': s:palette.none, 'bg': s:palette.none, 'attrs': 'underline', })
call s:hi('CursorColumn', { 'fg': s:palette.none, 'bg': s:palette.gray300, })

call s:hi('ColorColumn', { 'fg': s:palette.none, 'bg': s:palette.gray300, })
call s:hi('NonText', { 'fg': s:palette.gray700, 'bg': s:palette.none, })
call s:hi('Search', { 'fg': s:palette.gray400, 'bg': s:palette.gray800, })

call s:hi('Comment', { 'fg': s:palette.gray600, 'bg': s:palette.none, })
call s:hi('Constant', { 'fg': s:palette.gray050, 'bg': s:palette.none, })
call s:hi('Statement', { 'fg': s:palette.gray900, 'bg': s:palette.none, 'attrs': 'bold', })
call s:hi('Identifier', { 'fg': s:palette.gray900, 'bg': s:palette.none, })
call s:hi('PreProc', { 'fg': s:palette.gray900, 'bg': s:palette.none, })
call s:hi('Type', { 'fg': s:palette.gray900, 'bg': s:palette.none, 'attrs': 'bold', })
call s:hi('Special', { 'fg': s:palette.gray900, 'bg': s:palette.none, })
call s:hi('Underlined', { 'fg': s:palette.gray900, 'bg': s:palette.none, 'attrs': 'underline', })
call s:hi('Todo', { 'fg': s:palette.white, 'bg': s:palette.none, 'attrs': 'bold', })
call s:hi('Title', { 'fg': s:palette.gray900, 'bg': s:palette.none, 'attrs': 'bold', })

call s:hi('Error', { 'fg': s:palette.white, 'bg': s:palette.darkred, 'attrs': 'bold', })
call s:hi('ErrorMsg', { 'fg': s:palette.darkred, 'bg': s:palette.none, })
call s:hi('WarningMsg', { 'fg': s:palette.darkyellow, 'bg': s:palette.none, })
call s:hi('MoreMsg', { 'fg': s:palette.gray050, 'bg': s:palette.none, })
call s:hi('Question', { 'fg': s:palette.gray050, 'bg': s:palette.none, })

call s:hi('Directory', { 'fg': s:palette.white, 'bg': s:palette.none, })

call s:hi('Folded', { 'fg': s:palette.gray900, 'bg': s:palette.gray300, })
call s:hi('FoldColumn', { 'fg': s:palette.gray900, 'bg': s:palette.gray300, })

call s:hi('Pmenu', { 'fg': s:palette.gray900, 'bg': s:palette.gray200, })
call s:hi('PmenuSbar', { 'fg': s:palette.none, 'bg': s:palette.gray500, })
call s:hi('PmenuSel', { 'fg': s:palette.gray200, 'bg': s:palette.gray900, })
call s:hi('PmenuThumb', { 'fg': s:palette.none, 'bg': s:palette.gray700, })

call s:hi('DiffAdd', { 'fg': s:palette.none, 'bg': s:palette.diffadd, 'attrs': 'bold', })
call s:hi('DiffDelete', { 'fg': s:palette.diffdelete, 'bg': s:palette.diffdelete, 'attrs': 'bold', })
call s:hi('DiffChange', { 'fg': s:palette.none, 'bg': s:palette.diffchange, 'attrs': 'bold', })
call s:hi('DiffText', { 'fg': s:palette.none, 'bg': s:palette.difftext, })

call s:hi('Added', { 'fg': s:palette.none, 'bg': s:palette.diffadd, })
call s:hi('Removed', { 'fg': s:palette.none, 'bg': s:palette.diffdelete, })
call s:hi('Changed', { 'fg': s:palette.none, 'bg': s:palette.diffchange, })

call s:hi('TabLine', { 'fg': s:palette.gray900, 'bg': s:palette.gray300, })
call s:hi('TabLineFill', { 'fg': s:palette.gray900, 'bg': s:palette.gray300, })
call s:hi('TabLineSel', { 'fg': s:palette.gray400, 'bg': s:palette.gray900, })

call s:hi('Visual', { 'fg': s:palette.gray900, 'bg': s:palette.gray300, })
call s:hi('VisualNOS', { 'fg': s:palette.gray900, 'bg': s:palette.gray300, })

call s:hi('MatchParen', { 'fg': s:palette.gray900, 'bg': s:palette.gray500, })

call s:hi('SpecialKey', { 'fg': s:palette.gray700, 'bg': s:palette.none, })

call s:hi('StatusLine', { 'fg': s:palette.gray900, 'bg': s:palette.gray500, })
call s:hi('StatusLineNC', { 'fg': s:palette.gray900, 'bg': s:palette.gray500, })
call s:hi('StatusLineTerm', { 'fg': s:palette.gray900, 'bg': s:palette.gray500, })
call s:hi('StatusLineTermNC', { 'fg': s:palette.gray900, 'bg': s:palette.gray500, })
call s:hi('WildMenu', { 'fg': s:palette.gray050, 'bg': s:palette.gray900, })

call s:hi('SpellBad', { 'fg': s:palette.none, 'bg': s:palette.none, 'attrs': 'undercurl', 'decor-color': s:palette.lightred, })
call s:hi('SpellCap', { 'fg': s:palette.none, 'bg': s:palette.none, 'attrs': 'undercurl', 'decor-color': s:palette.lightblue, })
call s:hi('SpellLocal', { 'fg': s:palette.none, 'bg': s:palette.none, 'attrs': 'undercurl', 'decor-color': s:palette.lightcyan, })
call s:hi('SpellRare', { 'fg': s:palette.none, 'bg': s:palette.none, 'attrs': 'undercurl', 'decor-color': s:palette.lightpurple, })

call s:hi('LineNr', { 'fg': s:palette.gray700, 'bg': s:palette.gray400, })
call s:hi('CursorLineNr', { 'fg': s:palette.gray800, 'bg': s:palette.gray400, 'attrs': 'bold,underline', })

let g:terminal_ansi_colors = [
      \ s:palette.darkblack.rgb,
      \ s:palette.darkred.rgb,
      \ s:palette.darkgreen.rgb,
      \ s:palette.darkyellow.rgb,
      \ s:palette.darkblue.rgb,
      \ s:palette.darkpurple.rgb,
      \ s:palette.darkcyan.rgb,
      \ s:palette.darkwhite.rgb,
      \ s:palette.lightblack.rgb,
      \ s:palette.lightred.rgb,
      \ s:palette.lightgreen.rgb,
      \ s:palette.lightyellow.rgb,
      \ s:palette.lightblue.rgb,
      \ s:palette.lightpurple.rgb,
      \ s:palette.lightcyan.rgb,
      \ s:palette.lightwhite.rgb
      \ ]

" vim: expandtab: ts=2: sw=2: sts=2 :
