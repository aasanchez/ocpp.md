# Using OCPP with CHAdeMO

- [Relevant for:](#relevant-for)
  - [Copyright and Restrictions on Circulation and Use](#copyright-and-restrictions-on-circulation-and-use)
  - [Version History](#version-history)
- [1. Executive Summary](#1-executive-summary)
- [2. Introduction](#2-introduction)
  - [2.1. Reading Guide](#21-reading-guide)
- [3. OCPP - CHAdeMO Translation Table](#3-ocpp---chademo-translation-table)
  - [3.1. Definitions](#31-definitions)
  - [3.2. Charger States](#32-charger-states)
- [4. OCPP and CHAdeMO Sequence Diagrams](#4-ocpp-and-chademo-sequence-diagrams)
  - [4.1. Sequence Diagrams for OCPP 2.x and CHAdeMO](#41-sequence-diagrams-for-ocpp-2x-and-chademo)
    - [4.1.1. Start charging session](#411-start-charging-session)
    - [4.1.2. Stop by Charging Station](#412-stop-by-charging-station)
    - [4.1.3. Stop by Charging Station (abnormal)](#413-stop-by-charging-station-abnormal)
    - [4.1.4. Stop by EV](#414-stop-by-ev)
    - [4.1.5. Stop by EV (abnormal)](#415-stop-by-ev-abnormal)
    - [4.1.6. Dynamic control](#416-dynamic-control)
    - [4.1.7. Bidirectional charging](#417-bidirectional-charging)
  - [4.2. Sequence Diagrams for OCPP 1.6 and CHAdeMO](#42-sequence-diagrams-for-ocpp-16-and-chademo)
    - [4.2.1. Start charging session](#421-start-charging-session)
    - [4.2.2. Stop by Charging Station](#422-stop-by-charging-station)
    - [4.2.3. Stop by Charging Station (abnormal)](#423-stop-by-charging-station-abnormal)
    - [4.2.4. Stop by EV](#424-stop-by-ev)
    - [4.2.5. Stop by EV (abnormal)](#425-stop-by-ev-abnormal)
    - [4.2.6. Dynamic control](#426-dynamic-control)
- [5. Showing CHAdeMO Data in OCPP Device Model](#5-showing-chademo-data-in-ocpp-device-model)
  - [5.1. Quick Introduction to OCPP Device Model](#51-quick-introduction-to-ocpp-device-model)
  - [5.2. CHAdeMO Data in Device Model](#52-chademo-data-in-device-model)
    - [5.2.1. What Can CHAdeMO Data Be Used For?](#521-what-can-chademo-data-be-used-for)
  - [5.3. ConnectedEV for CHAdeMO](#53-connectedev-for-chademo)
    - [Required variables](#required-variables)
    - [Optional variables](#optional-variables)
  - [5.4. Implementation Feedback Welcome](#54-implementation-feedback-welcome)

v1.1, 2026-02-11

## Relevant for:

- OCPP version: 1.6 and 2.x
- CHAdeMO version: 1.1 and 2.0.1

Copyright © 2026 Open Charge Alliance & CHAdeMO Association. All rights reserved.

### Copyright and Restrictions on Circulation and Use

This document (set) is protected by copyright held by the Open Charge Alliance & CHAdeMO Association. This document is
made available under the **Creative Commons Attribution-NoDerivatives 4.0 International Public License**
(<https://creativecommons.org/licenses/by-nd/4.0/legalcode>).

### Version History

| VERSION | DATE | AUTHOR | DESCRIPTION |
| --- | --- | --- | --- |
| 1.0 | 2020-12-03 | Franc Buve OCA Milan Jansen OCA | First release. |
| 1.1 | 2026-02-18 | Franc Buve OCA | Updated for OCPP 2.1 •Changed all occurrences of OCPP 2.0.1 to OCPP 2.x •Added 4.1.7 Bidirectional charging •Replaced description of ConnectedEV component with the final description from OCPP 2.x |

## 1. Executive Summary

A CHAdeMO charging station "speaks" CHAdeMO to the electric vehicle and OCPP to the charging station management system.
How do they relate to each other? This white paper has been written by Open Charge Alliance together with the CHAdeMO
Association to show how these protocols work together to charge a vehicle. It provides a translation table for the
terminology used in both protocols and a set of diagrams that show the exchange of messages between electric vehicle and
charging station on the one hand and charging station and management system on the other hand. It also explains how
information from CHAdeMO about the DC charging session in progress can be made available to a charging station
management system via the OCPP 2.x device model functionality.

## 2. Introduction

OCPP is a standard communication protocol between a charging station and a charging station management system. It is
independent of the type of connection between the charging station and the electric vehicle. CHAdeMO is a standard for
the connection between a charging station and an electric vehicle for DC fast charging.

As such, these two standards do not overlap. It is the charging station that needs to be able to translate information
between these two protocols. For example, when the electric vehicle provides its current state of charge via CHAdeMO to
the charging station, then the charging station will translate this to OCPP and pass this on to the charging station
management system. Similarly, when the management system sends an OCPP message to the charging station to reduce the
charging power (e.g. in a smart charging scenario), then the charging station will translate this to CHAdeMO parameters
that are communicated to the electric vehicle.

In a joint working group, the CHAdeMO Association and Open Charge Alliance sat together to create a translation table,
for the terminology used in both standards, and to create detailed sequence diagrams that show the interaction between
OCPP and CHAdeMO. In addition, they documented how the wealth of information that CHAdeMO provides about the DC charging
that is in progress, can be made available to the charging system management system via the OCPP device model.

The information provided in this white paper is useful for both charging station manufacturers and charging station
operators. If you are developing a charging station with CHAdeMO, then the translation table and sequence diagrams will
accelerate your development. If you have already developed such a charging station, then reading the chapter about
publishing CHAdeMO data in the OCPP device model in OCPP 2.x will show you how to make everything you know from the DC
charging session available to the management system. As a charging station operator you can use this data to show
information about state of charge and remaining charging time on the charger display (if it does not already do so) or
perhaps in the smartphone app that was used to start the session. This information can also be used to tailor your smart
charging schedule to the vehicle that is being charged.

### 2.1. Reading Guide

The white paper continues with an OCPP - CHAdeMO translation table in chapter OCPP - CHAdeMO Translation Table. This is
useful if you are familiar with the OCPP protocol specification and need to implement a charging station that supports
CHAdeMO or vice versa.

Chapter OCPP and CHAdeMO Sequence Diagrams shows the sequence of messages that occur during starting and stopping of a
transaction, on the CHAdeMO side of a charging station as well as on the OCPP side.

Chapter Showing CHAdeMO Data in OCPP Device Model shows how the OCPP device model can be used to make everything the
charging station knows about the electric vehicle that is connected, available to the charging system management system.
It is entirely up to the manufacturer of the charging station to decide what information is to be published in this way,
because everything that is needed by the back-office to manage a charging session is already provided in the relevant
OCPP messages. The information that is published about the connected vehicle can, however, be very useful for
informational or diagnostic purposes. It might even be used to optimize your smart charging algorithm, for example by
making use of values like "Total capacity of traction battery" and "Estimated charging time", that are provided by
CHAdeMO.

## 3. OCPP - CHAdeMO Translation Table

### 3.1. Definitions

> **NOTE:** OCPP includes additional concepts that have no equivalents in CHAdeMO, either because they relate to the
> link between the charging station and the charging station management system, because they relate to local HMI
> interactions that do not affect the EV charging interface directly, or because they’re specifically related to EV
> charging interface protocols other than CHAdeMO. Such concepts are not covered in this document — refer to the
> relevant OCPP specifications for details on these areas.

> **NOTE:** CHAdeMO includes additional concepts that have no equivalents in OCPP, either because they relate to low
> level details of the electrical interface between the charging station and the electric vehicle, or because they
> relate to concepts that are not covered by OCPP 1.6 and 2.c (such as V2H support). Such concepts are not covered in
> this document — refer to the relevant CHAdeMO specifications for details on these areas.

| OCP SECTION 2. TERM | P 1.6 EDITION 2 INOLOGY AND CONVENTIONS | OCPP 2.X P SECTION 2. CONV AB | ART 2 - SPECIFICATION ENTIONS, TERMINOLOGY AND BREVIATIONS | C SECTION 3. | HADEMO 1.1 TERMS AND DEFINITION | C SECTION 3. | HADEMO 2.X TERMS AND DEFINITION |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Definition | Description | Definition | Description | Definition | Description | Definition | Description |
| Charge Point | The Charge Point is the physical system where an electric vehicle can be charged. A Charge Point has one or more connectors. | Charging Station | The Charging Station is the physical system where EVs can be charged. A Charging Station has one or more EVSEs. | Quick charger/Charger | | Quick charger/Charger | |
| Central System | Charge Point Management System:<br>the central system that manages Charge Points and has the information for authorizing users for using its Charge Points. | CSMS | Charging Station Management System. The system that manages Charging Stations and has the information for authorizing Users for using its Charging Stations. | N/a | | N/a | |
| EV | Electrical Vehicle, this can be BEV (battery EV) or PHEV (plug-in hybrid EV) | EV | Electric Vehicle, distributed energy resource with a remote battery and socket. | Electric vehicle/Vehicle | A vehicle using an electric motor as a powertrain. | Electric vehicle/Vehicle | A vehicle using an electric motor as a powertrain. |
| Connector | The term “Connector”, refers to an independently operated and managed electrical outlet on a Charge Point. This usually corresponds to a single physical connector, but in some cases a single outlet may have multiple physical socket types and/or tethered cable/connector arrangements to facilitate different vehicle types. | Connector | The term Connector, refers to an independently operated and managed electrical outlet on a Charging Station. In other words, this corresponds to a single physical Connector. In some cases an EVSE may have multiple physical socket types and/or tethered cable/Connector arrangements(i.e. Connectors) to facilitate different vehicle types. | Charging connector | A connecting apparatus equipped to charging cable that complies with IEC62196-3 Standard Sheets Configuration AA | Charging connector | A connecting apparatus equipped to charging cable that complies with IEC62196-3 Standard Sheets Configuration AA |

*© Open Charge Alliance & CHAdeMO Association 2026* 3/26

| OCP SECTION 2. TERM | P 1.6 EDITION 2 INOLOGY AND CONVENTIONS | OCPP 2.X P SECTION 2. CONV AB | ART 2 - SPECIFICATION ENTIONS, TERMINOLOGY AND BREVIATIONS | C SECTION 3. | HADEMO 1.1 TERMS AND DEFINITION | C SECTION 3. | HADEMO 2.X TERMS AND DEFINITION |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Charging cable | | Charging cable | Cable assembly equipped with a, by the EV accepted, plug, intended to be used for the connection between an EV and an EVSE. One side may be permanently attached to the EVSE, or also be equipped with a plug that is accepted by the EVSE. | Charging cable | An electrical cable comprising power wires and signal wires for charging a vehicle | Charging cable | An electrical cable comprising of power wires and signal wires for charging a vehicle (6) |
| N/a | | EVSE | An EVSE is considered as an independently operated and managed part of the Charging Station that can deliver energy to one EV at a time. | N/a | | N/a | |
| N/a | | N/a | | Control circuit | Circuit for charger control and supplying power (DC12V) to vehicle | Control circuit | Circuit for charger control and supplying power (DC12V) to vehicle |
| N/a | | N/a | | Traction battery | A battery used for traction mounted on an electric vehicle. | Traction battery | A battery used for traction mounted on an electric vehicle. |
| Connector lock | | Connector lock | | Latch | A component which prevents the release of charging connector from vehicle inlet | Latch | A component which prevents the release of charging connector from vehicle inlet |
| N/a | | N/a | | Latch holding | A function for immobilizing the latch by electrical signal | Latch holding | A function for immobilizing the latch by electrical signal |
| EV Driver | | EV Driver | The Driver of an EV who wants to charge the EV at a Charging Station. | User | | User | |
| State of charge (SoC) | State of charge of charging vehicle in percentage | State of charge (SoC) | State of charge of charging vehicle in percentage | State of charge (SoC) | Charged rate of traction battery calculated by vehicle that is only used for display on charger State of charge (SOC) of traction battery shall be set in % unit. | State of charge (SoC) | Charged rate of traction battery calculated by vehicle that is only used for display on charger State of charge (SOC) of traction battery shall be set in % unit. |
| Control Pilot signal | Signal used by a Charge Point to inform EV of maximum Charging power or current limit, as defined by [IEC61851-1]. | Control Pilot signal | A signal used by a Charging Station to inform an EV of a maximum current limit, as defined by IEC61851-1. | Control signal | Signals used for establishing charging sequence between charger and vehicle (except for CAN communication). | Control signal | Signals used for establishing charging sequence between a charger and a vehicle (except for CAN communication). |
| | | Contactor | An electrically controlled switching device, typically used by Charging Stations to switch charging power on/off. | | | | |
| Transaction start point | Transaction starts at the point that all conditions for charging are met, for instance, EV is connected to Charge Point and user has been authorized. | TxStartPoint | Defines when the Charging Station starts a new transaction. The sequence diagrams are using the configuration EVConnected. | Charging start trigger | User triggers the charging process by plug the cable, or swipe a card or presse the charging start button etc. | Charging start trigger | User triggers the charging by plug the cable, or swipe a card or presse the charging start button etc. |
| Transaction stop point | Transaction ends at the point where one of the preconditions for charging irrevocably becomes false, for instance when a user swipes to stop the transaction and the stop is authorized. | TxStopPoint | Defines when the Charging Station ends a transaction. The sequence diagrams are using the configuration EVConnected. | Charger detects stop instruction by user | user indicates termination of charging, ・Stop button is pressed ・Termination signal from communication functions or authentication card (e.g. RFID) | Charger detects stop instruction by user | user indicates termination of charging, ・Stop button is pressed ・Termination signal from communication functions or authentication card (e.g. RFID) |

*© Open Charge Alliance & CHAdeMO Association 2026* 4/26

| OCP SECTION 2. TERM | P 1.6 EDITION 2 INOLOGY AND CONVENTIONS | OCPP 2.X P SECTION 2. CONV AB | ART 2 - SPECIFICATION ENTIONS, TERMINOLOGY AND BREVIATIONS | C SECTION 3. | HADEMO 1.1 TERMS AND DEFINITION | C SECTION 3. | HADEMO 2.X TERMS AND DEFINITION |
| --- | --- | --- | --- | --- | --- | --- | --- |
| N/a | | N/a | | EV contactor | A switching device dedicated for quick charging installed on the power lines of vehicle near vehicle inlet | EV contactor | A switching device dedicated for quick charging installed on the power lines of the vehicle near vehicle inlet |
| | | Cable Plugged in | In this document this can mean the following: - Cable fixed on Charging Station side, cable plugged in to EV<br>- Cable plugged into the Charging Station and EV - Wireless Charger detects an EV* | | | Connector Proximity detection | Both charger and vehicle shall have a means to confirm that they are connected with each other. The charger shall detect the status of connector mating and use it as a trigger to start charging |
| Charging Profile | Generic charging profile, used for different types of Profiles. Contains information about the Profile and holds the Charging Schedule. In future versions of OCPP it might hold more than 1 Charging Schedule. | Charging Profile | Generic charging profile, used for different types of Profiles. Contains information about the Profile and holds the ChargingSchedule. | | | | |
| Charging Schedule | Part of a charging profile. Defines a block of charging Power or Current limits. Can contain a start time and length. | Charging Schedule | Part of a charging profile. Defines a block of charging Power or Current limits. Can contain a start time and length. | | | | |
| Composite Charging Schedule | The charging schedule as calculated by the Charge Point. It is the result of the calculation of all active schedules and possible local limits present in the Charge Point. Local Limits might be taken into account. | Composite Charging Schedule | "The charging schedule as calculated by the Charging Station. It is the result of the calculation of all active schedules and possible local limits present in the Charging Station. Local Limits might be taken into account. | | | | |
| | | Energy Management System | A device that manages the local loads (consumption an production) based on local and/or contractual constraints and/or contractual incentives. It has additional inputs, such as sensors and controls from e.g. PV, battery storage. | | | | |
| Energy Offer Period | Energy Offer Period starts when the EVSE is ready and willing to supply energy. | Energy Offer Period | Time during which a charging station is ready and willing to offer energy to an EV. | | | | |
| Energy Transfer Period | Time during which an EV chooses to take offered energy, or return it. Multiple Energy Transfer Periods are possible during a Transaction. | Energy Transfer Period | Time during which an EV chooses to take offered energy, or return it. | | | | |

*© Open Charge Alliance & CHAdeMO Association 2026* 5/26

| OCP SECTION 2. TERM | P 1.6 EDITION 2 INOLOGY AND CONVENTIONS | OCPP 2.X P SECTION 2. CONV AB | ART 2 - SPECIFICATION ENTIONS, TERMINOLOGY AND BREVIATIONS | C SECTION 3. | HADEMO 1.1 TERMS AND DEFINITION | C SECTION 3. | HADEMO 2.X TERMS AND DEFINITION |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Local Controller | Optional device in a smart charging infrastructure. Located on the premises with a number of Charge Points connected to it. Sits between the Charge Points and Central System. Understands and speaks OCPP messages. Controls the Power or Current in other Charge Point by using OCPP smart charging messages. Can be a Charge Point itself. | Local Controller | A logical entity between a CSMS and one or more charging stations that has the ability to control charging of a group of charging stations based on the input from the CSMS, and can send messages to its charging stations, independently of the CSMS. | | | | |
| | | Offline | There is no communication possible between the charging station and CSMS. For an OCPP-J connection this means the WebSocket connection is not open. | | | | |
| Charging Session | A Charging Session is started when first interaction with user or EV occurs. This can be a card swipe, remote start of transaction, connection of cable and/or EV, parking bay occupancy detector, etc. | Session | A Session in OCPP is a general term that refers to the charging process of an EV, that might include a Transaction. | | | | |
| Transaction | The part of the charging process that starts when all relevant preconditions (e.g. authorization, plug inserted) are met, and ends at the moment when the Charge Point irrevocably leaves this state. | Transaction | A transaction in OCPP is a part of the complete process of charging an EV that starts and stops based on configurable parameters. These configurable parameters refer to moments in the charging process, such as the EV being connected or the EV driver being authorized. | Charging control sequence | Generic Charging process based on CHAdeMO communication protocol, including charging start process, communicaiton sequence, charging parameter exchange, error handling and charging termination process | Charging control flow | Generic Charging process based on CHAdeMO communication protocol, including charging start process, communicaiton sequence, charging parameter exchange, error handling and charging termination process |
| | | External Control System | An external system that may impose charging limits/constraints on the charging station or CSMS, for example a DSO or EMS. | | | | |
| Energy Offer SuspendPeriod | During a transaction, there may be periods the EnergyOffer to EV is suspended by the EVSE, for instance due to Smart Charging or local balancing. | | | | | | |
| | | | | Vehicle inlet | Mating point of charging connector at vehicle side which is in compliance with IEC62196-3 Standard Sheets Configuration AA | Vehicle inlet | Mating point of charging connector at vehicle side that complies with IEC62196-3 Standard Sheets Configuration AA |
| | | | | Input circuit | Charging circuit from the power receiving terminal connected to a power supply such as AC mains to the primary side of the isolation device which secures isolation between charger and vehicle | Input circuit | Charging circuit from the power receiving terminal connected to a power supply such as AC mains to the isolation device which secures isolation between a charger and a vehicle |

*© Open Charge Alliance & CHAdeMO Association 2026* 6/26

| OCP SECTION 2. TERM | P 1.6 EDITION 2 INOLOGY AND CONVENTIONS | OCPP 2.X P SECTION 2. CONV AB | ART 2 - SPECIFICATION ENTIONS, TERMINOLOGY AND BREVIATIONS | C SECTION 3. | HADEMO 1.1 TERMS AND DEFINITION | C SECTION 3. | HADEMO 2.X TERMS AND DEFINITION |
| --- | --- | --- | --- | --- | --- | --- | --- |
| | | | | Output circuit | Charging circuit from on the secondary side of the isolation device which secures the isolation between charger and vehicle to the tip of charging connector | Output circuit | Charging circuit from the secondary side of the isolation transformer which secures the isolation between the primary circuit of a charger and a vehicle to the tip of charging connector |
| | | | | Main circuit | Circuit which includes the input circuit and the output circuit | Main circuit | Circuit which includes the input circuit and the output circuit |
| | | | | | | Maximum current | The maximum value of current which can be output under the standard operating condition (the current specified by the charger manufacturer) |
| | | | | CAN communication | Communication means used to exchange data between charger and vehicle for charging control. | CAN communication | Communication means used to exchange data between the charger and vehicle for charging control |
| | | | | Data area | CAN parameter defined by byte and bit of each ID as data format of CAN communication. It does not include area which is not defined by the specification (value exceeding specified maximum value and value other than the fixed value). | Data area | CAN parameter defined by byte and bit of each ID as data format of CAN communication. It does not include the area which is not defined by the specification (value exceeding specified maximum value and value other than the fixed value) |
| | | | | Energization | A state in which the output voltage is possible, including insulation test of charger and welding detection of vehicle or the output current is possible, and/or when a voltage of more than 10V is applied to the output circuit. | Energization | A period from before the start of the insulation test by the charger to the output voltage exceeding 10V is applied after the charging current is terminated including the welding detection |
| | | | | Power failure | A state in which the input voltage falls below the specified input voltage range. | Power failure | A state in which the input voltage falls below the specified input voltage range |
| | | | | | | Y capacitor | Capacitor which is installed between P and GND, N and GND of the charger and the vehicle, typically as noise filtering component. |

*© Open Charge Alliance & CHAdeMO Association 2026* 7/26

### 3.2. Charger States

| OCP SECTION 4.9 | P 1.6 EDITION 2 . STATUS NOTIFICATION | OCPP 2.X P CHARGINGSTATEEN | ART 2 - SPECIFICATION UMTYPE & TXSTARTSTOPPOINT VALUES | C APPENDED TABLE | HADEMO 1.1 3.2.3 DEFINITION OF STATE OF CHARGER | C APPENDED TABLE | HADEMO 2.0.1 3.3.3 DEFINITION OF STATE OF CHARGER |
| --- | --- | --- | --- | --- | --- | --- | --- |
| State | Description | State | Description | State | Description | State | Description |
| Available (Connector) | When a Connector becomes available for a new user (Operative) | Idle | Idle status is referred as the state in which a charging station is not performing any use case related tasks. Condition during which the equipment can promptly provide a primary function but is not doing so. | State A / Standby | Unconnected with vehicle | State A / Standby | Disconnected with vehicle |
| Preparing | When a Connector becomes no longer available for a new user but there is no ongoing Transaction (yet). Typically a Connector is in preparing state when a user presents a tag, inserts a cable or a vehicle occupies the parking bay (Operative)" | EVConnected | There is a connection between EV and EVSE, in case the protocol used between EV and the charging station can detect a connection, the protocol needs to detect this for the state to become active. The connection can either be wired or wireless. | State B / Standby | Connected with vehicle | State B / Standby | Connected with vehicle |
| SuspendedEVSE/Susp endedEV | SuspendedEVSE:<br>When the EV is connected to the EVSE but the EVSE is not offering energy to the EV, e.g. due to a smart charging restriction, local supply power constraints, or as the result of StartTransaction.conf indicating that charging is not allowed etc. (Operative) SuspendedEV: When the EV is connected to the EVSE and the EVSE is offering energy but the EV is not taking any energy. (Operative)" | PowerPathClosed/Sus pendedEV/Suspended EVSE | PowerPathClosed: All preconditions are met, power can flow. In case of a wired charger, the cable is properly connected, driver is authorized, etc. This does not mean that the EV is read to charge it’s battery, it might, for example, be to warm. SuspendedEVSE: When the EV is connected to the EVSE but the EVSE is not offering energy to the EV, e.g. due to a smart charging restriction, local supply power constraints, or when charging has stopped because of the authorization status in the response to a transactionEventRequest indicating that charging is not allowed etc. SuspendedEV: When the EV is connected to the EVSE and the EVSE is offering energy but the EV is not taking any energy." | State C | From [Switch(d1) = ON] to [opto- coupler (j) = ON and "vehicle charging enabled (H'102.5.0)"= 1] | State C | From [Switch(d1) = ON] to [opto- coupler (j) = ON and ‘vehicle charging enabled (H'102.5.0)’= 1] |
| | | | | State D | "From [opto-coupler (j) = ON and ""vehicle charging enabled""(H'102.5.0) = 1] to [“charger status (H'109.5.0)” = 1 and “charging stop control (H'109.5.5)” = 0] | State D | "From [opto-coupler (j) = ON and ‘vehicle charging enabled’(H'102.5.0) = 1] to [‘charger status (H'109.5.0)’ = 1 and ‘charging stop control (H'109.5.5)’ = 0] |
| Charging | "When the contactor of a Connector closes, allowing the vehicle to charge (Operative)" | Charging/EnergyTrans fer | The contactor of the Connector is closed and energy is flowing to between EVSE and EV. | State E | From [“charger status (H'109.5.0)” = 1 and “charging stop control (H'109.5.5)” = 0] via [charging] to [transmission / reception of stop instruction]" | State E | From [‘charger status (H'109.5.0)’ = 1 and ‘charging stop control (H'109.5.5)’ = 0] via [charging] to [transmission / reception of stop instruction] |

*© Open Charge Alliance & CHAdeMO Association 2026* 8/26

| OCP SECTION 4.9 | P 1.6 EDITION 2 . STATUS NOTIFICATION | OCPP 2.X P CHARGINGSTATEEN | ART 2 - SPECIFICATION UMTYPE & TXSTARTSTOPPOINT VALUES | C APPENDED TABLE | HADEMO 1.1 3.2.3 DEFINITION OF STATE OF CHARGER | C APPENDED TABLE | HADEMO 2.0.1 3.3.3 DEFINITION OF STATE OF CHARGER |
| --- | --- | --- | --- | --- | --- | --- | --- |
| | | StopAuthorized/Deaut horized/RemoteStop | StopAuthorized: An EV Driver has been authorized to stop charging. For example: By swiping an RFID card. Deauthorized: The transaction was stopped because of the authorization status in the response to a transactionEventRequest. RemoteStop: A RequestStopTransactionRequest has been sent. | State F | From [transmission / reception of stop instruction] to [ current in the output circuit is less than or equal to 5A and “charger status (H'109.5.0)” = 0] | State F | From [transmission / reception of stop instruction] to [ current in the output circuit is less than or equal to 5A and ‘charger status (H'109.5.0)’ = 0] |
| Finishing | When a Transaction has stopped at a Connector, but the Connector is not yet available for a new user, e.g. the cable has not been removed or the vehicle has not left the parking bay (Operative) | EVConnected | There is a connection between EV and EVSE, in case the protocol used between EV and the charging station can detect a connection, the protocol needs to detect this for the state to become active. The connection can either be wired or wireless. | State G | From [ current in the output circuit is less than or equal to 5A and “charger status (H'109.5.0)” = 0] to [“vehicle status (H'102.5.3)” = 1] | State G | From [ current in the output circuit is less than or equal to 5A and ‘charger status (H'109.5.0)’ = 0] to [‘vehicle status (H'102.5.3)’ = 1] |
| | | | | State H | From [“vehicle status (H'102.5.3)” = 1] to [voltage in the output circuit is less than or equal to 10V and “energizing state (H'109.5.2)” = 0] | State H | From [‘vehicle status (H'102.5.3)’ = 1] to [voltage in the output circuit is less than or equal to 10V and ‘energizing state (H'109.5.2)’ = 0] |
| | | | | State I | From [voltage in the output circuit is less than or equal to 10V and “energizing state (H'109.5.2)” = 0] to [End of CAN data transmission] | State I | From [voltage in the output circuit is less than or equal to 10V and ‘energizing state (H'109.5.2)’ = 0] to [End of CAN data transmission] |
| SuspendedEVSE/Susp endedEV | SuspendedEVSE: When the EV is connected to the EVSE but the EVSE is not offering energy to the EV, e.g. due to a smart charging restriction, local supply power constraints, or as the result of StartTransaction.conf indicating that charging is not allowed etc. (Operative) SuspendedEV: When the EV is connected to the EVSE and the EVSE is offering energy but the EV is not taking any energy. (Operative)" | SuspendedEVSE/Susp endedEV | SuspendedEVSE: When the EV is connected to the EVSE but the EVSE is not offering energy to the EV, e.g. due to a smart charging restriction, local supply power constraints, or when charging has stopped because of the authorization status in the response to a transactionEventRequest indicating that charging is not allowed etc. SuspendedEV: When the EV is connected to the EVSE and the EVSE is offering energy but the EV is not taking any energy. | | | | |
| Faulted | When a Charge Point or connector has reported an error and is not available for energy delivery . (Inoperative). | Faulted | When a Connector (or the EVSE or the entire charging station it belongs to) has reported an error and is not available for energy delivery. (Inoperative). | Charger error/Charging system error | Charging system error:<br>Error flag indicating vehicle error or charger error detected by charger Charger error:<br>Error flag indicating charger’s error detected by charger | Charger error/Charging system error | Charging system error:<br>Error flag indicating a vehicle error or a charger error detected by vehicle Charger error:<br>Error flag indicating charger’s error detected by charger" |

*© Open Charge Alliance & CHAdeMO Association 2026* 9/26

## 4. OCPP and CHAdeMO Sequence Diagrams

The clearest way to show the relationship between OCPP and CHAdeMO message is to graphically show in chronological order
which message are exchanged between EV and charging station and charging station and charging station management system.
These so-called sequence diagrams show messages that are sent as lines with arrows from one party to another. When lines
are encapsulated this can mean one of two things. It is either optional or conditional. An optional message sequence is
indicated by 'opt' and a conditional message sequence is indicated by 'alt', which is followed by the condition that
describes when the message sequence will occur. Note, that the time flow from top to bottom of the diagram is not to
scale, i.e. the vertical spacing between messages does not say anything about the timing between them — it only
describes the order in which they are sent.

This chapter holds sequence diagrams for the most common scenarios:

1. Starting a charging session 2. Stopping of a session by charging station 3. Abnormal termination of a session by
   charging station 4. Stopping of a session by EV 5. Abnormal termination of a session by EV 6. Dynamic control

Since the messages for OCPP 1.6 differ from OCPP 2.x we have added dedicated sequence diagrams for OCPP 1.6 after the
OCPP 2.x diagrams.

> **NOTE:** If it is necessary to take legacy vehicles supporting only CHAdeMO version older than 1.1 into account, then
> the following can be done: When the Charging Station receives a signal from the cable proximity detection at the start
> of the charging session, then it can also use the cable proximity detection to verify when the EV leaves. In case the
> CAN communications starts before a cable proximity detection signal is received, then the Charging Station knows it
> should also not expect a cable proximity detection signal after the CAN communications ends. For the Charging Station
> to be able to verify when the EV leaves a vendor-specific method could be used. An example would be detecting that the
> cable is removed from/placed back into the holster.

### 4.1. Sequence Diagrams for OCPP 2.x and CHAdeMO

This section contains all sequence diagrams related to OCPP 2.x in correspondence with CHAdeMO 1.1 and 2.0.1.

> **NOTE:** There is almost no difference between the message flows of CHAdeMO 1.1 and 2.0.1. Therefore, no separate
> sequence diagrams were needed. Differences between the versions are marked by notes.

#### 4.1.1. Start charging session

The sequence diagram below describes OCPP 2.x and CHAdeMO message flows between the systems, when starting a charging
session.

```mermaid
sequenceDiagram
    participant EV
    participant EVDriver as EV Driver
    participant ChargingStation as Charging Station
    participant CSMS
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State A (No vehicle connection)
        EVDriver->>EV: plugin cable
        EVDriver->>ChargingStation: plugin cable (If not fixed)
        ChargingStation->>CSMS: StatusNotificationRequest(status = Occupied, ...)
        CSMS-->>ChargingStation: StatusNotificationResponse()
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State B (Vehicle connection)
        ChargingStation->>CSMS: TransactionEventRequest(eventType = Started, triggerReason = CablePluggedIn,<br>chargingState = EVConnected, transactionId = AB1234, timestamp,<br>evse.id = 1, evse.connectorId = 1, ...)
        CSMS-->>ChargingStation: TransactionEventResponse(...)
        EVDriver->>ChargingStation: Authorize start
        ChargingStation->>CSMS: AuthorizeRequest(idToken(id = 1234))
        CSMS-->>ChargingStation: AuthorizeResponse(idTokenInfo.status = Accepted, ...)
        ChargingStation->>CSMS: TransactionEventRequest(eventType = Updated, transactionId = AB1234,<br>triggerReason = Authorized, idToken.id = 1234, ...)
        CSMS-->>ChargingStation: TransactionEventResponse(idTokenInfo.status = Accepted, ...)
        EV->>ChargingStation: "Charge sequence signal 1 = ON"
        Note left of ChargingStation: Start T-time 8.0s
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State C (Information exchange before charging)
        Note right of EV: C-time <= 4.0s / T-time 6.0s
        EV->>ChargingStation: Vehicle CAN data( H'100: Minimum charge current, Minimum battery voltage, Maximum battery voltage, Charged rate constant value<br>H'101 = Maximum charging time, Estimated charging time, Total capacity of traction battery<br>H'102.(0/1/2/6) = CHAdeMO protocol number, Target battery voltage, State of charge)
        Note left of ChargingStation: C-time <= 0.5s / T-time 2.5s
        ChargingStation->>EV: Charger CAN data( H'108: Welding detection, Available output voltage, Available output current, Threshold voltage<br>H'109: CHAdeMO protocol number, Present output voltage, Present charging current, Remaining charging time)
        opt
            ChargingStation->>CSMS: TransactionEventRequest(eventType = Updated, transactionId = AB1234,<br>timestamp, chargingState = SuspendedEV, triggerReason = ChargingStateChanged, ...)
            CSMS-->>ChargingStation: TransactionEventResponse(...)
        end
        EV->>ChargingStation: "Vehicle start charge permission" signal
        Note right of EV: C-time From (f)=ON <= 6.0s AND within 1.0s from Switch(k)=ON
        Note left of ChargingStation: End T-time 8.0s
        EV->>ChargingStation: Vehicle CAN data( H'102.5.0: Vehicle charging enabled = 1)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State D (Connector lock and insulation test)
        opt
            ChargingStation->>CSMS: TransactionEventRequest(eventType = Updated, transactionId = AB1234,<br>timestamp, chargingState = SuspendedEVSE, triggerReason = ChargingStateChanged, ...)
            CSMS-->>ChargingStation: TransactionEventResponse(...)
        end
        alt if cable not permanently attached
            ChargingStation->>ChargingStation: lock connector
        end
        Note left of ChargingStation: C-time <= 20.0s / T-time 22.0s
        ChargingStation->>EV: "Charge sequence signal 2 = ON"
        EV->>EV: EV contactor = CLOSE
        Note right of EV: C-time <= 2.0s / T-time 4.0s
        EV->>ChargingStation: Vehicle CAN data( H'102.5.3: Vehicle status = 0)
        EV->>EV: Wait for 1.0s
        ChargingStation->>ChargingStation: start energy offer
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State E (Charging)
        Note right of EV: C-time From (e) = ON <= 2.0s / T-time 4.0s
        EV->>ChargingStation: Vehicle CAN data( H'102.3: Charging current request > 0A,<br>H'102.6: State of Charge)
        ChargingStation->>CSMS: TransactionEventRequest(eventType = Updated, transactionId = AB1234,<br>timestamp, chargingState = Charging, triggerReason = ChargingStateChanged, meterValues, ...)
        CSMS-->>ChargingStation: TransactionEventResponse(...)
        Note left of ChargingStation: C-time <= 0.5s / T-time 2.5s
        ChargingStation->>EV: Charger CAN data( H'109.5.0: Charger status = 1,<br>H'109.5.5: Charging stop control = 0
    end
```

*Figure 1. Sequence diagram: Start charging session*

#### 4.1.2. Stop by Charging Station

The sequence diagram below describes OCPP 2.x and CHAdeMO message flows between the systems, when the charging station
initiates a stop of the charging session.

```mermaid
sequenceDiagram
    participant EV
    participant EVDriver as EV Driver
    participant ChargingStation as Charging Station
    participant CSMS
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State E (Charging)
        EVDriver->>ChargingStation: Authorize stop
        ChargingStation->>CSMS: TransactionEventRequest(eventType = Updated, transactionId = AB1234,<br>triggerReason = StopAuthorized, idToken.id = 1234, ...)
        CSMS-->>ChargingStation: TransactionEventResponse(idTokenInfo.status = Accepted, ...)
        ChargingStation->>EV: Charger CAN data( H'109.5.5: Charging stop control = 1)
        Note right of EV: Start C-time 2.0s (v1.1)
        Note left of ChargingStation: Start T-time 4.0s
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State F (Termination of charging)
        ChargingStation->>ChargingStation: Stop energy offer
        alt Output current <= 5A
            Note over EVDriver: C-time <= 2.5s / T-time 3.0s (v2.0.1)
            ChargingStation->>EV: Charger CAN data( H'109.5.0: Charger status = 0)
            Note right of EV: T-time From (Switch k) = OFF <= 2.5s (v1.1)
            opt
                ChargingStation->>CSMS: TransactionEventRequest(eventType = Updated, transactionId = AB1234,<br>timestamp, chargingState = SuspendedEVSE, triggerReason = ChargingStateChanged, ...)
                CSMS-->>ChargingStation: TransactionEventResponse(...)
            end
        end
        Note right of EV: C-time <= 0.5s (v2.0.1)
        Note right of EV: Start C-time 2.0s (v1.1)
        Note left of ChargingStation: End T-time 4.0s
        EV->>ChargingStation: "Vehicle stop charge permission" signal (Switch k) = OFF
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State G (EV contactor welding detection)
        EV->>EV: Open contactor
        Note right of EV: C-time <= 4.0s / T-time 10.0s
        EV->>ChargingStation: Vehicle CAN data( H'102.5.3: Vehicle status = 1)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State H (Output voltage check)
        Note left of ChargingStation: C-time <= 0.5s / T-time 2.5s
        ChargingStation->>EV: "Charge sequence signal 2 = OFF"
        ChargingStation->>ChargingStation: Wait for 0.5s
        Note over EVDriver: C-time From (Switch d2) = OFF <= 1.0s / T-time 3.0s
        ChargingStation->>EV: "Charge sequence signal 1 = OFF"
        ChargingStation->>ChargingStation: Drop output voltage
        alt output voltage <= 10V
            Note left of ChargingStation: C-time <= 2.0s / T-time 4.0s
            ChargingStation->>EV: Charger CAN data( H'109.5.2: Energizing state = 0)
            ChargingStation->>ChargingStation: Unlock connector (If not fixed)
        end
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State I (Termination of CAN communication)
        Note right of EV: C-time <= 0.5s / T-time 2.5s
        EV-->>ChargingStation: End of Vehicle CAN data(H'100, H'101, H'102)
        Note left of ChargingStation: C-time <= 0.5s
        ChargingStation-->>EV: End of Charger CAN data(H'108, H'109)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State B (Vehicle connection)
        ChargingStation->>CSMS: TransactionEventRequest(eventType = Updated, transactionId = AB1234,<br>triggerReason = ChargingStateChanged, chargingState = EVConnected, ...)
        CSMS-->>ChargingStation: TransactionEventResponse(...)
        EVDriver->>ChargingStation: Unplug cable (If not fixed)
        EVDriver->>EV: Unplug cable
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State A (No vehicle connection)
        ChargingStation->>CSMS: StatusNotificationRequest(status = Available)
        CSMS-->>ChargingStation: StatusNotificationResponse()
        ChargingStation->>CSMS: TransactionEventRequest(eventType = Ended, transactionId = AB1234,<br>triggerReason = EVCommunicationLost, chargingState = Idle, stoppedReason = Local, ...)
        CSMS-->>ChargingStation: TransactionEventResponse(...)
    end
```

*Figure 2. Sequence diagram: Stop by Charging Station*

#### 4.1.3. Stop by Charging Station (abnormal)

The sequence diagram below describes OCPP 2.x and CHAdeMO message flows between the systems, when the charging station
initiates an abnormal stop of the charging session.

> **NOTE:** An abnormal stop by a charging station can occur for example in case of; Ground fault, overcurrent fault,
> power loss, power quality, emergency stop, etc.

> **NOTE:** In case of a power failure, it might not be possible to send the OCPP messages at that time. In this case
> the TransactionEventRequest messages must be queued as described at the OCPP specification.

> **NOTE:** In case an error occurs prior to charging, the Charging Station will not necessarily send a
> TransactionEventRequest with eventType = Ended. When using OCPP 2.x, this depends on the configured TxStartPoint. As
> mentioned before, the sequence diagram examples shown use the EVConnected value for both the TxStartPoint and
> TxStopPoint. This means that as long as the EV and EVSE are still connected, the Charging Station will not send a
> TransactionEventRequest with eventType = Ended.

```mermaid
sequenceDiagram
    participant EV
    participant EVDriver as EV Driver
    participant ChargingStation as Charging Station
    participant CSMS
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State E (Charging)
        alt
            ChargingStation->>EV: Charger CAN data( H'109.5.1: Charger error = 1)
        else
            ChargingStation->>EV: Charger CAN data( H'109.5.4: Charging system error = 1,<br>H'109.5.5: Charging stop control = 1,<br>H'108.0.0: Welding detection Identifier = 0 (v2.0.1))
        end
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State F (Termination of charging)
        ChargingStation->>ChargingStation: Stop energy offer
        alt Output current <= 5A
            Note right of EV: T-time 2.5s
            ChargingStation->>EV: Charger CAN data( H'109.5.0: Charger status = 0)
            ChargingStation->>CSMS: TransactionEventRequest(eventType = Updated, transactionId = AB1234,<br>triggerReason = AbnormalCondition, chargingState = SuspendedEVSE, ...)
            CSMS-->>ChargingStation: TransactionEventResponse(...)
        end
        Note over EVDriver: Start T-time 2.5s
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State H (Output voltage check)
        Note left of ChargingStation: C-time <= 0.5s
        EV->>ChargingStation: "Charge sequence signal 1 = OFF"
        Note left of ChargingStation: C-time <= 0.5s
        EV->>EV: Open contactor
        EV->>ChargingStation: Vehicle CAN data( H'102.5.3: Vehicle status = 1)
        Note over EVDriver: C-time From (Switch d2) = OFF <= 1.0s / T-time 3.0s
        Note left of EVDriver: End T-time 2.5s
        ChargingStation->>EV: "Charge sequence signal 2 = OFF"
        ChargingStation->>ChargingStation: Drop output voltage
        alt output voltage <= 10V
            Note left of ChargingStation: C-time <= 2.0s / T-time 4.0s
            ChargingStation->>EV: Charger CAN data( H'109.5.2: Energizing state = 0)
            ChargingStation->>ChargingStation: Unlock connector (If not fixed)
        end
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State I (Termination of CAN communication)
        Note right of EV: C-time <= 0.5s / T-time 2.5s
        EV-->>ChargingStation: End of Vehicle CAN data(H'100, H'101, H'102)
        Note left of ChargingStation: C-time <= 0.5s
        ChargingStation-->>EV: End of Charger CAN data(H'108, H'109)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State B (Vehicle connection)
        EVDriver->>ChargingStation: Unplug cable (If not fixed)
        EVDriver->>EV: Unplug cable
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State A (No vehicle connection)
        ChargingStation->>CSMS: StatusNotificationRequest(status = Available)
        CSMS-->>ChargingStation: StatusNotificationResponse()
        ChargingStation->>CSMS: TransactionEventRequest(eventType = Ended, transactionId = AB1234,<br>triggerReason = EVCommunicationLost, chargingState = Idle, StoppedReason = <See note>, ...)
        Note right of ChargingStation: Possible values for stoppedReason:<br>EmergencyStop,<br>GroundFault,<br>OvercurrentFault,<br>PowerLoss,<br>PowerQuality,<br>other
        CSMS-->>ChargingStation: TransactionEventResponse(...)
    end
```

*Figure 3. Sequence diagram: Stop by Charging Station (abnormal)*

#### 4.1.4. Stop by EV

The sequence diagram below describes OCPP 2.x and CHAdeMO message flows between the systems, when the EV initiates a
stop of the charging session.

```mermaid
sequenceDiagram
    participant EV
    participant EVDriver as EV Driver
    participant ChargingStation as Charging Station
    participant CSMS
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State E (Charging)
        alt EV disables charging
            EV->>ChargingStation: Vehicle CAN data( H'102.5.0: Vehicle charging enabled = 0,<br>H'102.3: Charging current request = 0)
        else Position of a shift lever other than in ‘parking’
            EV->>ChargingStation: Vehicle CAN data( H'102.5.1: Vehicle shift position = 1,<br>H'102.3: Charging current request = 0)
        end
        Note left of ChargingStation: C-time <= 0.5s / T-time 2.5s
        ChargingStation->>CSMS: TransactionEventRequest(eventType = Updated, transactionId = AB1234,<br>triggerReason = ChargingStateChanged, chargingState = SuspendedEV, ...)
        CSMS-->>ChargingStation: TransactionEventResponse(...)
        ChargingStation->>EV: Charger CAN data( H'109.5.5: Charging stop control = 1)
        Note right of EV: Start C-time 2.0s (v1.1)
        Note left of ChargingStation: Start T-time 4.0s
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State F (Termination of charging)
        ChargingStation->>ChargingStation: Stop energy offer
        alt Output current <= 5A
            Note left of ChargingStation: C-time <= 2.5s / T-time 3.0s (v2.0.1)
            ChargingStation->>EV: Charger CAN data( H'109.5.0: Charger status = 0)
            Note right of EV: T-time From (Switch k) = OFF <= 2.5s (v1.1)
        end
        Note right of EV: C-time <= 0.5s (v2.0.1)
        Note right of EV: Start C-time 2.0s (v1.1)
        Note left of ChargingStation: End T-time 4.0s
        EV->>ChargingStation: "Vehicle stop charge permission" signal (Switch k) = OFF
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State G (EV contactor welding detection)
        EV->>EV: Open contactor
        Note right of EV: C-time <= 4.0s / T-time 10.0s
        EV->>ChargingStation: Vehicle CAN data( H'102.5.3: Vehicle status = 1)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State H (Output voltage check)
        Note left of ChargingStation: C-time <= 0.5s / T-time 2.5s
        ChargingStation->>EV: "Charge sequence signal 2 = OFF"
        ChargingStation->>ChargingStation: Wait for 0.5s
        Note left of ChargingStation: C-time From (Switch d2) = OFF <= 1.0s / T-time 3.0s
        ChargingStation->>EV: "Charge sequence signal 1 = OFF"
        ChargingStation->>ChargingStation: Drop output voltage
        alt output voltage <= 10V
            Note left of ChargingStation: C-time <= 2.0s / T-time 4.0s
            ChargingStation->>EV: Charger CAN data( H'109.5.2: Energizing state = 0)
        end
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State I (Termination of CAN communication)
        Note right of EV: C-time <= 0.5s / T-time 2.5s
        EV-->>ChargingStation: End of Vehicle CAN data(H'100, H'101, H'102)
        Note left of ChargingStation: C-time <= 0.5s
        ChargingStation-->>EV: End of Charger CAN data(H'108, H'109)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State B (Vehicle connection)
        EVDriver->>ChargingStation: Authorize stop/unlock connector (If not fixed)
        ChargingStation->>CSMS: TransactionEventRequest(eventType = Updated, transactionId = AB1234,<br>triggerReason = StopAuthorized, idToken.id = 1234, ...)
        CSMS-->>ChargingStation: TransactionEventResponse(idTokenInfo.status = Accepted, ...)
        ChargingStation->>ChargingStation: Unlock connector (If not fixed)
        ChargingStation->>CSMS: TransactionEventRequest(eventType = Updated, transactionId = AB1234,<br>triggerReason = ChargingStateChanged, chargingState = EVConnected, ...)
        CSMS-->>ChargingStation: TransactionEventResponse(...)
        EVDriver->>ChargingStation: Unplug cable (If not fixed)
        EVDriver->>EV: Unplug cable
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State A (No vehicle connection)
        ChargingStation->>CSMS: StatusNotificationRequest(status = Available)
        CSMS-->>ChargingStation: StatusNotificationResponse()
        ChargingStation->>CSMS: TransactionEventRequest(eventType = Ended, transactionId = AB1234,<br>triggerReason = EVCommunicationLost, chargingState = Idle, stoppedReason = StoppedByEV OR SOCLimitReached, ...)
        CSMS-->>ChargingStation: TransactionEventResponse(...)
    end
```

*Figure 4. Sequence diagram: Stop by EV*

#### 4.1.5. Stop by EV (abnormal)

The sequence diagram below describes OCPP 2.x and CHAdeMO message flows between the systems, when the EV initiates an
abnormal stop of the charging session.

> **NOTE:** An abnormal stop by a EV can occur for example in case of; Battery overvoltage, battery undervoltage,
> battery current deviation, high battery temperature, battery voltage deviation, etc.

```mermaid
sequenceDiagram
    participant EV
    participant EVDriver as EV Driver
    participant ChargingStation as Charging Station
    participant CSMS
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State E (Charging)
        alt
            EV->>ChargingStation: Vehicle CAN data( H'102.4.X: Fault flag = 1)
            Note right of EV: A H'102.4 fault flag:<br>0 = Battery overvoltage,<br>1 = Battery undervoltage,<br>2 = Battery current deviation error,<br>3 = High battery temperature,<br>4 = Battery voltage deviation error
        else
            EV->>ChargingStation: Vehicle CAN data( H'102.5.2: Charging system error = 1)
        end
        EV->>ChargingStation: Vehicle CAN data( H'102.3: Charging current request = 0)
        Note left of ChargingStation: C-time <= 0.5s / T-time 2.5s
        ChargingStation->>CSMS: TransactionEventRequest(eventType = Updated, transactionId = AB1234,<br>triggerReason = AbnormalCondition, chargingState = SuspendedEV, ...)
        CSMS-->>ChargingStation: TransactionEventResponse(...)
        ChargingStation->>EV: Charger CAN data( H'109.5.5: Charging stop control = 1)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State F (Termination of charging)
        ChargingStation->>ChargingStation: Stop energy offer
        alt Output current <= 5A
            Note right of EV: T-time 2.5s
            ChargingStation->>EV: Charger CAN data( H'109.5.0: Charger status = 0)
        end
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State G (EV contactor welding detection)
        EV->>EV: Open contactor
        Note right of EV: C-time <= 4.0s / T-time 10.0s
        EV->>ChargingStation: Vehicle CAN data( H'102.5.3: Vehicle status = 1)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State H (Output voltage check)
        Note left of ChargingStation: C-time <= 0.5s / T-time 2.5s
        ChargingStation->>EV: "Charge sequence signal 2 = OFF"
        ChargingStation->>ChargingStation: Wait for 0.5s
        Note left of ChargingStation: C-time From (Switch d2) = OFF <= 1.0s / T-time 3.0s
        ChargingStation->>EV: "Charge sequence signal 1 = OFF"
        ChargingStation->>ChargingStation: Drop output voltage
        alt output voltage <= 10V
            Note left of ChargingStation: C-time <= 2.0s / T-time 4.0s
            ChargingStation->>EV: Charger CAN data( H'109.5.2: Energizing state = 0)
        end
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State I (Termination of CAN communication)
        Note right of EV: C-time <= 0.5s / T-time 2.5s
        EV-->>ChargingStation: End of Vehicle CAN data(H'100, H'101, H'102)
        Note left of ChargingStation: C-time <= 0.5s
        ChargingStation-->>EV: End of Charger CAN data(H'108, H'109)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State B (Vehicle connection)
        EVDriver->>ChargingStation: Authorize stop/unlock connector (If not fixed)
        ChargingStation->>CSMS: TransactionEventRequest(eventType = Updated, transactionId = AB1234,<br>triggerReason = StopAuthorized, idToken.id = 1234, ...)
        CSMS-->>ChargingStation: TransactionEventResponse(idTokenInfo.status = Accepted, ...)
        ChargingStation->>ChargingStation: Unlock connector (If not fixed)
        ChargingStation->>CSMS: TransactionEventRequest(eventType = Updated, transactionId = AB1234,<br>triggerReason = ChargingStateChanged, chargingState = EVConnected, ...)
        CSMS-->>ChargingStation: TransactionEventResponse(...)
        EVDriver->>ChargingStation: Unplug cable (If not fixed)
        EVDriver->>EV: Unplug cable
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State A (No vehicle connection)
        ChargingStation->>CSMS: StatusNotificationRequest(status = Available)
        CSMS-->>ChargingStation: StatusNotificationResponse()
        ChargingStation->>CSMS: TransactionEventRequest(eventType = Ended, transactionId = AB1234,<br>triggerReason = EVCommunicationLost, chargingState = Idle, stoppedReason = StoppedByEV, ...)
        CSMS-->>ChargingStation: TransactionEventResponse(...)
    end
```

*Figure 5. Sequence diagram: Stop by EV (abnormal)*

#### 4.1.6. Dynamic control

The sequence diagram below describes OCPP 2.x and CHAdeMO message flows between the systems, when the CSMS provides a
charging profile to the charging station, to request a charging current change.

```mermaid
sequenceDiagram
    participant EV
    participant EVDriver as EV Driver
    participant ChargingStation as Charging Station
    participant CSMS
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State C (Information exchange before charging)
        Note right of EV: C-time <= 4.0s / T-time 6.0s
        EV->>ChargingStation: Vehicle CAN data( H'100: Minimum charge current, Minimum battery voltage, Maximum battery voltage, Charged rate constant value<br>H'101: Maximum charging time, Estimated charging time, Total capacity of traction battery<br>H'102.(0/1/2/6): CHAdeMO protocol number, Target battery voltage, State of charge<br>Extended function:<br>H'110.0.0: Dynamic control = 1)
        Note left of ChargingStation: C-time <= 0.5s / T-time 2.5s
        ChargingStation->>EV: Charger CAN data( H'108: Welding detection, Available output voltage, Available output current, Threshold voltage<br>H'109: CHAdeMO protocol number, Present output voltage, Present charging current, Remaining charging time<br>Extended function:<br>H'118.0.0: Dynamic control = 1)
        opt
            ChargingStation->>CSMS: TransactionEventRequest(eventType = Updated, transactionId = AB1234,<br>timestamp, chargingState = SuspendedEV, triggerReason = ChargingStateChanged, ...)
            CSMS-->>ChargingStation: TransactionEventResponse(...)
        end
        EV->>ChargingStation: "Vehicle start charge permission" signal
        Note right of EV: C-time From (f)=ON <= 6.0s AND within 1.0s from Switch(k)=ON
        Note left of ChargingStation: End T-time 8.0s
        EV->>ChargingStation: Vehicle CAN data( H'102.5.0: Vehicle charging enabled = 1)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State D (Connector lock and insulation test)
        opt
            ChargingStation->>CSMS: TransactionEventRequest(eventType = Updated, transactionId = AB1234,<br>timestamp, chargingState = SuspendedEVSE, triggerReason = ChargingStateChanged, ...)
            CSMS-->>ChargingStation: TransactionEventResponse(...)
        end
        alt if cable not permanently attached
            ChargingStation->>ChargingStation: lock connector
        end
        Note left of ChargingStation: C-time <= 20.0s / T-time 22.0s
        ChargingStation->>EV: "Charge sequence signal 2 = ON"
        EV->>EV: EV contactor = CLOSE
        Note right of EV: C-time <= 2.0s / T-time 4.0s
        EV->>ChargingStation: Vehicle CAN data( H'102.5.3: Vehicle status = 0)
        EV->>EV: Wait for 1.0s
        ChargingStation->>ChargingStation: start energy offer
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State E (Charging)
        Note right of EV: C-time From (e) = ON <= 2.0s / T-time 4.0s
        EV->>ChargingStation: Vehicle CAN data( H'102.3: Charging current request > 0A,<br>H'102.6: State of Charge)
        ChargingStation->>CSMS: TransactionEventRequest(eventType = Updated, transactionId = AB1234,<br>timestamp, chargingState = Charging, triggerReason = ChargingStateChanged, meterValues, ...)
        CSMS-->>ChargingStation: TransactionEventResponse(...)
        Note left of ChargingStation: C-time <= 0.5s / T-time 2.5s
        ChargingStation->>EV: Charger CAN data( H'109.5.0: Charger status = 1,<br>H'109.5.5: Charging stop control = 0
        CSMS->>ChargingStation: SetChargingProfileRequest(chargingProfile)
        ChargingStation-->>CSMS: SetChargingProfileResponse(status = Accepted)
        ChargingStation->>EV: Charger CAN data( H'108.3: Available output current)
        EV->>ChargingStation: Vehicle CAN data( H'102.3: Charging current request)
        ChargingStation->>CSMS: TransactionEventRequest(eventType = Updated, transactionId = AB1234,<br>timestamp, triggerReason = ChargingRateChanged, meterValues, ...)
        CSMS-->>ChargingStation: TransactionEventResponse(...)
        ChargingStation->>EV: Charger CAN data( H'108.6.0: Permission to reset the maximum charging time = 1)
        Note right of EV: C-time <= 6s
        EV->>ChargingStation: Vehicle CAN data( H'101.1, H'101.2: Maximum charging time)
        Note left of ChargingStation: 10s after H’118.6.0
        ChargingStation->>EV: Charger CAN data( H'109.6, H'109.7: Remaining charging time)
    end
```

*Figure 6. Sequence diagram: Dynamic control*

#### 4.1.7. Bidirectional charging

The sequence diagram below describes OCPP 2.1 and CHAdeMO message flow when a charging profile for discharging is
provided by CSMS. Bidirectional charging is identical to the flow showed above in "Dynamic control", with the only
exception that discharging currents are provided towards to EV. This diagram is simplified compared to "Dynamic control"
in the sense that is does not show the various charging states C, D, E.

```mermaid
sequenceDiagram
    participant EV
    participant ChargingStation as Charging Station
    participant CSMS
    Note over ChargingStation: Transaction has started
    EV->>ChargingStation: evChargingParameters(<br>'100.0#59;H'102.3#59; H'100.2,3#59; H'100.4,5#59;H'200.0)
    ChargingStation->>EV: evseChargingParameters
    EV->>ChargingStation: SoC
    ChargingStation->>CSMS: NotifyEVChargingNeedsRequest(<br>minChargeCurrent, maxChargeCurrent,<br>minVoltage, maxVoltage,<br>maxDischargeCurrent)
    CSMS-->>ChargingStation: NotifyEVChargingNeedsResponse()
    CSMS->>ChargingStation: SetChargingProfileRequest( "TxProfile", "CentralSetpoint",<br>v2xSchedule )
    ChargingStation-->>CSMS: SetChargingProfileResponse( Accepted )
    loop Updating power setpoint every schedule period
        ChargingStation->>ChargingStation: Adjust power to value in schedule period
        ChargingStation->>EV: Discharge current (H'208.0)
    end
```

### 4.2. Sequence Diagrams for OCPP 1.6 and CHAdeMO

This section contains all sequence diagrams related to OCPP 1.6 in correspondence with CHAdeMO 1.1 and 2.0.1.

> **NOTE:** There is almost no difference between the message flows of CHAdeMO 1.1 and 2.0.1. Therefore no separate
> sequence diagrams were needed. Differences between the versions are marked by notes.

#### 4.2.1. Start charging session

The sequence diagram below describes OCPP 1.6 and CHAdeMO message flows between the systems, when starting a charging
session.

```mermaid
sequenceDiagram
    participant EV
    participant EVDriver as EV Driver
    participant ChargingStation as Charging Station
    participant CSMS
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State A (No vehicle connection)
        EVDriver->>EV: plugin cable
        EVDriver->>ChargingStation: plugin cable (If not fixed)
        ChargingStation->>CSMS: StatusNotification.req(status = Preparing, ...)
        CSMS-->>ChargingStation: StatusNotification.conf()
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State B (Vehicle connection)
        EVDriver->>ChargingStation: Authorize start
        ChargingStation->>CSMS: Authorize.req(idTag = 1234)
        CSMS-->>ChargingStation: Authorize.conf(idTagInfo.status = Accepted, ...)
        EV->>ChargingStation: "Charge sequence signal 1 = ON"
        Note left of ChargingStation: Start T-time 8.0s
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State C (Information exchange before charging)
        Note right of EV: C-time <= 4.0s / T-time 6.0s
        EV->>ChargingStation: Vehicle CAN data( H'100: Minimum charge current, Minimum battery voltage, Maximum battery voltage, Charged rate constant value<br>H'101 = Maximum charging time, Estimated charging time, Total capacity of traction battery<br>H'102.(0/1/2/6) = CHAdeMO protocol number, Target battery voltage, State of charge)
        Note left of ChargingStation: C-time <= 0.5s / T-time 2.5s
        ChargingStation->>EV: Charger CAN data( H'108: Welding detection, Available output voltage, Available output current, Threshold voltage<br>H'109: CHAdeMO protocol number, Present output voltage, Present charging current, Remaining charging time)
        opt
            ChargingStation->>CSMS: StatusNotification.req(status = SuspendedEV, ...)
            CSMS-->>ChargingStation: StatusNotification.conf()
        end
        EV->>ChargingStation: "Vehicle start charge permission" signal
        Note right of EV: C-time From (f)=ON <= 6.0s AND within 1.0s from Switch(k)=ON
        Note left of ChargingStation: End T-time 8.0s
        EV->>ChargingStation: Vehicle CAN data( H'102.5.0: Vehicle charging enabled = 1)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State D (Connector lock and insulation test)
        opt
            ChargingStation->>CSMS: StatusNotification.req(status = SuspendedEVSE, ...)
            CSMS-->>ChargingStation: StatusNotification.conf()
        end
        alt if cable not permanently attached
            ChargingStation->>ChargingStation: lock connector
        end
        Note left of ChargingStation: C-time <= 20.0s / T-time 22.0s
        ChargingStation->>EV: "Charge sequence signal 2 = ON"
        EV->>EV: EV contactor = CLOSE
        Note right of EV: C-time <= 2.0s / T-time 4.0s
        EV->>ChargingStation: Vehicle CAN data( H'102.5.3: Vehicle status = 0)
        EV->>EV: Wait for 1.0s
        ChargingStation->>ChargingStation: start energy offer
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State E (Charging)
        Note right of EV: C-time From (e) = ON <= 2.0s / T-time 4.0s
        EV->>ChargingStation: Vehicle CAN data( H'102.3: Charging current request > 0A,<br>H'102.6: State of Charge)
        ChargingStation->>CSMS: StatusNotification.req(status = Charging, ...)
        CSMS-->>ChargingStation: StatusNotification.conf()
        ChargingStation->>CSMS: StartTransaction.req(idTag = 1234, connectorId = 1, timestamp, ...)
        CSMS-->>ChargingStation: StartTransaction.conf(transactionId = AB1234, ...)
        Note left of ChargingStation: C-time <= 0.5s / T-time 2.5s
        ChargingStation->>EV: Charger CAN data( H'109.5.0: Charger status = 1,<br>H'109.5.5: Charging stop control = 0
    end
```

*Figure 7. Sequence diagram: Start charging session*

#### 4.2.2. Stop by Charging Station

The sequence diagram below describes OCPP 1.6 and CHAdeMO message flows between the systems, when the charging station
initiates a stop of the charging session.

```mermaid
sequenceDiagram
    participant EV
    participant EVDriver as EV Driver
    participant ChargingStation as Charging Station
    participant CSMS
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State E (Charging)
        EVDriver->>ChargingStation: Authorize stop
        ChargingStation->>EV: Charger CAN data( H'109.5.5: Charging stop control = 1)
        Note right of EV: Start C-time 2.0s (v1.1)
        Note left of ChargingStation: Start T-time 4.0s
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State F (Termination of charging)
        ChargingStation->>ChargingStation: Stop energy offer
        alt Output current <= 5A
            Note over EVDriver: C-time <= 2.5s / T-time 3.0s (v2.0.1)
            ChargingStation->>EV: Charger CAN data( H'109.5.0: Charger status = 0)
            Note right of EV: T-time From (Switch k) = OFF <= 2.5s (v1.1)
            opt
                ChargingStation->>CSMS: StatusNotification.req(status = SuspendedEVSE, ...)
                CSMS-->>ChargingStation: StatusNotification.conf()
            end
        end
        Note right of EV: C-time <= 0.5s (v2.0.1)
        Note right of EV: Start C-time 2.0s (v1.1)
        Note left of ChargingStation: End T-time 4.0s
        EV->>ChargingStation: "Vehicle stop charge permission" signal (Switch k) = OFF
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State G (EV contactor welding detection)
        EV->>EV: Open contactor
        Note right of EV: C-time <= 4.0s / T-time 10.0s
        EV->>ChargingStation: Vehicle CAN data( H'102.5.3: Vehicle status = 1)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State H (Output voltage check)
        Note left of ChargingStation: C-time <= 0.5s / T-time 2.5s
        ChargingStation->>EV: "Charge sequence signal 2 = OFF"
        ChargingStation->>ChargingStation: Wait for 0.5s
        Note over EVDriver: C-time From (Switch d2) = OFF <= 1.0s / T-time 3.0s
        ChargingStation->>EV: "Charge sequence signal 1 = OFF"
        ChargingStation->>ChargingStation: Drop output voltage
        alt output voltage <= 10V
            Note left of ChargingStation: C-time <= 2.0s / T-time 4.0s
            ChargingStation->>EV: Charger CAN data( H'109.5.2: Energizing state = 0)
            ChargingStation->>CSMS: StopTransaction.req(transactionId = AB1234, idTag = 1234, reason = Local, timestamp, ...)
            CSMS-->>ChargingStation: StopTransaction.conf(...)
            ChargingStation->>CSMS: StatusNotification.req(status = Finishing, ...)
            CSMS-->>ChargingStation: StatusNotification.conf()
            ChargingStation->>ChargingStation: Unlock connector (If not fixed)
        end
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State I (Termination of CAN communication)
        Note right of EV: C-time <= 0.5s / T-time 2.5s
        EV-->>ChargingStation: End of Vehicle CAN data(H'100, H'101, H'102)
        Note left of ChargingStation: C-time <= 0.5s
        ChargingStation-->>EV: End of Charger CAN data(H'108, H'109)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State B (Vehicle connection)
        EVDriver->>ChargingStation: Unplug cable (If not fixed)
        EVDriver->>EV: Unplug cable
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State A (No vehicle connection)
        ChargingStation->>CSMS: StatusNotification.req(status = Available, ...)
        CSMS-->>ChargingStation: StatusNotification.conf()
    end
```

*Figure 8. Sequence diagram: Stop by Charging Station*

#### 4.2.3. Stop by Charging Station (abnormal)

The sequence diagram below describes OCPP 1.6 and CHAdeMO message flows between the systems, when the charging station
initiates an abnormal stop of the charging session.

> **NOTE:** An abnormal stop by a charging station can occur for example in case of; Ground fault, overcurrent fault,
> power loss, power quality, emergency stop, etc.

> **NOTE:** In case of a power failure, it might not be possible to send the OCPP messages at that time. In this case
> the transaction-related OCPP messages must be queued as described at the OCPP specification.

> **NOTE:** In case an error occurs prior to charging, the Charging Station will only send a StopTransaction.req if it
> already sent/queued a StartTransaction.req. The chance of this happening is low, because when using OCPP 1.6, the
> transaction will always start during state E.

```mermaid
sequenceDiagram
    participant EV
    participant EVDriver as EV Driver
    participant ChargingStation as Charging Station
    participant CSMS
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State E (Charging)
        alt
            ChargingStation->>EV: Charger CAN data( H'109.5.1: Charger error = 1)
        else
        else
            ChargingStation->>EV: Charger CAN data( H'109.5.4: Charging system error = 1,<br>H'109.5.5: Charging stop control = 1,<br>H'108.0.0: Welding detection Identifier = 0 (v2.0.1))
        end
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State F (Termination of charging)
        ChargingStation->>ChargingStation: Stop energy offer
        alt Output current <= 5A
            Note right of EV: T-time 2.5s
            ChargingStation->>EV: Charger CAN data( H'109.5.0: Charger status = 0)
            ChargingStation->>CSMS: StatusNotification.req(status = Faulted, errorCode = <See note>, ...)
            Note right of ChargingStation: Possible errorCodes that may cause the suspension of a transaction:<br>GroundFailure,<br>HighTemperature,<br>InternalError,<br>OverCurrentFailure<br>OverVoltage,<br>UnderVoltage,<br>OtherError
            CSMS-->>ChargingStation: StatusNotification.conf()
        end
        Note over EVDriver: Start T-time 2.5s
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State H (Output voltage check)
        Note left of ChargingStation: C-time <= 0.5s
        EV->>ChargingStation: "Charge sequence signal 1 = OFF"
        Note left of ChargingStation: C-time <= 0.5s
        EV->>EV: Open contactor
        EV->>ChargingStation: Vehicle CAN data( H'102.5.3: Vehicle status = 1)
        Note over EVDriver: C-time From (Switch d2) = OFF <= 1.0s / T-time 3.0s
        Note left of EVDriver: End T-time 2.5s
        ChargingStation->>EV: "Charge sequence signal 2 = OFF"
        ChargingStation->>ChargingStation: Drop output voltage
        alt output voltage <= 10V
            Note left of ChargingStation: C-time <= 2.0s / T-time 4.0s
            ChargingStation->>EV: Charger CAN data( H'109.5.2: Energizing state = 0)
            ChargingStation->>CSMS: StopTransaction.req(transactionId = AB1234, idTag = 1234, reason = <See note>, timestamp, ...)
            Note right of ChargingStation: Possible values for reason:<br>PowerLoss,<br>EmergencyStop,<br>Other
            CSMS-->>ChargingStation: StopTransaction.conf(...)
            ChargingStation->>CSMS: StatusNotification.req(status = Finishing, ...)
            CSMS-->>ChargingStation: StatusNotification.conf()
            ChargingStation->>ChargingStation: Unlock connector (If not fixed)
        end
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State I (Termination of CAN communication)
        Note right of EV: C-time <= 0.5s / T-time 2.5s
        EV-->>ChargingStation: End of Vehicle CAN data(H'100, H'101, H'102)
        Note left of ChargingStation: C-time <= 0.5s
        ChargingStation-->>EV: End of Charger CAN data(H'108, H'109)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State B (Vehicle connection)
        EVDriver->>ChargingStation: Unplug cable (If not fixed)
        EVDriver->>EV: Unplug cable
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State A (No vehicle connection)
        ChargingStation->>CSMS: StatusNotification.req(status = Available, ...)
        CSMS-->>ChargingStation: StatusNotification.conf()
    end
```

*Figure 9. Sequence diagram: Stop by Charging Station (abnormal)*

#### 4.2.4. Stop by EV

The sequence diagram below describes OCPP 1.6 and CHAdeMO message flows between the systems, when the EV initiates a
stop of the charging session.

```mermaid
sequenceDiagram
    participant EV
    participant EVDriver as EV Driver
    participant ChargingStation as Charging Station
    participant CSMS
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State E (Charging)
        alt EV disables charging
            EV->>ChargingStation: Vehicle CAN data( H'102.5.0: Vehicle charging enabled = 0,<br>H'102.3: Charging current request = 0)
        else Position of a shift lever other than in ‘parking’
            EV->>ChargingStation: Vehicle CAN data( H'102.5.1: Vehicle shift position = 1,<br>H'102.3: Charging current request = 0)
        end
        Note left of ChargingStation: C-time <= 0.5s / T-time 2.5s
        ChargingStation->>CSMS: StatusNotification.req(status = SuspendedEV, ...)
        CSMS-->>ChargingStation: StatusNotification.conf()
        ChargingStation->>EV: Charger CAN data( H'109.5.5: Charging stop control = 1)
        Note right of EV: Start C-time 2.0s (v1.1)
        Note left of ChargingStation: Start T-time 4.0s
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State F (Termination of charging)
        ChargingStation->>ChargingStation: Stop energy offer
        alt Output current <= 5A
            Note left of ChargingStation: C-time <= 2.5s / T-time 3.0s (v2.0.1)
            ChargingStation->>EV: Charger CAN data( H'109.5.0: Charger status = 0)
            Note right of EV: T-time From (Switch k) = OFF <= 2.5s (v1.1)
        end
        Note right of EV: C-time <= 0.5s (v2.0.1)
        Note right of EV: Start C-time 2.0s (v1.1)
        Note left of ChargingStation: End T-time 4.0s
        EV->>ChargingStation: "Vehicle stop charge permission" signal (Switch k) = OFF
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State G (EV contactor welding detection)
        EV->>EV: Open contactor
        Note right of EV: C-time <= 4.0s / T-time 10.0s
        EV->>ChargingStation: Vehicle CAN data( H'102.5.3: Vehicle status = 1)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State H (Output voltage check)
        Note left of ChargingStation: C-time <= 0.5s / T-time 2.5s
        ChargingStation->>EV: "Charge sequence signal 2 = OFF"
        ChargingStation->>ChargingStation: Wait for 0.5s
        Note left of ChargingStation: C-time From (Switch d2) = OFF <= 1.0s / T-time 3.0s
        ChargingStation->>EV: "Charge sequence signal 1 = OFF"
        ChargingStation->>ChargingStation: Drop output voltage
        alt output voltage <= 10V
            Note left of ChargingStation: C-time <= 2.0s / T-time 4.0s
            ChargingStation->>EV: Charger CAN data( H'109.5.2: Energizing state = 0)
            ChargingStation->>CSMS: StopTransaction.req(transactionId = AB1234, idTag = 1234, timestamp, ...)
            CSMS-->>ChargingStation: StopTransaction.conf(...)
            ChargingStation->>CSMS: StatusNotification.req(status = Finishing, ...)
            CSMS-->>ChargingStation: StatusNotification.conf()
        end
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State I (Termination of CAN communication)
        Note right of EV: C-time <= 0.5s / T-time 2.5s
        EV-->>ChargingStation: End of Vehicle CAN data(H'100, H'101, H'102)
        Note left of ChargingStation: C-time <= 0.5s
        ChargingStation-->>EV: End of Charger CAN data(H'108, H'109)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State B (Vehicle connection)
        EVDriver->>ChargingStation: Authorize stop/unlock connector (If not fixed)
        ChargingStation->>ChargingStation: Unlock connector (If not fixed)
        EVDriver->>ChargingStation: Unplug cable (If not fixed)
        EVDriver->>EV: Unplug cable
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State A (No vehicle connection)
        ChargingStation->>CSMS: StatusNotification.req(status = Available, ...)
        CSMS-->>ChargingStation: StatusNotification.conf()
    end
```

*Figure 10. Sequence diagram: Stop by EV*

#### 4.2.5. Stop by EV (abnormal)

The sequence diagram below describes OCPP 1.6 and CHAdeMO message flows between the systems, when the EV initiates an
abnormal stop of the charging session.

> **NOTE:** An abnormal stop by a EV can occur for example in case of; Battery overvoltage, battery undervoltage,
> battery current deviation, high battery temperature, battery voltage deviation, etc.

```mermaid
sequenceDiagram
    participant EV
    participant EVDriver as EV Driver
    participant ChargingStation as Charging Station
    participant CSMS
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State E (Charging)
        alt
            EV->>ChargingStation: Vehicle CAN data( H'102.4.X: Fault flag = 1)
            Note right of EV: A H'102.4 fault flag:<br>0 = Battery overvoltage,<br>1 = Battery undervoltage,<br>2 = Battery current deviation error,<br>3 = High battery temperature,<br>4 = Battery voltage deviation error
        else
            EV->>ChargingStation: Vehicle CAN data( H'102.5.2: Charging system error = 1)
        end
        EV->>ChargingStation: Vehicle CAN data( H'102.3: Charging current request = 0)
        Note left of ChargingStation: C-time <= 0.5s / T-time 2.5s
        ChargingStation->>CSMS: StatusNotification.req(status = SuspendedEV / Faulted, ...)
        CSMS-->>ChargingStation: StatusNotification.conf()
        ChargingStation->>EV: Charger CAN data( H'109.5.5: Charging stop control = 1)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State F (Termination of charging)
        ChargingStation->>ChargingStation: Stop energy offer
        alt Output current <= 5A
            Note right of EV: T-time 2.5s
            ChargingStation->>EV: Charger CAN data( H'109.5.0: Charger status = 0)
        end
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State G (EV contactor welding detection)
        EV->>EV: Open contactor
        Note right of EV: C-time <= 4.0s / T-time 10.0s
        EV->>ChargingStation: Vehicle CAN data( H'102.5.3: Vehicle status = 1)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State H (Output voltage check)
        Note left of ChargingStation: C-time <= 0.5s / T-time 2.5s
        ChargingStation->>EV: "Charge sequence signal 2 = OFF"
        ChargingStation->>ChargingStation: Wait for 0.5s
        Note left of ChargingStation: C-time From (Switch d2) = OFF <= 1.0s / T-time 3.0s
        ChargingStation->>EV: "Charge sequence signal 1 = OFF"
        ChargingStation->>ChargingStation: Drop output voltage
        alt output voltage <= 10V
            Note left of ChargingStation: C-time <= 2.0s / T-time 4.0s
            ChargingStation->>EV: Charger CAN data( H'109.5.2: Energizing state = 0)
            ChargingStation->>CSMS: StopTransaction.req(transactionId = AB1234, idTag = 1234, timestamp, ...)
            CSMS-->>ChargingStation: StopTransaction.conf(...)
            ChargingStation->>CSMS: StatusNotification.req(status = Finishing, ...)
            CSMS-->>ChargingStation: StatusNotification.conf()
        end
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State I (Termination of CAN communication)
        Note right of EV: C-time <= 0.5s / T-time 2.5s
        EV-->>ChargingStation: End of Vehicle CAN data(H'100, H'101, H'102)
        Note left of ChargingStation: C-time <= 0.5s
        ChargingStation-->>EV: End of Charger CAN data(H'108, H'109)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State B (Vehicle connection)
        EVDriver->>ChargingStation: Authorize stop/unlock connector (If not fixed)
        ChargingStation->>ChargingStation: Unlock connector (If not fixed)
        EVDriver->>ChargingStation: Unplug cable (If not fixed)
        EVDriver->>EV: Unplug cable
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State A (No vehicle connection)
        ChargingStation->>CSMS: StatusNotification.req(status = Available, ...)
        CSMS-->>ChargingStation: StatusNotification.conf()
    end
```

*Figure 11. Sequence diagram: Stop by EV (abnormal)*

#### 4.2.6. Dynamic control

The sequence diagram below describes OCPP 1.6 and CHAdeMO message flows between the systems, when the CSMS provides a
charging profile to the charging station, to request a charging current change.

```mermaid
sequenceDiagram
    participant EV
    participant EVDriver as EV Driver
    participant ChargingStation as Charging Station
    participant CSMS
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State C (Information exchange before charging)
        Note right of EV: C-time <= 4.0s / T-time 6.0s
        EV->>ChargingStation: Vehicle CAN data( H'100: Minimum charge current, Minimum battery voltage, Maximum battery voltage, Charged rate constant value<br>H'101: Maximum charging time, Estimated charging time, Total capacity of traction battery<br>H'102.(0/1/2/6): CHAdeMO protocol number, Target battery voltage, State of charge<br>Extended function:<br>H'110.0.0: Dynamic control = 1)
        Note left of ChargingStation: C-time <= 0.5s / T-time 2.5s
        ChargingStation->>EV: Charger CAN data( H'108: Welding detection, Available output voltage, Available output current, Threshold voltage<br>H'109: CHAdeMO protocol number, Present output voltage, Present charging current, Remaining charging time<br>Extended function:<br>H'118.0.0: Dynamic control = 1)
        opt
            ChargingStation->>CSMS: StatusNotification.req(status = SuspendedEV, ...)
            CSMS-->>ChargingStation: StatusNotification.conf()
        end
        EV->>ChargingStation: "Vehicle start charge permission" signal
        Note right of EV: C-time From (f)=ON <= 6.0s AND within 1.0s from Switch(k)=ON
        Note left of ChargingStation: End T-time 8.0s
        EV->>ChargingStation: Vehicle CAN data( H'102.5.0: Vehicle charging enabled = 1)
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State D (Connector lock and insulation test)
        opt
            ChargingStation->>CSMS: StatusNotification.req(status = SuspendedEVSE, ...)
            CSMS-->>ChargingStation: StatusNotification.conf()
        end
        alt if cable not permanently attached
            ChargingStation->>ChargingStation: lock connector
        end
        Note left of ChargingStation: C-time <= 20.0s / T-time 22.0s
        ChargingStation->>EV: "Charge sequence signal 2 = ON"
        EV->>EV: EV contactor = CLOSE
        Note right of EV: C-time <= 2.0s / T-time 4.0s
        EV->>ChargingStation: Vehicle CAN data( H'102.5.3: Vehicle status = 0)
        EV->>EV: Wait for 1.0s
        ChargingStation->>ChargingStation: start energy offer
    end
    rect rgba(128, 128, 128, 0.08)
        Note over EV,CSMS: State E (Charging)
        Note right of EV: C-time From (e) = ON <= 2.0s / T-time 4.0s
        EV->>ChargingStation: Vehicle CAN data( H'102.3: Charging current request > 0A,<br>H'102.6: State of Charge)
        ChargingStation->>CSMS: StatusNotification.req(status = Charging, ...)
        CSMS-->>ChargingStation: StatusNotification.conf()
        ChargingStation->>CSMS: StartTransaction.req(idTag = 1234, connectorId = 1, timestamp, ...)
        CSMS-->>ChargingStation: StartTransaction.conf(transactionId = AB1234, ...)
        Note left of ChargingStation: C-time <= 0.5s / T-time 2.5s
        ChargingStation->>EV: Charger CAN data( H'109.5.0: Charger status = 1,<br>H'109.5.5: Charging stop control = 0
        CSMS->>ChargingStation: SetChargingProfileRequest(chargingProfile)
        ChargingStation-->>CSMS: SetChargingProfileResponse(status = Accepted)
        ChargingStation->>EV: Charger CAN data( H'108.3: Available output current)
        EV->>ChargingStation: Vehicle CAN data( H'102.3: Charging current request)
        opt
            ChargingStation->>CSMS: StatusNotification.req(status = Charging, info = <Info regarding changed charging current>, ...)
            CSMS-->>ChargingStation: StatusNotification.conf()
        end
        ChargingStation->>EV: Charger CAN data( H'108.6.0: Permission to reset the maximum charging time = 1)
        Note right of EV: C-time <= 6s
        EV->>ChargingStation: Vehicle CAN data( H'101.1, H'101.2: Maximum charging time)
        Note left of ChargingStation: 10s after H’118.6.0
        ChargingStation->>EV: Charger CAN data( H'109.6, H'109.7: Remaining charging time)
    end
```

*Figure 12. Sequence diagram: Dynamic control*

## 5. Showing CHAdeMO Data in OCPP Device Model

### 5.1. Quick Introduction to OCPP Device Model

OCPP has a feature that is available as of release 2.x, called the Device Model, through which a charging station can
publish a list of components which consist of associated variables with their values. The charging station management
system can query these variables and can install monitors to be notified whenever these values exceed a certain
threshold or change more than a certain amount. Most variables will be read-only, but some variables are writable, which
means that the charging station management system can change their value.

```mermaid
classDiagram
    direction TB
    class Component {
        -name: string
        -«optional» instance: string
        -«optional» evse: EVSE/Connector
    }
    class Variable {
        -name: string
        -«optional» instance: string
    }
    class VariableMonitoring["Variable Monitoring"] {
        -monitor id: int
        -value: decimal
        -type: Monitor Type
        -severity: int
        -transaction: boolean
    }
    class MonitorType["Monitor Type"] {
        <<enumeration>>
        UpperThreshold
        LowerThreshold
        Delta
        Periodic
        PeriodicClockAligned
    }
    class VariableAttribute["Variable Attribute"] {
        -value: string
        -«optional» type: Attribute Type = Actual
        -«optional» mutability: Mutability Type = Read/Write
        -«optional» persistence: boolean
        -«optional» constant: boolean
    }
    class AttributeType["Attribute Type"] {
        <<enumeration>>
        Actual
        Target
        MinSet
        MaxSet
    }
    class VariableCharacteristics["Variable Characteristics"] {
        -dataType: Data Type
        -supportsMonitoring: boolean
        -«optional» unit: string
        -«optional» minLimit: int
        -«optional» maxLimit: int
        -«optional» valuesList: string
    }
    class DataType["Data Type"] {
        <<enumeration>>
        string
        decimal
        integer
        dateTime
        OptionList
        SequenceList
        MemberList
    }
    Component "1" <-- "*" Variable
    Variable "1" <-- "0..*" VariableMonitoring
    Variable "1" <-- "1..*" VariableAttribute
    Variable "1" <-- "0..1" VariableCharacteristics
    VariableMonitoring .. MonitorType
    AttributeType .. VariableAttribute
    VariableCharacteristics .. DataType
```

*Figure 13. Device Model structure*

A component can be part of the charging station as a whole, or it can be associated with a specific EVSE or connector.
There are components that are real physical components, such as an *AcDcConverter* (representing the AC-DC converter in
a DC charging station) and components that represent logical (software) components. These are called "controllers" in
the device model. One such example is the controller for OCPP communication of a charging station, which is named
*OCPPCommCtrlr*. Typical variables for an *AcDcConverter* are: *DCCurrent, DCVoltage, Power* and *Temperature*, which
are operational values reported by the converter. For an *OCPPCommCtrlr* there will be variables like:
*HeartbeatInterval, OfflineThreshold* and *ActiveNetworkProfile*, which are basically configuration parameters that can
be set by the charging station management system to influence OCPP behaviour.

### 5.2. CHAdeMO Data in Device Model

If we want to represent data from the CHAdeMO controller in the device model, then the obvious choice is to introduce a
component *CHAdeMOCtrlr*. Whereas only one *OCPPCommCtrlr* exists for the whole charging station, a dedicated
*CHAdeMOCtrlr* is needed for every CHAdeMO connector in the station.

Some of the information reported by CHAdeMO is really CHAdeMO-specific, but lot of the data is generic charging data,
such as power, current, voltage and state of charge. Such data might also be reported by other charging protocols, like
ISO 15118. It therefore makes sense to extract all generic charging data about the connected vehicle into a generic
component. We propose to call this component: *ConnectedEV*.

#### 5.2.1. What Can CHAdeMO Data Be Used For?

The following sections in this white paper describe the data that is coming from CHAdeMO and *can* be represented in
OCPP. This does not mean that every charging station will provide this information; that is up to the manufacturer. The
information in existing OCPP messages is sufficient to manage a charging session. It is not required to disclose this
data in order to support charging or smart charging.

Then why would a charging station management system be interested in these values? The information provided as part of
*CHAdeMOCtrlr* or *ConnectedEV* may be of interest for a couple or reasons:

1. For diagnostic purposes, e.g. to record the reason why the EV aborted charging; 2. For testing purposes, e.g. to
   check whether the EV really follows the supplied charging schedule; 3. For smart charging purposes, e.g. by using the
   information about battery capacity, the lowest acceptable current for charging or the remaining charging time, a
   smart charging schedule can be tailored to match the vehicle. For instance, when CSMS knows the value of the current
   below which the vehicle will stop charging (*DCCurrent(MinSet)*), it can use this to set the value of
   *minChargingRate* in an OCPP Charging Profile.

> **NOTE:** The text below is part of the OCPP 2.x specification for component *ConnectedEV* as a standardized component
> of the device model.

### 5.3. ConnectedEV for CHAdeMO

Data from the CHAdeMO controller about the charging session is reported via the *ConnectedEV* component. It is not
really a component of the charging station itself, but represents the electrical vehicle that is connected to a
connector of the charging station.

The power and current values provided by CHAdeMO can be used by a charging station management system for diagnostic
purposes or, for example, to verify that the charging station is correctly following limits that are given in a charging
schedule.

The charging station management system can use the energy and state of charge values to provide information about the
progress of charging to a user via a smartphone app or the data can be used to optimize a smart charging algorithm.

The charging state indicates error situations, that may cause charging to be suspended or stopped. This information is
useful for the charging station management system for diagnostic purposes.

#### Required variables

| VARIABLE | UNIT | CHADEMO VALUE |
| --- | --- | --- |
| Available | boolean | When true this means an EV is connected. When false, all other fields are meaningless and should be empty strings. |
| Vehicle ID: | | |
| VehicleId | string | Vehicle ID (H'710 + H'711 + H'712) Three times 8 bytes, represented as hexbinary encoded string, e.g. " 010203040A0B0C0D111213141A1B1C1D212223242A2B2C2D". A concatenation of H'710 + H'711 + H'712. |
| ProtocolAgreed | string | Lowest of Chademo protocol number from EV (H'102.0) and charger (H'109.0) Example for CHAdeMO 2.0.1: "CHAdeMO,3" (3 = version reported by CHAdeMO for v2.0.1) |
| ProtocolSupportedByEV["1"] to ProtocolSupportedByEV["20"] | multi-instance string | Chademo protocol number (H'102.0) supported by EV. For Chademo only the first instance ProtocolSupportedByEV["1"] is used. The other instances have an empty string as value. Reported as a string with the following comma-separated items:<br>“CHAdeMO,&lt;version>”. Example for CHAdeMO 2.0.1:<br>- ConnectedEV.ProtocolSupportedByEV["1"] = "CHAdeMO,3" |

#### Optional variables

> **NOTE:** In below table the notation "&lt;variable>(type)" refers to the *attributeType* &lt;type> of the variable.
> For example, "ACCurrent(MinSet)" refers to value of the *attributeType* `MinSet` of the variable ACCurrent.
> "DCCurrent(Target) refers to the value of the *attributeType* `Target` of the variable DCCurrent.

| VARIABLE | UNIT | CHADEMO VALUE |
| --- | --- | --- |
| Voltage and current values: | | |
| ACCurrent(MinSet) | A | - |
| ACCurrent(MaxSet) | A | - |
| ACVoltage(MaxSet) | V | - |
| DCCurrent(MinSet) | A | Minimum charge current (H'100.0) |
| DCCurrent(MaxSet) | A | Maximum charge current (H'102.3) |
| DCCurrent(Target) | A | Charging current request (H'108.3) If HighCurrentControl is true, use the value from Charging current request (extended) (H'110.1,2). |
| DCVoltage(MinSet) | V | Minimum battery voltage (H'100.2,3) |
| DCVoltage(MaxSet) | V | Maximum battery voltage (H'100.4,5) |
| DCVoltage(Target) | V | Target battery voltage (H'102.1,2) |
| DischargeDCCurrent(MaxSet) | A | Maximum discharge current (H'200.0) |
| DischargeDCCurrent(Target) | A | Discharging current request (H'208.0) |
| DischargeDCVoltage(MinSet) | V | Minimum battery discharging voltage (H'200.4,5) |
| Power, energy and time values: | | |
| EnergyImport(MaxSet) | Wh | Total capacity of traction battery * 100 (H'101.5,6) |
| EnergyImport(Target) | Wh | - |
| DepartureTime | dateTime | - |
| RemainingTimeBulk | s | - |
| RemainingTimeFull(MaxSet) | s | Maximum charging time * 60 (H'101.2) |
| RemainingTimeFull | s | Estimated charging time * 60 (H'101.3) |
| StateOfChargeBulk | % | - |
| StateOfCharge(MaxSet) | % | Charged rate reference constant (H'100.6) |
| StateOfCharge | % | State of charge (H'102.6) |
| ChargingCompleteBulk | boolean | - |
| ChargingCompleteFull | boolean | - |
| Error status values: | | |
| ChargingState with a memberlist consisting of the following values: | | |
| * BatteryOvervoltage | | Battery overvoltage (H'102.4.0) |
| * BatteryUndervoltage | | Battery undervoltage (H'102.4.1) |
| * ChargingCurrentDeviation | | Battery current deviation (H'102.4.2) |
| * BatteryTemperature | | High battery temperature (H'102.4.3) |
| * VoltageDeviation | | Battery voltage deviation (H'102.4.4) |
| * ChargingSystemError | | Charging system error (H'102.5.2) |
| * VehicleShiftPosition | | Vehicle shift position (H'102.5.1) |
| * VehicleChargingEnabled | | Vehicle charging enabled (H'102.5.0) |
| * ChargingSystemIncompatibility | | - |
| * ChargerConnectorLockFault | | - |
| NOTE: ChargingState variable reports an error status an | d is not related to t | he chargingState in a TransactionEventRequest. |

### 5.4. Implementation Feedback Welcome

When implementers of both OCPP and CHAdeMO want to explore disclosing information about the charging parameters of the
EV to the CSMS, they can do so using sections B2.2 "Configuring a Charging Station" and N2.2 "Configure Monitoring" from
OCPP 2.x "Part 2 - Specification" and the above-mentioned component and variable descriptions.

We encourage giving feedback on this new approach by joining the Open Charge Alliance and participating in the Open
Charge Alliance Technical Working Group.
