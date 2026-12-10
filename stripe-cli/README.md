# Stripe Command Line Interface (CLI)

https://github.com/stripe/stripe-cli

## Using the Stripe CLI

Run the Stripe CLI with the following command.

<details name="stripe-shell" open>
<summary><b>Bash</b></summary>

```bash
docker \
    --context default \
    run \
        --interactive \
        --rm \
        --tty \
        --volume "${HOME}/.config/stripe:/root/.config/stripe" \
        --volume "${PWD}:/stripe" \
        --workdir /stripe \
    stripe/stripe-cli
	"$@"
```

</details>

<details name="stripe-shell">
<summary><b>CMD</b></summary>

```cmd
@ECHO OFF

docker ^
    --context default ^
    run ^
        --interactive ^
        --rm ^
        --tty ^
        --volume %userprofile%\.config\stripe:/root/.config/stripe ^
        --volume %cd%:/stripe ^
        --workdir /stripe ^
    stripe/stripe-cli ^
    %*
```

</details>

Or use the [stripe](./stripe) or [stripe.cmd](./stripe.cmd) script.

```shell
stripe <command>
```
