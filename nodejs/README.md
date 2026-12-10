# Node.js

https://nodejs.org/

## Using Node

Run Node with the following command.

<details name="node-shell" open>
<summary><b>Bash</b></summary>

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

</details>

<details name="node-shell">
<summary><b>CMD</b></summary>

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

</details>

Or use the [node](./node) or [node.cmd](./node.cmd) script.

```shell
node <command>
```

## Using npm

Run npm with the following command.

<details name="npm-shell" open>
<summary><b>Bash</b></summary>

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

</details>

<details name="npm-shell">
<summary><b>CMD</b></summary>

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

</details>

Or use the [npm](./npm) or [npm.cmd](./npm.cmd) script.

```shell
npm <command>
```
