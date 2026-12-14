MRuby::Build.new do |conf|
  conf.toolchain ENV.fetch('MRUBY_TOOLCHAIN', 'gcc').to_sym

  conf.enable_test

  conf.gembox              'stdlib'
  conf.gembox              'metaprog'

  conf.gem :core        => 'mruby-pack'
  conf.gem :core        => 'mruby-sprintf'
  conf.gem :core        => 'mruby-random'
  conf.gem :core        => 'mruby-struct'
  conf.gem :core        => 'mruby-bin-mrbc'

  conf.cc.flags         = '-fpic'

  latest_stable_version = `git tag`.scan(/4.\d.\d/).last

  conf.install_prefix   = ENV['PREFIX'] || "#{ENV['HOME']}/.local"
  contents              = %Q[prefix=#{conf.install_prefix}
exec_prefix=${prefix}
includedir=${prefix}/include/PlatformNDK
libdir=${exec_prefix}/lib

Name: platform-mruby
Description: A configuration of mruby for PlatformNDK.
Version: #{latest_stable_version}
Cflags: -I${includedir}
Libs: -L${libdir} -lplatform-mruby -lm]
  pc_filename           = 'platform-mruby.pc'

  File.write(pc_filename, contents)
end
