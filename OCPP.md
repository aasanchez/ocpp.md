# Open Charge Point Protocol 1.6

## 1. Scope

This document defines the protocol used between a **Charge Point** and **Central System**. If the protocol requires a
certain action or response from one side or the other, then this will be stated in this document.

The specification does not define the communication technology. Any technology will do, as long as it supports TCP/IP
connectivity.

## 2. Terminology and Conventions

## 2.1. Conventions

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and
"OPTIONAL" in this document are to be interpreted as described in **RFC2119**, subject to the following additional
clarification clause:

The phrase "valid reasons in particular circumstances" relating to the usage of the terms "SHOULD", "SHOULD NOT",
"RECOMMENDED", and "NOT RECOMMENDED" is to be taken to mean technically valid reasons, such as the absence of necessary
hardware to support a function from a charge point design: for the purposes of this specification it specifically
excludes decisions made on commercial, or other non-technical grounds, such as cost of implementation, or likelihood of
use.

All sections and appendixes, except "Scope" and "Terminology and Conventions", are normative, unless they are explicitly
indicated to be informative.

## 2.2. Definitions

This section contains the terminology that is used throughout this document.

| Terminology                 | Description                                                                                                                                                                                                                                                                                                                                                                                                    |
|-----------------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Central System              | Charge Point Management System: the central system that manages Charge Points and has the information for authorizing users for using its Charge Points.                                                                                                                                                                                                                                                       |
| CiString                    | Case Insensitive String. Only printable ASCII allowed.                                                                                                                                                                                                                                                                                                                                                         |
| Charge Point                | The Charge Point is the physical system where an electric vehicle can be charged. A Charge Point has one or more connectors.                                                                                                                                                                                                                                                                                   |
| Charging Profile            | Generic Charging Profile, used for different types of Profiles. Contains information about the Profile and holds the [Charging Schedule](#713-chargingschedule). In future versions of OCPP it might hold more than 1 [Charging Schedule](#713-chargingschedule).                                                                                                                                              |
| Charging Schedule           | Part of a Charging Profile. Defines a block of charging Power or Current limits. Can contain a start time and length.                                                                                                                                                                                                                                                                                          |
| Charging Session            | A Charging Session is started when first interaction with user or EV occurs. This can be a card swipe, remote start of transaction, connection of cable and/or EV, parking bay occupancy detector, etc.                                                                                                                                                                                                        |
| Composite Charging Schedule | The charging schedule as calculated by the Charge Point. It is the result of the calculation of all active schedules and possible local limits present in the Charge Point. Local Limits might be taken into account.                                                                                                                                                                                          |
| Connector                   | The term "Connector", as used in this specification, refers to an independently operated and managed electrical outlet on a Charge Point. This usually corresponds to a single physical connector, but in some cases a single outlet may have multiple physical socket types and/or tethered cable/connector arrangements to facilitate different vehicle types (e.g. four-wheeled EVs and electric scooters). |
| Control Pilot signal        | Signal used by a Charge Point to inform EV of maximum Charging power or current limit, as defined by **IEC61851-1**.                                                                                                                                                                                                                                                                                           |
| Energy Offer Period         | Energy Offer Period starts when the EVSE is ready and willing to supply energy.                                                                                                                                                                                                                                                                                                                                |
| Energy Offer SuspendPeriod  | During a transaction, there may be periods the EnergyOffer to EV is suspended by the EVSE, for instance due to Smart Charging or local balancing.                                                                                                                                                                                                                                                              |
| Energy Transfer Period      | Time during which an EV chooses to take offered energy, or return it. Multiple Energy Transfer Periods are possible during a Transaction.                                                                                                                                                                                                                                                                      |
| Local Controller            | Optional device in a smart charging infrastructure. Located on the premises with a number of Charge Points connected to it. Sits between the Charge Points and Central System. Understands and speaks OCPP messages. Controls the Power or Current in other Charge Point by using OCPP smart charging messages. Can be a Charge Point itself.                                                                  |
| OCPP-J                      | OCPP via JSON over WebSocket                                                                                                                                                                                                                                                                                                                                                                                   |
| OCPP-S                      | OCPP via SOAP                                                                                                                                                                                                                                                                                                                                                                                                  |
| Phase Rotation              | Defines the wiring order of the phases between the electrical meter (or if absent, the grid connection), and the Charge Point connector.                                                                                                                                                                                                                                                                       |
| Transaction                 | The part of the charging process that starts when all relevant preconditions (e.g. authorization, plug inserted) are met, and ends at the moment when the Charge Point irrevocably leaves this state.                                                                                                                                                                                                          |
| String                      | Case Sensitive String. Only printable ASCII allowed. All strings in messages and enumerations are case sensitive, unless explicitly stated otherwise.                                                                                                                                                                                                                                                          |

## 2.3. Abbreviations

| Abbreviation | Description                                                                  |
|--------------|------------------------------------------------------------------------------|
| CSL          | Comma Separated List                                                         |
| CPO          | Charge Point Operator                                                        |
| DNS          | Domain Name System                                                           |
| DST          | Daylight Saving Time                                                         |
| EV           | Electrical Vehicle, this can be BEV (battery EV) or PHEV (plug-in hybrid EV) |
| EVSE         | Electric Vehicle Supply Equipment **IEC61851-1**                             |
| FTP(S)       | File Transport Protocol (Secure)                                             |
| HTTP(S)      | HyperText Transport Protocol (Secure)                                        |
| ICCID        | Integrated Circuit Card Identifier                                           |
| IMSI         | International Mobile Subscription Identity                                   |
| JSON         | JavaScript Object Notation                                                   |
| NAT          | Native Address Translation                                                   |
| PDU          | Protocol Data Unit                                                           |
| SC           | Smart Charging                                                               |
| SOAP         | Simple Object Access Protocol                                                |
| URL          | Uniform Resource Locator                                                     |
| RST          | 3 phase power connection, Standard Reference Phasing                         |
| RTS          | 3 phase power connection, Reversed Reference Phasing                         |
| SRT          | 3 phase power connection, Reversed 240 degree rotation                       |
| STR          | 3 phase power connection, Standard 120 degree rotation                       |
| TRS          | 3 phase power connection, Standard 240 degree rotation                       |
| TSR          | 3 phase power connection, Reversed 120 degree rotation                       |
| UTC          | Coordinated Universal Time                                                   |

## 2.4. References

| Reference  | Description                                                                                                                              |
|------------|------------------------------------------------------------------------------------------------------------------------------------------|
| IEC61851-1 | [IEC 61851-1 2010: Electric vehicle conductive charging system - Part 1: General requirements](https://webstore.iec.ch/publication/6029) |
| OCPP1.5    | [OCPP 1.5: Open Charge Proint Protocol 1.5](http://www.openchargealliance.org/downloads/)                                                |
| OCPP_1.6CT | [OCPP 1.6 Compliance testing](http://www.openchargealliance.org/downloads/)                                                              |
| OCPP_IMP_J | [OCPP JSON Specification](http://www.openchargealliance.org/downloads/)                                                                  |
| OCPP_IMP_S | [OCPP SOAP Specification](http://www.openchargealliance.org/downloads/)                                                                  |
| RFC2119    | [Key words for use in RFCs to Indicate Requirement Levels](http://www.ietf.org/rfc/rfc2119.txt). S. Bradner. March 1997.                 |

## 3. Introduction

This is the specification for OCPP version 1.6.

OCPP is a standard open protocol for communication between Charge Points and a Central System and is designed to
accommodate any type of charging technique.

OCPP 1.6 introduces new features to accommodate the market: Smart Charging, OCPP using JSON over Websockets, better
diagnostics possibilities ([Reason](#736-reason)), more Charge Point [Statuses](#77-chargepointstatus) and
[TriggerMessage](#517-trigger-message). OCPP 1.6 is based on OCPP 1.5, with some new features and a lot of textual
improvements, clarifications and fixes for all known ambiguities. Due to improvements and new features, OCPP 1.6 is not
backward compatible with OCPP 1.5.

For a full list of changes, see: [New in OCPP 1.6](#appendix-a-new-in-ocpp-16).

Some basic concepts are explained in the sections below in this introductory chapter. The chapters:
[Operations Initiated by Charge Point](#4-operations-initiated-by-charge-point) and
[Operations Initiated by Central System](#5-operations-initiated-by-central-system) describe the operations supported by
the protocol. The exact messages and their parameters are detailed in the chapter: [Messages](#6-messages) and data
types are described in chapter: [Types](#7-types). Defined configuration keys are described in the chapter:
[Standard Configuration Key Names & Values](#9-standard-configuration-key-names--values).

### 3.1. Edition 2

This document is OCPP 1.6 edition 2. This document still describes the same protocol: OCPP 1.6, only the documentation
is improved. On message level there are no changes compared to the original release of OCPP 1.6 of October 2015. All
known errata (previously published in a separate document) have been merged into this document, making it easier for
the implementers to work with the specification. When there is doubt about the way OCPP 1.6 should be implemented,
this document over rules the original document.

### 3.2. Document structure

With the introduction of OCPP 1.6, there are two different flavours of OCPP; next to the SOAP based implementations,
there is the possibility to use the much more compact JSON alternative. To avoid confusion in communication on the
type of implementation we recommend using the distinct suffixes -J and -S to indicate JSON or SOAP. In generic terms
this would be OCPP-J for JSON and OCPP-S for SOAP.

To support the different flavours, the OCPP standard is divided in multiple documents. The base document (the one you
are reading now) contains the technical protocol specification. The technical protocol specification must be used with
one of the transport protocol specifications. the **OCPP SOAP Specification** contains the implementation specification
needed to make a OCPP-S implementation. For OCPP-J, the **OCPP JSON Specification** must be used.

For improved interoperabillity between the Central Systems and Charge Points, it is adviced to meet the requirements
stated in the **OCPP 1.6 Compliance testing** documentation.

### 3.3. Feature Profiles

This section is normative.

In OCPP 1.6 features and associated messages are grouped in *profiles*. Depending on the required functionality,
implementers can choose to implement one or more of the following profiles.

| PROFILE NAME               | DESCRIPTION                                                                                                                                                      |
|----------------------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Core                       | Basic Charge Point functionality comparable with OCPP 1.5 **OCPP1.5** without support for firmware updates, local authorization list management and reservations |
| Firmware Management        | Support for firmware update management and diagnostic log file download.                                                                                         |
| Local Auth List Management | Features to manage the local authorization list in Charge Points.                                                                                                |
| Reservation                | Support for reservation of a Charge Point.                                                                                                                       |
| Smart Charging             | Support for basic Smart Charging, for instance using control pilot.                                                                                              |
| Remote Trigger             | Support for remote triggering of Charge Point initiated messages                                                                                                 |

These profiles can be used by a customer to determine if a OCPP 1.6 product has the required functionality for their
business case. Compliance testing will test per profile if a product is compliant with the OCPP 1.6 specification.

Implementation of the Core profile is required. Other profiles are optional.

When the profiles **Core**, **Firmware Management**, **Local Auth List Management** and **Reservation** are implemented,
all functions originating from OCPP 1.5 **OCPP1.5** are covered.

The grouping of all messages in their profiles can be found in the table below.

| MESSAGE                                                                | CORE | FIRMWARE MANAGEMENT | LOCAL AUTH LIST MANAGEMENT | REMOTE TRIGGER | RESERVATION | SMART CHARGING |
|------------------------------------------------------------------------|:----:|:-------------------:|:--------------------------:|:--------------:|:-----------:|:--------------:|
| [Authorize](#61-authorizereq)                                          |  X   |                     |                            |                |             |                |
| [BootNotification](#63-bootnotificationreq)                            |  X   |                     |                            |                |             |                |
| [ChangeAvailability](#67-changeavailabilityreq)                        |  X   |                     |                            |                |             |                |
| [ChangeConfiguration](#69-changeconfigurationreq)                      |  X   |                     |                            |                |             |                |
| [ClearCache](#611-clearcachereq)                                       |  X   |                     |                            |                |             |                |
| [DataTransfer](#615-datatransferreq)                                   |  X   |                     |                            |                |             |                |
| [GetConfiguration](#623-getconfigurationreq)                           |  X   |                     |                            |                |             |                |
| [Heartbeat](#629-heartbeatreq)                                         |  X   |                     |                            |                |             |                |
| [MeterValues](#631-metervaluesreq)                                     |  X   |                     |                            |                |             |                |
| [RemoteStartTransaction](#633-remotestarttransactionreq)               |  X   |                     |                            |                |             |                |
| [RemoteStopTransaction](#635-remotestoptransactionreq)                 |  X   |                     |                            |                |             |                |
| [Reset](#639-resetreq)                                                 |  X   |                     |                            |                |             |                |
| [StartTransaction](#645-starttransactionreq)                           |  X   |                     |                            |                |             |                |
| [StatusNotification](#647-statusnotificationreq)                       |  X   |                     |                            |                |             |                |
| [StopTransaction](#649-stoptransactionreq)                             |  X   |                     |                            |                |             |                |
| [UnlockConnector](#653-unlockconnectorreq)                             |  X   |                     |                            |                |             |                |
| [GetDiagnostics](#625-getdiagnosticsreq)                               |      |          X          |                            |                |             |                |
| [DiagnosticsStatusNotification](#617-diagnosticsstatusnotificationreq) |      |          X          |                            |                |             |                |
| [FirmwareStatusNotification](#627-getlocallistversionreq)              |      |          X          |                            |                |             |                |
| [UpdateFirmware](#655-updatefirmwarereq)                               |      |          X          |                            |                |             |                |
| [GetLocalListVersion](#641-sendlocallistreq)                           |      |                     |             X              |                |             |                |
| [SendLocalList](#641-sendlocallistreq)                                 |      |                     |             X              |                |             |                |
| [CancelReservation](#65-cancelreservationreq)                          |      |                     |                            |       X        |             |                |
| [ReserveNow](#637-reservenowreq)                                       |      |                     |                            |       X        |             |                |
| [ClearChargingProfile](#613-clearchargingprofilereq)                   |      |                     |                            |                |      X      |                |
| [GetCompositeSchedule](#621-getcompositeschedulereq)                   |      |                     |                            |                |      X      |                |
| [SetChargingProfile](#643-setchargingprofilereq)                       |      |                     |                            |                |      X      |                |
| [TriggerMessage](#651-triggermessagereq)                               |      |                     |                            |                |             |       X        |

The support for the specific feature profiles is reported by the [`SupportedFeatureProfiles`](#9129-supportedfeatureprofiles) configuration key.

### 3.4. General views of operation

This section is informative.

The following figures describe the general views of the operations between Charge Point and Central System for two
cases:

1. a Charge Point requesting authentication of a card and sending charge transaction status,
2. Central System requesting a Charge Point to update its firmware.

The arrow labels in the following figures indicate the PDUs exchanged during the invocations of the operations.

These PDUs are defined in detail in the Messages section.

### 3.5. Local Authorization & Offline Behavior

### 3.6. Transaction in relation to Energy Transfer Period

### 3.7. Transaction-related messages

### 3.8. Connector numbering

## 3.9. ID Tokens

### 3.10. Parent idTag

### 3.11. Reservations

### 3.12. Vendor-specific data transfer

### 3.13. Smart Charging

### 3.14. Time zones

### 3.15. Time notations

### 3.16. Metering Data

### 4. Operations Initiated by Charge Point

### 4.1. Authorize

### 4.2. Boot Notification

### 4.3. Data Transfer

### 4.4. Diagnostics Status Notification

### 4.5. Firmware Status Notification

### 4.6. Heartbeat

### 4.7. Meter Values

### 4.8. Start Transaction

### 4.9. Status Notification

### 4.10. Stop Transaction

## 5. Operations Initiated by Central System

### 5.1. Cancel Reservation

### 5.2. Change Availability

### 5.3. Change Configuration

### 5.4. Clear Cache

### 5.5. Clear Charging Profile

### 5.6. Data Transfer

### 5.7. Get Composite Schedule

### 5.8. Get Configuration

### 5.9. Get Diagnostics

### 5.10. Get Local List Version

### 5.11. Remote Start Transaction

### 5.12. Remote Stop Transaction

### 5.13. Reserve Now

### 5.14. Reset

### 5.15. Send Local List

### 5.17. Trigger Message

### 5.18. Unlock Connector

### 5.19. Update Firmware

## 6. Messages

### 6.1. Authorize.req

### 6.2. Authorize.conf

### 6.3. BootNotification.req

### 6.4. BootNotification.conf

### 6.5. CancelReservation.req

### 6.6. CancelReservation.conf

### 6.7. ChangeAvailability.req

### 6.8. ChangeAvailability.conf

### 6.9. ChangeConfiguration.req

### 6.10. ChangeConfiguration.conf

### 6.11. ClearCache.req

### 6.12. ClearCache.conf

### 6.13. ClearChargingProfile.req

### 6.14. ClearChargingProfile.conf

### 6.15. DataTransfer.req

### 6.16. DataTransfer.conf

### 6.17. DiagnosticsStatusNotification.req

### 6.18. DiagnosticsStatusNotification.conf

### 6.19. FirmwareStatusNotification.req

### 6.20. FirmwareStatusNotification.conf

### 6.21. GetCompositeSchedule.req

### 6.22. GetCompositeSchedule.conf

### 6.23. GetConfiguration.req

### 6.24. GetConfiguration.conf

### 6.25. GetDiagnostics.req

### 6.26. GetDiagnostics.conf

### 6.27. GetLocalListVersion.req

### 6.28. GetLocalListVersion.conf

### 6.29. Heartbeat.req

### 6.30. Heartbeat.conf

### 6.31. MeterValues.req

### 6.32. MeterValues.conf

### 6.33. RemoteStartTransaction.req

### 6.34. RemoteStartTransaction.conf

### 6.35. RemoteStopTransaction.req

### 6.36. RemoteStopTransaction.conf

### 6.37. ReserveNow.req

### 6.38. ReserveNow.conf

### 6.39. Reset.req

### 6.40. Reset.conf

### 6.41. SendLocalList.req

### 6.42. SendLocalList.conf

### 6.43. SetChargingProfile.req

### 6.44. SetChargingProfile.conf

### 6.45. StartTransaction.req

### 6.46. StartTransaction.conf

### 6.47. StatusNotification.req

### 6.49. StopTransaction.req

### 6.50. StopTransaction.conf

### 6.51. TriggerMessage.req

### 6.52. TriggerMessage.conf

### 6.53. UnlockConnector.req

### 6.54. UnlockConnector.conf

### 6.55. UpdateFirmware.req

### 6.56. UpdateFirmware.conf

## 7. Types

### 7.1. AuthorizationData

### 7.2. AuthorizationStatus

### 7.3. AvailabilityStatus

### 7.4. AvailabilityType

### 7.5. CancelReservationStatus

### 7.6. ChargePointErrorCode

### 7.7. ChargePointStatus

### 7.8. ChargingProfile

### 7.9. ChargingProfileKindType

### 7.10. ChargingProfilePurposeType

### 7.11. ChargingProfileStatus

### 7.12. ChargingRateUnitType

### 7.13. ChargingSchedule

### 7.14. ChargingSchedulePeriod

### 7.15. CiString20Type

### 7.16. CiString25Type

### 7.17. CiString50Type

### 7.18. CiString255Type

### 7.19. CiString500Type

### 7.20. ClearCacheStatus

### 7.21. ClearChargingProfileStatus

### 7.22. ConfigurationStatus

### 7.23. DataTransferStatus

### 7.24. DiagnosticsStatus

### 7.25. FirmwareStatus

### 7.26. GetCompositeScheduleStatus

### 7.27. IdTagInfo

### 7.28. IdToken

### 7.29. KeyValue

### 7.30. Location

### 7.31. Measurand

### 7.32. MessageTrigger

### 7.33. MeterValue

### 7.34. Phase

### 7.35. ReadingContext

### 7.36. Reason

### 7.37. RecurrencyKindType

### 7.38. RegistrationStatus

### 7.39. RemoteStartStopStatus

### 7.40. ReservationStatus

### 7.41. ResetStatus

### 7.42. ResetType

### 7.44. TriggerMessageStatus

### 7.45. UnitOfMeasure

### 7.46. UnlockStatus

### 7.47. UpdateStatus

### 7.48. UpdateType

### 7.49. ValueFormat

## 8. Firmware and Diagnostics File Transfer

### 8.1. Download Firmware

### 8.2. Upload Diagnostics

## 9. Standard Configuration Key Names & Values

### 9.1. Core Profile

#### 9.1.29. SupportedFeatureProfiles

### 9.2. Local Auth List Management Profile

### 9.3. Reservation Profile

### 9.4. Smart Charging Profile

### Appendix A: New in OCPP 1.6

### A.1. Updated/New Messages
