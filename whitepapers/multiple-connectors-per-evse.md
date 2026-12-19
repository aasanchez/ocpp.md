# Multiple Connectors per EVSE in OCPP 1.x implementations

- [Version History](#version-history)
- [1. Scope](#1-scope)
- [2. 2-Tier Model](#2-2-tier-model)
- [3. 3-Tier model](#3-3-tier-model)
- [4. Proposed Workaround: One (real or "shared/virtual") EVSE per Connector](#4-proposed-workaround-one-real-or-sharedvirtual-evse-per-connector)

v1.2 Final, 2024-03-25

**OCA Application Note:**

**Multiple Connectors per EVSE in OCPP 1.x implementations.**

Relevant for OCPP version: 1.2, 1.5 and 1.6.

Copyright © 2024 Open Charge Alliance. All rights reserved.

This document is made available under the *Creative Commons Attribution-NoDerivatives 4.0 International Public License*
(<https://creativecommons.org/licenses/by-nd/4.0/legalcode>).

## Version History

| VERSION | DATE | AUTHOR | DESCRIPTION |
| --- | --- | --- | --- |
| 1.2 | 2024-03-25 | Franc Buve Milan Jansen OCA | Improved explanation of secondary connector status. |
| 1.1 | 2016-03-14 | Robert de Leeuw IHomer Brendan McMahon ESB | Fixed some English and layout. |
| 1.0 | 2016-03-05 | Robert de Leeuw IHomer Brendan McMahon ESB | Final version, review and updated. |

## 1. Scope

This document contains advice on how to implement OCPP 1.2, 1.5 or 1.6 on a Charge Point that has multiple connectors
per EVSE. This Application Note contains the view of the OCA TWG (Technology Working Group).

## 2. 2-Tier Model

OCPP versions 1.2, 1.5 and 1.6 were developed for a "2-tier" Charge Point model. They implicitly assume that a Charge
Point can independently charge one EV per Connector. This is called 2-tier because it consists of 2 tiers: Charge Point
(overall/top), and a second tier with one or more connectors.

```mermaid
classDiagram
    ChargePoint "1" *-- "1..n" Connector
    class ChargePoint
    class Connector
```

*Figure 1. 2-tier Charge Point model*

## 3. 3-Tier model

The part of a Charge Point that can charge one EV is called an EVSE (Electric Vehicle Supply Equipment). EVSEs are
expensive parts in a Charge Point, especially for DC Fast Chargers.

To support different charging protocols, EVSEs are now often equipped with multiple connectors (of different types) per
EVSE.

To make a distinction between connector and EVSE, future versions of OCPP will support a 3-tier model: one Charge Point
can have one or more EVSEs, and each EVSE can have one or more Connectors.

```mermaid
classDiagram
    ChargePoint "1" *-- "1..n" EVSE
    EVSE "1" *-- "1..n" Connector
    class ChargePoint
    class EVSE
    class Connector
```

*Figure 2. 3-tier Charge Point model*

It is an implicit part of this model that there is/are logical and/or physical interlocks that ensure that at most one
connector can be in use at any time.

## 4. Proposed Workaround: One (real or "shared/virtual") EVSE per Connector

The TWG’s advice is to implement each connector as if it has its own EVSE.

As normal, the charge point should report the physical amount of connectors over OCPP, but the charge point must also
report all the changes to the availabililty status of the all connectors on each "real" EVSE due to the "interlock"
mechanism.

- Upon start of authorization all connectors of the EVSE are reported as 'Preparing'.
- As soon the charge point knows which connector will be used for the transaction (for example when the user plugs a
  cable into one of the connectors), the other connectors are reported as 'Unavailable'.
- When the transaction has ended and the cable is unplugged, all connectors of the EVSE are reported as 'Available'.
- If a connector is broken/defective, but the other connector of the same EVSE can still be used: set the first
  connector to 'Faulted', the other should still report 'Available'.
- If the real EVSE is defective, all connectors connected to that EVSE should report: 'Faulted'

Advantages:

- All connectors have there own status.
- It is possible to gather statistics about the usage of the different connectors.
- Makes it possible to select the correct connector for UnlockConnector.req, ReserveNow.req and
  RemoteStartTransaction.req.
- Charge points can report faults relating to single connectors by individual StatusNotification, or to an EVSE overall
  by sending multiple Faulted StatusNotifications for every Connector on the EVSE
- Individual connectors can be commanded "Unavailable" (e.g. reported damaged connector/cable).

An EV Driver expects to access or reserve a connector compatible with the EV, not an EVSE. The EV Driver is unaware of
EVSE, they are not visible on the outside.

This document is only valid for connectors that are individually managed (connectors/sockets that have an in-use
detection and/or locking mechanism).

Central System implementations are advised to be able to handle Charge Points that have implemented a different
solution.
