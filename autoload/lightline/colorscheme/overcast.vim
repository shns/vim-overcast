let s:save_cpo = &cpo
set cpo&vim

function! s:build_palette() abort
  let s:palette = overcast#palette()

  let p = {
        \ 'normal':   {},
        \ 'inactive': {},
        \ 'insert':   {},
        \ 'replace':  {},
        \ 'visual':   {},
        \ 'tabline':  {}
        \ }

  let col_base     = [s:palette.gray800.rgb, s:palette.gray300.rgb, s:palette.gray800.cterm, s:palette.gray300.cterm]
  let col_edge     = [s:palette.gray050.rgb, s:palette.gray900.rgb, s:palette.gray050.cterm, s:palette.gray900.cterm]
  let col_gradient = [s:palette.gray050.rgb, s:palette.gray700.rgb, s:palette.gray050.cterm, s:palette.gray700.cterm]
  let col_nc       = [s:palette.gray800.rgb, s:palette.gray300.rgb, s:palette.gray800.cterm, s:palette.gray300.cterm]
  let col_tabfill  = [s:palette.gray800.rgb, s:palette.gray300.rgb, s:palette.gray800.cterm, s:palette.gray300.cterm]
  let col_normal   = [s:palette.gray050.rgb, s:palette.gray900.rgb, s:palette.gray050.cterm, s:palette.gray900.cterm]
  let col_error    = [s:palette.lightred.rgb, s:palette.darkred.rgb, s:palette.lightred.cterm, s:palette.darkred.cterm]
  let col_warning  = [s:palette.lightyellow.rgb, s:palette.darkyellow, s:palette.lightyellow.cterm, s:palette.darkyellow.cterm]
  let col_insert   = [s:palette.gray050.rgb, s:palette.gray900.rgb, s:palette.gray050.cterm, s:palette.gray900.cterm]
  let col_replace  = [s:palette.gray050.rgb, s:palette.gray900.rgb, s:palette.gray050.cterm, s:palette.gray900.cterm]
  let col_visual   = [s:palette.gray050.rgb, s:palette.gray900.rgb, s:palette.gray050.cterm, s:palette.gray900.cterm]
  let col_tabsel   = [s:palette.gray050.rgb, s:palette.gray900.rgb, s:palette.gray050.cterm, s:palette.gray900.cterm]

  let p.normal.middle = [
        \ col_base]
  let p.normal.left = [
        \ col_normal,
        \ col_gradient]
  let p.normal.right = [
        \ col_edge,
        \ col_gradient]
  let p.normal.error = [
        \ col_error]
  let p.normal.warning = [
        \ col_warning]

  let p.insert.left = [
        \ col_insert,
        \ col_gradient]
  let p.replace.left = [
        \ col_replace,
        \ col_gradient]
  let p.visual.left = [
        \ col_visual,
        \ col_gradient]

  let p.inactive.middle = [
        \ col_nc]
  let p.inactive.left = [
        \ col_nc,
        \ col_nc]
  let p.inactive.right = [
        \ col_nc,
        \ col_nc]

  let p.tabline.middle = [
        \ col_tabfill]
  let p.tabline.left = [
        \ col_tabfill]
  let p.tabline.tabsel = [
        \ col_tabsel]

  let p.tabline.right = copy(p.normal.right)

  return p
endfunction

let g:lightline#colorscheme#overcast#palette = s:build_palette()

let &cpo = s:save_cpo
unlet s:save_cpo

" vim: expandtab: ts=2: sw=2: sts=2 :
