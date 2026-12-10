# Stripe Command Line Interface (CLI)

https://github.com/stripe/stripe-cli

## Using the Stripe CLI

Run the Stripe CLI with the following command.

Bash:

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

CMD:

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

Or use the [stripe](./stripe) or [stripe.cmd](./stripe.cmd) script.

```shell
stripe <command>
```
