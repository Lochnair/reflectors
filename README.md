# Reflectors

A community list of IRTT and ICMP reflectors, for tools like [unRAVEL](https://github.com/Lochnair/unravel) that need something out on the internet to measure latency against.

## Using the list

I'm working on a website where you can pick countries, protocols and IPv4 or IPv6, and get a list in the format you need. Until that's up, browse the files here and copy what you want into your config. The `[[endpoints]]` fields are the same ones unRAVEL uses for `[[reflectors.entries]]`.

`nodes/` has the reflectors people run and share themselves. `public/` has well-known anycast services, like Quad9, that happen to answer pings.

## Adding a reflector

If you have a server with a stable connection, I'd love to have it on the list. IRTT is the most useful, and [irtt-rs](https://github.com/Lochnair/irtt-rs) and the original [irtt](https://github.com/heistp/irtt) both work as the server. Please only add servers you run yourself, or where the owner is fine with it. The addresses will be public, and routers will be sending them a few small packets a second around the clock.

Make a file called `nodes/<your GitHub username>/<name>.toml`, pick whatever name you like, and open a pull request. Start from the example that looks most like your server.

A server with IPv4 and IPv6 that answers everything:

```toml
country = "NL"
city = "Amsterdam"

[[endpoints]]
protocol = "irtt"
endpoint = "192.0.2.10:2112"

[[endpoints]]
protocol = "irtt"
endpoint = "[2001:db8::10]:2112"

[[endpoints]]
protocol = "icmp-timestamps"
endpoint = "192.0.2.10"

[[endpoints]]
protocol = "icmp-echo"
endpoint = "192.0.2.10"
```

IPv6 only:

```toml
country = "DE"

[[endpoints]]
protocol = "irtt"
endpoint = "[2001:db8::20]:2112"
```

An IRTT server with an HMAC key. The key will be public, so don't reuse one from somewhere else:

```toml
country = "US"
city = "Chicago"

[[endpoints]]
protocol = "irtt"
endpoint = "192.0.2.40:2112"
authentication = "correct horse battery staple"
```

An anycast address:

```toml
anycast = true

[[endpoints]]
protocol = "irtt"
endpoint = "192.0.2.50:2112"
```

`country` is the two-letter code, and `city` is optional. Your server gets tested when you open the pull request, and the result shows up there. If something fails, fix it and it'll be tried again.

## If your server goes down

It's left out of the lists until it's back, so you don't have to do anything. If it stays down for two weeks, I'll open an issue to check whether it's gone for good.

## Removing a reflector

Delete the file and open a pull request. If someone added your server without asking, open an issue and I'll take it out.
