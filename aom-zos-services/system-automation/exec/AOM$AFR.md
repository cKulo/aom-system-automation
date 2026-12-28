# `AOM$AFR` — z/OS TCP/IP Socket Message Bridge for AF/Remote

**`AOM$AFR`** is a **z/OS TSO/E REXX** exec written for **AF/Operator (`AOM`)** that uses the **z/OS TCP/IP REXX Socket API (`Socket()`)** to forward system messages from z/OS to the *Message Collector Session* of a remote **AF/Remote PC** (`AFR1`, etc.).

---

## Architecture & Message Flow

```text
+-----------------------------------------------------------------------+
|  Producer Execs (AOM$AFR 'SEND' 'AFR1' msg)                           |
|   - Serializes access via ENQUEUE/DEQUEUE (QNAME=AOM)                 |
|   - Formats payload: <AOSYSID> <HH:MM:SS> <Message> % (X'25')         |
|   - Appends to shared variable queue AOM.AFR.<pc>.QUEUE.* (CKPT)      |
+-----------------------------------+-----------------------------------+
                                    |
                                    v
+-----------------------------------------------------------------------+
|  Persistent Queue Worker (AOM$AFR 'START' 'AFR1')                     |
|   - Initializes TCP/IP socket (AF_INET, SOCK_STREAM, SO_ASCII=On)     |
|   - Connects to target AF/Remote PC (IPAddress:Port)                  |
|   - Polls queue every WaitTime seconds & transmits via Socket('Send') |
+-----------------------------------+-----------------------------------+
                                    |
                                    v
+-----------------------------------------------------------------------+
|  AF/Remote PC — Message Collector Session (TCP Port 1000)             |
+-----------------------------------------------------------------------+
```

---

## Syntax & Parameters

```rexx
call aom$afr activity, afr_target [, message]
rc = aom$afr(activity afr_target message)
```

| Argument | Values | Description |
| :--- | :--- | :--- |
| **`Arg1` (`activity`)** | `START` | Opens the TCP/IP socket connection (`StartConnection`) and enters a continuous polling loop (`WaitQueue`) until `STOP` is requested. |
| | `SEND` | Enqueues a message (`PostQueue`) into the shared `SYSTEM` variable pool (`SHARVPUT ... CKPT`) for asynchronous delivery by an active `START` worker. |
| | `STOP` | Sets `AOM.AFR.<pc>.QUEUE.Status = 'OFF'` (`StopQueue`) and deletes socket state variables (`SHARVDEL`), terminating the running `WaitQueue` loop cleanly. |
| | `DOIT` | Synchronous one-shot mode: connects (`StartConnection`), sends a single message immediately (`SendMessage`), and closes the socket (`StopConnection`). |
| **`Arg2` (`afrpc`)** | e.g. `AFR1` | Target AF/Remote PC identifier used to look up `AOM.AFR.<afrpc>.*` configuration variables. |
| **`Arg3` (`message`)** | Text string | Message payload to transmit (required for `SEND` and `DOIT`). |

---

## Configuration Variables (`SHARVGET` / `SHARVPUT` Pool `SYSTEM`)

| Variable | Default | Description |
| :--- | :---: | :--- |
| `AOM.AFR.<pc>.IPAddress` | `10.1.193.10` | Target IPv4 address of the AF/Remote Message Collector PC. |
| `AOM.AFR.<pc>.Port` | `1000` | Target TCP port number of the Message Collector session. |
| `AOM.AFR.<pc>.QUEUE.WaitTime` | `1` | Queue polling interval in seconds for `WaitQueue` (`WAIT SECONDS(...)`). |
| `AOM.AFR.<pc>.QUEUE.Status` | `ON` / `OFF` | Worker loop control flag managed by `WaitQueue` and `StopQueue`. |
| `AOM.AFR.<pc>.QUEUE.0` | `0` | Current number of queued messages awaiting transmission. |

---

## Usage Examples

```rexx
/* 1. Start the persistent background queue sender for AFR1 */
call aom$afr 'START' 'AFR1'

/* 2. Queue a message asynchronously from any automation rule */
call aom$afr 'SEND' 'AFR1' 'CICS region PCICS1 initialization complete'

/* 3. Send a single message synchronously without using the queue */
rc = aom$afr('DOIT' 'AFR1' 'Critical alert on SY2')

/* 4. Gracefully stop the persistent queue worker */
call aom$afr 'STOP' 'AFR1'
```

---

## Technical Notes

* **EBCDIC-to-ASCII Translation:** Enables `SO_ASCII = 'On'` via `Socket('SetSockOpt', ...)` so z/OS EBCDIC strings are transparently translated to ASCII on the wire.
* **Wire Framing:** Each queued message is prefixed with the 4-character `AOSYSID` and current `time()`, and terminated with `%` (`d2c(37)`).
* **Concurrency Control:** Uses `ENQUEUE` / `DEQUEUE` (`QNAME='AOM'`, `RNAME='AOM$AFR QUEUE: <pc>'`, `STEP`, `EXCL`, `WAIT`) to prevent race conditions between concurrent producers (`SEND`) and the consumer (`START`).
* **Dependencies:** AF/Operator REXX environment (`AO$EXC`, `AO$TRACE`, `AO$ARG`, `AO$ERROR`, `SYSVGET`, `SHARVGET`, `SHARVPUT`, `SHARVDEL`, `ENQUEUE`, `DEQUEUE`, `INFO`) and IBM z/OS Communications Server REXX Socket API (`RXSOCKET`).

---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, CICS, REXX)  
Vienna, Austria
