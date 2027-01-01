# The site of Carla

[carla-lang.vercel.app](https://carla-lang.vercel.app): the page of Carla and its docs, in six languages. All of it is written in Carla, with [carla-ui](https://github.com/devlucasfs/carla-ui), and runs in the browser with the WebAssembly of Morgana.

| | |
| --- | --- |
| `site/` | The code |
| `site/docs/` | The texts of the docs. `*.md` are the ones in English, and each folder is another language |
| `site/data/` | The examples, the numbers and the translations of the page |
| `public/` | The site, as `build.sh` makes it. It isn't changed by hand |

```shell
./build.sh                          # makes public/. It needs Carla 26.8+patch-3, git and Python
./site/serve.py 8090 public         # shows it in http://localhost:8090
./site/docs/check_docs.py           # runs each example of the docs
```

`build.sh` also says if a translation was left behind. To publish: `vercel deploy --prod` in `public/`.
