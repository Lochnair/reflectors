# Reflectors

A community list of IRTT and ICMP reflectors, for tools like [unRAVEL](https://github.com/Lochnair/unravel) that need something out on the internet to measure latency against.

## Using the list

Pick the countries, protocols and address types you want on [the website](https://reflector-list-m7kel.bunny.run/), and it gives you a list for unRAVEL or sqm-autorate, along with a link your router can download it from. It also shows which reflectors are up.

In this repo, `nodes/` has the reflectors people run and share themselves. `public/` has well-known anycast services, like Quad9, that happen to answer pings.

## Adding a reflector

If you have a server with a stable connection, I'd love to have it on the list. IRTT is the most useful, and [irtt-rs](https://github.com/Lochnair/irtt-rs) and the original [irtt](https://github.com/heistp/irtt) both work as the server. Please only add servers you run yourself, or where the owner is fine with it. The addresses will be public, and routers will be sending them a few small packets a second around the clock.

The easiest way is to [start a new file on GitHub](https://github.com/Lochnair/reflectors/new/master?filename=nodes/YOUR-USERNAME/my-server.toml&value=country%20%3D%20%22NL%22%0Acity%20%3D%20%22Amsterdam%22%0A%0A%23%20Keep%20the%20endpoints%20your%20server%20answers%20on%20and%20delete%20the%20rest.%0A%5B%5Bendpoints%5D%5D%0Aprotocol%20%3D%20%22irtt%22%0Aendpoint%20%3D%20%22192.0.2.10%3A2112%22%0A%0A%5B%5Bendpoints%5D%5D%0Aprotocol%20%3D%20%22irtt%22%0Aendpoint%20%3D%20%22%5B2001%3Adb8%3A%3A10%5D%3A2112%22%0A%0A%5B%5Bendpoints%5D%5D%0Aprotocol%20%3D%20%22icmp-timestamps%22%0Aendpoint%20%3D%20%22192.0.2.10%22%0A%0A%5B%5Bendpoints%5D%5D%0Aprotocol%20%3D%20%22icmp-echo%22%0Aendpoint%20%3D%20%22192.0.2.10%22%0A). It comes filled in with an example, so change the username, name, location and addresses to yours, and open a pull request.

You can also make `nodes/<your GitHub username>/<name>.toml` yourself. Here are some examples to start from.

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

You don't have to do anything. The website shows when a server stopped answering, but it stays in the lists, since my test server might just have a bad route to it. If it doesn't answer for two weeks, an issue gets opened to check whether it's gone for good.

## Removing a reflector

Delete the file and open a pull request. If someone added your server without asking, open an issue and I'll take it out.
