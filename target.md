| Name                                                         | Description                                                                           | Type     | Default | Required |
| ------------------------------------------------------------ | ------------------------------------------------------------------------------------- | -------- | ------- | :------: |
| Lorem ipsum dolor sit amet, consectetur adipiscing elit. Ina | Lorem ipsum dolor sit amet, consectetur adipiscing elit. In accumsan nisl ac diam cur | `string` | n/a     |   yes    |

^ table that gets formatted differently by prettier and mdfmt

# Steps to reproduce

```
nix fmt -- --tree-root-file flake.nix --ci # fails
nix fmt -- --tree-root-file flake.nix --ci # fails again
```
