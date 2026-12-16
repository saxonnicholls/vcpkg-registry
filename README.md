# vcpkg-registry

The vcpkg registry of the snicholls libraries. It holds one port for each public library, at the release the family
uses. The baseline is the one version of each library.

## Using it

Add the registry to your project's `vcpkg-configuration.json`:

```json
{
  "default-registry": {
    "kind": "git",
    "repository": "https://github.com/microsoft/vcpkg",
    "baseline": "<a microsoft/vcpkg commit>"
  },
  "registries": [
    {
      "kind": "git",
      "repository": "https://github.com/saxonnicholls/vcpkg-registry",
      "baseline": "<a commit of this registry>",
      "packages": [ "snicholls-*", "ts-moveables" ]
    }
  ]
}
```

Then depend on the ports in `vcpkg.json` and use them from CMake:

```json
{ "dependencies": [ "snicholls-core" ] }
```

```cmake
find_package(snicholls_core CONFIG REQUIRED)
target_link_libraries(app PRIVATE snicholls::core)
```

## Ports

| Port | Library | CMake |
|---|---|---|
| `snicholls-core` | [core](https://github.com/saxonnicholls/core) | `find_package(snicholls_core CONFIG REQUIRED)`, `snicholls::core` |
| `ts-moveables` | [ts-moveables](https://github.com/saxonnicholls/ts-moveables) | `find_package(ts_moveables CONFIG REQUIRED)`, `snicholls::ts_moveables` |

Ports are added by each library's release.

## How a port gets here

Each library keeps its port in its own repository (`vcpkg/ports/<port>/`), and every build of that repository
installs the port with vcpkg and builds a small consumer on it (tooling's `check.vcpkg`). When a library is released,
its port is copied here at the release tag, with the archive's SHA512, and its version is added with
`vcpkg x-add-version`. Nothing here is written by hand.

## Licence

MIT. Each port carries its library's own licence.
