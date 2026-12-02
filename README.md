This project pins a clean specific version of cacheable, `2.5.0`.

`2.5.1` was compromised but has been yanked.

See https://github.com/jaredwray/cacheable/issues/1692

The problem: a dependency on cacheable `^2.5.0` is flagged as a risk by security tools, because it's upgradable to `2.5.1` (even though `2.5.1` was yanked -- the security tools may not know or choose to ignore this information).


In this project, the Shai-Hulid-2.0-Detector tool is used for the scan: https://github.com/gensecaihq/Shai-Hulud-2.0-Detector.git


This tool has correctly flagged cacheable [2.5.1](https://github.com/gensecaihq/Shai-Hulud-2.0-Detector/blob/v2.2.0/compromised-packages.json#L8282) as vulnerable.

It doesn't take into the account that `2.5.1` was yanked.

If it encounters a dependency like `"^2.5.0"`, it flags a warning, as this could be upgradeable to the vulnerable `2.5.1`.

Pinning the specific version `2.5.0` doesn't remove the warning. Even pinning it in overrides doesn't resolve the warning. See the [package.json](package.json) dependencies.

Steps to reproduce:
* `npm install`
* `./security_scan.sh`

Result:

A critical warning is raised:
```json
[
    {
        "package":"@cacheable/utils",
        "version":"^2.5.0",
        "affected":true,
        "severity":"critical",
        "isDirect":true,
        "location":"/path/to/project/node_modules/@cacheable/memory/package.json"
    },
    {
        "package":"@cacheable/memory",
        "version":"^2.2.0",
        "affected":true,
        "severity":"critical",
        "isDirect":true,
        "location":"/path/to/project/node_modules/cacheable/package.json"
    }
]
```

I believe releasing a new version `2.5.2`, even if its content is identical to `2.5.0` could help avoid these security scan issues. Projects could declare cacheable with `^2.5.2` and the security scan would pass.

Until then, a workaround is to add an exception to the allow list of the security tool, but that tends to raise eyebrows ;)