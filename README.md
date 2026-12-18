# CPEE-CORRELATOR-MESSAGE

Correlator for async message exchange between process instances for the
cloud process execution engine (cpee.org), built with
[riddl](https://github.com/etm/riddl). State is kept in redis.

It exposes two resources:

```
POST   /send
GET    /receive
DELETE /receive
```

* `POST /send` — `id`, `message`, `ttl`. Delivers `message` to all receivers
  waiting for `id`; otherwise stores it for `ttl` seconds (one week if `ttl`
  is 0).
* `GET /receive` — `id`, `ttl`, optional `delete`. Returns a stored message
  for `id` immediately (and removes it unless `delete` is false), or
  registers the caller's callback and returns a `slotid`. A waiting slot
  expires after `ttl` seconds (never if 0); its callback then gets delivery
  `expired`.
* `DELETE /receive` — `slotid`. Removes a waiting slot; its callback gets
  delivery `deleted`.

## Installation

* gem install cpee-correlator-message

## Scaffold a local install

* cd ~/run
* cpee-correlator-message new correlator-message

## Running

```
./correlator-message -v start
```

A local redis is started next to the daemon script by default. The port
(default 9311) can be overridden on the command line:

```
./correlator-message -o port=9311 -v start
```
