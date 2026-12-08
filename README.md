# Stampede CI demo

A fresh `mix phx.new` app that tries [Stampede](https://github.com/mandar1045/stampede)'s
GitHub Action: every pull request is load tested along with the branch it goes
into, in the same job, and gets a comment with what got slower.

Made with:

```console
$ mix phx.new demo --no-ecto
$ mix stampede.gen.scenario Home
$ mix stampede.gen.ci loadtest/home.exs
```

The workflow is in [.github/workflows/load.yml](.github/workflows/load.yml),
and the scenario in [loadtest/home.exs](loadtest/home.exs). See the pull
requests for what the action comments.

The app is the one `mix phx.new` writes, with nothing changed but Stampede.
