module DEBUGGER__
  class Session
    ALIASES = {
      'n' => 'next',
      's' => 'step',
      'f' => 'exit!',
      'c' => 'continue'
    }.freeze

    alias __orig_process_command process_command

    def process_command(line)
      # 完全一致だけ置換（"n 3" みたいな引数付きにも対応）
      cmd, *rest = line.to_s.split(/\s+/, 2)
      aliased = ALIASES[cmd] || cmd
      __orig_process_command([aliased, *rest].compact.join(' '))
    end
  end
end
