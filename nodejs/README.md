# Node.js

https://nodejs.org/

## Using Node

Run Node with the following command.

Bash:

```bash
docker \
	--context default \
	run \
		--interactive \
		--rm \
		--tty \
		--volume "${PWD}:/node" \
		--workdir /node \
	node \
	node "$@"
```

CMD:

```cmd
@docker ^
    --context default ^
    run ^
        --interactive ^
        --rm ^
        --tty ^
        --volume %cd%:/node ^
        --workdir /node ^
    node ^
    node %*
```

Or use the [node](./node) or [node.cmd](./node.cmd) script.

```shell
node <command>
```

## Using npm

Run npm with the following command.

Bash:

```bash
docker \
	--context default \
	run \
		--interactive \
		--rm \
		--tty \
		--volume "${PWD}:/npm" \
		--workdir /npm \
	node \
	npm "$@"
```

CMD:

```cmd
@docker ^
    --context default ^
    run ^
        --interactive ^
        --rm ^
        --tty ^
        --volume %cd%:/npm ^
        --workdir /npm ^
    node ^
    npm %*
```

Or use the [npm](./npm) or [npm.cmd](./npm.cmd) script.

```shell
npm <command>
```
