vim9script

# go_package.vim - Go バッファのパッケージ名を非同期に取得してキャッシュする
#
# 公開 API:
#   Name(): string
#       カレントバッファのパッケージ名を返す。未取得なら取得ジョブを起動して
#       '' を返し、取得完了時にステータスラインを再描画する。
#   Refresh(bufnr: number)
#       取得ジョブを起動し直す (保存時に呼ぶ想定)。キャッシュは新しい結果が
#       届くまで残すので、表示が一瞬消えることはない。
#
# 取得結果は b:go_package に保存する。取得に失敗した場合も '' を保存し、
# 再描画のたびにジョブが起動されないようにする。
# 同じバッファで複数のジョブが走った場合は、最後に起動したものの結果だけを採用する。

var generation: dict<number> = {}
var counter = 0

export def Name(): string
    if &filetype !=# 'go'
        return ''
    endif
    if !exists('b:go_package') && !generation->has_key(bufnr())
        Fetch(bufnr())
    endif
    return get(b:, 'go_package', '')
enddef

export def Refresh(bufnr: number)
    Fetch(bufnr)
enddef

def Fetch(bufnr: number)
    const dir = fnamemodify(bufname(bufnr), ':p:h')
    if !isdirectory(dir)
        setbufvar(bufnr, 'go_package', '')
        return
    endif
    counter += 1
    const gen = counter
    generation[bufnr] = gen

    var out: list<string> = []
    job_start(['go', 'list', '-f', '{{.Name}}', '.'], {
        cwd: dir,
        in_io: 'null',
        err_io: 'null',
        out_cb: (_, msg) => {
            out->add(msg)
        },
        close_cb: (_) => {
            if generation->get(bufnr, 0) != gen
                return
            endif
            generation->remove(bufnr)
            if bufexists(bufnr)
                setbufvar(bufnr, 'go_package', out->get(0, '')->trim())
                redrawstatus!
            endif
        },
    })
enddef
