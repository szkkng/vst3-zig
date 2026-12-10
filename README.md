# vst3-zig

Zig bindings for the [VST 3](https://github.com/steinbergmedia/vst3_pluginterfaces) audio plugin API.

Based on VST SDK 3.8.1.

Not included:

- `iwaylandframe.h` (not finalized yet)
- Test interfaces
- `base` interfaces unused by `gui` and `vst`
- C++ helper code

## Setup

Requires Zig 0.18.0-dev.

Add vst3-zig as a dependency:

```bash
zig fetch --save git+https://github.com/szkkng/vst3-zig
```

Import the `vst3_zig` module in your `build.zig`:

```zig
const vst3 = b.dependency("vst3_zig", .{});
your_module.addImport("vst3", vst3.module("vst3_zig"));
```

## Usage

See the minimal gain example: [hello-vst3-zig](https://github.com/szkkng/hello-vst3-zig)

## License

MIT.
