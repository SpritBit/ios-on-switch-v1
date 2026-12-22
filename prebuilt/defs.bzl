def _prebuilt_dir_impl(ctx):
    out = ctx.actions.declare_directory(ctx.label.name)
    ctx.actions.run_shell(
        inputs = ctx.files.srcs,
        outputs = [out],
        command = 'cp -R prebuilt/boot/. "$1"',
        arguments = [out.path],
    )
    return [DefaultInfo(files = depset([out]))]

prebuilt_dir = rule(
    implementation = _prebuilt_dir_impl,
    attrs = {"srcs": attr.label_list(allow_files = True)},
)
