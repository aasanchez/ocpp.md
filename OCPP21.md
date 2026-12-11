# Open Charge Point Protocol 2.1

- [Open Charge Point Protocol 2.1](#open-charge-point-protocol-21)
  - [Part 2 - Specification](#part-2---specification)
    - [Disclaimer](#disclaimer)
    - [Generic](#generic)
      - [Version History](#version-history)
      - [1. Scope](#1-scope)
        - [1.1. OCPP 2.1 Edition 2](#11-ocpp-21-edition-2)
      - [2. Conventions, Terminology and Abbreviations](#2-conventions-terminology-and-abbreviations)
        - [2.1. Conventions](#21-conventions)
        - [2.2. Terminology](#22-terminology)
        - [2.3. Abbreviations](#23-abbreviations)
        - [2.4. Actors](#24-actors)
        - [2.5. References](#25-references)
        - [2.6. Definition of Transaction](#26-definition-of-transaction)
        - [2.7. ISO 15118 support](#27-iso-15118-support)
      - [3. Generic Requirements](#3-generic-requirements)
        - [3.1. Time Format Requirements](#31-time-format-requirements)
        - [3.2. Message Timeouts](#32-message-timeouts)
        - [3.3. Language support](#33-language-support)
    - [Messages, Datatypes & Enumerations](#messages-datatypes--enumerations)
      - [1. Messages](#1-messages)
        - [1.1. AdjustPeriodicEventStream](#11-adjustperiodiceventstream)
        - [1.2. AFRRSignal](#12-afrrsignal)
        - [1.3. Authorize](#13-authorize)
        - [1.4. BatterySwap](#14-batteryswap)
        - [1.5. BootNotification](#15-bootnotification)
        - [1.6. CancelReservation](#16-cancelreservation)
        - [1.7. CertificateSigned](#17-certificatesigned)
        - [1.8. ChangeAvailability](#18-changeavailability)
        - [1.9. ChangeTransactionTariff](#19-changetransactiontariff)
        - [1.10. ClearCache](#110-clearcache)
        - [1.11. ClearChargingProfile](#111-clearchargingprofile)
        - [1.12. ClearDERControl](#112-cleardercontrol)
        - [1.13. ClearDisplayMessage](#113-cleardisplaymessage)
        - [1.14. ClearedChargingLimit](#114-clearedcharginglimit)
        - [1.15. ClearTariffs](#115-cleartariffs)
        - [1.16. ClearVariableMonitoring](#116-clearvariablemonitoring)
        - [1.17. ClosePeriodicEventStream](#117-closeperiodiceventstream)
        - [1.18. CostUpdated](#118-costupdated)
        - [1.19. CustomerInformation](#119-customerinformation)
        - [1.20. DataTransfer](#120-datatransfer)
        - [1.21. DeleteCertificate](#121-deletecertificate)
        - [1.22. FirmwareStatusNotification](#122-firmwarestatusnotification)
        - [1.23. Get15118EVCertificate](#123-get15118evcertificate)
        - [1.24. GetBaseReport](#124-getbasereport)
        - [1.25. GetCertificateChainStatus](#125-getcertificatechainstatus)
        - [1.26. GetCertificateStatus](#126-getcertificatestatus)
        - [1.27. GetChargingProfiles](#127-getchargingprofiles)
        - [1.28. GetCompositeSchedule](#128-getcompositeschedule)
        - [1.29. GetDERControl](#129-getdercontrol)
        - [1.30. GetDisplayMessages](#130-getdisplaymessages)
        - [1.31. GetInstalledCertificateIds](#131-getinstalledcertificateids)
        - [1.32. GetLocalListVersion](#132-getlocallistversion)
        - [1.33. GetLog](#133-getlog)
        - [1.34. GetMonitoringReport](#134-getmonitoringreport)
        - [1.35. GetPeriodicEventStream](#135-getperiodiceventstream)
        - [1.36. GetReport](#136-getreport)
        - [1.37. GetTariffs](#137-gettariffs)
        - [1.38. GetTransactionStatus](#138-gettransactionstatus)
        - [1.39. GetVariables](#139-getvariables)
        - [1.40. Heartbeat](#140-heartbeat)
        - [1.41. InstallCertificate](#141-installcertificate)
        - [1.42. LogStatusNotification](#142-logstatusnotification)
        - [1.43. MeterValues](#143-metervalues)
        - [1.44. NotifyAllowedEnergyTransfer](#144-notifyallowedenergytransfer)
        - [1.45. NotifyChargingLimit](#145-notifycharginglimit)
        - [1.46. NotifyCustomerInformation](#146-notifycustomerinformation)
        - [1.47. NotifyDERAlarm](#147-notifyderalarm)
        - [1.48. NotifyDERStartStop](#148-notifyderstartstop)
        - [1.49. NotifyDisplayMessages](#149-notifydisplaymessages)
        - [1.50. NotifyEVChargingNeeds](#150-notifyevchargingneeds)
        - [1.51. NotifyEVChargingSchedule](#151-notifyevchargingschedule)
        - [1.52. NotifyEvent](#152-notifyevent)
        - [1.53. NotifyMonitoringReport](#153-notifymonitoringreport)
        - [1.54. NotifyPeriodicEventStream](#154-notifyperiodiceventstream)
        - [1.55. NotifyPriorityCharging](#155-notifyprioritycharging)
        - [1.56. NotifyReport](#156-notifyreport)
        - [1.57. NotifySettlement](#157-notifysettlement)
        - [1.58. NotifyWebPaymentStarted](#158-notifywebpaymentstarted)
        - [1.59. OpenPeriodicEventStream](#159-openperiodiceventstream)
        - [1.60. PublishFirmware](#160-publishfirmware)
        - [1.61. PublishFirmwareStatusNotification](#161-publishfirmwarestatusnotification)
        - [1.62. PullDynamicScheduleUpdate](#162-pulldynamicscheduleupdate)
        - [1.63. ReportChargingProfiles](#163-reportchargingprofiles)
        - [1.64. ReportDERControl](#164-reportdercontrol)
        - [1.65. RequestBatterySwap](#165-requestbatteryswap)
        - [1.66. RequestStartTransaction](#166-requeststarttransaction)
        - [1.67. RequestStopTransaction](#167-requeststoptransaction)
        - [1.68. ReservationStatusUpdate](#168-reservationstatusupdate)
        - [1.69. ReserveNow](#169-reservenow)
        - [1.70. Reset](#170-reset)
        - [1.71. SecurityEventNotification](#171-securityeventnotification)
        - [1.72. SendLocalList](#172-sendlocallist)
        - [1.73. SetChargingProfile](#173-setchargingprofile)
        - [1.74. SetDefaultTariff](#174-setdefaulttariff)
        - [1.75. SetDERControl](#175-setdercontrol)
        - [1.76. SetDisplayMessage](#176-setdisplaymessage)
        - [1.77. SetMonitoringBase](#177-setmonitoringbase)
        - [1.78. SetMonitoringLevel](#178-setmonitoringlevel)
        - [1.79. SetNetworkProfile](#179-setnetworkprofile)
        - [1.80. SetVariableMonitoring](#180-setvariablemonitoring)
        - [1.81. SetVariables](#181-setvariables)
        - [1.82. SignCertificate](#182-signcertificate)
        - [1.83. StatusNotification](#183-statusnotification)
        - [1.84. TransactionEvent](#184-transactionevent)
        - [1.85. TriggerMessage](#185-triggermessage)
        - [1.86. UnlockConnector](#186-unlockconnector)
        - [1.87. UnpublishFirmware](#187-unpublishfirmware)
        - [1.88. UpdateDynamicSchedule](#188-updatedynamicschedule)
        - [1.89. UpdateFirmware](#189-updatefirmware)
        - [1.90. UsePriorityCharging](#190-useprioritycharging)
        - [1.91. VatNumberValidation](#191-vatnumbervalidation)
      - [2. Datatypes](#2-datatypes)
        - [2.1. AbsolutePriceScheduleType](#21-absolutepricescheduletype)
        - [2.2. ACChargingParametersType](#22-acchargingparameterstype)
        - [2.3. AdditionalInfoType](#23-additionalinfotype)
        - [2.4. AdditionalSelectedServicesType](#24-additionalselectedservicestype)
        - [2.5. AddressType](#25-addresstype)
        - [2.6. APNType](#26-apntype)
        - [2.7. AuthorizationData](#27-authorizationdata)
        - [2.8. BatteryDataType](#28-batterydatatype)
        - [2.9. CertificateHashDataChainType](#29-certificatehashdatachaintype)
        - [2.10. CertificateHashDataType](#210-certificatehashdatatype)
        - [2.11. CertificateStatusRequestInfoType](#211-certificatestatusrequestinfotype)
        - [2.12. CertificateStatusType](#212-certificatestatustype)
        - [2.13. ChargingLimitType](#213-charginglimittype)
        - [2.14. ChargingNeedsType](#214-chargingneedstype)
        - [2.15. ChargingPeriodType](#215-chargingperiodtype)
        - [2.16. ChargingProfileCriterionType](#216-chargingprofilecriteriontype)
        - [2.17. ChargingProfileType](#217-chargingprofiletype)
        - [2.18. ChargingSchedulePeriodType](#218-chargingscheduleperiodtype)
        - [2.19. ChargingScheduleType](#219-chargingscheduletype)
        - [2.20. ChargingScheduleUpdateType](#220-chargingscheduleupdatetype)
        - [2.21. ChargingStationType](#221-chargingstationtype)
        - [2.22. ClearChargingProfileType](#222-clearchargingprofiletype)
        - [2.23. ClearMonitoringResultType](#223-clearmonitoringresulttype)
        - [2.24. ClearTariffsResultType](#224-cleartariffsresulttype)
        - [2.25. ComponentType](#225-componenttype)
        - [2.26. ComponentVariableType](#226-componentvariabletype)
        - [2.27. CompositeScheduleType](#227-compositescheduletype)
        - [2.28. ConstantStreamDataType](#228-constantstreamdatatype)
        - [2.29. ConsumptionCostType](#229-consumptioncosttype)
        - [2.30. CostDetailsType](#230-costdetailstype)
        - [2.31. CostDimensionType](#231-costdimensiontype)
        - [2.32. CostType](#232-costtype)
        - [2.33. DCChargingParametersType](#233-dcchargingparameterstype)
        - [2.34. DERChargingParametersType](#234-derchargingparameterstype)
        - [2.35. DERCurveGetType](#235-dercurvegettype)
        - [2.36. DERCurvePointsType](#236-dercurvepointstype)
        - [2.37. DERCurveType](#237-dercurvetype)
        - [2.38. EnterServiceGetType](#238-enterservicegettype)
        - [2.39. EnterServiceType](#239-enterservicetype)
        - [2.40. EVAbsolutePriceScheduleEntryType](#240-evabsolutepricescheduleentrytype)
        - [2.41. EVAbsolutePriceScheduleType](#241-evabsolutepricescheduletype)
        - [2.42. EVEnergyOfferType](#242-evenergyoffertype)
        - [2.43. EventDataType](#243-eventdatatype)
        - [2.44. EVPowerScheduleEntryType](#244-evpowerscheduleentrytype)
        - [2.45. EVPowerScheduleType](#245-evpowerscheduletype)
        - [2.46. EVPriceRuleType](#246-evpriceruletype)
        - [2.47. EVSEType](#247-evsetype)
        - [2.48. FirmwareType](#248-firmwaretype)
        - [2.49. FixedPFGetType](#249-fixedpfgettype)
        - [2.50. FixedPFType](#250-fixedpftype)
        - [2.51. FixedVarGetType](#251-fixedvargettype)
        - [2.52. FixedVarType](#252-fixedvartype)
        - [2.53. FreqDroopGetType](#253-freqdroopgettype)
        - [2.54. FreqDroopType](#254-freqdrooptype)
        - [2.55. GetVariableDataType](#255-getvariabledatatype)
        - [2.56. GetVariableResultType](#256-getvariableresulttype)
        - [2.57. GradientGetType](#257-gradientgettype)
        - [2.58. GradientType](#258-gradienttype)
        - [2.59. HysteresisType](#259-hysteresistype)
        - [2.60. IdTokenInfoType](#260-idtokeninfotype)
        - [2.61. IdTokenType](#261-idtokentype)
        - [2.62. LimitAtSoCType](#262-limitatsoctype)
        - [2.63. LimitMaxDischargeGetType](#263-limitmaxdischargegettype)
        - [2.64. LimitMaxDischargeType](#264-limitmaxdischargetype)
        - [2.65. LogParametersType](#265-logparameterstype)
        - [2.66. MessageContentType](#266-messagecontenttype)
        - [2.67. MessageInfoType](#267-messageinfotype)
        - [2.68. MeterValueType](#268-metervaluetype)
        - [2.69. ModemType](#269-modemtype)
        - [2.70. MonitoringDataType](#270-monitoringdatatype)
        - [2.71. NetworkConnectionProfileType](#271-networkconnectionprofiletype)
        - [2.72. OCSPRequestDataType](#272-ocsprequestdatatype)
        - [2.73. OverstayRuleListType](#273-overstayrulelisttype)
        - [2.74. OverstayRuleType](#274-overstayruletype)
        - [2.75. PeriodicEventStreamParamsType](#275-periodiceventstreamparamstype)
        - [2.76. PriceLevelScheduleEntryType](#276-pricelevelscheduleentrytype)
        - [2.77. PriceLevelScheduleType](#277-pricelevelscheduletype)
        - [2.78. PriceRuleStackType](#278-pricerulestacktype)
        - [2.79. PriceRuleType](#279-priceruletype)
        - [2.80. PriceType](#280-pricetype)
        - [2.81. RationalNumberType](#281-rationalnumbertype)
        - [2.82. ReactivePowerParamsType](#282-reactivepowerparamstype)
        - [2.83. RelativeTimeIntervalType](#283-relativetimeintervaltype)
        - [2.84. ReportDataType](#284-reportdatatype)
        - [2.85. SalesTariffEntryType](#285-salestariffentrytype)
        - [2.86. SalesTariffType](#286-salestarifftype)
        - [2.87. SampledValueType](#287-sampledvaluetype)
        - [2.88. SetMonitoringDataType](#288-setmonitoringdatatype)
        - [2.89. SetMonitoringResultType](#289-setmonitoringresulttype)
        - [2.90. SetVariableDataType](#290-setvariabledatatype)
        - [2.91. SetVariableResultType](#291-setvariableresulttype)
        - [2.92. SignedMeterValueType](#292-signedmetervaluetype)
        - [2.93. StatusInfoType](#293-statusinfotype)
        - [2.94. StreamDataElementType](#294-streamdataelementtype)
        - [2.95. TariffAssignmentType](#295-tariffassignmenttype)
        - [2.96. TariffConditionsFixedType](#296-tariffconditionsfixedtype)
        - [2.97. TariffConditionsType](#297-tariffconditionstype)
        - [2.98. TariffEnergyPriceType](#298-tariffenergypricetype)
        - [2.99. TariffEnergyType](#299-tariffenergytype)
        - [2.100. TariffFixedPriceType](#2100-tarifffixedpricetype)
        - [2.101. TariffFixedType](#2101-tarifffixedtype)
        - [2.102. TariffTimePriceType](#2102-tarifftimepricetype)
        - [2.103. TariffTimeType](#2103-tarifftimetype)
        - [2.104. TariffType](#2104-tarifftype)
        - [2.105. TaxRateType](#2105-taxratetype)
        - [2.106. TaxRuleType](#2106-taxruletype)
        - [2.107. TotalCostType](#2107-totalcosttype)
        - [2.108. TotalPriceType](#2108-totalpricetype)
        - [2.109. TotalUsageType](#2109-totalusagetype)
        - [2.110. TransactionLimitType](#2110-transactionlimittype)
        - [2.111. TransactionType](#2111-transactiontype)
        - [2.112. UnitOfMeasureType](#2112-unitofmeasuretype)
        - [2.113. V2XChargingParametersType](#2113-v2xchargingparameterstype)
        - [2.114. V2XFreqWattPointType](#2114-v2xfreqwattpointtype)
        - [2.115. V2XSignalWattPointType](#2115-v2xsignalwattpointtype)
        - [2.116. VariableAttributeType](#2116-variableattributetype)
        - [2.117. VariableCharacteristicsType](#2117-variablecharacteristicstype)
        - [2.118. VariableMonitoringType](#2118-variablemonitoringtype)
        - [2.119. VariableType](#2119-variabletype)
        - [2.120. VoltageParamsType](#2120-voltageparamstype)
        - [2.121. VPNType](#2121-vpntype)
      - [3. Enumerations](#3-enumerations)
        - [3.1. APNAuthenticationEnumType](#31-apnauthenticationenumtype)
        - [3.2. AttributeEnumType](#32-attributeenumtype)
        - [3.3. AuthorizationStatusEnumType](#33-authorizationstatusenumtype)
        - [3.4. AuthorizeCertificateStatusEnumType](#34-authorizecertificatestatusenumtype)
        - [3.5. BatterySwapEventEnumType](#35-batteryswapeventenumtype)
        - [3.6. BootReasonEnumType](#36-bootreasonenumtype)
        - [3.7. CancelReservationStatusEnumType](#37-cancelreservationstatusenumtype)
        - [3.8. CertificateActionEnumType](#38-certificateactionenumtype)
        - [3.9. CertificateSignedStatusEnumType](#39-certificatesignedstatusenumtype)
        - [3.10. CertificateSigningUseEnumType](#310-certificatesigninguseenumtype)
        - [3.11. CertificateStatusEnumType](#311-certificatestatusenumtype)
        - [3.12. CertificateStatusSourceEnumType](#312-certificatestatussourceenumtype)
        - [3.13. ChangeAvailabilityStatusEnumType](#313-changeavailabilitystatusenumtype)
        - [3.14. ChargingProfileKindEnumType](#314-chargingprofilekindenumtype)
        - [3.15. ChargingProfilePurposeEnumType](#315-chargingprofilepurposeenumtype)
        - [3.16. ChargingProfileStatusEnumType](#316-chargingprofilestatusenumtype)
        - [3.17. ChargingRateUnitEnumType](#317-chargingrateunitenumtype)
        - [3.18. ChargingStateEnumType](#318-chargingstateenumtype)
        - [3.19. ClearCacheStatusEnumType](#319-clearcachestatusenumtype)
        - [3.20. ClearChargingProfileStatusEnumType](#320-clearchargingprofilestatusenumtype)
        - [3.21. ClearMessageStatusEnumType](#321-clearmessagestatusenumtype)
        - [3.22. ClearMonitoringStatusEnumType](#322-clearmonitoringstatusenumtype)
        - [3.23. ComponentCriterionEnumType](#323-componentcriterionenumtype)
        - [3.24. ConnectorStatusEnumType](#324-connectorstatusenumtype)
        - [3.25. ControlModeEnumType](#325-controlmodeenumtype)
        - [3.26. CostDimensionEnumType](#326-costdimensionenumtype)
        - [3.27. CostKindEnumType](#327-costkindenumtype)
        - [3.28. CustomerInformationStatusEnumType](#328-customerinformationstatusenumtype)
        - [3.29. DataEnumType](#329-dataenumtype)
        - [3.30. DataTransferStatusEnumType](#330-datatransferstatusenumtype)
        - [3.31. DayOfWeekEnumType](#331-dayofweekenumtype)
        - [3.32. DeleteCertificateStatusEnumType](#332-deletecertificatestatusenumtype)
        - [3.33. DERControlEnumType](#333-dercontrolenumtype)
        - [3.34. DERControlStatusEnumType](#334-dercontrolstatusenumtype)
        - [3.35. DERUnitEnumType](#335-derunitenumtype)
        - [3.36. DisplayMessageStatusEnumType](#336-displaymessagestatusenumtype)
        - [3.37. EnergyTransferModeEnumType](#337-energytransfermodeenumtype)
        - [3.38. EventNotificationEnumType](#338-eventnotificationenumtype)
        - [3.39. EventTriggerEnumType](#339-eventtriggerenumtype)
        - [3.40. EvseKindEnumType](#340-evsekindenumtype)
        - [3.41. FirmwareStatusEnumType](#341-firmwarestatusenumtype)
        - [3.42. GenericDeviceModelStatusEnumType](#342-genericdevicemodelstatusenumtype)
        - [3.43. GenericStatusEnumType](#343-genericstatusenumtype)
        - [3.44. GetCertificateIdUseEnumType](#344-getcertificateiduseenumtype)
        - [3.45. GetCertificateStatusEnumType](#345-getcertificatestatusenumtype)
        - [3.46. GetChargingProfileStatusEnumType](#346-getchargingprofilestatusenumtype)
        - [3.47. GetDisplayMessagesStatusEnumType](#347-getdisplaymessagesstatusenumtype)
        - [3.48. GetInstalledCertificateStatusEnumType](#348-getinstalledcertificatestatusenumtype)
        - [3.49. GetVariableStatusEnumType](#349-getvariablestatusenumtype)
        - [3.50. GridEventFaultEnumType](#350-grideventfaultenumtype)
        - [3.51. HashAlgorithmEnumType](#351-hashalgorithmenumtype)
        - [3.52. InstallCertificateStatusEnumType](#352-installcertificatestatusenumtype)
        - [3.53. InstallCertificateUseEnumType](#353-installcertificateuseenumtype)
        - [3.54. IslandingDetectionEnumType](#354-islandingdetectionenumtype)
        - [3.55. Iso15118EVCertificateStatusEnumType](#355-iso15118evcertificatestatusenumtype)
        - [3.56. LocationEnumType](#356-locationenumtype)
        - [3.57. LogEnumType](#357-logenumtype)
        - [3.58. LogStatusEnumType](#358-logstatusenumtype)
        - [3.59. MeasurandEnumType](#359-measurandenumtype)
        - [3.60. MessageFormatEnumType](#360-messageformatenumtype)
        - [3.61. MessagePriorityEnumType](#361-messagepriorityenumtype)
        - [3.62. MessageStateEnumType](#362-messagestateenumtype)
        - [3.63. MessageTriggerEnumType](#363-messagetriggerenumtype)
        - [3.64. MobilityNeedsModeEnumType](#364-mobilityneedsmodeenumtype)
        - [3.65. MonitorEnumType](#365-monitorenumtype)
        - [3.66. MonitoringBaseEnumType](#366-monitoringbaseenumtype)
        - [3.67. MonitoringCriterionEnumType](#367-monitoringcriterionenumtype)
        - [3.68. MutabilityEnumType](#368-mutabilityenumtype)
        - [3.69. NotifyAllowedEnergyTransferStatusEnumType](#369-notifyallowedenergytransferstatusenumtype)
        - [3.70. NotifyEVChargingNeedsStatusEnumType](#370-notifyevchargingneedsstatusenumtype)
        - [3.71. OCPPInterfaceEnumType](#371-ocppinterfaceenumtype)
        - [3.72. OCPPTransportEnumType](#372-ocpptransportenumtype)
        - [3.73. OCPPVersionEnumType](#373-ocppversionenumtype)
        - [3.74. OperationalStatusEnumType](#374-operationalstatusenumtype)
        - [3.75. OperationModeEnumType](#375-operationmodeenumtype)
        - [3.76. PaymentStatusEnumType](#376-paymentstatusenumtype)
        - [3.77. PhaseEnumType](#377-phaseenumtype)
        - [3.78. PowerDuringCessationEnumType](#378-powerduringcessationenumtype)
        - [3.79. PreconditioningStatusEnumType](#379-preconditioningstatusenumtype)
        - [3.80. PriorityChargingStatusEnumType](#380-prioritychargingstatusenumtype)
        - [3.81. PublishFirmwareStatusEnumType](#381-publishfirmwarestatusenumtype)
        - [3.82. ReadingContextEnumType](#382-readingcontextenumtype)
        - [3.83. ReasonEnumType](#383-reasonenumtype)
        - [3.84. RecurrencyKindEnumType](#384-recurrencykindenumtype)
        - [3.85. RegistrationStatusEnumType](#385-registrationstatusenumtype)
        - [3.86. ReportBaseEnumType](#386-reportbaseenumtype)
        - [3.87. RequestStartStopStatusEnumType](#387-requeststartstopstatusenumtype)
        - [3.88. ReservationUpdateStatusEnumType](#388-reservationupdatestatusenumtype)
        - [3.89. ReserveNowStatusEnumType](#389-reservenowstatusenumtype)
        - [3.90. ResetEnumType](#390-resetenumtype)
        - [3.91. ResetStatusEnumType](#391-resetstatusenumtype)
        - [3.92. SendLocalListStatusEnumType](#392-sendlocalliststatusenumtype)
        - [3.93. SetMonitoringStatusEnumType](#393-setmonitoringstatusenumtype)
        - [3.94. SetNetworkProfileStatusEnumType](#394-setnetworkprofilestatusenumtype)
        - [3.95. SetVariableStatusEnumType](#395-setvariablestatusenumtype)
        - [3.96. TariffChangeStatusEnumType](#396-tariffchangestatusenumtype)
        - [3.97. TariffClearStatusEnumType](#397-tariffclearstatusenumtype)
        - [3.98. TariffCostEnumType](#398-tariffcostenumtype)
        - [3.99. TariffGetStatusEnumType](#399-tariffgetstatusenumtype)
        - [3.100. TariffKindEnumType](#3100-tariffkindenumtype)
        - [3.101. TariffSetStatusEnumType](#3101-tariffsetstatusenumtype)
        - [3.102. TransactionEventEnumType](#3102-transactioneventenumtype)
        - [3.103. TriggerMessageStatusEnumType](#3103-triggermessagestatusenumtype)
        - [3.104. TriggerReasonEnumType](#3104-triggerreasonenumtype)
        - [3.105. UnlockStatusEnumType](#3105-unlockstatusenumtype)
        - [3.106. UnpublishFirmwareStatusEnumType](#3106-unpublishfirmwarestatusenumtype)
        - [3.107. UpdateEnumType](#3107-updateenumtype)
        - [3.108. UpdateFirmwareStatusEnumType](#3108-updatefirmwarestatusenumtype)
        - [3.109. UploadLogStatusEnumType](#3109-uploadlogstatusenumtype)
        - [3.110. VPNEnumType](#3110-vpnenumtype)

> **About this document.** This document is a Markdown copy of the OCPP 2.1 Edition 2 specification files in
> `spec.d/2.1`. The text of each part is not changed. The corrections in the *OCPP 2.1 Edition 2 Errata 2026-09*
> (`spec.d/2.1/OCPP-2.1_edition2_errata_2026-09.pdf`) are shown as notes next to the text they correct. Each note
> starts with "Errata 2026-09, item" and the item number in the errata document. Where a note applies, the errata text
> replaces the specification text.
>
> This document holds, from Part 2, the Disclaimer, the Generic chapters and the chapters 1. Messages,
> 2. Datatypes and 3. Enumerations of "Messages, Datatypes & Enumerations". The other parts and chapters will be added
> later.

## Part 2 - Specification

### Disclaimer

Copyright © 2010 – 2025 Open Charge Alliance. All rights reserved.

This document is made available under the *Creative Commons Attribution-NoDerivatives 4.0 International Public License*
(<https://creativecommons.org/licenses/by-nd/4.0/legalcode>).

### Generic

#### Version History

| Version | Date | Description |
| --- | --- | --- |
| 2.1 Edition 2 | 2025-12-03 | OCPP 2.1 Edition 2. All errata from OCPP 2.1 Part 2 until and including Errata 2025-11 have been merged into this version of the specification. |
| 2.1 Edition 1 | 2025-01-23 | OCPP 2.1 Edition 1 |

#### 1. Scope

This document defines the protocol used between a Charging Station and a Charging Station Management System in an EV
charging infrastructure in the form of use cases. If the protocol requires a certain action or response from one side or
the other, then this will be stated in this document.

This part of the specification does not define the communication technology. In order to ensure widespread compatibility
OCPP 2.1 is limited to JSON. The specifications for the JSON implementation are in "Part 4 - JSON over WebSockets
implementation guide".

##### 1.1. OCPP 2.1 Edition 2

OCPP 2.1 extends OCPP 2.0.1 with additional functionality. Care has been taken to make sure that the handling of OCPP
2.1 messages continues to work exactly the same as in OCPP 2.0.1 as long as none of the added (optional) fields in those
messages are used.

#### 2. Conventions, Terminology and Abbreviations

##### 2.1. Conventions

###### 2.1.1. Normative

All sections and appendices are normative, unless they are explicitly indicated to be informative.

###### 2.1.2. Requirements take precedence over text

Whenever there is any (apparent) conflict between narrative text, sequence diagrams, examples and requirements in the
specification document, the requirements have precedence.

###### 2.1.3. Requirement Keywords

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and
"OPTIONAL" in this document are to be interpreted as described in RFC-2119 [[RFC2119]](#251-generic-references), subject
to the following additional clarification clause:

The phrase "valid reasons in particular circumstances" relating to the usage of the terms "SHOULD", "SHOULD NOT",
"RECOMMENDED", and "NOT RECOMMENDED" is to be taken to mean technically valid reasons, such as the absence of necessary
hardware to support a function from a Charging Station design: for the purposes of this specification it specifically
excludes decisions made on commercial, or other non-technical grounds, such as cost of implementation, or likelihood of
use.

###### 2.1.4. Primitive Datatypes

The specification mentions the following primitive datatypes:

Table 1. Primitive Datatypes

| Datatype | Description |
| --- | --- |
| string | The characters defined in the UTF-8 character set are allowed to be used. |
| integer | 32 bit (31 bit resolution, 1 sign bit)<br>No leading 0’s<br>No plus sign<br>Allowed value examples: 1234, -1234<br>Not Allowed: 01234, +1234 |
| decimal | For data being reported by the Charging Station, the full resolution of the source data must be preserved. The decimal sent towards the Charging Station SHALL NOT have more than six decimal places. |
| identifierString | This is a case-insensitive dataType and can only contain characters from the following character set: a-z, A-Z, 0-9, '*', '-', '_', '=', ':', '+', '\|', '@', '.' |
| dateTime | All time values exchanged between CSMS and Charging Station SHALL be formatted as defined in [[RFC3339]](#251-generic-references). Additionally fractional seconds have been given an extra limit. The number of decimal places SHALL NOT exceed the maximum of 3.<br>Example 1: 2019-04-12T23:20:50.52Z represents 20 minutes and 50.52 seconds after the 23rd hour of April 12th, 2019 in UTC.<br>Example 2: 2019-12-19T16:39:57+01:00 represents 39 minutes and 57 seconds after the 16th hour of December 19th, 2019 with an offset of +01:00 from UTC (Central European Time). |
| passwordString | This is a UTF-8 encoded case-sensitive string that can only contain characters from the following character set: a-z, A-Z, 0-9, '*', '-', '_', '=', ':', '+', '\|', '@', '.' |
| AnyType | Data without specified length or format. |
| boolean | Only allowed values: "false" and "true". |

###### 2.1.5. Normal communication

Unless otherwise specified, all use cases and requirements assume normal communication between Charging Station and CSMS
(Online).

###### 2.1.6. Field description

In many cases, further explanation about how or when to use certain fields in messages and datatypes is given in the
field description. See Chapter Messages.

##### 2.2. Terminology

###### 2.2.1. General Terminology

This section contains the terminology that is used throughout this document.

Table 2. Terminology

| Terminology | Description |
| --- | --- |
| Application layer | OSI-Layer 5-7. |
| Authentication | Authentication is the process of confirming an identity or attribute. When speaking about authentication one should distinguish between user authentication (e.g. sender/receiver) and message authentication. |
| Block cipher | Cryptographic primitive to encrypt/decrypt messages of fixed block length. Example: AES encrypts blocks of 128 bits (16 bytes) at a time. |
| Cable Plugged in | In this document this can mean the following:<br>- Cable fixed on Charging Station side, cable plugged in to EV<br>- Cable plugged into the Charging Station and EV<br>- Wireless Charger detects an EV |
| Certificate | A digital certificate authenticates a public key or entity. See also Public-Key Infrastructure. |
| Certificate Management Protocol | An internet protocol used to manage X.509 digital certificates within a PKI. It is described in RFC 4210 and uses the certificate request message format (CRMF) described in RFC 4211. |
| Charging Cable | Cable assembly equipped with a, by the EV accepted, plug, intended to be used for the connection between an EV and an EVSE. One side may be permanently attached to the EVSE, or also be equipped with a plug that is accepted by the EVSE. |
| Charging Loop | In this specification the ISO 15118-2 definition of the charging loop is used: the V2G messaging phase for controlling the charging process by ISO 15118. |
| Charging Profile | Generic Charging Profile, used for different types of Profiles. Contains information about the Profile and holds the ChargingSchedule. |
| Charging Schedule | Part of a Charging Profile. Defines a block of charging Power or Current limits. Can contain a start time and length. |
| Charging Station | The Charging Station is the physical system where EVs can be charged. A Charging Station has one or more EVSEs. |
| Composite Charging Schedule | The charging schedule as calculated by the Charging Station. It is the result of the calculation of all active schedules and possible local limits present in the Charging Station. Local Limits might be taken into account. |
| Confidentiality | Only authorized entities may access confidential data. To protect data from unauthorized access it can be encrypted. Then only entities with access to the secret keys can access the data after decrypting it. |
| Connector | The term Connector, as used in this specification, refers to an independently operated and managed electrical outlet on a Charging Station. In other words, this corresponds to a single physical Connector. In some cases an EVSE may have multiple physical socket types and/or tethered cable/Connector arrangements(i.e. Connectors) to facilitate different vehicle types (e.g. four-wheeled EVs and electric scooters). |
| Contactor | An electrically controlled switching device, typically used by Charging Stations to switch charging power on/off. |
| Contract Certificate | A valid certificate for a charging contract in an EV for 15118 communication. |
| Control Pilot signal | A signal used by a Charging Station to inform an EV of a maximum current limit, as defined by IEC61851-1. |
| Cost | Cost to be paid by an EV Driver for consumed energy/time etc. Including taxes. |
| Cryptographic hash function | Cryptographic hash functions should behave as one-way functions. They must be preimage resistant, 2nd preimage resistant, and collision-resistant. Changes in the input must produce explicitly different results in the output. Example: SHA-256. See also ENISA, reference OCPP Security [1]. |
| Cryptography | The ENISA Algorithms, Key Sizes and Parameters Report (OCPP Security [1]) provides an overview of the current state of the art. |
| CSMS | Charging Station Management System. The system that manages Charging Stations and has the information for authorizing Users for using its Charging Stations. |
| Data Integrity | See Integrity and Message authentication. |
| Digital Signature | Authenticates the sender. In practice digital signatures are implemented using elliptic curves (EC). |
| Encryption | Using a cryptographic scheme, the message is mapped to a random-looking undecipherable string (ciphertext). Decryption reverses the encryption process and can only be performed with the corresponding decryption key. This decryption key is either the same as the encryption key (symmetric cryptography) or the private key in a public-key cryptosystem. The confidentiality of the message can be guaranteed only while the keys are kept secret. |
| Energy Management System | A device that manages the local loads (consumption and production) based on local and/or contractual constraints and/or contractual incentives. It has additional inputs, such as sensors and controls from e.g. PV, battery storage. |
| Energy Offer Period | Time during which a Charging Station is ready and willing to offer energy to an EV. |
| Energy Transfer Period | Time during which an EV chooses to take offered energy, or return it. |
| EVSE | EVSE stands for "EV Supply Equipment". An EVSE is considered to be an independently operated and managed part of the Charging Station that can deliver energy to one EV at a time. |
| Hash function | Function that maps a message to a bit string of fixed length (hash value). See also cryptographic hash function. |
| Hash value | Output of a (cryptographic) hash function. The length is fixed in the specs of the hash function. |
| High level communication | Bidirectional digital communication using protocol and messages and physical and data link layers specified in ISO 15118 series [[ISO15118-1]](#251-generic-references) |
| Idle State | In both use cases and sequence diagrams, Idle state is referred as the state in which a Charging Station is not performing any use case related tasks. Condition during which the equipment can promptly provide a primary function but is not doing so. |
| Integrity | Data cannot be altered without authorization. See also Message authentication. |
| Local Controller | A logical entity between a CSMS and one or more Charging Stations that has the ability to control charging of a group of Charging Stations based on the input from the CSMS, and can send messages to its Charging Stations, independently of the CSMS. |
| Master Pass | IdToken that can be used to stop any (or all) ongoing transactions. This can be used by for example law enforcement personal to stop a transaction. |
| Master Pass UI | Master Pass User Interface, this might be a full color touchscreen, but might also be just a couple of buttons and LEDs and/or sounds that enable a user to select transactions to be stopped. |
| Message authentication | Messages should be protected against unauthorized modifications. The message should always be sent together with an authentication tag providing its authenticity. Such an authentication tag can be the second output of an authenticated cipher such as AES-CCM or AES-GCM or a message authentication code. |
| Mode of Operation | A mode of operation specifies how the message blocks are processed by the block cipher. Using a block cipher in CBC or CTR mode provides encryption only, whereas using a block cipher in CCM or GCM mode encrypts the plaintext and produces a message authentication tag for the ciphertext. |
| OCPP-J | OCPP via JSON over WebSocket. |
| Offline | There is no communication possible between the Charging Station and CSMS. For an OCPP-J connection this means the WebSocket connection is not open. |
| Password authentication | The user proves his/her identity using a password or PIN. |
| Phase Rotation | Defines the wiring order of the phases between the electrical meter (or if absent, the grid connection), and the Charging Station Connector. |
| Price | Specific price tag of a single tariff entry, for example: 0.35 per kWh incl. 18% VAT. |
| Public-key cryptography | "Cryptographic scheme where a public key is published and henceforth can be used for encryption of messages or verification of digital signatures. Each public key has a counterpart, the corresponding private key. This key must be kept secret and is used for decryption or digital signing of messages. Public-key primitives have a high computational complexity for encryption and therefore are mostly used as part of a hybrid encryption scheme where the public key is used to communicate a common symmetric session key under which all further communication is encrypted. Certificates administered by a public-key infrastructure are used to establish the authenticity of the public key. See also ENISA, reference OCPP Security [12]. The most popular public-key encryption scheme is RSA. Digital signatures can be generated most efficiently with elliptic-curve based (EC) mechanisms." |
| Public-key infrastructure | System to generate, administer, and revoke certificates. |
| Resume regular transaction | Used in sequence diagrams to indicate that this use case/sequence diagram has ended, but the transaction has not ended and will continue, but that is outside of scope of that specific use case. |
| Requirement | Provision that conveys criteria to be fulfilled. ISO/IEC Guide 2:2004, 7.5. |
| Security Event | Any event relevant to the secure operation of the device. |
| Security Function | Any function on the device that is needed for it to be operated securely, including access control, authentication, and encryption. |
| Session | A Session in OCPP is a general term that refers to the charging process of an EV, that might include a Transaction. |
| Session key | Symmetric key with a limited lifetime. |
| Symmetric cryptography | Sender and receiver hold the same key. Examples for symmetric primitives are block ciphers or MACs. |
| Transaction | A transaction in OCPP is a part of the complete process of charging an EV that starts and stops based on configurable parameters. These configurable parameters refer to moments in the charging process, such as the EV being connected or the EV driver being authorized. |
| Tariff | Collection of prices depending on charging time, power usage and other price affecting parameters. |
| Use case | A use case is a structured way of describing the (inter)actions necessary to achieve a certain objective. In this document, a use case consists of an actor list, a scenario description, postconditions and a sequence diagram and is always followed by a list of numbered requirements. |
| User Authentication | Verification of the identity of the communication partners (e.g., user on the device). Moreover, verification that the communication partners are still alive throughout a session. |
| OCPP 2.1 DER terminology |  |
| Cease to Energize | Halting the delivery of active power during stable and unstable conditions while restricting the exchange of reactive power. |
| DER Curve | A set of points that outline a curve representing the adjustments required for the Y-axis value based on the X-axis value. An example of this is the Volt-Watt curve or P(U), which determines active power based on voltage. |
| Distributed Energy Resource (DER) | An electricity source that is not directly linked to a bulk power system. DER comprises generators and energy storage technologies that can provide active power to an electrical power system. For the purposes of this document, a bidirectional charging station and bidirectional EV make up a DER. |
| Frequency Droop | A type of frequency-watt curve defined by a dead-band between under- and over-frequency, and a frequency change per unit power output change (frequency droop) for under- and over- frequencies. |
| Momentary Cessation | A temporary halt to active power delivery in response to voltage or system frequency disruptions, with the ability to immediately restore operation output when the voltages and frequency return to specified ranges. |
| Nameplate Ratings | Capabilities of a DER for sustained operation, e.g. nominal voltage (V), current (A), maximum active power (kW), apparent power (kVA), and reactive power (kvar). |
| Ride-Through Curve | A specific type of DER curve represented as a piecewise linear curve that defines regions associated with voltage and frequency behavior for trip, momentary cessation, and may trip. |
| Ride-Through | The ability to withstand voltage or frequency disruptions within specified limits and continue operating as specified. |
| Trip Curve | Similar to a ride-through curve, but without momentary cessation. |
| Trip | The inhibition of immediate service restoration, which may require disconnection. |

###### 2.2.2. ISO 15118 and OCPP terminology mapping

This section is informative.

The ISO 15118 terminology is more comprehensive when referring to specific components within EVs and Charging Stations.
The following table shows a "mapping" of these terms.

Table 3. ISO 15118 and OCPP terminology mapping

| ISO 15118 | OCPP |
| --- | --- |
| ChargingProfile (contains the power over time the EV is planned to consume) | Loosely corresponds to ChargingSchedule in NotifyEVChargingSchedule message. |
| SASchedule (the power limits from a secondary actor for charging an EV for a specific time) | Loosely corresponds to ChargingProfile in SetChargingProfile message. |
| EVCC (i.e. Electric Vehicle Communication Controller) | Controller in the EV that is used for ISO 15118 communication. |
| Outlet | Connector |
| SECC (i.e. Supply Equipment Communication Controller) | Controller in the EVSE of the Charging Station that is used for ISO 15118 communication. |
| SA (i.e. Secondary Actor) | CSMS (or other backend systems) |

##### 2.3. Abbreviations

###### 2.3.1. General Abbreviations

This section contains the abbreviations that are used throughout this document.

Table 4. Abbreviations

| Abbreviation | Description |
| --- | --- |
| AES | Advanced Encryption Standard. Original name for this block cipher was Rijndael named after its designers Vincent Rijmen and Joan Daemen. |
| BEV | Battery Electric Vehicle |
| CMP | Certificate Management Protocol |
| CS | Charging Station |
| CSL | Comma Separated List |
| CSMS | Charging Station Management System |
| CSO | Charging Station Operator, equivalent to Charge Point Operator (CPO) |
| DER | Distributed Energy Resource |
| DHCP | Dynamic Host Configuration Protocol |
| DNS | Domain Name System |
| DSO | Distribution System Operator |
| DST | Daylight Saving Time |
| EC | Elliptic Curve. See also ENISA, reference OCPP Security [1] |
| ECDSA | Elliptic Curve Digital Signature Algorithm. |
| EMS | Energy Management System |
| ENISA | European Union Agency for Network and Information Security. |
| EV | Electric Vehicle |
| EVSE | EV Supply Equipment IEC61851-1 |
| FQDN | Fully Qualified Domain Name |
| FTP(S) | File Transport Protocol (Secure) |
| HTTP(S) | HyperText Transport Protocol (Secure) |
| ICCID | Integrated Circuit Card Identifier |
| IMSI | International Mobile Subscription Identity |
| JSON | JavaScript Simple Object Notation |
| MAC | Message authentication code. Provides data integrity. Examples: CMAC, GMAC. See also ENISA, reference OCPP Security [1]. |
| NAT | Network Address Translation |
| NIST | National Institute of Standards and Technology. |
| NTP | Network Time Protocol |
| PDU | Protocol Data Unit |
| PHEV | Plugin Hybrid Electric Vehicle |
| RDN | Relative Distinguished Name |
| RSA | Public-key cryptosystem named after its inventors Rivest, Shamir, and Adleman. |
| RSA-PSS | RSA-PSS is a new signature scheme that is based on the RSA cryptosystem and provides increased security assurance. It was added in version 2.1 of PKCS #1, following reference OCPP Security [23] |
| RST | 3 phase power connection, Standard Reference Phasing |
| RTS | 3 phase power connection, Reversed Reference Phasing |
| SRT | 3 phase power connection, Reversed 240 degree rotation |
| STR | 3 phase power connection, Standard 120 degree rotation |
| TRS | 3 phase power connection, Standard 240 degree rotation |
| TSR | 3 phase power connection, Reversed 120 degree rotation |
| SC | Smart Charging |
| TLS | Transport Layer Security |
| TSO | Transmission System Operator |
| URI | Uniform Resource Identifier RFC-3986 [[RFC3986]](#251-generic-references) |
| URL | Uniform Resource Locator - refers to the subset of URIs that, in addition to identifying a resource, provide a means of locating the resource by describing its primary access mechanism (e.g., its network "location"). |
| UTC | Coordinated Universal Time |
| WAN | Wide Area Network. |

###### 2.3.2. ISO 15118 Abbreviations

This section contains the abbreviations from ISO 15118 that are used in this document.

Table 5. ISO 15118 Abbreviations

| EIM | External Identification Means |
| --- | --- |
| EMAID | E-Mobility Account Identifier |
| EVCC | EV Communication Controller |
| HLC | High Level Communication |
| HMI | Human Machine Interface |
| LAN | Local Area Network |
| MO | Mobility Operator |
| OEM | Original Equipment Manufacturer |
| OCSP | Online Certificate Status Protocol |
| PWM | Pulse Width Modulation |
| SA | Secondary Actor |
| SECC | Supply Equipment Communication Controller |
| V2G | Vehicle to Grid |

##### 2.4. Actors

This section is informative.

In OCPP, system actors are covering functions or devices.

Table 6. Actors

| Actor name | Actor type | Actor description |
| --- | --- | --- |
| EV Driver | Actor | The Driver of an EV who wants to charge the EV at a Charging Station. |
| Connector | Device | The term "Connector", as used in this specification, refers to an independently operated and managed electrical outlet on a Charging Station. In other words, this corresponds to a single physical Connector. In some cases an EVSE may have multiple Connectors: for example a DC EVSE with a CCS2 and a CHAdeMO connector). |
| CSMS | System | Charging Station Management System: manages Charging Stations and has the information for authorizing Users for using its Charging Stations. |
| Charging Station | Device | The Charging Station is the physical system where an EV can be charged. A Charging Station has one or more EVSEs. |
| Charging Station Operator | Actor | A party that manages a CSMS. |
| Electric Vehicle | Device | An electric vehicle (EV) is a type of vehicle that is powered by one or more electric motors, using energy stored in rechargeable batteries. |
| Local Controller | Device | A logical entity logically placed between a CSMS and one or more Charging Stations that has the ability to control charging of a group of Charging Stations based on the input from the CSMS and/or external systems. |
| External Control System | Actor | An external system that may impose charging limits/constraints on the Charging Station or CSMS, for example a DSO or EMS. |

##### 2.5. References

###### 2.5.1. Generic references

Table 7. References

| Reference | Description |
| --- | --- |
| [DNP3] | Distributed Network Protocol. <https://www.dnp.org/About/Overview-of-DNP3-Protocol> |
| [EN50549-1] | EN 50549-1:2019 Requirements for generating plants to be connected in parallel with distribution networks - Part 1: Connection to a LV distribution network - Generating plants up to and including Type B |
| [IEC60870-5-104] | Communication networks and systems for power utility automation - Part 7-420: Basic communication structure - Distributed energy resources logical nodes, <https://webstore.iec.ch/publication/3755> |
| [IEC61850-7-420] | Communications standard for distributed energy resources (DER). <https://webstore.iec.ch/publication/6019> |
| [IEC61851-1] | "IEC 61851-1 2017: EV conductive charging system - Part 1: General requirements" <https://webstore.iec.ch/publication/33644> |
| [IEC62196] | IEC 62196: Plugs, socket-outlets, vehicle couplers and vehicle inlets - Conductive charging of electric vehicles. <https://webstore.iec.ch/publication/6582> |
| [ISO15118-1] | Road vehicles - Vehicle to grid communication interface - Part 1: General information and use case definition, <https://webstore.iec.ch/publication/29264> |
| [ISO15118-2] | Road vehicles - Vehicle to grid communication interface - Part 2: Network and application protocol requirements, First edition, 2014-04-01. <https://webstore.iec.ch/publication/9273> |
| [ISO15118-20] | Road vehicles – Vehicle to grid communication interface – Part 20: Network and application protocol requirements. <https://webstore.iec.ch/publication/26347> |
| [ISO4217] | "ISO 4217: Currency codes" <http://www.iso.org/iso/home/standards/currency_codes.htm> |
| [OCPP2.1-PART1] | "OCPP 2.1: Part 1 - Architecture & Topology". <http://www.openchargealliance.org/downloads/> |
| [OCPP2.1-PART2-APPENDIX] | "OCPP 2.1: Part 2 - Appendices". <http://www.openchargealliance.org/downloads/> |
| [OCPP2.1-PART4] | "OCPP 2.1: Part 4 - JSON over WebSockets implementation guide". <http://www.openchargealliance.org/downloads/> |
| [OpenADR] | "Open Automated Demand Response" <http://www.openadr.org/> |
| [RFC1321] | "The MD5 Message-Digest Algorithm" <https://tools.ietf.org/html/rfc1321> |
| [RFC2119] | "Key words for use in RFCs to Indicate Requirement Levels". S. Bradner. March 1997. <http://www.ietf.org/rfc/rfc2119.txt> |
| [RFC3339] | "Date and Time on the Internet: Timestamps" <https://tools.ietf.org/html/rfc3339> |
| [RFC3986] | "Uniform Resource Identifier (URI): Generic Syntax" <https://tools.ietf.org/html/rfc3986> |
| [RFC5646] | "Tags for Identifying Languages" <https://tools.ietf.org/html/rfc5646> |
| [IEC 61850-7-420] | Communication networks and systems for power utility automation - Part 7-420: Basic communication structure - Distributed energy resources logical nodes (IEC 61850-7-420:2009,IDT) |
| [IEEE 1547-2018] | Standard for Interconnection and Interoperability of Distributed Energy Resources with Associated Electric Power Systems Interfaces |
| [IEEE 2030.5-2018] | Standard for Smart Energy Profile Application Protocol |
| [CSIP IEEE 2030.5] | Sunspec Alliance, Common Smart Inverter Profile, Implementation Guide for Smart Inverters, 2018, v2.1 |
| [SAE J3072] | SAE J3072-2021 Interconnection Requirements for Onboard, Grid Support Inverter Systems |

###### 2.5.2. Security related references

Table 8. Security related references

| Reference | Description |
| --- | --- |
| [1] | ENISA European Network and Information Security Agency, Algorithms, key size and parameters report 2014, 2014. (last accessed on 17 January 2016) <https://www.enisa.europa.eu/publications/algorithms-key-size-and-parameters-report-2014> |
| [2] | National Institute of Standards and Technology. FIPS PUB 140-2, Security Requirements for Cryptographic Modules, May 2001. <http://nvlpubs.nist.gov/nistpubs/FIPS/NIST.FIPS.140-2.pdf> |
| [3] | Cooper, D., et al., Internet X.509 Public Key Infrastructure Certificate and Certificate Revocation List (CRL) Profile, Internet Engineering Task Force, Request for Comments 5280, May 2008, <http://www.ietf.org/rfc/rfc5280.txt> |
| [4] | Dierks, T. and Rescorla, E., The Transport Layer Security (TLS) Protocol Version 1.2, Internet Engineering Task Force, Request for Comments 5246, August 2008, <http://www.ietf.org/rfc/rfc5246.txt> |
| [5] | Eastlake, D., Transport Layer Security (TLS) Extensions: Extension Definitions, Internet Engineering Task Force, Request for Comments 6066, January 2011, <http://www.ietf.org/rfc/rfc6066.txt> |
| [6] | McGrew, D. and Bailey, D., AES-CCM Cipher Suites for Transport Layer Security (TLS), Internet Engineering Task Force, Request for Comments 6655, July 2012, <http://www.ietf.org/rfc/rfc6655.txt> |
| [7] | Rescorla E. et al., Transport Layer Security (TLS) Renegotiation Indication Extension, Internet Engineering Task Force, Request for Comments 5746, February 2010, <http://www.ietf.org/rfc/rfc5746.txt> |
| [8] | "Russel Housley, Tim Polk, Warwick Ford, and David Solo. Internet Public Key Infrastructure: X.509 Certificate and Certificate Revocation List (CRL) Profile, RFC 3280, April 2002." <https://www.ietf.org/rfc/rfc3280.txt> |
| [9] | Pettersen. "The Transport Layer Security (TLS) Multiple Certificate Status Request Extension." RFC 6961, June 2013. <https://tools.ietf.org/html/rfc6961>. |
| [10] | Hollenbeck, S., "Transport Layer Security Protocol Compression Methods", RFC 3749, May 2004. <https://www.ietf.org/rfc/rfc3749.txt> |
| [11] | National Institute of Standards and Technology. Annex C: Approved Random Number Generators for FIPS PUB 140-2 [25], February 2012. <https://csrc.nist.gov/csrc/media/publications/fips/140/2/final/documents/fips1402annexc.pdf> |
| [12] | Bundesamt für Sicherheit in der Informationstechnik: Anwendungshinweise und Interpretationen zum Schema, AIS 20, Funktionalitätsklassen und Evaluationsmethodologie für deterministische Zufallszahlengeneratoren, Version 3.0, Bonn, Germany, May 2013. (in German) <https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Zertifizierung/Interpretationen/AIS_20_pdf.html> |
| [13] | Bundesamt für Sicherheit in der Informationstechnik: Anwendungshinweise und Interpretationen zum Schema, AIS 31, Funktionalitätsklassen und Evaluationsmethodologie für physikalische Zufallszahlengeneratoren, Version 3.0, Bonn, Germany, May 2013. (in German) <https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Zertifizierung/Interpretationen/AIS_31_pdf.html> |
| [14] | "OWASP - Transport Layer Protection Cheat Sheet. <https://www.owasp.org/index.php/Transport_Layer_Protection_Cheat_Sheet#Extended_Validation_Certificates> " |
| [15] | P. Hoffman and W.C.A. Wijngaards, Elliptic Curve Digital Signature Algorithm (DSA) for DNNSEC, Internet Engineering Task Force (IETF) RFC 6605, April 2012. <http://www.ietf.org/rfc/rfc6605.txt> |
| [16] | Adams, C., Farrell, S., Kause, T., and T. Mononen, "Internet X.509 Public Key Infrastructure Certificate Management Protocol (CMP)", RFC 4210, September 2005. <https://www.ietf.org/rfc/rfc4210.txt> |
| [17] | National Institute of Standards and Technology. Special Publication 800-57 Part 1 Rev. 4, Recommendation for Key Management. January 2016. <https://csrc.nist.gov/publications/detail/sp/800-57-part-1/rev-4/final> |
| [18] | RFC 2617. HTTP Authentication: Basic and Digest Access Authentication. <https://www.ietf.org/rfc/rfc2617.txt> |
| [19] | RFC 5280. Internet X.509 Public Key Infrastructure Certificate and Certificate Revocation List (CRL) Profile. <https://www.ietf.org/rfc/rfc5280.txt> |
| [20] | OCPP 1.6. Interface description between Charging Station and CSMS. October 2015. <http://www.openchargealliance.org/downloads/> |
| [21] | Eekelen, M. van, Poll, E., Hubbers, E., Vieira, B., Broek, F. van den: An end-to-end security design for smart EV-charging for Enexis and ElaadNL by LaQuSo1. December 2, 2014. <https://www.elaad.nl/smart-charging-end2end-security-design/> |
| [22] | RFC 2986. PKCS #10: Certification Request Syntax Specification, Version 1.7. <https://www.ietf.org/rfc/rfc2986.txt> |
| [23] | RSA-PSS. <https://tools.ietf.org/html/rfc8017> |
| [24] | Santesson, et al. "X.509 Internet Public Key Infrastructure Online Certificate Status Protocol - OCSP" RFC 6960. June 2013. <https://tools.ietf.org/html/rfc6960> |
| [25] | RFC 2818. HTTP Over TLS. <https://tools.ietf.org/html/rfc2818> |

> **Errata 2026-09, item 2.1: Page 13 - (2026-02) - Updated reference 17 and added new references**
>
> Special Publication 800-57 updated with latest revision
>
> |     | Reference | Description |
> | --- | --------- | ----------- |
> | Old | [17]      | National Institute of Standards and Technology. Special Publication 800-57 Part 1 Rev. 4, Recommendation for Key Management. January 2016. <https://csrc.nist.gov/publications/detail/sp/800-57-part-1/rev-4/final> |
> | New | [17]      | National Institute of Standards and Technology. Special Publication 800-57 Part 1 Rev. 5 , Recommendation for Key Management. May 2020 . <https://csrc.nist.gov/pubs/sp/800/57/pt1/r5/final> |
>
> RFC 6818 defines certificate validation rules in A00.FR.308, A00.FR.403, and A00.FR.413.
>
> | Reference | Description |
> | --------- | ----------- |
> | [26]      | RFC 6818. Updates to the Internet X.509 Public Key Infrastructure Certificate and Certificate Revocation List (CRL) Profile. <https://tools.ietf.org/html/rfc6818> |
> | [27]      | European Cybersecurity Certification Group Sub-group on Cryptography, Agreed Cryptographic Mechanisms, Version 2.0, April 2025 <https://certification.enisa.europa.eu/document/download/a845662b-aee0-484e-9191-890c4cfa7aaa_en?filename=ECCG%20Agreed%20Cryptographic%20Mechanisms%20version%202.pdf> |

##### 2.6. Definition of Transaction

This section is informative.

To support as many business cases as possible, and to prevent too many messages being sent when not needed for certain
business cases, OCPP 2.0.1 supports flexible configuration of the start and stop of a transaction. This makes it
possible to define the start and stop of a transaction depending on market demands.

See: Flexible transaction start/stop for more information.

###### 2.6.1. Transaction in relation to Energy Transfer Period

The Energy Transfer Period is a period of time during which energy is transferred between the EV and the EVSE. There MAY
be multiple Energy Transfer Periods during a Transaction.

Multiple Energy Transfer Periods can be separated by either:

- an EVSE-initiated suspense of transfer during which the EVSE does not offer energy transfer, or;
- an EV-initiated suspense of transfer during which the EV remains electrically connected to the EVSE, or;
- an EV-initiated suspense of transfer during which the EV is not electrically connected to the EVSE.

```mermaid
sequenceDiagram
    participant T as Transaction
    participant O as Energy Offer
    participant F as Energy Flow

    rect rgba(128, 128, 128, 0.08)
        Note over T: Transaction
        Note right of T: Transaction start is configured via configuration Variable:TxStartPoint
        activate T
        rect rgba(128, 128, 128, 0.08)
            Note over O: EnergyOfferPeriod
            Note right of T: Energy Offer Period starts when EVSE is ready to supply energy.
            activate O
            rect rgba(128, 128, 128, 0.08)
                Note over F: EnergyTransferPeriod
                activate F
                Note right of F: Energy is transferred.
                deactivate F
            end
            Note right of O: During an EnergyOfferPeriod there may<br/>be periods the EV is not charging due to<br/>for instance, warm/full battery or EV<br/>internal smart charging.
            rect rgba(128, 128, 128, 0.08)
                Note over F: EnergyTransferPeriod
                activate F
                Note right of F: Energy is transferred.
                deactivate F
            end
            deactivate O
        end
        rect rgba(128, 128, 128, 0.08)
            Note over O: EnergyOfferSuspendPeriod
            Note right of T: During a transaction, there may be periods<br/>the EnergyOffer to EV is suspended by the<br/>EVSE, for instance due to Smart Charging<br/>or local balancing.
        end
        rect rgba(128, 128, 128, 0.08)
            Note over O: EnergyOfferPeriod
            activate O
            rect rgba(128, 128, 128, 0.08)
                Note over F: EnergyTransferPeriod
                activate F
                Note right of F: Energy is transferred.
                deactivate F
            end
            deactivate O
        end
        Note right of T: Transaction stop is configured via configuration Variable: TxStopPoint
        deactivate T
    end
```

> *Figure 1. OCPP Charging Transaction definition*

##### 2.7. ISO 15118 support

Updated in OCPP 2.1

This section is informative.

OCPP supports ISO 15118 authorization (also called "Plug and Charge") and ISO 15118 based Smart Charging. (See
[[ISO15118-2]](#251-generic-references) and [[ISO15118-20]](#251-generic-references)). Furthermore, it describes how to
install and update ISO 15118 certificates. This functionality is not included as one functional block, but is included
in multiple chapters throughout the specification. ISO 15118 authorization is included in the functional block C.
Authorization and the Smart Charging use cases for ISO 15118 are included in the section K 5.3. ISO 15118 based Smart
Charging. Certificate handling is described in a M Certificate Management.

OCPP 2.1 has added specific support for bidirectional power transfer with ISO 15118-20 in Q. Bidirectional Power
Transfer.

Implementors need to be aware of timeout constraints enforced by ISO 15118, see [[ISO15118-2]](#251-generic-references)
(Page: 172, Table: 109) and [[ISO15118-20]](#251-generic-references) (Page 384, Table: 215).

For reference, the current timing constraints for ISO 15118-2:2014 are:

Table 9. ISO 15118-2 Timing constrains

| Timeout | Default |
| --- | --- |
| Sequence Timeouts | 60 seconds |
| Sequence Performance Timeouts | 40 seconds |
| PaymentDetailsReq/Res | 4.5 seconds |
| AuthorizationReq/Res | 1.5 seconds |
| CertificateUpdateReq/Res | 4.5 seconds |
| CertificateInstallationReq/Res | 4.5 seconds |

For reference, the current timing constraints for ISO 15118-20:2022 are:

Table 10. ISO 15118-20 Timing constrains

| Timeout | Default |
| --- | --- |
| Sequence Timeouts | 60 seconds |
| Sequence Performance Timeouts | 40 seconds |
| AuthorizationSetupReq/Res | 1.5 seconds |
| AuthorizationReq/Res | 1.5 seconds |
| CertificateInstallationReq/Res | 4.5 seconds |

#### 3. Generic Requirements

This section is normative.

The generic requirements build the basis for defining the use case elements described in the Functional Blocks.

> **IMPORTANT**: This section requires knowledge of chapter 4 in Part 4 of the specification ([ref-ocpp20-part4]).

Table 11. Generic requirements

| ID | Precondition | Requirement definition | Note |
| --- | --- | --- | --- |
| FR.01 |  | The sender of a &lt;message&gt;Request SHALL wait for a &lt;message&gt;Response or a timeout, before sending another request message. |  |
| FR.02 | When the Charging Station receives a valid OCPP request message according to the JSON schemas / RPC Framework AND<br>the other system is not causing a security violation | The Charging Station SHALL respond with a RPC Framework: CALLRESULT. | If the Charging Station/CSMS needs to provide additional information, this can be done in the statusInfo element of the response message. |
| FR.03 | When the Charging Station/CSMS receives an invalid OCPP request message according to the JSON schemas / RPC Framework OR<br>the other system causes a security violation | The Charging Station/CSMS SHALL respond with a RPC Framework: CALLERROR. |  |
| FR.04 | When the CSMS rejected the BootNotificationRequest from the Charging Station AND<br>The Charging Station sends a message other than BootNotificationRequest | The CSMS SHALL respond with a RPC Framework: CALLERROR: SecurityError. | See use cases B02 and B03 for details. |
| FR.05 | There are a few messages that do not provide their result in the response message, but send one or more messages that contain the result. When one of the following messages is received; GetReport, GetBaseReport, GetMonitoringReport, GetDisplayMessages, CustomerInformation, GetChargingProfiles, GetLog, UpdateFirmware, PublishFirmware, TriggerMessage(&lt;message&gt;) | The Charging Station SHALL acknowledge the requests in the list below with a response message (shown after the arrow "→") with the same requestId as the request: GetReport → NotifyReport GetBaseReport → NotifyReport GetMonitoringReport → NotifyMonitoringReport GetDisplayMessages → NotifyDisplayMessage CustomerInformation → NotifyCustomerInformation GetChargingProfiles → ReportChargingProfiles<br>GetLog → LogStatusNotification UpdateFirmware → FirmwareStatusNotification PublishFirmware → PublishFirmwareStatusNotification TriggerMessage(&lt;message&gt;) → &lt;requested message&gt; | The CSMS needs to know that a request for requestId = X was accepted, so that it can expect result messages for this requestId. TriggerMessage does not have a requestId, but the requirement still applies in the sense that a TriggerMessageResponse must be sent before the sending the requested message. |
| FR.06 (2.1) | When the Charging Station/CSMS receives an invalid OCPP response message according to the JSON schemas / RPC Framework | The Charging Station/CSMS SHALL respond with a RPC Framework: CALLRESULTERROR. |  |
| FR.07 (2.1) | When the Charging Station sends an OCPP message RPC Framework type SEND | CSMS SHALL NOT respond with a message. | Receipt of a SEND message is not acknowledged. The sender will never know if the message has been received or processed. |

##### 3.1. Time Format Requirements

This section is normative.

All time values exchanged between CSMS and Charging Station SHALL be formatted as defined in RFC-3339
[[RFC3339]](#251-generic-references). Additionally fractional seconds have been given an extra limit. The number of
decimal places SHALL NOT exceed the maximum of 3. However, it is RECOMMENDED to omit fractional seconds entirely,
because it is of limited use and omitting it reduces data usages.

It is strongly RECOMMENDED to exchange all time values between CSMS and Charging Station as UTC, with the time zone
designator 'Z', as specified by RFC-3339 [[RFC3339]](#251-generic-references). This will improve interoperability
between CSMS and Charging Station.

###### 3.1.1. Displaying local time

When a Charging Station wants to give detailed control of configuring the internal clock to a CSO, it can implement one
or more of the following Configuration Variables: TimeSource, TimeZone, TimeOffset, NtpSource, NtpServerUri.

**3.1.1.1. Daylight Saving Time**

There are 2 ways a Charging Station can support punctual automated bi-annual changeover between "standard time" and
"daylight saving time" periods.

- The transition dates and offsets are known in the Charging Station, based on the configured TimeZone.
- The transition date and offset is manually configured for every transition via: NextTimeOffsetTransitionDateTime and
  TimeOffsetNextTransition.

Daylight saving time is used for displaying the current time to the EV driver.

##### 3.2. Message Timeouts

This section is normative.

OCPP does not specify timing requirements for messages. Timing of messages is greatly influenced by the underlying
network used. A GPRS network has different timing characteristics compared to a land-line. As OCPP does not require a
certain type of network, but leaves this open for the CSO to select, OCPP cannot require timing constrains.

If you are looking for some guidance, start with a 30 second timeout on message requests, and tune it for the network
used.

The message timeout setting in a Charging Station can be configured in the messageTimeout field in the
NetworkConnectionProfile. The purpose of the message timeout is to be able to consider a request message as not sent and
continue with other tasks when the message did not arrive due to communication errors or software failure. For
transaction related events, use case E13 - Transaction-related message not accepted by CSMS describes the retry
procedure when this happens. See also the section Delivering transaction-related messages in Functional Block E.

A charging station may discover that the connection to CSMS is not functioning correctly when it gets a timeout to a
request or when the websocket ping is not answered. In such a situation it is advised that the charging station drops
the connection and then reconnects to CSMS. This will create a fresh session and will possibly connect to a different
endpoint of a multi-instance CSMS, which may resolve the error.

##### 3.3. Language support

This section is informative.

A CSMS can provide the Charging Station with preferred languages for an EV Driver, enabling the Charging Station to
communicate with the EV Driver in a language according to his/her preferences.

For any Charging Station that shows messages on a display it is RECOMMENDED to at least also implement these in
"English". When the preferred languages for an EV-driver (provided by the CSMS) are not "English" and don’t match any of
the other languages implemented in the Charging Station, it is RECOMMENDED to use "English" as fall-back.

### Messages, Datatypes & Enumerations

#### 1. Messages

##### 1.1. AdjustPeriodicEventStream

###### 1.1.1. AdjustPeriodicEventStreamRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. |
| params | [PeriodicEventStreamParamsType](#275-periodiceventstreamparamstype) | 1..1 | Required. Updated rate of sending data |

###### 1.1.2. AdjustPeriodicEventStreamResponse

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [GenericStatusEnumType](#343-genericstatusenumtype) | 1..1 | Required. Status of operation. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information |

##### 1.2. AFRRSignal

###### 1.2.1. AFRRSignalRequest

(2.1) This message passes an aFRR signal on to the charging station. Charging station uses the value of signal to select
a matching power value from the v2xSignalWattCurve in the ChargingSchedulePeriod.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| timestamp | [dateTime](#214-primitive-datatypes) | 1..1 | Required. Time when signal becomes active. |
| signal | [integer](#214-primitive-datatypes) | 1..1 | Required. Value of signal in v2xSignalWattCurve. |

###### 1.2.2. AFRRSignalResponse

(2.1) Response stating whether signal was accepted. Response will be Accepted if a v2xSignalWattCurve_ element exists in
the ChargingSchedulePeriodType for that point in time.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [GenericStatusEnumType](#343-genericstatusenumtype) | 1..1 | Required. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Additional information on status. |

##### 1.3. Authorize

###### 1.3.1. AuthorizeRequest

This contains the field definition of the AuthorizeRequest PDU sent by the Charging Station to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| certificate | [string[0..10000]](#214-primitive-datatypes) | 0..1 | Optional. (2.1) The X.509 certificate chain presented by EV and encoded in PEM format. Order of certificates in chain is from leaf up to (but excluding) root certificate. Only needed in case of central contract validation when Charging Station cannot validate the contract certificate. |
| idToken | [IdTokenType](#261-idtokentype) | 1..1 | Required. This contains the identifier that needs to be authorized. |
| iso15118CertificateHashData | [OCSPRequestDataType](#272-ocsprequestdatatype) | 0..4 | Optional. Contains the information needed to verify the EV Contract Certificate via OCSP.<br>Not needed if certificate is provided. |

###### 1.3.2. AuthorizeResponse

This contains the field definition of the AuthorizeResponse PDU sent by the CSMS to the Charging Station in response to
an AuthorizeRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| certificateStatus | [AuthorizeCertificateStatusEnumType](#34-authorizecertificatestatusenumtype) | 0..1 | Optional. Certificate status information. - if all certificates are valid: return 'Accepted'. - if one of the certificates was revoked, return 'CertificateRevoked'. |
| allowedEnergyTransfer | [EnergyTransferModeEnumType](#337-energytransfermodeenumtype) | 0..* | Optional. (2.1) List of allowed energy transfer modes the EV can choose from. If omitted this defaults to charging only. |
| idTokenInfo | [IdTokenInfoType](#260-idtokeninfotype) | 1..1 | Required. This contains information about authorization status, expiry and group id. |
| tariff | [TariffType](#2104-tarifftype) | 0..1 | Optional. (2.1) Tariff for this idToken. |

##### 1.4. BatterySwap

###### 1.4.1. BatterySwapRequest

(2.1) Message sent by Charging Station when a battery is swapped in or out of a battery swap station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| eventType | [BatterySwapEventEnumType](#35-batteryswapeventenumtype) | 1..1 | Required. Battery in/out |
| requestId | [integer](#214-primitive-datatypes) | 1..1 | Required. RequestId to correlate BatteryIn/Out events and optional RequestBatterySwapRequest. |
| idToken | [IdTokenType](#261-idtokentype) | 1..1 | Required. Id token of EV Driver |
| batteryData | [BatteryDataType](#28-batterydatatype) | 1..* | Required. Info on batteries inserted or taken out. |

###### 1.4.2. BatterySwapResponse

(2.1) Empty response by CSMS to confirm receipt of BatterySwapRequest.

##### 1.5. BootNotification

###### 1.5.1. BootNotificationRequest

This contains the field definition of the BootNotificationRequest PDU sent by the Charging Station to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| reason | [BootReasonEnumType](#36-bootreasonenumtype) | 1..1 | Required. This contains the reason for sending this message to the CSMS. |
| chargingStation | [ChargingStationType](#221-chargingstationtype) | 1..1 | Required. Identifies the Charging Station |

###### 1.5.2. BootNotificationResponse

This contains the field definition of the BootNotificationResponse PDU sent by the CSMS to the Charging Station in
response to a BootNotificationRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| currentTime | [dateTime](#214-primitive-datatypes) | 1..1 | Required. This contains the CSMS’s current time. |
| interval | [integer](#214-primitive-datatypes) | 1..1 | Required. When Status is Accepted, this contains the heartbeat interval in seconds. If the CSMS returns something other than Accepted, the value of the interval field indicates the minimum wait time before sending a next BootNotification request. |
| status | [RegistrationStatusEnumType](#385-registrationstatusenumtype) | 1..1 | Required. This contains whether the Charging Station has been registered within the CSMS. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.6. CancelReservation

###### 1.6.1. CancelReservationRequest

This contains the field definition of the CancelReservationRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| reservationId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Id of the reservation to cancel. |

###### 1.6.2. CancelReservationResponse

This contains the field definition of the CancelReservationResponse PDU sent by the Charging Station to the CSMS in
response to a CancelReservationRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [CancelReservationStatusEnumType](#37-cancelreservationstatusenumtype) | 1..1 | Required. This indicates the success or failure of the canceling of a reservation by CSMS. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.7. CertificateSigned

###### 1.7.1. CertificateSignedRequest

This contains the field definition of the CertificateSignedRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| certificateChain | [string[0..10000]](#214-primitive-datatypes) | 1..1 | Required. The signed PEM encoded X.509 certificate. This SHALL also contain the necessary sub CA certificates, when applicable. The order of the bundle follows the certificate chain, starting from the leaf certificate.<br><br>The Configuration Variable MaxCertificateChainSize can be used to limit the maximum size of this field. |
| certificateType | [CertificateSigningUseEnumType](#310-certificatesigninguseenumtype) | 0..1 | Optional. Indicates the type of the signed certificate that is returned. When omitted the certificate is used for both the 15118 connection (if implemented) and the Charging Station to CSMS connection. This field is required when a typeOfCertificate was included in the SignCertificateRequest that requested this certificate to be signed AND both the 15118 connection and the Charging Station connection are implemented. |
| requestId | [integer](#214-primitive-datatypes) | 0..1 | Optional. (2.1) RequestId to correlate this message with the SignCertificateRequest. |

###### 1.7.2. CertificateSignedResponse

This contains the field definition of the CertificateSignedResponse PDU sent by the Charging Station to the CSMS in
response to a CertificateSignedRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [CertificateSignedStatusEnumType](#39-certificatesignedstatusenumtype) | 1..1 | Required. Returns whether certificate signing has been accepted, otherwise rejected. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.8. ChangeAvailability

###### 1.8.1. ChangeAvailabilityRequest

This contains the field definition of the ChangeAvailabilityRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| operationalStatus | [OperationalStatusEnumType](#374-operationalstatusenumtype) | 1..1 | Required. This contains the type of availability change that the Charging Station should perform. |
| evse | [EVSEType](#247-evsetype) | 0..1 | Optional. Contains Id’s to designate a specific EVSE/connector by index numbers. When omitted, the message refers to the Charging Station as a whole. |

###### 1.8.2. ChangeAvailabilityResponse

This contains the field definition of the ChangeAvailabilityResponse PDU sent by the Charging Station to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [ChangeAvailabilityStatusEnumType](#313-changeavailabilitystatusenumtype) | 1..1 | Required. This indicates whether the Charging Station is able to perform the availability change. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.9. ChangeTransactionTariff

###### 1.9.1. ChangeTransactionTariffRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| transactionId | [identifierString[0..36]](#214-primitive-datatypes) | 1..1 | Required. Transaction id for new tariff. |
| tariff | [TariffType](#2104-tarifftype) | 1..1 | Required. New tariff to use for transaction. |

###### 1.9.2. ChangeTransactionTariffResponse

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [TariffChangeStatusEnumType](#396-tariffchangestatusenumtype) | 1..1 | Required. Status of the operation |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information |

##### 1.10. ClearCache

###### 1.10.1. ClearCacheRequest

This contains the field definition of the ClearCacheRequest PDU sent by the CSMS to the Charging Station. No fields are
defined.

###### 1.10.2. ClearCacheResponse

This contains the field definition of the ClearCacheResponse PDU sent by the Charging Station to the CSMS in response to
a ClearCacheRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [ClearCacheStatusEnumType](#319-clearcachestatusenumtype) | 1..1 | Required. Accepted if the Charging Station has executed the request, otherwise rejected. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.11. ClearChargingProfile

###### 1.11.1. ClearChargingProfileRequest

This contains the field definition of the ClearChargingProfileRequest PDU sent by the CSMS to the Charging Station. The
CSMS can use this message to clear (remove) either a specific charging profile (denoted by id) or a selection of
charging profiles that match with the values of the optional evse, stackLevel and ChargingProfilePurpose fields.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| chargingProfileId | [integer](#214-primitive-datatypes) | 0..1 | Optional. The Id of the charging profile to clear. |
| chargingProfileCriteria | [ClearChargingProfileType](#222-clearchargingprofiletype) | 0..1 | Optional. Specifies the charging profile. |

###### 1.11.2. ClearChargingProfileResponse

This contains the field definition of the ClearChargingProfileResponse PDU sent by the Charging Station to the CSMS in
response to a ClearChargingProfileRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [ClearChargingProfileStatusEnumType](#320-clearchargingprofilestatusenumtype) | 1..1 | Required. Indicates if the Charging Station was able to execute the request. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.12. ClearDERControl

###### 1.12.1. ClearDERControlRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| isDefault | [boolean](#214-primitive-datatypes) | 1..1 | Required. True: clearing default DER controls. False: clearing scheduled controls. |
| controlType | [DERControlEnumType](#333-dercontrolenumtype) | 0..1 | Optional. Name of control settings to clear. Not used when controlId is provided. |
| controlId | [identifierString[0..36]](#214-primitive-datatypes) | 0..1 | Optional. Id of control setting to clear. When omitted all settings for controlType are cleared. |

###### 1.12.2. ClearDERControlResponse

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [DERControlStatusEnumType](#334-dercontrolstatusenumtype) | 1..1 | Required. Result of operation. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information |

##### 1.13. ClearDisplayMessage

###### 1.13.1. ClearDisplayMessageRequest

This contains the field definition of the ClearDisplayMessageRequest PDU sent by the CSMS to the Charging Station. The
CSMS asks the Charging Station to clear a display message that has been configured in the Charging Station to be
cleared/removed. See also O05 - Clear a Display Message.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Id of the message that SHALL be removed from the Charging Station. |

###### 1.13.2. ClearDisplayMessageResponse

This contains the field definition of the ClearDisplayMessageResponse PDU sent by the Charging Station to the CSMS in a
response to a ClearDisplayMessageRequest. See also O05 - Clear a Display Message.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [ClearMessageStatusEnumType](#321-clearmessagestatusenumtype) | 1..1 | Required. Returns whether the Charging Station has been able to remove the message. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.14. ClearedChargingLimit

###### 1.14.1. ClearedChargingLimitRequest

This contains the field definition of the ClearedChargingLimitRequest PDU sent by the Charging Station to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| chargingLimitSource | [string[0..20]](#214-primitive-datatypes) | 1..1 | Required. Source of the charging limit. Allowed values defined in Appendix as ChargingLimitSourceEnumStringType. |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. EVSE Identifier. |

###### 1.14.2. ClearedChargingLimitResponse

This contains the field definition of the ClearedChargingLimitResponse PDU sent by the CSMS to the Charging Station. No
fields are defined.

##### 1.15. ClearTariffs

###### 1.15.1. ClearTariffsRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| tariffIds | [string[0..60]](#214-primitive-datatypes) | 0..* | Optional. List of tariff Ids to clear. When absent clears all tariffs at evseId. |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. When present only clear tariffs matching tariffIds at EVSE evseId. |

###### 1.15.2. ClearTariffsResponse

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| clearTariffsResult | [ClearTariffsResultType](#224-cleartariffsresulttype) | 1..* | Required. Result per tariff. |

##### 1.16. ClearVariableMonitoring

###### 1.16.1. ClearVariableMonitoringRequest

This contains the field definition of the ClearVariableMonitoringRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [integer, 0 <= val](#214-primitive-datatypes) | 1..* | Required. List of the monitors to be cleared, identified by there Id. |

###### 1.16.2. ClearVariableMonitoringResponse

This contains the field definition of the ClearVariableMonitoringResponse PDU sent by the Charging Station to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| clearMonitoringResult | [ClearMonitoringResultType](#223-clearmonitoringresulttype) | 1..* | Required. List of status per monitor. |

##### 1.17. ClosePeriodicEventStream

###### 1.17.1. ClosePeriodicEventStreamRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Id of stream to close. |

###### 1.17.2. ClosePeriodicEventStreamResponse

##### 1.18. CostUpdated

###### 1.18.1. CostUpdatedRequest

This contains the field definition of the CostUpdatedRequest PDU sent by the CSMS to the Charging Station. With this
request the CSMS can send the current cost of a transaction to a Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| totalCost | [decimal](#214-primitive-datatypes) | 1..1 | Required. Current total cost, based on the information known by the CSMS, of the transaction including taxes. In the currency configured with the configuration Variable: [Currency] |
| transactionId | [identifierString[0..36]](#214-primitive-datatypes) | 1..1 | Required. Transaction Id of the transaction the current cost are asked for. |

###### 1.18.2. CostUpdatedResponse

This contains the field definition of the CostUpdatedResponse PDU sent by the Charging Station to the CSMS in response
to CostUpdatedRequest. No fields are defined.

##### 1.19. CustomerInformation

This contains the field definition of the CustomerInformationRequest PDU sent by the CSMS to the Charging Station.

###### 1.19.1. CustomerInformationRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| requestId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. The Id of the request. |
| report | [boolean](#214-primitive-datatypes) | 1..1 | Required. Flag indicating whether the Charging Station should return NotifyCustomerInformationRequest messages containing information about the customer referred to. |
| clear | [boolean](#214-primitive-datatypes) | 1..1 | Required. Flag indicating whether the Charging Station should clear all information about the customer referred to. |
| customerIdentifier | [string[0..64]](#214-primitive-datatypes) | 0..1 | Optional. A (e.g. vendor specific) identifier of the customer this request refers to. This field contains a custom identifier other than IdToken and Certificate. One of the possible identifiers (customerIdentifier, customerIdToken or customerCertificate) should be in the request message. |
| idToken | [IdTokenType](#261-idtokentype) | 0..1 | Optional. The IdToken of the customer this request refers to. One of the possible identifiers (customerIdentifier, customerIdToken or customerCertificate) should be in the request message. |
| customerCertificate | [CertificateHashDataType](#210-certificatehashdatatype) | 0..1 | Optional. The Certificate of the customer this request refers to. One of the possible identifiers (customerIdentifier, customerIdToken or customerCertificate) should be in the request message. |

###### 1.19.2. CustomerInformationResponse

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [CustomerInformationStatusEnumType](#328-customerinformationstatusenumtype) | 1..1 | Required. Indicates whether the request was accepted. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.20. DataTransfer

###### 1.20.1. DataTransferRequest

This contains the field definition of the DataTransferRequest PDU sent either by the CSMS to the Charging Station or
vice versa.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| messageId | [string[0..50]](#214-primitive-datatypes) | 0..1 | Optional. May be used to indicate a specific message or implementation. |
| data | [anyType](#214-primitive-datatypes) | 0..1 | Optional. Data without specified length or format. This needs to be decided by both parties (Open to implementation). |
| vendorId | [string[0..255]](#214-primitive-datatypes) | 1..1 | Required. This identifies the Vendor specific implementation |

###### 1.20.2. DataTransferResponse

This contains the field definition of the DataTransferResponse PDU sent by the Charging Station to the CSMS or vice
versa in response to a DataTransferRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [DataTransferStatusEnumType](#330-datatransferstatusenumtype) | 1..1 | Required. This indicates the success or failure of the data transfer. |
| data | [anyType](#214-primitive-datatypes) | 0..1 | Optional. Data without specified length or format, in response to request. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.21. DeleteCertificate

###### 1.21.1. DeleteCertificateRequest

Used by the CSMS to request deletion of an installed certificate on a Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| certificateHashData | [CertificateHashDataType](#210-certificatehashdatatype) | 1..1 | Required. Indicates the certificate of which deletion is requested. |

###### 1.21.2. DeleteCertificateResponse

Response to a DeleteCertificateRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [DeleteCertificateStatusEnumType](#332-deletecertificatestatusenumtype) | 1..1 | Required. Charging Station indicates if it can process the request. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.22. FirmwareStatusNotification

###### 1.22.1. FirmwareStatusNotificationRequest

This contains the field definition of the FirmwareStatusNotificationRequest PDU sent by the Charging Station to the
CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [FirmwareStatusEnumType](#341-firmwarestatusenumtype) | 1..1 | Required. This contains the progress status of the firmware installation. |
| requestId | [integer](#214-primitive-datatypes) | 0..1 | Optional. The request id that was provided in the UpdateFirmwareRequest that started this firmware update. This field is mandatory, unless the message was triggered by a TriggerMessageRequest AND there is no firmware update ongoing. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. (2.1) Detailed status info |

###### 1.22.2. FirmwareStatusNotificationResponse

This contains the field definition of the FirmwareStatusNotificationResponse PDU sent by the CSMS to the Charging
Station in response to a FirmwareStatusNotificationRequest. No fields are defined.

##### 1.23. Get15118EVCertificate

###### 1.23.1. Get15118EVCertificateRequest

This message is sent by the Charging Station to the CSMS if an ISO 15118 vehicle selects the service Certificate
installation. NOTE: This message is based on CertificateInstallationReq Res from ISO 15118 2.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| iso15118SchemaVersion | [string[0..50]](#214-primitive-datatypes) | 1..1 | Required. Schema version currently used for the 15118 session between EV and Charging Station. Needed for parsing of the EXI stream by the CSMS. |
| action | [CertificateActionEnumType](#38-certificateactionenumtype) | 1..1 | Required. Defines whether certificate needs to be installed or updated. |
| exiRequest | [string[0..11000]](#214-primitive-datatypes) | 1..1 | Required. (2.1) Raw CertificateInstallationReq request from EV, Base64 encoded.<br>Extended to support ISO 15118-20 certificates. The minimum supported length is 11000. If a longer exiRequest is supported, then the supported length must be communicated in variable OCPPCommCtrlr.FieldLength[ "Get15118EVCertificateRequest.exiRequest" ]. |
| maximumContractCertificateChains | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Absent during ISO 15118-2 session. Required during ISO 15118-20 session.<br>Maximum number of contracts that EV wants to install. |
| prioritizedEMAIDs | [identifierString[0..255]](#214-primitive-datatypes) | 0..8 | Optional. (2.1) Absent during ISO 15118-2 session. Optional during ISO 15118-20 session. List of EMAIDs for which contract certificates must be requested first, in case there are more certificates than allowed by maximumContractCertificateChains. |

###### 1.23.2. Get15118EVCertificateResponse

Response message from CSMS to Charging Station containing the status and optionally new certificate. NOTE: This message
is based on CertificateInstallationReq Res from ISO 15118-2.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [Iso15118EVCertificateStatusEnumType](#355-iso15118evcertificatestatusenumtype) | 1..1 | Required. Indicates whether the message was processed properly. |
| exiResponse | [string[0..17000]](#214-primitive-datatypes) | 1..1 | Required. (2/1) Raw CertificateInstallationRes response for the EV, Base64 encoded.<br>Extended to support ISO 15118-20 certificates. The minimum supported length is 17000. If a longer exiResponse is supported, then the supported length must be communicated in variable OCPPCommCtrlr.FieldLength[ "Get15118EVCertificateResponse.exiResponse" ]. |
| remainingContracts | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Number of contracts that can be retrieved with additional requests. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.24. GetBaseReport

###### 1.24.1. GetBaseReportRequest

This contains the field definition of the GetBaseReportRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| requestId | [integer](#214-primitive-datatypes) | 1..1 | Required. The Id of the request. |
| reportBase | [ReportBaseEnumType](#386-reportbaseenumtype) | 1..1 | Required. This field specifies the report base. |

###### 1.24.2. GetBaseReportResponse

This contains the field definition of the GetBaseReportResponse PDU sent by the Charging Station to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [GenericDeviceModelStatusEnumType](#342-genericdevicemodelstatusenumtype) | 1..1 | Required. This indicates whether the Charging Station is able to accept this request. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.25. GetCertificateChainStatus

###### 1.25.1. GetCertificateChainStatusRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| certificateStatusRequests | [CertificateStatusRequestInfoType](#211-certificatestatusrequestinfotype) | 1..4 | Required. Certificate to check revocation status for. |

###### 1.25.2. GetCertificateChainStatusResponse

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| certificateStatus | [CertificateStatusType](#212-certificatestatustype) | 1..4 | Required. Status of the certificate revocation check. |

##### 1.26. GetCertificateStatus

###### 1.26.1. GetCertificateStatusRequest

This contains the field definition of the GetCertificateStatusRequest PDU sent by the Charging Station to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| ocspRequestData | [OCSPRequestDataType](#272-ocsprequestdatatype) | 1..1 | Required. Indicates the certificate of which the status is requested. |

###### 1.26.2. GetCertificateStatusResponse

This contains the field definition of the GetCertificateStatusResponse PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [GetCertificateStatusEnumType](#345-getcertificatestatusenumtype) | 1..1 | Required. This indicates whether the charging station was able to retrieve the OCSP certificate status. |
| ocspResult | [string[0..18000]](#214-primitive-datatypes) | 0..1 | Optional. (2.1) OCSPResponse class as defined in IETF RFC 6960. DER encoded (as defined in IETF RFC 6960), and then base64 encoded. MAY only be omitted when status is not Accepted.<br>The minimum supported length is 18000. If a longer ocspResult is supported, then the supported length must be communicated in variable OCPPCommCtrlr.FieldLength[ "GetCertificateStatusResponse.ocspResult" ]. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.27. GetChargingProfiles

###### 1.27.1. GetChargingProfilesRequest

The message GetChargingProfilesRequest can be used by the CSMS to request installed charging profiles from the Charging
Station. The charging profiles will then be reported by the Charging Station via ReportChargingProfilesRequest messages.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| requestId | [integer](#214-primitive-datatypes) | 1..1 | Required. Reference identification that is to be used by the Charging Station in the ReportChargingProfilesRequest when provided. |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. For which EVSE installed charging profiles SHALL be reported. If 0, only charging profiles installed on the Charging Station itself (the grid connection) SHALL be reported. If omitted, all installed charging profiles SHALL be reported.<br>Reported charging profiles SHALL match the criteria in field chargingProfile. |
| chargingProfile | [ChargingProfileCriterionType](#216-chargingprofilecriteriontype) | 1..1 | Required. Specifies the charging profile. |

###### 1.27.2. GetChargingProfilesResponse

This contains the field definition of the GetChargingProfilesResponse PDU sent by the Charging Station to the CSMS in
response to a GetChargingProfilesRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [GetChargingProfileStatusEnumType](#346-getchargingprofilestatusenumtype) | 1..1 | Required. This indicates whether the Charging Station is able to process this request and will send ReportChargingProfilesRequest messages. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.28. GetCompositeSchedule

###### 1.28.1. GetCompositeScheduleRequest

This contains the field definition of the GetCompositeScheduleRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| duration | [integer](#214-primitive-datatypes) | 1..1 | Required. Length of the requested schedule in seconds. |
| chargingRateUnit | [ChargingRateUnitEnumType](#317-chargingrateunitenumtype) | 0..1 | Optional. Can be used to force a power or current profile. |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. The ID of the EVSE for which the schedule is requested. When evseid=0, the Charging Station will calculate the expected consumption for the grid connection. |

###### 1.28.2. GetCompositeScheduleResponse

This contains the field definition of the GetCompositeScheduleResponse PDU sent by the Charging Station to the CSMS in
response to a GetCompositeScheduleRequest .

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [GenericStatusEnumType](#343-genericstatusenumtype) | 1..1 | Required. The Charging Station will indicate if it was able to process the request |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |
| schedule | [CompositeScheduleType](#227-compositescheduletype) | 0..1 | Optional. This field contains the calculated composite schedule. It may only be omitted when this message contains status Rejected. |

##### 1.29. GetDERControl

###### 1.29.1. GetDERControlRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| requestId | [integer](#214-primitive-datatypes) | 1..1 | Required. RequestId to be used in ReportDERControlRequest. |
| isDefault | [boolean](#214-primitive-datatypes) | 0..1 | Optional. True: get a default DER control. False: get a scheduled control. |
| controlType | [DERControlEnumType](#333-dercontrolenumtype) | 0..1 | Optional. Type of control settings to retrieve. Not used when controlId is provided. |
| controlId | [identifierString[0..36]](#214-primitive-datatypes) | 0..1 | Optional. Id of setting to get. When omitted all settings for controlType are retrieved. |

###### 1.29.2. GetDERControlResponse

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [DERControlStatusEnumType](#334-dercontrolstatusenumtype) | 1..1 | Required. Result of operation. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status info. |

##### 1.30. GetDisplayMessages

###### 1.30.1. GetDisplayMessagesRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [integer, 0 <= val](#214-primitive-datatypes) | 0..* | Optional. If provided the Charging Station shall return Display Messages of the given ids. This field SHALL NOT contain more ids than set in NumberOfDisplayMessages.maxLimit |
| requestId | [integer](#214-primitive-datatypes) | 1..1 | Required. The Id of this request. |
| priority | [MessagePriorityEnumType](#361-messagepriorityenumtype) | 0..1 | Optional. If provided the Charging Station shall return Display Messages with the given priority only. |
| state | [MessageStateEnumType](#362-messagestateenumtype) | 0..1 | Optional. If provided the Charging Station shall return Display Messages with the given state only. |

###### 1.30.2. GetDisplayMessagesResponse

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [GetDisplayMessagesStatusEnumType](#347-getdisplaymessagesstatusenumtype) | 1..1 | Required. Indicates if the Charging Station has Display Messages that match the request criteria in the GetDisplayMessagesRequest |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.31. GetInstalledCertificateIds

###### 1.31.1. GetInstalledCertificateIdsRequest

Used by the CSMS to request an overview of the installed certificates on a Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| certificateType | [GetCertificateIdUseEnumType](#344-getcertificateiduseenumtype) | 0..* | Optional. Indicates the type of certificates requested. When omitted, all certificate types are requested. |

###### 1.31.2. GetInstalledCertificateIdsResponse

Response to a GetInstalledCertificateIDsRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [GetInstalledCertificateStatusEnumType](#348-getinstalledcertificatestatusenumtype) | 1..1 | Required. Charging Station indicates if it can process the request. |
| certificateHashDataChain | [CertificateHashDataChainType](#29-certificatehashdatachaintype) | 0..* | Optional. The Charging Station includes the Certificate information for each available certificate. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.32. GetLocalListVersion

###### 1.32.1. GetLocalListVersionRequest

This contains the field definition of the GetLocalListVersionRequest PDU sent by the CSMS to the Charging Station. No
fields are defined.

###### 1.32.2. GetLocalListVersionResponse

This contains the field definition of the GetLocalListVersionResponse PDU sent by the Charging Station to CSMS in
response to a GetLocalListVersionRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| versionNumber | [integer](#214-primitive-datatypes) | 1..1 | Required. This contains the current version number of the local authorization list in the Charging Station. |

##### 1.33. GetLog

###### 1.33.1. GetLogRequest

This contains the field definition of the GetLogRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| logType | [LogEnumType](#357-logenumtype) | 1..1 | Required. This contains the type of log file that the Charging Station should send. |
| requestId | [integer](#214-primitive-datatypes) | 1..1 | Required. The Id of this request |
| retries | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. This specifies how many times the Charging Station must retry to upload the log before giving up. If this field is not present, it is left to Charging Station to decide how many times it wants to retry. If the value is 0, it means: no retries. |
| retryInterval | [integer](#214-primitive-datatypes) | 0..1 | Optional. The interval in seconds after which a retry may be attempted. If this field is not present, it is left to Charging Station to decide how long to wait between attempts. |
| log | [LogParametersType](#265-logparameterstype) | 1..1 | Required. This field specifies the requested log and the location to which the log should be sent. |

###### 1.33.2. GetLogResponse

This contains the field definition of the GetLogResponse PDU sent by the Charging Station to the CSMS in response to a
GetLogRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [LogStatusEnumType](#358-logstatusenumtype) | 1..1 | Required. This field indicates whether the Charging Station was able to accept the request. |
| filename | [string[0..255]](#214-primitive-datatypes) | 0..1 | Optional. This contains the name of the log file that will be uploaded. This field is not present when no logging information is available. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.34. GetMonitoringReport

###### 1.34.1. GetMonitoringReportRequest

This contains the field definition of the GetMonitoringReportRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| requestId | [integer](#214-primitive-datatypes) | 1..1 | Required. The Id of the request. |
| monitoringCriteria | [MonitoringCriterionEnumType](#367-monitoringcriterionenumtype) | 0..3 | Optional. This field contains criteria for components for which a monitoring report is requested |
| componentVariable | [ComponentVariableType](#226-componentvariabletype) | 0..* | Optional. This field specifies the components and variables for which a monitoring report is requested. |

###### 1.34.2. GetMonitoringReportResponse

This contains the field definition of the GetMonitoringReportResponse PDU sent by the Charging Station to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [GenericDeviceModelStatusEnumType](#342-genericdevicemodelstatusenumtype) | 1..1 | Required. This field indicates whether the Charging Station was able to accept the request. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.35. GetPeriodicEventStream

###### 1.35.1. GetPeriodicEventStreamRequest

###### 1.35.2. GetPeriodicEventStreamResponse

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| constantStreamData | [ConstantStreamDataType](#228-constantstreamdatatype) | 0..* | Optional. List of constant part of streams |

##### 1.36. GetReport

###### 1.36.1. GetReportRequest

This contains the field definition of the GetReportRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| requestId | [integer](#214-primitive-datatypes) | 1..1 | Required. The Id of the request. |
| componentCriteria | [ComponentCriterionEnumType](#323-componentcriterionenumtype) | 0..4 | Optional. This field contains criteria for components for which a report is requested |
| componentVariable | [ComponentVariableType](#226-componentvariabletype) | 0..* | Optional. This field specifies the components and variables for which a report is requested. |

###### 1.36.2. GetReportResponse

The response to a GetReportRequest, sent by the Charging Station to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [GenericDeviceModelStatusEnumType](#342-genericdevicemodelstatusenumtype) | 1..1 | Required. This field indicates whether the Charging Station was able to accept the request. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.37. GetTariffs

###### 1.37.1. GetTariffsRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. EVSE id to get tariff from. When evseId = 0, this gets tariffs from all EVSEs. |

###### 1.37.2. GetTariffsResponse

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [TariffGetStatusEnumType](#399-tariffgetstatusenumtype) | 1..1 | Required. Status of operation |
| tariffAssignments | [TariffAssignmentType](#295-tariffassignmenttype) | 0..* | Optional. Installed default and user-specific tariffs per EVSE |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Details status information |

##### 1.38. GetTransactionStatus

###### 1.38.1. GetTransactionStatusRequest

With this message, the CSMS can ask the Charging Station whether it has transaction-related messages waiting to be
delivered to the CSMS. When a transactionId is provided, only messages for a specific transaction are asked for.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| transactionId | [identifierString[0..36]](#214-primitive-datatypes) | 0..1 | Optional. The Id of the transaction for which the status is requested. |

###### 1.38.2. GetTransactionStatusResponse

The response to a GetTransactionStatusRequest, sent by the Charging Station to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| ongoingIndicator | [boolean](#214-primitive-datatypes) | 0..1 | Optional. Whether the transaction is still ongoing. |
| messagesInQueue | [boolean](#214-primitive-datatypes) | 1..1 | Required. Whether there are still message to be delivered. |

##### 1.39. GetVariables

###### 1.39.1. GetVariablesRequest

This contains the field definition of the GetVariablesRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| getVariableData | [GetVariableDataType](#255-getvariabledatatype) | 1..* | Required. List of requested variables. |

###### 1.39.2. GetVariablesResponse

This contains the field definition of the GetVariablesResponse PDU sent by the CSMS to the Charging Station in response
to GetVariablesRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| getVariableResult | [GetVariableResultType](#256-getvariableresulttype) | 1..* | Required. List of requested variables and their values. |

##### 1.40. Heartbeat

###### 1.40.1. HeartbeatRequest

This contains the field definition of the HeartbeatRequest PDU sent by the Charging Station to the CSMS. No fields are
defined.

###### 1.40.2. HeartbeatResponse

This contains the field definition of the HeartbeatResponse PDU sent by the CSMS to the Charging Station in response to
a HeartbeatRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| currentTime | [dateTime](#214-primitive-datatypes) | 1..1 | Required. Contains the current time of the CSMS. |

##### 1.41. InstallCertificate

###### 1.41.1. InstallCertificateRequest

Used by the CSMS to request installation of a certificate on a Charging Station. Note: This message is not for
installing a TLS client certificate in a charging station. The CertificateSignedRequest mechanism is used for that.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| certificateType | [InstallCertificateUseEnumType](#353-installcertificateuseenumtype) | 1..1 | Required. Indicates the certificate type that is sent. |
| certificate | [string[0..10000]](#214-primitive-datatypes) | 1..1 | Required. A PEM encoded X.509 certificate. |

###### 1.41.2. InstallCertificateResponse

The response to a InstallCertificateRequest, sent by the Charging Station to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [InstallCertificateStatusEnumType](#352-installcertificatestatusenumtype) | 1..1 | Required. Charging Station indicates if installation was successful. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.42. LogStatusNotification

###### 1.42.1. LogStatusNotificationRequest

This contains the field definition of the LogStatusNotificationRequest PDU sent by the Charging Station to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [UploadLogStatusEnumType](#3109-uploadlogstatusenumtype) | 1..1 | Required. This contains the status of the log upload. |
| requestId | [integer](#214-primitive-datatypes) | 0..1 | Optional. The request id that was provided in GetLogRequest that started this log upload. This field is mandatory, unless the message was triggered by a TriggerMessageRequest AND there is no log upload ongoing. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. (2.1) Detailed status info |

###### 1.42.2. LogStatusNotificationResponse

This contains the field definition of the LogStatusNotificationResponse PDU sent by the CSMS to the Charging Station in
response to LogStatusNotificationRequest. No fields are defined.

##### 1.43. MeterValues

###### 1.43.1. MeterValuesRequest

This contains the field definition of the MeterValuesRequest PDU sent by the Charging Station to the CSMS. This message
might be removed in a future version of OCPP. It will be replaced by Device Management Monitoring events.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. This contains a number (>0) designating an EVSE of the Charging Station. ‘0’ (zero) is used to designate the main power meter. |
| meterValue | [MeterValueType](#268-metervaluetype) | 1..* | Required. The sampled meter values with timestamps. The following Configuration Variables are used to configure which measurands are sent:<br>- AlignedDataMeasurands - AlignedDataUpstreamMeasurands |

###### 1.43.2. MeterValuesResponse

This contains the field definition of the MeterValuesResponse PDU sent by the CSMS to the Charging Station in response
to a MeterValuesRequest PDU. This message might be removed in a future version of OCPP. It will be replaced by Device
Management Monitoring events.

No fields are defined.

##### 1.44. NotifyAllowedEnergyTransfer

###### 1.44.1. NotifyAllowedEnergyTransferRequest

(2.1) Message sent by CSMS to update the list of authorized energy services, e.g. to allow bidirectional charging for a
charging session that is already in progress. One example is that the EV has already started a transaction in
charging-only mode and meanwhile the CSMS has found that this EV is authorized by some secondary actor, such as an
aggregating party, to use bidirectional charging. This message is then used to give the EV the opportunity to change
energy service from charging-only to bidirectional charging.

Another example is that the CSMS wishes to change the active energy service. This is done by updating the list of
authorized energy services and omitting the currently active energy service.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| transactionId | [identifierString[0..36]](#214-primitive-datatypes) | 1..1 | Required. The transaction for which the allowed energy transfer is allowed. |
| allowedEnergyTransfer | [EnergyTransferModeEnumType](#337-energytransfermodeenumtype) | 1..* | Required. Modes of energy transfer that are accepted by CSMS. |

###### 1.44.2. NotifyAllowedEnergyTransferResponse

(2.1) Status of NotifyAllowedEnergyServicesRequest. Request should normally not be rejected, unless there are some
technical problems.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [NotifyAllowedEnergyTransferStatusEnumType](#369-notifyallowedenergytransferstatusenumtype) | 1..1 | Required. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. |

##### 1.45. NotifyChargingLimit

###### 1.45.1. NotifyChargingLimitRequest

The message NotifyChargingLimitRequest can be used to communicate a charging limit, set by an external system on the
Charging Station (Not installed by the CSO via SetChargingProfileRequest), to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. The EVSE to which the charging limit is set. If absent or when zero, it applies to the entire Charging Station. |
| chargingLimit | [ChargingLimitType](#213-charginglimittype) | 1..1 | Required. This contains the source of the charging limit and whether it is grid critical. |
| chargingSchedule | [ChargingScheduleType](#219-chargingscheduletype) | 0..* | Optional. Contains limits for the available power or current over time, as set by the external source. |

###### 1.45.2. NotifyChargingLimitResponse

The NotifyChargingLimitResponse message is sent by the CSMS to the Charging Station in response to a
NotifyChargingLimitsRequest. No fields are defined.

##### 1.46. NotifyCustomerInformation

This contains the field definition of the NotifyCustomerInformationRequest PDU sent by the Charging Station to the CSMS.

###### 1.46.1. NotifyCustomerInformationRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| data | [string[0..512]](#214-primitive-datatypes) | 1..1 | Required. (Part of) the requested data. No format specified in which the data is returned. Should be human readable. |
| tbc | [boolean](#214-primitive-datatypes) | 0..1 | Optional. “to be continued” indicator. Indicates whether another part of the monitoringData follows in an upcoming notifyMonitoringReportRequest message.<br>Default value when omitted is false. |
| seqNo | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Sequence number of this message. First message starts at 0. |
| generatedAt | [dateTime](#214-primitive-datatypes) | 1..1 | Required. Timestamp of the moment this message was generated at the Charging Station. |
| requestId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. The Id of the request. |

###### 1.46.2. NotifyCustomerInformationResponse

##### 1.47. NotifyDERAlarm

###### 1.47.1. NotifyDERAlarmRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| controlType | [DERControlEnumType](#333-dercontrolenumtype) | 1..1 | Required. Name of DER control, e.g. LFMustTrip |
| gridEventFault | [GridEventFaultEnumType](#350-grideventfaultenumtype) | 0..1 | Optional. Type of grid event that caused this |
| alarmEnded | [boolean](#214-primitive-datatypes) | 0..1 | Optional. True when error condition has ended. Absent or false when alarm has started. |
| timestamp | [dateTime](#214-primitive-datatypes) | 1..1 | Required. Time of start or end of alarm. |
| extraInfo | [string[0..200]](#214-primitive-datatypes) | 0..1 | Optional. Optional info provided by EV. |

###### 1.47.2. NotifyDERAlarmResponse

This message has no fields.

##### 1.48. NotifyDERStartStop

###### 1.48.1. NotifyDERStartStopRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| controlId | [identifierString[0..36]](#214-primitive-datatypes) | 1..1 | Required. Id of the started or stopped DER control. Corresponds to the controlId of the SetDERControlRequest. |
| started | [boolean](#214-primitive-datatypes) | 1..1 | Required. True if DER control has started. False if it has ended. |
| timestamp | [dateTime](#214-primitive-datatypes) | 1..1 | Required. Time of start or end of event. |
| supersededIds | [identifierString[0..36]](#214-primitive-datatypes) | 0..24 | Optional. List of controlIds that are superseded as a result of this control starting. |

###### 1.48.2. NotifyDERStartStopResponse

This message has no fields.

##### 1.49. NotifyDisplayMessages

###### 1.49.1. NotifyDisplayMessagesRequest

This contains the field definition of the NotifyDisplayMessagesRequest PDU sent by the Charging Station to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| requestId | [integer](#214-primitive-datatypes) | 1..1 | Required. The id of the GetDisplayMessagesRequest that requested this message. |
| tbc | [boolean](#214-primitive-datatypes) | 0..1 | Optional. "to be continued" indicator. Indicates whether another part of the report follows in an upcoming NotifyDisplayMessagesRequest message. Default value when omitted is false. |
| messageInfo | [MessageInfoType](#267-messageinfotype) | 0..* | Optional. The requested display message as configured in the Charging Station. |

###### 1.49.2. NotifyDisplayMessagesResponse

The NotifyDisplayMessagesResponse message is sent by the CSMS to the Charging Station in response to a
NotifyDisplayMessagesRequest. No fields are defined.

##### 1.50. NotifyEVChargingNeeds

###### 1.50.1. NotifyEVChargingNeedsRequest

The Charging Station uses this message to communicate the charging needs as calculated by the EV to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| evseId | [integer, 1 <= val](#214-primitive-datatypes) | 1..1 | Required. Defines the EVSE and connector to which the EV is connected. EvseId may not be 0. |
| maxScheduleTuples | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. Contains the maximum elements the EV supports for:<br>- ISO 15118-2: schedule tuples in SASchedule (both Pmax and Tariff).<br>- ISO 15118-20: PowerScheduleEntry, PriceRule and PriceLevelScheduleEntries. |
| timestamp | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Time when EV charging needs were received.<br>Field can be added when charging station was offline when charging needs were received. |
| chargingNeeds | [ChargingNeedsType](#214-chargingneedstype) | 1..1 | Required. The characteristics of the energy delivery required. |

###### 1.50.2. NotifyEVChargingNeedsResponse

Response to a NotifyEVChargingNeedsRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [NotifyEVChargingNeedsStatusEnumType](#370-notifyevchargingneedsstatusenumtype) | 1..1 | Required. Returns whether the CSMS has been able to process the message successfully. It does not imply that the evChargingNeeds can be met with the current charging profile. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. |

##### 1.51. NotifyEVChargingSchedule

###### 1.51.1. NotifyEVChargingScheduleRequest

The Charging Station uses this message to communicate the charging schedule as calculated by the EV to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| timeBase | [dateTime](#214-primitive-datatypes) | 1..1 | Required. Periods contained in the charging profile are relative to this point in time. |
| evseId | [integer, 1 <= val](#214-primitive-datatypes) | 1..1 | Required. The charging schedule contained in this notification applies to an EVSE. EvseId must be > 0. |
| selectedChargingScheduleId | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Id of the chargingSchedule that EV selected from the provided ChargingProfile. |
| powerToleranceAcceptance | [boolean](#214-primitive-datatypes) | 0..1 | Optional. (2.1) True when power tolerance is accepted by EV. This value is taken from EVPowerProfile.PowerToleranceAcceptance in the ISO 15118-20 PowerDeliverReq message.. |
| chargingSchedule | [ChargingScheduleType](#219-chargingscheduletype) | 1..1 | Required. Planned energy consumption of the EV over time. Always relative to timeBase. |

###### 1.51.2. NotifyEVChargingScheduleResponse

Response to a NotifyEVChargingScheduleRequest message.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [GenericStatusEnumType](#343-genericstatusenumtype) | 1..1 | Required. Returns whether the CSMS has been able to process the message successfully. It does not imply any approval of the charging schedule. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.52. NotifyEvent

###### 1.52.1. NotifyEventRequest

This contains the field definition of the NotifyEventRequest PDU sent by the Charging Station to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| generatedAt | [dateTime](#214-primitive-datatypes) | 1..1 | Required. Timestamp of the moment this message was generated at the Charging Station. |
| tbc | [boolean](#214-primitive-datatypes) | 0..1 | Optional. “to be continued” indicator. Indicates whether another part of the report follows in an upcoming notifyEventRequest message. Default value when omitted is false. |
| seqNo | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Sequence number of this message. First message starts at 0. |
| eventData | [EventDataType](#243-eventdatatype) | 1..* | Required. List of EventData. An EventData element contains only the Component, Variable and VariableMonitoring data that caused the event. The list of EventData will usally contain one eventData element, but the Charging Station may decide to group multiple events in one notification. For example, when multiple events triggered at the same time. |

###### 1.52.2. NotifyEventResponse

Response to NotifyEventRequest. No fields are defined.

##### 1.53. NotifyMonitoringReport

###### 1.53.1. NotifyMonitoringReportRequest

This contains the field definition of the NotifyMonitoringRequest PDU sent by the Charging Station to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| requestId | [integer](#214-primitive-datatypes) | 1..1 | Required. The id of the GetMonitoringRequest that requested this report. |
| tbc | [boolean](#214-primitive-datatypes) | 0..1 | Optional. “to be continued” indicator. Indicates whether another part of the monitoringData follows in an upcoming notifyMonitoringReportRequest message.<br>Default value when omitted is false. |
| seqNo | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Sequence number of this message. First message starts at 0. |
| generatedAt | [dateTime](#214-primitive-datatypes) | 1..1 | Required. Timestamp of the moment this message was generated at the Charging Station. |
| monitor | [MonitoringDataType](#270-monitoringdatatype) | 0..* | Optional. List of MonitoringData containing monitoring settings. |

###### 1.53.2. NotifyMonitoringReportResponse

Response to a NotifyMonitoringRequest message. No fields are defined.

##### 1.54. NotifyPeriodicEventStream

This is a message of messageType SEND. It does not have a response.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Id of stream. |
| pending | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Number of data elements still pending to be sent. |
| basetime | [dateTime](#214-primitive-datatypes) | 1..1 | Required. Base timestamp to add to time offset of values. |
| data | [StreamDataElementType](#294-streamdataelementtype) | 1..* | Required. Variable part of stream data |

##### 1.55. NotifyPriorityCharging

###### 1.55.1. NotifyPriorityChargingRequest

(2.1) Message sent by Charging Station to notify CSMS that it has switched to the priority charging profile, that allows
for the maximum possible current or power under current circumstances. Message contains a transactionId, because it only
applies to the transaction in progress.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| transactionId | [identifierString[0..36]](#214-primitive-datatypes) | 1..1 | Required. The transaction for which priority charging is requested. |
| activated | [boolean](#214-primitive-datatypes) | 1..1 | Required. True if priority charging was activated. False if it has stopped using the priority charging profile. |

###### 1.55.2. NotifyPriorityChargingResponse

(2.1) This response message has an empty body.

##### 1.56. NotifyReport

###### 1.56.1. NotifyReportRequest

This contains the field definition of the NotifyReportRequest PDU sent by the Charging Station to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| requestId | [integer](#214-primitive-datatypes) | 1..1 | Required. The id of the GetReportRequest or GetBaseReportRequest that requested this report |
| generatedAt | [dateTime](#214-primitive-datatypes) | 1..1 | Required. Timestamp of the moment this message was generated at the Charging Station. |
| tbc | [boolean](#214-primitive-datatypes) | 0..1 | Optional. “to be continued” indicator. Indicates whether another part of the report follows in an upcoming notifyReportRequest message. Default value when omitted is false. |
| seqNo | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Sequence number of this message. First message starts at 0. |
| reportData | [ReportDataType](#284-reportdatatype) | 0..* | Optional. List of ReportData. |

###### 1.56.2. NotifyReportResponse

Response to a NotifyReportRequest message. No fields are defined.

##### 1.57. NotifySettlement

###### 1.57.1. NotifySettlementRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| transactionId | [identifierString[0..36]](#214-primitive-datatypes) | 0..1 | Optional. The transactionId that the settlement belongs to. Can be empty if the payment transaction is canceled prior to the start of the OCPP transaction. |
| pspRef | [identifierString[0..255]](#214-primitive-datatypes) | 1..1 | Required. The payment reference received from the payment terminal and is used as the value for idToken. |
| status | [PaymentStatusEnumType](#376-paymentstatusenumtype) | 1..1 | Required. The status of the settlement attempt. |
| statusInfo | [string[0..500]](#214-primitive-datatypes) | 0..1 | Optional. Additional information from payment terminal/payment process. |
| settlementAmount | [decimal](#214-primitive-datatypes) | 1..1 | Required. The amount that was settled, or attempted to be settled (in case of failure). |
| settlementTime | [dateTime](#214-primitive-datatypes) | 1..1 | Required. The time when the settlement was done. |
| receiptId | [string[0..50]](#214-primitive-datatypes) | 0..1 | Optional. |
| receiptUrl | [string[0..2000]](#214-primitive-datatypes) | 0..1 | Optional. The receipt URL, to be used if the receipt is generated by the payment terminal or the CS. |
| vatNumber | [string[0..20]](#214-primitive-datatypes) | 0..1 | Optional. VAT number for a company receipt. |
| vatCompany | [AddressType](#25-addresstype) | 0..1 | Optional. Company address associated with VAT number. |

###### 1.57.2. NotifySettlementResponse

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| receiptUrl | [string[0..2000]](#214-primitive-datatypes) | 0..1 | Optional. The receipt URL if receipt generated by CSMS. The Charging Station can QR encode it and show it to the EV Driver. |
| receiptId | [string[0..50]](#214-primitive-datatypes) | 0..1 | Optional. The receipt id if the receipt is generated by CSMS. |

##### 1.58. NotifyWebPaymentStarted

###### 1.58.1. NotifyWebPaymentStartedRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. EVSE id for which transaction is requested. |
| timeout | [integer](#214-primitive-datatypes) | 1..1 | Required. Timeout value in seconds after which no result of web payment process (e.g. QR code scanning) is to be expected anymore. |

###### 1.58.2. NotifyWebPaymentStartedResponse

##### 1.59. OpenPeriodicEventStream

###### 1.59.1. OpenPeriodicEventStreamRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| constantStreamData | [ConstantStreamDataType](#228-constantstreamdatatype) | 1..1 | Required. Constant part of stream data |

###### 1.59.2. OpenPeriodicEventStreamResponse

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [GenericStatusEnumType](#343-genericstatusenumtype) | 1..1 | Required. Result of request. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status info |

##### 1.60. PublishFirmware

###### 1.60.1. PublishFirmwareRequest

This contains the field definition of the PublishFirmwareRequest PDU sent by the CSMS to the Local Controller.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| location | [string[0..2000]](#214-primitive-datatypes) | 1..1 | Required. This contains a string containing a URI pointing to a location from which to retrieve the firmware. |
| retries | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. This specifies how many times Charging Station must retry to download the firmware before giving up. If this field is not present, it is left to Charging Station to decide how many times it wants to retry. If the value is 0, it means: no retries. |
| checksum | [identifierString[0..32]](#214-primitive-datatypes) | 1..1 | Required. The MD5 checksum over the entire firmware file as a hexadecimal string of length 32. |
| requestId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. The Id of the request. |
| retryInterval | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. The interval in seconds after which a retry may be attempted. If this field is not present, it is left to Charging Station to decide how long to wait between attempts. |

###### 1.60.2. PublishFirmwareResponse

This contains the field definition of the PublishFirmwareResponse PDU sent by the Local Controller to the CSMS in
response to a PublishFirmwareRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [GenericStatusEnumType](#343-genericstatusenumtype) | 1..1 | Required. Indicates whether the request was accepted. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.61. PublishFirmwareStatusNotification

###### 1.61.1. PublishFirmwareStatusNotificationRequest

This contains the field definition of the PublishFirmwareStatusNotificationRequest PDU sent by the Charging Station to
the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [PublishFirmwareStatusEnumType](#381-publishfirmwarestatusenumtype) | 1..1 | Required. This contains the progress status of the publishfirmware installation. |
| location | [string[0..2000]](#214-primitive-datatypes) | 0..* | Optional. Required if status is Published. Can be multiple URI’s, if the Local Controller supports e.g. HTTP, HTTPS, and FTP. |
| requestId | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. The request id that was provided in the PublishFirmwareRequest which triggered this action. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. (2.1) Detailed status info |

###### 1.61.2. PublishFirmwareStatusNotificationResponse

This contains the field definition of the PublishFirmwareStatusNotificationResponse PDU sent by the CSMS to the Charging
station in response to a PublishFirmwareStatusNotificationRequest.

##### 1.62. PullDynamicScheduleUpdate

###### 1.62.1. PullDynamicScheduleUpdateRequest

(2.1) This message is sent by a Charging Station to request an update of setpoints and/or limits of the charging profile
with given chargingProfileId.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| chargingProfileId | [integer](#214-primitive-datatypes) | 1..1 | Required. Id of charging profile to update. |

###### 1.62.2. PullDynamicScheduleUpdateResponse

(2.1) If no data can be provided by CSMS, then the response will only contain status.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [ChargingProfileStatusEnumType](#316-chargingprofilestatusenumtype) | 1..1 | Required. Result of request. |
| scheduleUpdate | [ChargingScheduleUpdateType](#220-chargingscheduleupdatetype) | 0..1 | Optional. Updated charging schedule period values. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Additional info about status |

##### 1.63. ReportChargingProfiles

###### 1.63.1. ReportChargingProfilesRequest

Reports charging profiles installed in the Charging Station, as requested via a GetChargingProfilesRequest message. The
charging profile report can be split over multiple ReportChargingProfilesRequest messages, this can be because charging
profiles for different charging sources need to be reported, or because there is just to much data for one message.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| requestId | [integer](#214-primitive-datatypes) | 1..1 | Required. Id used to match the GetChargingProfilesRequest message with the resulting ReportChargingProfilesRequest messages. When the CSMS provided a requestId in the GetChargingProfilesRequest, this field SHALL contain the same value. |
| chargingLimitSource | [string[0..20]](#214-primitive-datatypes) | 1..1 | Required. Source that has installed this charging profile. Values defined in Appendix as ChargingLimitSourceEnumStringType. |
| tbc | [boolean](#214-primitive-datatypes) | 0..1 | Optional. To Be Continued. Default value when omitted: false. false indicates that there are no further messages as part of this report. |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. The evse to which the charging profile applies. If evseId = 0, the message contains an overall limit for the Charging Station. |
| chargingProfile | [ChargingProfileType](#217-chargingprofiletype) | 1..* | Required. The charging profile as configured in the Charging Station. |

###### 1.63.2. ReportChargingProfilesResponse

The ReportChargingProfilesResponse message is sent by the CSMS to the Charging Station in response to a
ReportChargingProfilesRequest. No fields are defined.

##### 1.64. ReportDERControl

###### 1.64.1. ReportDERControlRequest

Reports DER controls requested by a GetDERControlRequest message. The report may consist of more than one message.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| requestId | [integer](#214-primitive-datatypes) | 1..1 | Required. RequestId from GetDERControlRequest. |
| tbc | [boolean](#214-primitive-datatypes) | 0..1 | Optional. To Be Continued. Default value when omitted: false.<br>False indicates that there are no further messages as part of this report. |
| fixedPFAbsorb | [FixedPFGetType](#249-fixedpfgettype) | 0..24 | Optional. Fixed power factor setpoint when absorbing active power |
| fixedPFInject | [FixedPFGetType](#249-fixedpfgettype) | 0..24 | Optional. Fixed power factor setpoint when injecting active power |
| fixedVar | [FixedVarGetType](#251-fixedvargettype) | 0..24 | Optional. Fixed reactive power setting |
| limitMaxDischarge | [LimitMaxDischargeGetType](#263-limitmaxdischargegettype) | 0..24 | Optional. Limit maximum discharge as percentage of rated capability |
| freqDroop | [FreqDroopGetType](#253-freqdroopgettype) | 0..24 | Optional. Frequency-Watt parameterized mode |
| enterService | [EnterServiceGetType](#238-enterservicegettype) | 0..24 | Optional. Enter service after trip parameters |
| gradient | [GradientGetType](#257-gradientgettype) | 0..24 | Optional. Gradient settings |
| curve | [DERCurveGetType](#235-dercurvegettype) | 0..24 | Optional. Voltage/Frequency/Active/Reactive curve |

###### 1.64.2. ReportDERControlResponse

This is an empty message sent by CSMS in response to a ReportDERControlRequest message.

##### 1.65. RequestBatterySwap

###### 1.65.1. RequestBatterySwapRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| requestId | [integer](#214-primitive-datatypes) | 1..1 | Required. Request id to match with BatterySwapRequest. |
| idToken | [IdTokenType](#261-idtokentype) | 1..1 | Required. Id token of EV driver. |

###### 1.65.2. RequestBatterySwapResponse

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [GenericStatusEnumType](#343-genericstatusenumtype) | 1..1 | Required. Accepted or rejected the request. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Additional info on status |

##### 1.66. RequestStartTransaction

###### 1.66.1. RequestStartTransactionRequest

This contains the field definitions of the RequestStartTransactionRequest PDU sent to Charging Station by CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| evseId | [integer, 1 <= val](#214-primitive-datatypes) | 0..1 | Optional. Number of the EVSE on which to start the transaction. EvseId SHALL be > 0 |
| remoteStartId | [integer](#214-primitive-datatypes) | 1..1 | Required. Id given by the server to this start request. The Charging Station will return this in the TransactionEventRequest, letting the server know which transaction was started for this request. Use to start a transaction. |
| idToken | [IdTokenType](#261-idtokentype) | 1..1 | Required. The identifier that the Charging Station must use to start a transaction. |
| chargingProfile | [ChargingProfileType](#217-chargingprofiletype) | 0..1 | Optional. Charging Profile to be used by the Charging Station for the requested transaction.<br>ChargingProfilePurpose MUST be set to TxProfile |
| groupIdToken | [IdTokenType](#261-idtokentype) | 0..1 | Optional. The groupIdToken is only relevant when the transaction is to be started on an EVSE for which a reservation for groupIdToken is active, and the configuration variable AuthorizeRemoteStart = false (otherwise the AuthorizeResponse could return the groupIdToken). |

###### 1.66.2. RequestStartTransactionResponse

This contains the field definitions of the RequestStartTransactionResponse PDU sent from Charging Station to CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [RequestStartStopStatusEnumType](#387-requeststartstopstatusenumtype) | 1..1 | Required. Status indicating whether the Charging Station accepts the request to start a transaction. |
| transactionId | [identifierString[0..36]](#214-primitive-datatypes) | 0..1 | Optional. When the transaction was already started by the Charging Station before the RequestStartTransactionRequest was received, for example: cable plugged in first. This contains the transactionId of the already started transaction. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.67. RequestStopTransaction

###### 1.67.1. RequestStopTransactionRequest

This contains the field definitions of the RequestStopTransactionRequest PDU sent to Charging Station by CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| transactionId | [identifierString[0..36]](#214-primitive-datatypes) | 1..1 | Required. The identifier of the transaction which the Charging Station is requested to stop. |

###### 1.67.2. RequestStopTransactionResponse

This contains the field definitions of the RequestStopTransactionResponse PDU sent from Charging Station to CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [RequestStartStopStatusEnumType](#387-requeststartstopstatusenumtype) | 1..1 | Required. Status indicating whether Charging Station accepts the request to stop a transaction. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.68. ReservationStatusUpdate

###### 1.68.1. ReservationStatusUpdateRequest

This contains the field definition of the ReservationStatusUpdateRequest PDU sent by the Charging Station to the CSMS.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| reservationId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. The ID of the reservation. |
| reservationUpdateStatus | [ReservationUpdateStatusEnumType](#388-reservationupdatestatusenumtype) | 1..1 | Required. The updated reservation status. |

###### 1.68.2. ReservationStatusUpdateResponse

This contains the field definition of the ReservationStatusUpdateResponse PDU sent by the CSMS to the Charging Station
in response to a ReservationStatusUpdateRequest. No fields are defined.

##### 1.69. ReserveNow

###### 1.69.1. ReserveNowRequest

This contains the field definition of the ReserveNowRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Id of reservation. |
| expiryDateTime | [dateTime](#214-primitive-datatypes) | 1..1 | Required. Date and time at which the reservation expires. |
| connectorType | [string[0..20]](#214-primitive-datatypes) | 0..1 | Optional. This field specifies the connector type. Values defined in Appendix as ConnectorEnumStringType. |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. This contains ID of the evse to be reserved. |
| idToken | [IdTokenType](#261-idtokentype) | 1..1 | Required. The identifier for which the reservation is made. |
| groupIdToken | [IdTokenType](#261-idtokentype) | 0..1 | Optional. The group identifier for which the reservation is made. |

###### 1.69.2. ReserveNowResponse

This contains the field definition of the ReserveNowResponse PDU sent by the Charging Station to the CSMS in response to
ReserveNowRequest PDU.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [ReserveNowStatusEnumType](#389-reservenowstatusenumtype) | 1..1 | Required. This indicates the success or failure of the reservation. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.70. Reset

###### 1.70.1. ResetRequest

This contains the field definition of the ResetRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| type | [ResetEnumType](#390-resetenumtype) | 1..1 | Required. This contains the type of reset that the Charging Station or EVSE should perform. |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. This contains the ID of a specific EVSE that needs to be reset, instead of the entire Charging Station. |

###### 1.70.2. ResetResponse

This contains the field definition of the ResetResponse PDU sent by the Charging Station to the CSMS in response to
ResetRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [ResetStatusEnumType](#391-resetstatusenumtype) | 1..1 | Required. This indicates whether the Charging Station is able to perform the reset. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.71. SecurityEventNotification

###### 1.71.1. SecurityEventNotificationRequest

Sent by the Charging Station to the CSMS in case of a security event.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| type | [string[0..50]](#214-primitive-datatypes) | 1..1 | Required. Type of the security event. This value should be taken from the Security events list. |
| timestamp | [dateTime](#214-primitive-datatypes) | 1..1 | Required. Date and time at which the event occurred. |
| techInfo | [string[0..255]](#214-primitive-datatypes) | 0..1 | Optional. Additional information about the occurred security event. |

###### 1.71.2. SecurityEventNotificationResponse

Sent by the CSMS to the Charging Station to confirm the receipt of a SecurityEventNotificationRequest message. No fields
are defined.

##### 1.72. SendLocalList

###### 1.72.1. SendLocalListRequest

This contains the field definition of the SendLocalListRequest PDU sent by the CSMS to the Charging Station. If no
(empty) localAuthorizationList is given and the updateType is Full, all IdTokens are removed from the list. Requesting a
Differential update without or with empty localAuthorizationList will have no effect on the list. All IdTokens in the
localAuthorizationList MUST be unique, no duplicate values are allowed.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| versionNumber | [integer](#214-primitive-datatypes) | 1..1 | Required. In case of a full update this is the version number of the full list. In case of a differential update it is the version number of the list after the update has been applied. |
| updateType | [UpdateEnumType](#3107-updateenumtype) | 1..1 | Required. This contains the type of update (full or differential) of this request. |
| localAuthorizationList | [AuthorizationData](#27-authorizationdata) | 0..* | Optional. This contains the Local Authorization List entries. |

###### 1.72.2. SendLocalListResponse

This contains the field definition of the SendLocalListResponse PDU sent by the Charging Station to the CSMS in response
to SendLocalListRequest PDU.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [SendLocalListStatusEnumType](#392-sendlocalliststatusenumtype) | 1..1 | Required. This indicates whether the Charging Station has successfully received and applied the update of the Local Authorization List. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.73. SetChargingProfile

###### 1.73.1. SetChargingProfileRequest

This contains the field definition of the SetChargingProfileRequest PDU sent by the CSMS to the Charging Station. The
CSMS uses this message to send charging profiles to a Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. For TxDefaultProfile an evseId=0 applies the profile to each individual evse. For ChargingStationMaxProfile and ChargingStationExternalConstraints an evseId=0 contains an overal limit for the whole Charging Station. |
| chargingProfile | [ChargingProfileType](#217-chargingprofiletype) | 1..1 | Required. The charging profile to be set at the Charging Station. |

###### 1.73.2. SetChargingProfileResponse

This contains the field definition of the SetChargingProfileResponse PDU sent by the Charging Station to the CSMS in
response to SetChargingProfileRequest PDU.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [ChargingProfileStatusEnumType](#316-chargingprofilestatusenumtype) | 1..1 | Required. Returns whether the Charging Station has been able to process the message successfully. This does not guarantee the schedule will be followed to the letter. There might be other constraints the Charging Station may need to take into account. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. |

##### 1.74. SetDefaultTariff

###### 1.74.1. SetDefaultTariffRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. EVSE that tariff applies to. When evseId = 0, then tarriff applies to all EVSEs. |
| tariff | [TariffType](#2104-tarifftype) | 1..1 | Required. Tariff structure. |

###### 1.74.2. SetDefaultTariffResponse

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [TariffSetStatusEnumType](#3101-tariffsetstatusenumtype) | 1..1 | Required. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed info on status |

##### 1.75. SetDERControl

###### 1.75.1. SetDERControlRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| isDefault | [boolean](#214-primitive-datatypes) | 1..1 | Required. True if this is a default DER control |
| controlId | [identifierString[0..36]](#214-primitive-datatypes) | 1..1 | Required. Unique id of this control, e.g. UUID |
| controlType | [DERControlEnumType](#333-dercontrolenumtype) | 1..1 | Required. Type of control. Determines which setting field below is used. |
| curve | [DERCurveType](#237-dercurvetype) | 0..1 | Optional. Voltage/Frequency/Active/Reactive curve |
| fixedPFAbsorb | [FixedPFType](#250-fixedpftype) | 0..1 | Optional. Fixed power factor setpoint when absorbing active power |
| fixedPFInject | [FixedPFType](#250-fixedpftype) | 0..1 | Optional. Fixed power factor setpoint when injecting active power |
| fixedVar | [FixedVarType](#252-fixedvartype) | 0..1 | Optional. Fixed reactive power |
| limitMaxDischarge | [LimitMaxDischargeType](#264-limitmaxdischargetype) | 0..1 | Optional. Limit maximum discharge as percentage of rated capability |
| freqDroop | [FreqDroopType](#254-freqdrooptype) | 0..1 | Optional. Frequency-Watt parameterized mode |
| enterService | [EnterServiceType](#239-enterservicetype) | 0..1 | Optional. Enter service after trip parameters (default control only) |
| gradient | [GradientType](#258-gradienttype) | 0..1 | Optional. Gradient (default ramp rate) settings (default control only) |

###### 1.75.2. SetDERControlResponse

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [DERControlStatusEnumType](#334-dercontrolstatusenumtype) | 1..1 | Required. Result of operation. |
| supersededIds | [identifierString[0..36]](#214-primitive-datatypes) | 0..24 | Optional. List of controlIds that are superseded as a result of setting this control. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Additional details on status |

##### 1.76. SetDisplayMessage

###### 1.76.1. SetDisplayMessageRequest

This contains the field definition of the SetDisplayMessageRequest PDU sent by the CSMS to the Charging Station. The
CSMS asks the Charging Station to configure a new display message that the Charging Station will display (in the
future). See also O01 - Set Display Message, O02 - Set Display Message for Transaction and O06 - Replace Display Message

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| message | [MessageInfoType](#267-messageinfotype) | 1..1 | Required. Message to be configured in the Charging Station, to be displayed. |

###### 1.76.2. SetDisplayMessageResponse

This contains the field definition of the SetDisplayMessageResponse PDU sent by the Charging Station to the CSMS in a
response to a SetDisplayMessageRequest. See also O01 - Set Display Message, O02 - Set Display Message for Transaction
and O06 - Replace Display Message

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [DisplayMessageStatusEnumType](#336-displaymessagestatusenumtype) | 1..1 | Required. This indicates whether the Charging Station is able to display the message. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.77. SetMonitoringBase

###### 1.77.1. SetMonitoringBaseRequest

This contains the field definition of the SetMonitoringBaseRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| monitoringBase | [MonitoringBaseEnumType](#366-monitoringbaseenumtype) | 1..1 | Required. Specify which monitoring base will be set |

###### 1.77.2. SetMonitoringBaseResponse

This contains the field definition of the SetMonitoringBaseResponse PDU sent by the Charging Station to the CSMS in
response to a SetMonitoringBaseRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [GenericDeviceModelStatusEnumType](#342-genericdevicemodelstatusenumtype) | 1..1 | Required. Indicates whether the Charging Station was able to accept the request. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.78. SetMonitoringLevel

###### 1.78.1. SetMonitoringLevelRequest

This contains the field definition of the SetMonitoringLevelRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| severity | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. The Charging Station SHALL only report events with a severity number lower than or equal to this severity. The severity range is 0-9, with 0 as the highest and 9 as the lowest severity level.<br><br>The severity levels have the following meaning:<br>0-Danger<br>Indicates lives are potentially in danger. Urgent attention is needed and action should be taken immediately. 1-Hardware Failure<br>Indicates that the Charging Station is unable to continue regular operations due to Hardware issues. Action is required.<br>2-System Failure<br>Indicates that the Charging Station is unable to continue regular operations due to software or minor hardware issues. Action is required.<br>3-Critical<br>Indicates a critical error. Action is required.<br>4-Error<br>Indicates a non-urgent error. Action is required. 5-Alert<br>Indicates an alert event. Default severity for any type of monitoring event.<br>6-Warning<br>Indicates a warning event. Action may be required. 7-Notice<br>Indicates an unusual event. No immediate action is required.<br>8-Informational<br>Indicates a regular operational event. May be used for reporting, measuring throughput, etc. No action is required.<br>9-Debug<br>Indicates information useful to developers for debugging, not useful during operations. |

###### 1.78.2. SetMonitoringLevelResponse

This contains the field definition of the SetMonitoringLevelResponse PDU sent by the Charging Station to the CSMS in
response to a SetMonitoringLevelRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [GenericStatusEnumType](#343-genericstatusenumtype) | 1..1 | Required. Indicates whether the Charging Station was able to accept the request. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.79. SetNetworkProfile

###### 1.79.1. SetNetworkProfileRequest

With this message the CSMS gains the ability to configure the connection data (e.g. CSMS URL, OCPP version, APN, etc) on
a Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| configurationSlot | [integer](#214-primitive-datatypes) | 1..1 | Required. Slot in which the configuration should be stored. |
| connectionData | [NetworkConnectionProfileType](#271-networkconnectionprofiletype) | 1..1 | Required. Connection details. |

###### 1.79.2. SetNetworkProfileResponse

This contains the field definition of the SetNetworkProfileResponse PDU sent by the Charging Station to the CSMS in
response to a SetNetworkProfileRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [SetNetworkProfileStatusEnumType](#394-setnetworkprofilestatusenumtype) | 1..1 | Required. Result of operation. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.80. SetVariableMonitoring

###### 1.80.1. SetVariableMonitoringRequest

This contains the field definition of the SetVariableMonitoringRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| setMonitoringData | [SetMonitoringDataType](#288-setmonitoringdatatype) | 1..* | Required. List of MonitoringData containing monitoring settings. |

###### 1.80.2. SetVariableMonitoringResponse

This contains the field definition of the SetVariableMonitoringResponse PDU sent by the Charging Station to the CSMS in
response to a SetVariableMonitoringRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| setMonitoringResult | [SetMonitoringResultType](#289-setmonitoringresulttype) | 1..* | Required. List of result statuses per monitor. |

##### 1.81. SetVariables

###### 1.81.1. SetVariablesRequest

This contains the field definition of the SetVariablesRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| setVariableData | [SetVariableDataType](#290-setvariabledatatype) | 1..* | Required. List of Component-Variable pairs and attribute values to set. |

###### 1.81.2. SetVariablesResponse

This contains the field definition of the SetVariablesResponse PDU sent by the Charging Station to the CSMS in response
to a SetVariablesRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| setVariableResult | [SetVariableResultType](#291-setvariableresulttype) | 1..* | Required. List of result statuses per Component-Variable. |

##### 1.82. SignCertificate

###### 1.82.1. SignCertificateRequest

Sent by the Charging Station to the CSMS to request that the Certificate Authority signs the public key into a
certificate.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| csr | [string[0..5500]](#214-primitive-datatypes) | 1..1 | Required. The Charging Station SHALL send the public key in form of a Certificate Signing Request (CSR) as described in RFC 2986 [22] and then PEM encoded, using the SignCertificateRequest message. |
| certificateType | [CertificateSigningUseEnumType](#310-certificatesigninguseenumtype) | 0..1 | Optional. Indicates the type of certificate that is to be signed. When omitted the certificate is to be used for both the 15118 connection (if implemented) and the Charging Station to CSMS connection. |
| requestId | [integer](#214-primitive-datatypes) | 0..1 | Optional. (2.1) RequestId to match this message with the CertificateSignedRequest. |
| hashRootCertificate | [CertificateHashDataType](#210-certificatehashdatatype) | 0..1 | Optional. (2.1) The hash of the root certificate to identify the PKI to use. |

###### 1.82.2. SignCertificateResponse

Sent by the CSMS to the Charging Station in response to the SignCertificateRequest message.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [GenericStatusEnumType](#343-genericstatusenumtype) | 1..1 | Required. Specifies whether the CSMS can process the request. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.83. StatusNotification

###### 1.83.1. StatusNotificationRequest

This contains the field definition of the StatusNotificationRequest PDU sent by the Charging Station to the CSMS. This
message might be removed in a future version of OCPP. It will be replaced by Device Management Monitoring events.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| timestamp | [dateTime](#214-primitive-datatypes) | 1..1 | Required. The time for which the status is reported. |
| connectorStatus | [ConnectorStatusEnumType](#324-connectorstatusenumtype) | 1..1 | Required. This contains the current status of the Connector. |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. The id of the EVSE to which the connector belongs for which the the status is reported. |
| connectorId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. The id of the connector within the EVSE for which the status is reported. |

###### 1.83.2. StatusNotificationResponse

This contains the field definition of StatusNotificationResponse sent by the CSMS to the Charging Station in response to
a StatusNotificationRequest. This message might be removed in a future version of OCPP. It will be replaced by Device
Management Monitoring events.

No fields are defined.

##### 1.84. TransactionEvent

###### 1.84.1. TransactionEventRequest

This section contains the field definition of the TransactionEventRequest PDU sent by the Charging Station to the CSMS.
For each of the eventTypes; Started, Updated and Ended, the corresponding cardinality is specified.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| eventType | [TransactionEventEnumType](#3102-transactioneventenumtype) | 1..1 | Required. This contains the type of this event. The first TransactionEvent of a transaction SHALL contain: "Started" The last TransactionEvent of a transaction SHALL contain: "Ended" All others SHALL contain: "Updated" |
| timestamp | [dateTime](#214-primitive-datatypes) | 1..1 | Required. The date and time at which this transaction event occurred. |
| triggerReason | [TriggerReasonEnumType](#3104-triggerreasonenumtype) | 1..1 | Required. Reason the Charging Station sends this message to the CSMS |
| seqNo | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Incremental sequence number, helps with determining if all messages of a transaction have been received. |
| offline | [boolean](#214-primitive-datatypes) | 0..1 | Optional. Indication that this transaction event happened when the Charging Station was offline. Default = false, meaning: the event occurred when the Charging Station was online. |
| numberOfPhasesUsed | [integer, 0 <= val <= 3](#214-primitive-datatypes) | 0..1 | Optional. If the Charging Station is able to report the number of phases used, then it SHALL provide it. When omitted the CSMS may be able to determine the number of phases used as follows:<br>1: The numberPhases in the currently used ChargingSchedule.<br>2: The number of phases provided via device management. |
| cableMaxCurrent | [integer](#214-primitive-datatypes) | 0..1 | Optional. The maximum current of the connected cable in Ampere (A). |
| reservationId | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. This contains the Id of the reservation that terminates as a result of this transaction. |
| preconditioningStatus | [PreconditioningStatusEnumType](#379-preconditioningstatusenumtype) | 0..1 | Optional. (2.1) The current preconditioning status of the BMS in the EV. Default value is Unknown. |
| evseSleep | [boolean](#214-primitive-datatypes) | 0..1 | Optional. (2.1) True when EVSE electronics are in sleep mode for this transaction. Default value (when absent) is false. |
| meterValue | [MeterValueType](#268-metervaluetype) | 0..* | Optional. This contains the meter values relevant to the transaction. Depending on the eventType of this TransactionEventRequest the following Configuration Variable is used to configure which measurands are used:<br>Started: SampledDataTxStartedMeasurands Updated: SampledDataTxUpdatedMeasurands and AlignedDataMeasurands Ended: SampledDataTxEndedMeasurands and AlignedDataTxEndedMeasurands |
| idToken | [IdTokenType](#261-idtokentype) | 0..1 | Optional. This contains the identifier for which a transaction is (or will be) started or stopped. Is required when the EV Driver becomes authorized for this transaction and when the EV Driver ends authorization. The IdToken should only be sent once in a TransactionEventRequest for every authorization (for starting or for stopping) done for this transaction, so that CSMS can return the idTokenInfo in the TransactionEventResponse. idToken should not be present in the TransactionEventRequest when a transaction is ended by a RequestStopTransactionRequest or a ResetRequest. |
| evse | [EVSEType](#247-evsetype) | 0..1 | Optional. This identifies which evse (and connector) of the Charging Station is used. |
| transactionInfo | [TransactionType](#2111-transactiontype) | 1..1 | Required. Contains transaction specific information. |
| costDetails | [CostDetailsType](#230-costdetailstype) | 0..1 | Optional. (2.1) Optional. Only required in TransactionEventRequest('Ended') and only if Charging Station calculated cost locally. |

###### 1.84.2. TransactionEventResponse

This contains the field definition of the TransactionEventResponse PDU sent by the CSMS to the Charging Station in
response to a TransactionEventRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| totalCost | [decimal](#214-primitive-datatypes) | 0..1 | Optional. When eventType of TransactionEventRequest is Updated, then this value contains the running cost. When eventType of TransactionEventRequest is Ended, then this contains the final total cost of this transaction, including taxes, in the currency configured with the Configuration Variable: Currency. Absence of this value does not imply that the transaction was free. To indicate a free transaction, the CSMS SHALL send a value of 0.00. |
| chargingPriority | [integer](#214-primitive-datatypes) | 0..1 | Optional. Priority from a business point of view. Default priority is 0, The range is from -9 to 9. Higher values indicate a higher priority. The chargingPriority in TransactionEventResponse is temporarily, so it may not be set in the IdTokenInfoType afterwards. Also the chargingPriority in TransactionEventResponse has a higher priority than the one in IdTokenInfoType. |
| idTokenInfo | [IdTokenInfoType](#260-idtokeninfotype) | 0..1 | Optional. This contains information about authorization status, expiry and group id. Is required when the transactionEventRequest contained an idToken. |
| updatedPersonalMessage | [MessageContentType](#266-messagecontenttype) | 0..1 | Optional. This can contain updated personal message that can be shown to the EV Driver. This can be used to provide updated tariff information . |
| updatedPersonalMessageExtra | [MessageContentType](#266-messagecontenttype) | 0..4 | Optional. (2.1) Additional languages besides the default language in updatedPersonalMessage. |
| transactionLimit | [TransactionLimitType](#2110-transactionlimittype) | 0..1 | Optional. (2.1) Maximum cost/energy/time limit allowed for this transaction. |

##### 1.85. TriggerMessage

###### 1.85.1. TriggerMessageRequest

This contains the field definition of the TriggerMessageRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| requestedMessage | [MessageTriggerEnumType](#363-messagetriggerenumtype) | 1..1 | Required. Type of message to be triggered. |
| customTrigger | [string[0..50]](#214-primitive-datatypes) | 0..1 | Optional. (2.1) When requestedMessage = CustomTrigger this will trigger sending the corresponding message in field customTrigger, if supported by Charging Station. |
| evse | [EVSEType](#247-evsetype) | 0..1 | Optional. Can be used to specifiy the EVSE and Connector if required for the message which needs to be sent. |

###### 1.85.2. TriggerMessageResponse

This contains the field definition of the TriggerMessageResponse PDU sent by the Charging Station to the CSMS in
response to TriggerMessageResponse.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [TriggerMessageStatusEnumType](#3103-triggermessagestatusenumtype) | 1..1 | Required. Indicates whether the Charging Station will send the requested notification or not. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.86. UnlockConnector

###### 1.86.1. UnlockConnectorRequest

This contains the field definition of the UnlockConnectorRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. This contains the identifier of the EVSE for which a connector needs to be unlocked. |
| connectorId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. This contains the identifier of the connector that needs to be unlocked. |

###### 1.86.2. UnlockConnectorResponse

This contains the field definition of the UnlockConnectorResponse PDU sent by the Charging Station to the CSMS in
response to an UnlockConnectorRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [UnlockStatusEnumType](#3105-unlockstatusenumtype) | 1..1 | Required. This indicates whether the Charging Station has unlocked the connector. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.87. UnpublishFirmware

###### 1.87.1. UnpublishFirmwareRequest

This contains the field definition of the UnpublishFirmwareRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| checksum | [identifierString[0..32]](#214-primitive-datatypes) | 1..1 | Required. The MD5 checksum over the entire firmware file as a hexadecimal string of length 32. |

###### 1.87.2. UnpublishFirmwareResponse

This contains the field definition of the UnpublishFirmwareResponse PDU sent by the Charging Station to the CSMS in
response to a UnpublishFirmwareRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [UnpublishFirmwareStatusEnumType](#3106-unpublishfirmwarestatusenumtype) | 1..1 | Required. Indicates whether the Local Controller succeeded in unpublishing the firmware. |

##### 1.88. UpdateDynamicSchedule

###### 1.88.1. UpdateDynamicScheduleRequest

(2.1) This message is used to update a setpoint or limit in a dynamic charging profile.

Class

Id of dynamic charging profile to update.

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| chargingProfileId | [integer](#214-primitive-datatypes) | 1..1 | Required. Id of charging profile to update. |
| scheduleUpdate | [ChargingScheduleUpdateType](#220-chargingscheduleupdatetype) | 1..1 | Required. Updated values for charging schedule period. |

###### 1.88.2. UpdateDynamicScheduleResponse

(2.1) Returns whether the Charging Station has been able to process the message successfully.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [ChargingProfileStatusEnumType](#316-chargingprofilestatusenumtype) | 1..1 | Required. Returns whether message was processed successfully. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status info. |

##### 1.89. UpdateFirmware

###### 1.89.1. UpdateFirmwareRequest

This contains the field definition of the UpdateFirmwareRequest PDU sent by the CSMS to the Charging Station.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| retries | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. This specifies how many times Charging Station must retry to download the firmware before giving up. If this field is not present, it is left to Charging Station to decide how many times it wants to retry. If the value is 0, it means: no retries. |
| retryInterval | [integer](#214-primitive-datatypes) | 0..1 | Optional. The interval in seconds after which a retry may be attempted. If this field is not present, it is left to Charging Station to decide how long to wait between attempts. |
| requestId | [integer](#214-primitive-datatypes) | 1..1 | Required. The Id of this request |
| firmware | [FirmwareType](#248-firmwaretype) | 1..1 | Required. Specifies the firmware to be updated on the Charging Station. |

###### 1.89.2. UpdateFirmwareResponse

This contains the field definition of the UpdateFirmwareResponse PDU sent by the Charging Station to the CSMS in
response to an UpdateFirmwareRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [UpdateFirmwareStatusEnumType](#3108-updatefirmwarestatusenumtype) | 1..1 | Required. This field indicates whether the Charging Station was able to accept the request. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 1.90. UsePriorityCharging

###### 1.90.1. UsePriorityChargingRequest

(2.1) Message sent by CSMS to tell Charging Station to switch to the priority charging profile, that allows for the
maximum possible current or power under current circumstances. Message contains a transactionId, because it only applies
to the transaction in progress.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| transactionId | [identifierString[0..36]](#214-primitive-datatypes) | 1..1 | Required. The transaction for which priority charging is requested. |
| activate | [boolean](#214-primitive-datatypes) | 1..1 | Required. True to request priority charging. False to request stopping priority charging. |

###### 1.90.2. UsePriorityChargingResponse

(2.1) Status of the UsePriorityChargingRequest.

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [PriorityChargingStatusEnumType](#380-prioritychargingstatusenumtype) | 1..1 | Required. Result of the request. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. |

##### 1.91. VatNumberValidation

###### 1.91.1. VatNumberValidationRequest

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| vatNumber | [string[0..20]](#214-primitive-datatypes) | 1..1 | Required. VAT number to check. |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. EVSE id for which check is done |

###### 1.91.2. VatNumberValidationResponse

Class

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| vatNumber | [string[0..20]](#214-primitive-datatypes) | 1..1 | Required. VAT number that was requested. |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. EVSE id for which check was requested. |
| status | [GenericStatusEnumType](#343-genericstatusenumtype) | 1..1 | Required. Result of operation. |
| company | [AddressType](#25-addresstype) | 0..1 | Optional. Company address associated with vatNumber. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Additional info on status |

#### 2. Datatypes

##### 2.1. AbsolutePriceScheduleType

Class

The AbsolutePriceScheduleType is modeled after the same type that is defined in ISO 15118-20, such that if it is
supplied by an EMSP as a signed EXI message, the conversion from EXI to JSON (in OCPP) and back to EXI (for ISO
15118-20) does not change the digest and therefore does not invalidate the signature.

AbsolutePriceScheduleType is used by: Common:ChargingScheduleType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| timeAnchor | [dateTime](#214-primitive-datatypes) | 1..1 | Required. Starting point of price schedule. |
| priceScheduleID | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Unique ID of price schedule |
| priceScheduleDescription | [string[0..160]](#214-primitive-datatypes) | 0..1 | Optional. Description of the price schedule. |
| currency | [string[0..3]](#214-primitive-datatypes) | 1..1 | Required. Currency according to ISO 4217. |
| language | [string[0..8]](#214-primitive-datatypes) | 1..1 | Required. String that indicates what language is used for the human readable strings in the price schedule. Based on ISO 639. |
| priceAlgorithm | [string[0..2000]](#214-primitive-datatypes) | 1..1 | Required. A string in URN notation which shall uniquely identify an algorithm that defines how to compute an energy fee sum for a specific power profile based on the EnergyFee information from the PriceRule elements. |
| priceRuleStacks | [PriceRuleStackType](#278-pricerulestacktype) | 1..1024 | Required. A set of pricing rules for parking and energy costs. |
| taxRules | [TaxRuleType](#2106-taxruletype) | 0..10 | Optional. Optional. Describes the applicable tax rule(s) for this price schedule. |
| additionalSelectedServices | [AdditionalSelectedServicesType](#24-additionalselectedservicestype) | 0..5 | Optional. Optional. A set of prices for optional services (e.g. valet, carwash). |
| overstayRuleList | [OverstayRuleListType](#273-overstayrulelisttype) | 0..1 | Optional. Optional. A set of overstay rules that allows for escalation of charges after the overstay is triggered. |
| minimumCost | [RationalNumberType](#281-rationalnumbertype) | 0..1 | Optional. Optional. Minimum amount to be billed for the overall charging session (e.g. including energy, parking, and overstay). |
| maximumCost | [RationalNumberType](#281-rationalnumbertype) | 0..1 | Optional. Optional. Maximum amount to be billed for the overall charging session (e.g. including energy, parking, and overstay). |

##### 2.2. ACChargingParametersType

Class

EV AC charging parameters for ISO 15118-2

ACChargingParametersType is used by: Common:ChargingNeedsType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| energyAmount | [decimal](#214-primitive-datatypes) | 1..1 | Required. Amount of energy requested (in Wh). This includes energy required for preconditioning. Relates to: ISO 15118-2: AC_EVChargeParameterType: EAmount ISO 15118-20:<br>Dynamic/Scheduled_SEReqControlModeType:<br>EVTargetEnergyRequest |
| evMinCurrent | [decimal](#214-primitive-datatypes) | 1..1 | Required. Minimum current (amps) supported by the electric vehicle (per phase). Relates to:<br>ISO 15118-2: AC_EVChargeParameterType:<br>EVMinCurrent |
| evMaxCurrent | [decimal](#214-primitive-datatypes) | 1..1 | Required. Maximum current (amps) supported by the electric vehicle (per phase). Includes cable capacity. Relates to:<br>ISO 15118-2: AC_EVChargeParameterType:<br>EVMaxCurrent |
| evMaxVoltage | [decimal](#214-primitive-datatypes) | 1..1 | Required. Maximum voltage supported by the electric vehicle. Relates to:<br>ISO 15118-2: AC_EVChargeParameterType:<br>EVMaxVoltage |

##### 2.3. AdditionalInfoType

Class

Contains a case insensitive identifier to use for the authorization and the type of authorization to support multiple
forms of identifiers.

AdditionalInfoType is used by: Common:IdTokenType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| additionalIdToken | [identifierString[0..255]](#214-primitive-datatypes) | 1..1 | Required. (2.1) This field specifies the additional IdToken. |
| type | [string[0..50]](#214-primitive-datatypes) | 1..1 | Required. additionalInfo can be used to send extra information to CSMS in addition to the regular authorization with IdToken. AdditionalInfo contains one or more custom types, which need to be agreed upon by all parties involved. When the type is not supported, the CSMS/Charging Station MAY ignore the additionalInfo. |

##### 2.4. AdditionalSelectedServicesType

Class

Part of ISO 15118-20 price schedule.

AdditionalSelectedServicesType is used by: Common:AbsolutePriceScheduleType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| serviceName | [string[0..80]](#214-primitive-datatypes) | 1..1 | Required. Human readable string to identify this service. |
| serviceFee | [RationalNumberType](#281-rationalnumbertype) | 1..1 | Required. Cost of the service. |

##### 2.5. AddressType

Class

(2.1) A generic address format.

AddressType is used by: NotifySettlementRequest , VatNumberValidationResponse

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| name | [string[0..50]](#214-primitive-datatypes) | 1..1 | Required. Name of person/company |
| address1 | [string[0..100]](#214-primitive-datatypes) | 1..1 | Required. Address line 1 |
| address2 | [string[0..100]](#214-primitive-datatypes) | 0..1 | Optional. Address line 2 |
| city | [string[0..100]](#214-primitive-datatypes) | 1..1 | Required. City |
| postalCode | [string[0..20]](#214-primitive-datatypes) | 0..1 | Optional. Postal code |
| country | [string[0..50]](#214-primitive-datatypes) | 1..1 | Required. Country name |

##### 2.6. APNType

Class

Collection of configuration data needed to make a data-connection over a cellular network.

> **NOTE**: When asking a GSM modem to dial in, it is possible to specify which mobile operator should be used. This can
> be done with the mobile country code (MCC) in combination with a mobile network code (MNC). Example: If your preferred
> network is Vodafone Netherlands, the MCC=204 and the MNC=04 which means the key PreferredNetwork = 20404 Some modems
> allows to specify a preferred network, which means, if this network is not available, a different network is used. If
> you specify UseOnlyPreferredNetwork and this network is not available, the modem will not dial in.

APNType is used by: SetNetworkProfileRequest.NetworkConnectionProfileType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| apn | [string[0..2000]](#214-primitive-datatypes) | 1..1 | Required. The Access Point Name as an URL. |
| apnUserName | [string[0..50]](#214-primitive-datatypes) | 0..1 | Optional. APN username. |
| apnPassword | [string[0..64]](#214-primitive-datatypes) | 0..1 | Optional. (2.1) APN Password. |
| simPin | [integer](#214-primitive-datatypes) | 0..1 | Optional. SIM card pin code. |
| preferredNetwork | [identifierString[0..6]](#214-primitive-datatypes) | 0..1 | Optional. Preferred network, written as MCC and MNC concatenated. See note. |
| useOnlyPreferredNetwork | [boolean](#214-primitive-datatypes) | 0..1 | Optional. Default: false. Use only the preferred Network, do not dial in when not available. See Note. |
| apnAuthentication | [APNAuthenticationEnumType](#31-apnauthenticationenumtype) | 1..1 | Required. Authentication method. |

##### 2.7. AuthorizationData

Class

Contains the identifier to use for authorization.

AuthorizationData is used by: SendLocalListRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| idTokenInfo | [IdTokenInfoType](#260-idtokeninfotype) | 0..1 | Optional. Required when UpdateType is Full. This contains information about authorization status, expiry and group id. For a Differential update the following applies: If this element is present, then this entry SHALL be added or updated in the Local Authorization List. If this element is absent, the entry for this IdToken in the Local Authorization List SHALL be deleted. |
| idToken | [IdTokenType](#261-idtokentype) | 1..1 | Required. This contains the identifier which needs to be stored for authorization. |

##### 2.8. BatteryDataType

Class

BatteryDataType is used by: BatterySwapRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Slot number where battery is inserted or removed. |
| serialNumber | [string[0..50]](#214-primitive-datatypes) | 1..1 | Required. Serial number of battery. |
| soC | [decimal, 0 <= val <= 100](#214-primitive-datatypes) | 1..1 | Required. State of charge |
| soH | [decimal, 0 <= val <= 100](#214-primitive-datatypes) | 1..1 | Required. State of health |
| productionDate | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. Production date of battery. |
| vendorInfo | [string[0..500]](#214-primitive-datatypes) | 0..1 | Optional. Vendor-specific info from battery in undefined format. |

##### 2.9. CertificateHashDataChainType

Class

CertificateHashDataChainType is used by: GetInstalledCertificateIdsResponse

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| certificateType | [GetCertificateIdUseEnumType](#344-getcertificateiduseenumtype) | 1..1 | Required. Indicates the type of the requested certificate(s). |
| certificateHashData | [CertificateHashDataType](#210-certificatehashdatatype) | 1..1 | Required. Information to identify a certificate. |
| childCertificateHashData | [CertificateHashDataType](#210-certificatehashdatatype) | 0..4 | Optional. Information to identify the child certificate(s). |

##### 2.10. CertificateHashDataType

Class

CertificateHashDataType is used by: Common:CertificateHashDataChainType , Common:CertificateStatusRequestInfoType ,
Common:CertificateStatusType , SignCertificateRequest , DeleteCertificateRequest , CustomerInformationRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| hashAlgorithm | [HashAlgorithmEnumType](#351-hashalgorithmenumtype) | 1..1 | Required. Used algorithms for the hashes provided. |
| issuerNameHash | [identifierString[0..128]](#214-primitive-datatypes) | 1..1 | Required. The hash of the issuer’s distinguished name (DN), that must be calculated over the DER encoding of the issuer’s name field in the certificate being checked. |
| issuerKeyHash | [string[0..128]](#214-primitive-datatypes) | 1..1 | Required. The hash of the DER encoded public key: the value (excluding tag and length) of the subject public key field in the issuer’s certificate. |
| serialNumber | [identifierString[0..40]](#214-primitive-datatypes) | 1..1 | Required. The string representation of the hexadecimal value of the serial number without the prefix "0x" and without leading zeroes. |

##### 2.11. CertificateStatusRequestInfoType

Class

Data necessary to request the revocation status of a certificate.

CertificateStatusRequestInfoType is used by: GetCertificateChainStatusRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| source | [CertificateStatusSourceEnumType](#312-certificatestatussourceenumtype) | 1..1 | Required. Source of status: OCSP, CRL |
| urls | [string[0..2000]](#214-primitive-datatypes) | 1..5 | Required. URL(s) of source. |
| certificateHashData | [CertificateHashDataType](#210-certificatehashdatatype) | 1..1 | Required. Hash data of certificate. |

##### 2.12. CertificateStatusType

Class

Revocation status of certificate

CertificateStatusType is used by: GetCertificateChainStatusResponse

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| source | [CertificateStatusSourceEnumType](#312-certificatestatussourceenumtype) | 1..1 | Required. Source of status: OCSP, CRL |
| status | [CertificateStatusEnumType](#311-certificatestatusenumtype) | 1..1 | Required. Status of certificate: good, revoked or unknown. |
| nextUpdate | [dateTime](#214-primitive-datatypes) | 1..1 | Required. |
| certificateHashData | [CertificateHashDataType](#210-certificatehashdatatype) | 1..1 | Required. Hash data of the certificate. |

##### 2.13. ChargingLimitType

Class

ChargingLimitType is used by: NotifyChargingLimitRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| chargingLimitSource | [string[0..20]](#214-primitive-datatypes) | 1..1 | Required. Represents the source of the charging limit. Values defined in appendix as ChargingLimitSourceEnumStringType. |
| isLocalGeneration | [boolean](#214-primitive-datatypes) | 0..1 | Optional. (2.1) True when the reported limit concerns local generation that is providing extra capacity, instead of a limitation. |
| isGridCritical | [boolean](#214-primitive-datatypes) | 0..1 | Optional. Indicates whether the charging limit is critical for the grid. |

##### 2.14. ChargingNeedsType

Class

ChargingNeedsType is used by: NotifyEVChargingNeedsRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| requestedEnergyTransfer | [EnergyTransferModeEnumType](#337-energytransfermodeenumtype) | 1..1 | Required. Mode of energy transfer requested by the EV. |
| availableEnergyTransfer | [EnergyTransferModeEnumType](#337-energytransfermodeenumtype) | 0..* | Optional. (2.1) Modes of energy transfer that are marked as available by EV. |
| controlMode | [ControlModeEnumType](#325-controlmodeenumtype) | 0..1 | Optional. (2.1) Indicates whether EV wants to operate in Dynamic or Scheduled mode. When absent, Scheduled mode is assumed for backwards compatibility.<br>ISO 15118-20:<br>ServiceSelectionReq(SelectedEnergyTransferService) |
| mobilityNeedsMode | [MobilityNeedsModeEnumType](#364-mobilityneedsmodeenumtype) | 0..1 | Optional. (2.1) Value of EVCC indicates that EV determines min/target SOC and departure time.<br>A value of EVCC_SECC indicates that charging station or CSMS may also update min/target SOC and departure time.<br>ISO 15118-20:<br>ServiceSelectionReq(SelectedEnergyTransferService) |
| departureTime | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. Estimated departure time of the EV.<br>ISO 15118-2: AC/DC_EVChargeParameterType:<br>DepartureTime<br>ISO 15118-20:<br>Dynamic/Scheduled_SEReqControlModeType:<br>DepartureTIme |
| v2xChargingParameters | [V2XChargingParametersType](#2113-v2xchargingparameterstype) | 0..1 | Optional. (2.1) The list of charging parameters that apply to an ISO 15118-20 session or any other session that supports bidirectional charging. |
| dcChargingParameters | [DCChargingParametersType](#233-dcchargingparameterstype) | 0..1 | Optional. EV DC charging parameters |
| acChargingParameters | [ACChargingParametersType](#22-acchargingparameterstype) | 0..1 | Optional. EV AC charging parameters. |
| evEnergyOffer | [EVEnergyOfferType](#242-evenergyoffertype) | 0..1 | Optional. (2.1) Discharging and associated price offered by EV. Schedule periods during which EV is willing to discharge have a negative value for power. |
| derChargingParameters | [DERChargingParametersType](#234-derchargingparameterstype) | 0..1 | Optional. (2.1) Additional charging parameters for ISO 15118-20 AC bidirectional sessions with DER control (AC_BPT_DER) |

##### 2.15. ChargingPeriodType

Class

A ChargingPeriodType consists of a start time, and a list of possible values that influence this period, for example:
amount of energy charged this period, maximum current during this period etc.

ChargingPeriodType is used by: Common:CostDetailsType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| tariffId | [string[0..60]](#214-primitive-datatypes) | 0..1 | Optional. Unique identifier of the Tariff that was used to calculate cost. If not provided, then cost was calculated by some other means. |
| startPeriod | [dateTime](#214-primitive-datatypes) | 1..1 | Required. Start timestamp of charging period. A period ends when the next period starts. The last period ends when the session ends. |
| dimensions | [CostDimensionType](#231-costdimensiontype) | 0..* | Optional. List of volume per cost dimension for this charging period. |

##### 2.16. ChargingProfileCriterionType

Class

A ChargingProfileCriterionType is a filter for charging profiles to be selected by a GetChargingProfilesRequest.

ChargingProfileCriterionType is used by: GetChargingProfilesRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| chargingProfilePurpose | [ChargingProfilePurposeEnumType](#315-chargingprofilepurposeenumtype) | 0..1 | Optional. Defines the purpose of the schedule transferred by this profile |
| stackLevel | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. Value determining level in hierarchy stack of profiles. Higher values have precedence over lower values. Lowest level is 0. |
| chargingProfileId | [integer](#214-primitive-datatypes) | 0..* | Optional. List of all the chargingProfileIds requested. Any ChargingProfile that matches one of these profiles will be reported. If omitted, the Charging Station SHALL not filter on chargingProfileId. This field SHALL NOT contain more ids than set in ChargingProfileEntries.maxLimit |
| chargingLimitSource | [string[0..20]](#214-primitive-datatypes) | 0..4 | Optional. For which charging limit sources, charging profiles SHALL be reported. If omitted, the Charging Station SHALL not filter on chargingLimitSource. Values defined in Appendix as ChargingLimitSourceEnumStringType. |

##### 2.17. ChargingProfileType

Class

A ChargingProfile consists of 1 to 3 ChargingSchedules with a list of ChargingSchedulePeriods, describing the amount of
power or current that can be delivered per time interval.

ChargingProfileType is used by: RequestStartTransactionRequest , SetChargingProfileRequest ,
ReportChargingProfilesRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [integer](#214-primitive-datatypes) | 1..1 | Required. Id of ChargingProfile. Unique within charging station. Id can have a negative value. This is useful to distinguish charging profiles from an external actor (external constraints) from charging profiles received from CSMS. |
| stackLevel | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Value determining level in hierarchy stack of profiles. Higher values have precedence over lower values. Lowest level is 0. |
| chargingProfilePurpose | [ChargingProfilePurposeEnumType](#315-chargingprofilepurposeenumtype) | 1..1 | Required. Defines the purpose of the schedule transferred by this profile |
| chargingProfileKind | [ChargingProfileKindEnumType](#314-chargingprofilekindenumtype) | 1..1 | Required. Indicates the kind of schedule. |
| recurrencyKind | [RecurrencyKindEnumType](#384-recurrencykindenumtype) | 0..1 | Optional. Indicates the start point of a recurrence. |
| validFrom | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. Point in time at which the profile starts to be valid. If absent, the profile is valid as soon as it is received by the Charging Station. |
| validTo | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. Point in time at which the profile stops to be valid. If absent, the profile is valid until it is replaced by another profile. |
| transactionId | [identifierString[0..36]](#214-primitive-datatypes) | 0..1 | Optional. SHALL only be included if ChargingProfilePurpose is set to TxProfile in a SetChargingProfileRequest. The transactionId is used to match the profile to a specific transaction. |
| maxOfflineDuration | [integer](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Period in seconds that this charging profile remains valid after the Charging Station has gone offline. After this period the charging profile becomes invalid for as long as it is offline and the Charging Station reverts back to a valid profile with a lower stack level. If invalidAfterOfflineDuration is true, then this charging profile will become permanently invalid. A value of 0 means that the charging profile is immediately invalid while offline. When the field is absent, then no timeout applies and the charging profile remains valid when offline. |
| invalidAfterOfflineDuration | [boolean](#214-primitive-datatypes) | 0..1 | Optional. (2.1) When set to true this charging profile will not be valid anymore after being offline for more than maxOfflineDuration.<br>When absent defaults to false. |
| dynUpdateInterval | [integer](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Interval in seconds after receipt of last update, when to request a profile update by sending a PullDynamicScheduleUpdateRequest message. A value of 0 or no value means that no update interval applies. Only relevant in a dynamic charging profile. |
| dynUpdateTime | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Time at which limits or setpoints in this charging profile were last updated by a PullDynamicScheduleUpdateRequest or UpdateDynamicScheduleRequest or by an external actor. Only relevant in a dynamic charging profile. |
| priceScheduleSignature | [string[0..256]](#214-primitive-datatypes) | 0..1 | Optional. (2.1) ISO 15118-20 signature for all price schedules in chargingSchedules.<br>Note: for 256-bit elliptic curves (like secp256k1) the ECDSA signature is 512 bits (64 bytes) and for 521-bit curves (like secp521r1) the signature is 1042 bits. This equals 131 bytes, which can be encoded as base64 in 176 bytes. |
| chargingSchedule | [ChargingScheduleType](#219-chargingscheduletype) | 1..3 | Required. Schedule that contains limits for the available power or current over time. In order to support ISO 15118 schedule negotiation, it supports at most three schedules with associated tariff to choose from. Having multiple chargingSchedules is only allowed for charging profiles of purpose TxProfile in the context of an ISO 15118 charging session. For ISO 15118 Dynamic Control Mode only one chargingSchedule shall be provided. |

##### 2.18. ChargingSchedulePeriodType

Class

Charging schedule period structure defines a time period in a charging schedule. It is used in: CompositeScheduleType
and in ChargingScheduleType. When used in a NotifyEVChargingScheduleRequest only startPeriod, limit, limit_L2, limit_L3
are relevant.

ChargingSchedulePeriodType is used by: Common:ChargingScheduleType , Common:CompositeScheduleType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| startPeriod | [integer](#214-primitive-datatypes) | 1..1 | Required. Start of the period, in seconds from the start of schedule. The value of StartPeriod also defines the stop time of the previous period. |
| limit | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Optional only when not required by the operationMode, as in CentralSetpoint, ExternalSetpoint, ExternalLimits, LocalFrequency, LocalLoadBalancing. Charging rate limit during the schedule period, in the applicable chargingRateUnit. This SHOULD be a non- negative value; a negative value is only supported for backwards compatibility with older systems that use a negative value to specify a discharging limit. When using chargingRateUnit = W, this field represents the sum of the power of all phases, unless values are provided for L2 and L3, in which case this field represents phase L1. |
| limit_L2 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Charging rate limit on phase L2 in the applicable chargingRateUnit. |
| limit_L3 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Charging rate limit on phase L3 in the applicable chargingRateUnit. |
| numberPhases | [integer, 0 <= val <= 3](#214-primitive-datatypes) | 0..1 | Optional. The number of phases that can be used for charging.<br>For a DC EVSE this field should be omitted.<br>For an AC EVSE a default value of numberPhases = 3 will be assumed if the field is absent. |
| phaseToUse | [integer, 0 <= val <= 3](#214-primitive-datatypes) | 0..1 | Optional. Values: 1..3, Used if numberPhases=1 and if the EVSE is capable of switching the phase connected to the EV, i.e. ACPhaseSwitchingSupported is defined and true. It’s not allowed unless both conditions above are true. If both conditions are true, and phaseToUse is omitted, the Charging Station / EVSE will make the selection on its own. |
| dischargeLimit | [decimal, val <= 0](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Limit in chargingRateUnit that the EV is allowed to discharge with. Note, these are negative values in order to be consistent with setpoint, which can be positive and negative.<br>For AC this field represents the sum of all phases, unless values are provided for L2 and L3, in which case this field represents phase L1. |
| dischargeLimit_L2 | [decimal, val <= 0](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Limit in chargingRateUnit on phase L2 that the EV is allowed to discharge with. |
| dischargeLimit_L3 | [decimal, val <= 0](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Limit in chargingRateUnit on phase L3 that the EV is allowed to discharge with. |
| setpoint | [decimal](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Setpoint in chargingRateUnit that the EV should follow as close as possible. Use negative values for discharging.<br>When a limit and/or dischargeLimit are given the overshoot when following setpoint must remain within these values. This field represents the sum of all phases, unless values are provided for L2 and L3, in which case this field represents phase L1. |
| setpoint_L2 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Setpoint in chargingRateUnit that the EV should follow on phase L2 as close as possible. |
| setpoint_L3 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Setpoint in chargingRateUnit that the EV should follow on phase L3 as close as possible. |
| setpointReactive | [decimal](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Setpoint for reactive power (or current) in chargingRateUnit that the EV should follow as closely as possible. Positive values for inductive, negative for capacitive reactive power or current.<br>This field represents the sum of all phases, unless values are provided for L2 and L3, in which case this field represents phase L1. |
| setpointReactive_L2 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Setpoint for reactive power (or current) in chargingRateUnit that the EV should follow on phase L2 as closely as possible. |
| setpointReactive_L3 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Setpoint for reactive power (or current) in chargingRateUnit that the EV should follow on phase L3 as closely as possible. |
| preconditioningRequest | [boolean](#214-primitive-datatypes) | 0..1 | Optional. (2.1) If true, the EV should attempt to keep the BMS preconditioned for this time interval. |
| evseSleep | [boolean](#214-primitive-datatypes) | 0..1 | Optional. (2.1) If true, the EVSE must turn off power electronics/modules associated with this transaction. Default value when absent is false. |
| v2xBaseline | [decimal](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Power value that, when present, is used as a baseline on top of which values from v2xFreqWattCurve and v2xSignalWattCurve are added. |
| operationMode | [OperationModeEnumType](#375-operationmodeenumtype) | 0..1 | Optional. (2.1) Charging operation mode to use during this time interval. When absent defaults to ChargingOnly. |
| v2xFreqWattCurve | [V2XFreqWattPointType](#2114-v2xfreqwattpointtype) | 0..20 | Optional. (2.1) Only required when operationMode = LocalFrequency. When used it must contain at least two coordinates to specify a power-frequency table to use during this period. The table determines the value of setpoint power for a given frequency. chargingRateUnit must be W for LocalFrequency control. |
| v2xSignalWattCurve | [V2XSignalWattPointType](#2115-v2xsignalwattpointtype) | 0..20 | Optional. (2.1) Only used, but not required, when operationMode = LocalFrequency. When used it must contain at least two coordinates to specify a signal- frequency curve to use during this period. The curve determines the value of setpoint power for a given signal. chargingRateUnit must be W for LocalFrequency control. |

##### 2.19. ChargingScheduleType

Class

Charging schedule structure defines a list of charging periods, as used in: NotifyEVChargingScheduleRequest and
ChargingProfileType. When used in a NotifyEVChargingScheduleRequest only duration and chargingSchedulePeriod are
relevant and chargingRateUnit must be 'W'. An ISO 15118-20 session may provide either an absolutePriceSchedule or a
priceLevelSchedule. An ISO 15118-2 session can only provide a_salesTariff_ element. The field digestValue is used when
price schedule or sales tariff are signed.

ChargingScheduleType is used by: Common:ChargingProfileType , NotifyChargingLimitRequest ,
NotifyEVChargingScheduleRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [integer](#214-primitive-datatypes) | 1..1 | Required. |
| startSchedule | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. Starting point of an absolute schedule or recurring schedule. |
| duration | [integer](#214-primitive-datatypes) | 0..1 | Optional. Duration of the charging schedule in seconds. If the duration is left empty, the last period will continue indefinitely or until end of the transaction in case startSchedule is absent. |
| chargingRateUnit | [ChargingRateUnitEnumType](#317-chargingrateunitenumtype) | 1..1 | Required. The unit of measure in which limits and setpoints are expressed. |
| minChargingRate | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Minimum charging rate supported by the EV. The unit of measure is defined by the chargingRateUnit. This parameter is intended to be used by a local smart charging algorithm to optimize the power allocation for in the case a charging process is inefficient at lower charging rates. |
| powerTolerance | [decimal](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Power tolerance when following EVPowerProfile. |
| signatureId | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Id of this element for referencing in a signature. |
| digestValue | [string[0..88]](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Base64 encoded hash (SHA256 for ISO 15118-2, SHA512 for ISO 15118-20) of the EXI price schedule element. Used in signature. |
| useLocalTime | [boolean](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Defaults to false. When true, disregard time zone offset in dateTime fields of ChargingScheduleType and use unqualified local time at Charging Station instead. This allows the same Absolute or Recurring charging profile to be used in both summer and winter time. |
| randomizedDelay | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Defaults to 0. When randomizedDelay not equals zero, then the start of each ChargingSchedulePeriodType is delayed by a randomly chosen number of seconds between 0 and randomizedDelay. Only allowed for TxProfile and TxDefaultProfile. |
| salesTariff | [SalesTariffType](#286-salestarifftype) | 0..1 | Optional. Sales tariff for charging associated with this schedule. |
| chargingSchedulePeriod | [ChargingSchedulePeriodType](#218-chargingscheduleperiodtype) | 1..1024 | Required. List of ChargingSchedulePeriod elements defining maximum power or current usage over time. The maximum number of periods, that is supported by the Charging Station, if less than 1024, is set by device model variable SmartChargingCtrlr.PeriodsPerSchedule. |
| absolutePriceSchedule | [AbsolutePriceScheduleType](#21-absolutepricescheduletype) | 0..1 | Optional. (2.1) The ISO 15118-20 absolute price schedule. |
| priceLevelSchedule | [PriceLevelScheduleType](#277-pricelevelscheduletype) | 0..1 | Optional. (2.1) The ISO 15118-20 price level schedule |
| limitAtSoC | [LimitAtSoCType](#262-limitatsoctype) | 0..1 | Optional. (2.1) When present and SoC of EV is greater than or equal to soc, then charging limit or setpoint will be capped to the value of limit. |

##### 2.20. ChargingScheduleUpdateType

Class

Updates to a ChargingSchedulePeriodType for dynamic charging profiles.

ChargingScheduleUpdateType is used by: PullDynamicScheduleUpdateResponse , UpdateDynamicScheduleRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| limit | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Optional only when not required by the operationMode, as in CentralSetpoint, ExternalSetpoint, ExternalLimits, LocalFrequency, LocalLoadBalancing. Charging rate limit during the schedule period, in the applicable chargingRateUnit. This SHOULD be a non- negative value; a negative value is only supported for backwards compatibility with older systems that use a negative value to specify a discharging limit. For AC this field represents the sum of all phases, unless values are provided for L2 and L3, in which case this field represents phase L1. |
| limit_L2 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Charging rate limit on phase L2 in the applicable chargingRateUnit. |
| limit_L3 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Charging rate limit on phase L3 in the applicable chargingRateUnit. |
| dischargeLimit | [decimal, val <= 0](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Limit in chargingRateUnit that the EV is allowed to discharge with. Note, these are negative values in order to be consistent with setpoint, which can be positive and negative.<br>For AC this field represents the sum of all phases, unless values are provided for L2 and L3, in which case this field represents phase L1. |
| dischargeLimit_L2 | [decimal, val <= 0](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Limit in chargingRateUnit on phase L2 that the EV is allowed to discharge with. |
| dischargeLimit_L3 | [decimal, val <= 0](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Limit in chargingRateUnit on phase L3 that the EV is allowed to discharge with. |
| setpoint | [decimal](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Setpoint in chargingRateUnit that the EV should follow as close as possible. Use negative values for discharging.<br>When a limit and/or dischargeLimit are given the overshoot when following setpoint must remain within these values. This field represents the sum of all phases, unless values are provided for L2 and L3, in which case this field represents phase L1. |
| setpoint_L2 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Setpoint in chargingRateUnit that the EV should follow on phase L2 as close as possible. |
| setpoint_L3 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Setpoint in chargingRateUnit that the EV should follow on phase L3 as close as possible. |
| setpointReactive | [decimal](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Setpoint for reactive power (or current) in chargingRateUnit that the EV should follow as closely as possible. Positive values for inductive, negative for capacitive reactive power or current.<br>This field represents the sum of all phases, unless values are provided for L2 and L3, in which case this field represents phase L1. |
| setpointReactive_L2 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Setpoint for reactive power (or current) in chargingRateUnit that the EV should follow on phase L2 as closely as possible. |
| setpointReactive_L3 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Setpoint for reactive power (or current) in chargingRateUnit that the EV should follow on phase L3 as closely as possible. |

##### 2.21. ChargingStationType

Class

The physical system where an Electrical Vehicle (EV) can be charged.

ChargingStationType is used by: BootNotificationRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| serialNumber | [string[0..25]](#214-primitive-datatypes) | 0..1 | Optional. Vendor-specific device identifier. |
| model | [string[0..20]](#214-primitive-datatypes) | 1..1 | Required. Defines the model of the device. |
| vendorName | [string[0..50]](#214-primitive-datatypes) | 1..1 | Required. Identifies the vendor (not necessarily in a unique manner). |
| firmwareVersion | [string[0..50]](#214-primitive-datatypes) | 0..1 | Optional. This contains the firmware version of the Charging Station. |
| modem | [ModemType](#269-modemtype) | 0..1 | Optional. Defines the functional parameters of a communication link. |

##### 2.22. ClearChargingProfileType

Class

A ClearChargingProfileType is a filter for charging profiles to be cleared by ClearChargingProfileRequest.

ClearChargingProfileType is used by: ClearChargingProfileRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. Specifies the id of the EVSE for which to clear charging profiles. An evseId of zero (0) specifies the charging profile for the overall Charging Station. Absence of this parameter means the clearing applies to all charging profiles that match the other criteria in the request. |
| chargingProfilePurpose | [ChargingProfilePurposeEnumType](#315-chargingprofilepurposeenumtype) | 0..1 | Optional. Specifies to purpose of the charging profiles that will be cleared, if they meet the other criteria in the request. |
| stackLevel | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. Specifies the stackLevel for which charging profiles will be cleared, if they meet the other criteria in the request. |

##### 2.23. ClearMonitoringResultType

Class

ClearMonitoringResultType is used by: ClearVariableMonitoringResponse

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [ClearMonitoringStatusEnumType](#322-clearmonitoringstatusenumtype) | 1..1 | Required. Result of the clear request for this monitor, identified by its Id. |
| id | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Id of the monitor of which a clear was requested. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Element providing more information about the status. |

##### 2.24. ClearTariffsResultType

Class

ClearTariffsResultType is used by: ClearTariffsResponse

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| tariffId | [string[0..60]](#214-primitive-datatypes) | 0..1 | Optional. Id of tariff for which status is reported. If no tariffs were found, then this field is absent, and status will be NoTariff. |
| status | [TariffClearStatusEnumType](#397-tariffclearstatusenumtype) | 1..1 | Required. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Additional info on status |

##### 2.25. ComponentType

Class

A physical or logical component

ComponentType is used by: Common:ComponentVariableType , Common:MessageInfoType ,
GetVariablesRequest.GetVariableDataType , GetVariablesResponse.GetVariableResultType ,
NotifyMonitoringReportRequest.MonitoringDataType , NotifyReportRequest.ReportDataType ,
SetVariableMonitoringRequest.SetMonitoringDataType , SetVariableMonitoringResponse.SetMonitoringResultType ,
SetVariablesRequest.SetVariableDataType , SetVariablesResponse.SetVariableResultType , NotifyEventRequest.EventDataType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| name | [identifierString[0..50]](#214-primitive-datatypes) | 1..1 | Required. Name of the component. Name should be taken from the list of standardized component names whenever possible. Case Insensitive. strongly advised to use Camel Case. |
| instance | [identifierString[0..50]](#214-primitive-datatypes) | 0..1 | Optional. Name of instance in case the component exists as multiple instances. Case Insensitive. strongly advised to use Camel Case. |
| evse | [EVSEType](#247-evsetype) | 0..1 | Optional. Specifies the EVSE when component is located at EVSE level, also specifies the connector when component is located at Connector level. |

##### 2.26. ComponentVariableType

Class

Class to report components, variables and variable attributes and characteristics.

ComponentVariableType is used by: GetMonitoringReportRequest , GetReportRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| component | [ComponentType](#225-componenttype) | 1..1 | Required. Component for which a report of Variable is requested. |
| variable | [VariableType](#2119-variabletype) | 0..1 | Optional. Variable for which the report is requested. |

##### 2.27. CompositeScheduleType

Class

CompositeScheduleType is used by: GetCompositeScheduleResponse

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. |
| duration | [integer](#214-primitive-datatypes) | 1..1 | Required. |
| scheduleStart | [dateTime](#214-primitive-datatypes) | 1..1 | Required. |
| chargingRateUnit | [ChargingRateUnitEnumType](#317-chargingrateunitenumtype) | 1..1 | Required. |
| chargingSchedulePeriod | [ChargingSchedulePeriodType](#218-chargingscheduleperiodtype) | 1..* | Required. List of ChargingSchedulePeriod elements defining maximum power or current over time. |

##### 2.28. ConstantStreamDataType

Class

ConstantStreamDataType is used by: OpenPeriodicEventStreamRequest , GetPeriodicEventStreamResponse

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Uniquely identifies the stream |
| variableMonitoringId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Id of monitor used to report his event. It can be a preconfigured or hardwired monitor. |
| params | [PeriodicEventStreamParamsType](#275-periodiceventstreamparamstype) | 1..1 | Required. Max time and items parameters |

##### 2.29. ConsumptionCostType

Class

ConsumptionCostType is used by: Common:SalesTariffEntryType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| startValue | [decimal](#214-primitive-datatypes) | 1..1 | Required. The lowest level of consumption that defines the starting point of this consumption block. The block interval extends to the start of the next interval. |
| cost | [CostType](#232-costtype) | 1..3 | Required. This field contains the cost details. |

##### 2.30. CostDetailsType

Class

CostDetailsType contains the cost as calculated by Charging Station based on provided TariffType.

> **NOTE**: Reservation is not shown as a chargingPeriod, because it took place outside of the transaction.

CostDetailsType is used by: TransactionEventRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| failureToCalculate | [boolean](#214-primitive-datatypes) | 0..1 | Optional. If set to true, then Charging Station has failed to calculate the cost. |
| failureReason | [string[0..500]](#214-primitive-datatypes) | 0..1 | Optional. Optional human-readable reason text in case of failure to calculate. |
| chargingPeriods | [ChargingPeriodType](#215-chargingperiodtype) | 0..* | Optional. List of Charging Periods that make up this charging session. A finished session has of 1 or more periods, where each period has a different list of dimensions that determined the price. When sent as a running cost update during a transaction chargingPeriods are omitted. |
| totalCost | [TotalCostType](#2107-totalcosttype) | 1..1 | Required. Total sum of all the costs of this transaction in the specified currency. |
| totalUsage | [TotalUsageType](#2109-totalusagetype) | 1..1 | Required. Total usage of energy and time |

##### 2.31. CostDimensionType

Class

Volume consumed of cost dimension.

CostDimensionType is used by: Common:ChargingPeriodType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| type | [CostDimensionEnumType](#326-costdimensionenumtype) | 1..1 | Required. Type of cost dimension: energy, power, time, etc. |
| volume | [decimal](#214-primitive-datatypes) | 1..1 | Required. Volume of the dimension consumed, measured according to the dimension type. |

##### 2.32. CostType

Class

CostType is used by: Common:ConsumptionCostType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| costKind | [CostKindEnumType](#327-costkindenumtype) | 1..1 | Required. The kind of cost referred to in the message element amount |
| amount | [integer](#214-primitive-datatypes) | 1..1 | Required. The estimated or actual cost per kWh |
| amountMultiplier | [integer](#214-primitive-datatypes) | 0..1 | Optional. Values: -3..3, The amountMultiplier defines the exponent to base 10 (dec). The final value is determined by: amount * 10 ^ amountMultiplier |

##### 2.33. DCChargingParametersType

Class

EV DC charging parameters for ISO 15118-2

DCChargingParametersType is used by: Common:ChargingNeedsType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| evMaxCurrent | [decimal](#214-primitive-datatypes) | 1..1 | Required. Maximum current (in A) supported by the electric vehicle. Includes cable capacity. Relates to: ISO 15118-2:<br>DC_EVChargeParameterType:EVMaximumCurrentLimit |
| evMaxVoltage | [decimal](#214-primitive-datatypes) | 1..1 | Required. Maximum voltage supported by the electric vehicle. Relates to:<br>ISO 15118-2: DC_EVChargeParameterType:<br>EVMaximumVoltageLimit |
| evMaxPower | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum power (in W) supported by the electric vehicle. Required for DC charging. Relates to: ISO 15118-2: DC_EVChargeParameterType:<br>EVMaximumPowerLimit |
| evEnergyCapacity | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Capacity of the electric vehicle battery (in Wh). Relates to:<br>ISO 15118-2: DC_EVChargeParameterType:<br>EVEnergyCapacity |
| energyAmount | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Amount of energy requested (in Wh). This inludes energy required for preconditioning. Relates to: ISO 15118-2: DC_EVChargeParameterType:<br>EVEnergyRequest |
| stateOfCharge | [integer, 0 <= val <= 100](#214-primitive-datatypes) | 0..1 | Optional. Energy available in the battery (in percent of the battery capacity) Relates to:<br>ISO 15118-2: DC_EVChargeParameterType:<br>DC_EVStatus: EVRESSSOC |
| fullSoC | [integer, 0 <= val <= 100](#214-primitive-datatypes) | 0..1 | Optional. Percentage of SoC at which the EV considers the battery fully charged. (possible values: 0 - 100) Relates to:<br>ISO 15118-2: DC_EVChargeParameterType: FullSOC |
| bulkSoC | [integer, 0 <= val <= 100](#214-primitive-datatypes) | 0..1 | Optional. Percentage of SoC at which the EV considers a fast charging process to end. (possible values: 0 - 100) Relates to:<br>ISO 15118-2: DC_EVChargeParameterType: BulkSOC |

##### 2.34. DERChargingParametersType

Class

(2.1) DERChargingParametersType is used in ChargingNeedsType during an ISO 15118-20 session for AC_BPT_DER to report the
inverter settings related to DER control that were agreed between EVSE and EV.

Fields starting with "ev" contain values from the EV. Other fields contain a value that is supported by both EV and
EVSE.

DERChargingParametersType type is only relevant in case of an ISO 15118-20 AC_BPT_DER/AC_DER charging session.

> **NOTE**: All these fields have values greater or equal to zero (i.e. are non-negative)

DERChargingParametersType is used by: Common:ChargingNeedsType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| evSupportedDERControl | [DERControlEnumType](#333-dercontrolenumtype) | 0..* | Optional. DER control functions supported by EV. ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:DERCon trolFunctions (bitmap) |
| evOverExcitedMaxDischargePower | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated maximum injected active power by EV, at specified over-excited power factor (overExcitedPowerFactor).<br>It can also be defined as the rated maximum discharge power at the rated minimum injected reactive power value. This means that if the EV is providing reactive power support, and it is requested to discharge at max power (e.g. to satisfy an EMS request), the EV may override the request and discharge up to overExcitedMaximumDischargePower to meet the minimum reactive power requirements.<br>Corresponds to the WOvPF attribute in IEC 61850. ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVOverExcitedMaximumDischargePower |
| evOverExcitedPowerFactor | [decimal](#214-primitive-datatypes) | 0..1 | Optional. EV power factor when injecting (over excited) the minimum reactive power.<br>Corresponds to the OvPF attribute in IEC 61850.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVOverExcitedPowerFactor |
| evUnderExcitedMaxDischargePower | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated maximum injected active power by EV supported at specified under-excited power factor (EVUnderExcitedPowerFactor).<br>It can also be defined as the rated maximum dischargePower at the rated minimum absorbed reactive power value. This means that if the EV is providing reactive power support, and it is requested to discharge at max power (e.g. to satisfy an EMS request), the EV may override the request and discharge up to underExcitedMaximumDischargePower to meet the minimum reactive power requirements.<br>This corresponds to the WUnPF attribute in the IEC 61850.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVUnderExcitedMaximumDischargePower |
| evUnderExcitedPowerFactor | [decimal](#214-primitive-datatypes) | 0..1 | Optional. EV power factor when injecting (under excited) the minimum reactive power.<br>Corresponds to the OvPF attribute in IEC 61850.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVUnderExcitedPowerFactor |
| maxApparentPower | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated maximum total apparent power, defined by min(EV, EVSE) in va. Corresponds to the VAMaxRtg in IEC 61850.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMaximumApparentPower |
| maxChargeApparentPower | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated maximum absorbed apparent power, defined by min(EV, EVSE) in va.<br>This field represents the sum of all phases, unless values are provided for L2 and L3, in which case this field represents phase L1.<br>Corresponds to the ChaVAMaxRtg in IEC 61850.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMaximumChargeApparentPower |
| maxChargeApparentPower_L2 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated maximum absorbed apparent power on phase L2, defined by min(EV, EVSE) in va. Corresponds to the ChaVAMaxRtg in IEC 61850.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMaximumChargeApparentPower_L2 |
| maxChargeApparentPower_L3 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated maximum absorbed apparent power on phase L3, defined by min(EV, EVSE) in va. Corresponds to the ChaVAMaxRtg in IEC 61850.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMaximumChargeApparentPower_L3 |
| maxDischargeApparentPower | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated maximum injected apparent power, defined by min(EV, EVSE) in va.<br>This field represents the sum of all phases, unless values are provided for L2 and L3, in which case this field represents phase L1.<br>Corresponds to the DisVAMaxRtg in IEC 61850.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMaximumDischargeApparentPower |
| maxDischargeApparentPower_L2 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated maximum injected apparent power on phase L2, defined by min(EV, EVSE) in va.<br>Corresponds to the DisVAMaxRtg in IEC 61850.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMaximumDischargeApparentPower_L2 |
| maxDischargeApparentPower_L3 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated maximum injected apparent power on phase L3, defined by min(EV, EVSE) in va.<br>Corresponds to the DisVAMaxRtg in IEC 61850.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMaximumDischargeApparentPower_L3 |
| maxChargeReactivePower | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated maximum absorbed reactive power, defined by min(EV, EVSE), in vars.<br>This field represents the sum of all phases, unless values are provided for L2 and L3, in which case this field represents phase L1.<br>Corresponds to the AvarMax attribute in the IEC 61850. ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMaximumChargeReactivePower |
| maxChargeReactivePower_L2 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated maximum absorbed reactive power, defined by min(EV, EVSE), in vars on phase L2.<br>Corresponds to the AvarMax attribute in the IEC 61850. ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMaximumChargeReactivePower_L2 |
| maxChargeReactivePower_L3 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated maximum absorbed reactive power, defined by min(EV, EVSE), in vars on phase L3.<br>Corresponds to the AvarMax attribute in the IEC 61850. ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMaximumChargeReactivePower_L3 |
| minChargeReactivePower | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated minimum absorbed reactive power, defined by max(EV, EVSE), in vars.<br>This field represents the sum of all phases, unless values are provided for L2 and L3, in which case this field represents phase L1.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMinimumChargeReactivePower |
| minChargeReactivePower_L2 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated minimum absorbed reactive power, defined by max(EV, EVSE), in vars on phase L2.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMinimumChargeReactivePower_L2 |
| minChargeReactivePower_L3 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated minimum absorbed reactive power, defined by max(EV, EVSE), in vars on phase L3.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMinimumChargeReactivePower_L3 |
| maxDischargeReactivePower | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated maximum injected reactive power, defined by min(EV, EVSE), in vars.<br>This field represents the sum of all phases, unless values are provided for L2 and L3, in which case this field represents phase L1.<br>Corresponds to the IvarMax attribute in the IEC 61850. ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMaximumDischargeReactivePower |
| maxDischargeReactivePower_L2 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated maximum injected reactive power, defined by min(EV, EVSE), in vars on phase L2.<br>Corresponds to the IvarMax attribute in the IEC 61850. ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMaximumDischargeReactivePower_L2 |
| maxDischargeReactivePower_L3 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated maximum injected reactive power, defined by min(EV, EVSE), in vars on phase L3.<br>Corresponds to the IvarMax attribute in the IEC 61850. ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMaximumDischargeReactivePower_L3 |
| minDischargeReactivePower | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated minimum injected reactive power, defined by max(EV, EVSE), in vars.<br>This field represents the sum of all phases, unless values are provided for L2 and L3, in which case this field represents phase L1.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMinimumDischargeReactivePower |
| minDischargeReactivePower_L2 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated minimum injected reactive power, defined by max(EV, EVSE), in var on phase L2.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMinimumDischargeReactivePower_L2 |
| minDischargeReactivePower_L3 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Rated minimum injected reactive power, defined by max(EV, EVSE), in var on phase L3.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMinimumDischargeReactivePower_L3 |
| nominalVoltage | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Line voltage supported by EVSE and EV. ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVNominalVoltage |
| nominalVoltageOffset | [decimal](#214-primitive-datatypes) | 0..1 | Optional. The nominal AC voltage (rms) offset between the Charging Station’s electrical connection point and the utility’s point of common coupling.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVNominalVoltageOffset |
| maxNominalVoltage | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum AC rms voltage, as defined by min(EV, EVSE) to operate with.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMaximumNominalVoltage |
| minNominalVoltage | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Minimum AC rms voltage, as defined by max(EV, EVSE) to operate with.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMinimumNominalVoltage |
| evInverterManufacturer | [string[0..50]](#214-primitive-datatypes) | 0..1 | Optional. Manufacturer of the EV inverter.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVInverterManufacturer |
| evInverterModel | [string[0..50]](#214-primitive-datatypes) | 0..1 | Optional. Model name of the EV inverter.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVInverterModel |
| evInverterSerialNumber | [string[0..50]](#214-primitive-datatypes) | 0..1 | Optional. Serial number of the EV inverter.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVInverterSerialNumber |
| evInverterSwVersion | [string[0..50]](#214-primitive-datatypes) | 0..1 | Optional. Software version of EV inverter.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVInverterSwVersion |
| evInverterHwVersion | [string[0..50]](#214-primitive-datatypes) | 0..1 | Optional. Hardware version of EV inverter.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVInverterHwVersion |
| evIslandingDetectionMethod | [IslandingDetectionEnumType](#354-islandingdetectionenumtype) | 0..* | Optional. Type of islanding detection method. Only mandatory when islanding detection is required at the site, as set in the ISO 15118 Service Details configuration. ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVIslandingDetectionMethod |
| evIslandingTripTime | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Time after which EV will trip if an island has been detected.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVIslandingTripTime |
| evMaximumLevel1DCInjection | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum injected DC current allowed at level 1 charging.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMaximumLevel1DCInjection |
| evDurationLevel1DCInjection | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum allowed duration of DC injection at level 1 charging.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVDurationLevel1DCInjection |
| evMaximumLevel2DCInjection | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum injected DC current allowed at level 2 charging.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVMaximumLevel2DCInjection |
| evDurationLevel2DCInjection | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum allowed duration of DC injection at level 2 charging.<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVDurationLevel2DCInjection |
| evReactiveSusceptance | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Measure of the susceptibility of the circuit to reactance, in Siemens (S).<br>ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVReactiveSusceptance |
| evSessionTotalDischargeEnergyAvailable | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Total energy value, in Wh, that EV is allowed to provide during the entire V2G session. The value is independent of the V2X Cycling area. Once this value reaches the value of 0, the EV may block any attempt to discharge in order to protect the battery health. ISO 15118-20:<br>DER_BPT_AC_CPDReqEnergyTransferModeType:<br>EVSessionTotalDischargeEnergyAvailable |

##### 2.35. DERCurveGetType

Class

DERCurveGetType is used by: ReportDERControlRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [identifierString[0..36]](#214-primitive-datatypes) | 1..1 | Required. Id of DER curve |
| curveType | [DERControlEnumType](#333-dercontrolenumtype) | 1..1 | Required. Type of DER curve |
| isDefault | [boolean](#214-primitive-datatypes) | 1..1 | Required. True if this is a default curve |
| isSuperseded | [boolean](#214-primitive-datatypes) | 1..1 | Required. True if this setting is superseded by a higher priority setting (i.e. lower value of priority) |
| curve | [DERCurveType](#237-dercurvetype) | 1..1 | Required. Parameters defining the DER curve |

##### 2.36. DERCurvePointsType

Class

DERCurvePointsType is used by: Common:DERCurveType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| x | [decimal](#214-primitive-datatypes) | 1..1 | Required. The data value of the X-axis (independent) variable, depending on the curve type. |
| y | [decimal](#214-primitive-datatypes) | 1..1 | Required. The data value of the Y-axis (dependent) variable, depending on the DERUnitEnumType of the curve. If y is power factor, then a positive value means DER is absorbing reactive power (under-excited), a negative value when DER is injecting reactive power (over-excited). |

##### 2.37. DERCurveType

Class

DERCurveType is used by: Common:DERCurveGetType , Common:LimitMaxDischargeType , SetDERControlRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| priority | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Priority of curve (0=highest) |
| yUnit | [DERUnitEnumType](#335-derunitenumtype) | 1..1 | Required. Unit of the Y-axis of DER curve |
| responseTime | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Open loop response time, the time to ramp up to 90% of the new target in response to the change in voltage, in seconds. A value of 0 is used to mean no limit. When not present, the device should follow its default behavior. |
| startTime | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. Point in time when this curve will become activated. Only absent when default is true. |
| duration | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Duration in seconds that this curve will be active. Only absent when default is true. |
| hysteresis | [HysteresisType](#259-hysteresistype) | 0..1 | Optional. Hysteresis parameters for curve. |
| voltageParams | [VoltageParamsType](#2120-voltageparamstype) | 0..1 | Optional. Additional parameters for voltage curves. |
| reactivePowerParams | [ReactivePowerParamsType](#282-reactivepowerparamstype) | 0..1 | Optional. Additional parameters for VoltVar curve. |
| curveData | [DERCurvePointsType](#236-dercurvepointstype) | 1..10 | Required. Coordinates of the DER curve. X-axis is determined by curveType. Y-axis is determined by yUnit. |

##### 2.38. EnterServiceGetType

Class

EnterServiceGetType is used by: ReportDERControlRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [identifierString[0..36]](#214-primitive-datatypes) | 1..1 | Required. Id of setting |
| enterService | [EnterServiceType](#239-enterservicetype) | 1..1 | Required. Enter Service settings |

##### 2.39. EnterServiceType

Class

EnterServiceType is used by: Common:EnterServiceGetType , SetDERControlRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| priority | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Priority of setting (0=highest) |
| highVoltage | [decimal](#214-primitive-datatypes) | 1..1 | Required. Enter service voltage high |
| lowVoltage | [decimal](#214-primitive-datatypes) | 1..1 | Required. Enter service voltage low |
| highFreq | [decimal](#214-primitive-datatypes) | 1..1 | Required. Enter service frequency high |
| lowFreq | [decimal](#214-primitive-datatypes) | 1..1 | Required. Enter service frequency low |
| delay | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Enter service delay |
| randomDelay | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Enter service randomized delay |
| rampRate | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Enter service ramp rate in seconds |

##### 2.40. EVAbsolutePriceScheduleEntryType

Class

(2.1) An entry in price schedule over time for which EV is willing to discharge.

EVAbsolutePriceScheduleEntryType is used by: Common:EVAbsolutePriceScheduleType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| duration | [integer](#214-primitive-datatypes) | 1..1 | Required. The amount of seconds of this entry. |
| evPriceRule | [EVPriceRuleType](#246-evpriceruletype) | 1..8 | Required. A set of pricing rules for energy costs. |

##### 2.41. EVAbsolutePriceScheduleType

Class

(2.1) Price schedule of EV energy offer.

EVAbsolutePriceScheduleType is used by: Common:EVEnergyOfferType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| timeAnchor | [dateTime](#214-primitive-datatypes) | 1..1 | Required. Starting point in time of the EVEnergyOffer. |
| currency | [string[0..3]](#214-primitive-datatypes) | 1..1 | Required. Currency code according to ISO 4217. |
| priceAlgorithm | [string[0..2000]](#214-primitive-datatypes) | 1..1 | Required. ISO 15118-20 URN of price algorithm: Power, PeakPower, StackedEnergy. |
| evAbsolutePriceScheduleEntries | [EVAbsolutePriceScheduleEntryType](#240-evabsolutepricescheduleentrytype) | 1..1024 | Required. Schedule of prices for which EV is willing to discharge. |

##### 2.42. EVEnergyOfferType

Class

(2.1) A schedule of the energy amount over time that EV is willing to discharge. A negative value indicates the
willingness to discharge under specific conditions, a positive value indicates that the EV currently is not able to
offer energy to discharge.

EVEnergyOfferType is used by: Common:ChargingNeedsType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| evPowerSchedule | [EVPowerScheduleType](#245-evpowerscheduletype) | 1..1 | Required. Power schedule offered for discharging. |
| evAbsolutePriceSchedule | [EVAbsolutePriceScheduleType](#241-evabsolutepricescheduletype) | 0..1 | Optional. Price schedule for which EV is willing to discharge. |

##### 2.43. EventDataType

Class

Class to report an event notification for a component-variable.

EventDataType is used by: NotifyEventRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| eventId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Identifies the event. This field can be referred to as a cause by other events. |
| timestamp | [dateTime](#214-primitive-datatypes) | 1..1 | Required. Timestamp of the moment the report was generated. |
| trigger | [EventTriggerEnumType](#339-eventtriggerenumtype) | 1..1 | Required. Type of trigger for this event, e.g. exceeding a threshold value. |
| cause | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. Refers to the Id of an event that is considered to be the cause for this event. |
| actualValue | [string[0..2500]](#214-primitive-datatypes) | 1..1 | Required. Actual value (attributeType Actual) of the variable.<br><br>The Configuration Variable ReportingValueSize can be used to limit GetVariableResult.attributeValue, VariableAttribute.value and EventData.actualValue. The max size of these values will always remain equal. |
| techCode | [string[0..50]](#214-primitive-datatypes) | 0..1 | Optional. Technical (error) code as reported by component. |
| techInfo | [string[0..500]](#214-primitive-datatypes) | 0..1 | Optional. Technical detail information as reported by component. |
| cleared | [boolean](#214-primitive-datatypes) | 0..1 | Optional. Cleared is set to true to report the clearing of a monitored situation, i.e. a 'return to normal'. |
| transactionId | [identifierString[0..36]](#214-primitive-datatypes) | 0..1 | Optional. If an event notification is linked to a specific transaction, this field can be used to specify its transactionId. |
| variableMonitoringId | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. Identifies the VariableMonitoring which triggered the event. |
| eventNotificationType | [EventNotificationEnumType](#338-eventnotificationenumtype) | 1..1 | Required. Specifies the event notification type of the message. |
| severity | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Severity associated with the monitor in variableMonitoringId or with the hardwired notification. |
| component | [ComponentType](#225-componenttype) | 1..1 | Required. Component for which event is notified. |
| variable | [VariableType](#2119-variabletype) | 1..1 | Required. Variable for which event is notified. |

##### 2.44. EVPowerScheduleEntryType

Class

(2.1) An entry in schedule of the energy amount over time that EV is willing to discharge. A negative value indicates
the willingness to discharge under specific conditions, a positive value indicates that the EV currently is not able to
offer energy to discharge.

EVPowerScheduleEntryType is used by: Common:EVPowerScheduleType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| duration | [integer](#214-primitive-datatypes) | 1..1 | Required. The duration of this entry. |
| power | [decimal](#214-primitive-datatypes) | 1..1 | Required. Defines maximum amount of power for the duration of this EVPowerScheduleEntry to be discharged from the EV battery through EVSE power outlet. Negative values are used for discharging. |

##### 2.45. EVPowerScheduleType

Class

(2.1) Schedule of EV energy offer.

EVPowerScheduleType is used by: Common:EVEnergyOfferType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| timeAnchor | [dateTime](#214-primitive-datatypes) | 1..1 | Required. The time that defines the starting point for the EVEnergyOffer. |
| evPowerScheduleEntries | [EVPowerScheduleEntryType](#244-evpowerscheduleentrytype) | 1..1024 | Required. List of EVPowerScheduleEntries. |

##### 2.46. EVPriceRuleType

Class

(2.1) An entry in price schedule over time for which EV is willing to discharge.

EVPriceRuleType is used by: Common:EVAbsolutePriceScheduleEntryType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| energyFee | [decimal](#214-primitive-datatypes) | 1..1 | Required. Cost per kWh. |
| powerRangeStart | [decimal](#214-primitive-datatypes) | 1..1 | Required. The EnergyFee applies between this value and the value of the PowerRangeStart of the subsequent EVPriceRule. If the power is below this value, the EnergyFee of the previous EVPriceRule applies. Negative values are used for discharging. |

##### 2.47. EVSEType

Class

Electric Vehicle Supply Equipment

EVSEType is used by: Common:ComponentType , TriggerMessageRequest , ChangeAvailabilityRequest , TransactionEventRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. EVSE Identifier. This contains a number (> 0) designating an EVSE of the Charging Station. |
| connectorId | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. An id to designate a specific connector (on an EVSE) by connector index number. |

##### 2.48. FirmwareType

Class

Represents a copy of the firmware that can be loaded/updated on the Charging Station.

FirmwareType is used by: UpdateFirmwareRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| location | [string[0..2000]](#214-primitive-datatypes) | 1..1 | Required. URI defining the origin of the firmware. |
| retrieveDateTime | [dateTime](#214-primitive-datatypes) | 1..1 | Required. Date and time at which the firmware shall be retrieved. |
| installDateTime | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. Date and time at which the firmware shall be installed. |
| signingCertificate | [string[0..5500]](#214-primitive-datatypes) | 0..1 | Optional. Certificate with which the firmware was signed. PEM encoded X.509 certificate. |
| signature | [string[0..800]](#214-primitive-datatypes) | 0..1 | Optional. Base64 encoded firmware signature. |

##### 2.49. FixedPFGetType

Class

FixedPFGetType is used by: ReportDERControlRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [identifierString[0..36]](#214-primitive-datatypes) | 1..1 | Required. Id of setting. |
| isDefault | [boolean](#214-primitive-datatypes) | 1..1 | Required. True if setting is a default control. |
| isSuperseded | [boolean](#214-primitive-datatypes) | 1..1 | Required. True if this setting is superseded by a lower priority setting. |
| fixedPF | [FixedPFType](#250-fixedpftype) | 1..1 | Required. FixedPF for AbsorbW or InjectW |

##### 2.50. FixedPFType

Class

FixedPFType is used by: Common:FixedPFGetType , SetDERControlRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| priority | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Priority of setting (0=highest) |
| displacement | [decimal](#214-primitive-datatypes) | 1..1 | Required. Power factor, cos(phi), as value between 0..1. |
| excitation | [boolean](#214-primitive-datatypes) | 1..1 | Required. True when absorbing reactive power (under- excited), false when injecting reactive power (over- excited). |
| startTime | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. Time when this setting becomes active |
| duration | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Duration in seconds that this setting is active. |

##### 2.51. FixedVarGetType

Class

FixedVarGetType is used by: ReportDERControlRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [identifierString[0..36]](#214-primitive-datatypes) | 1..1 | Required. Id of setting |
| isDefault | [boolean](#214-primitive-datatypes) | 1..1 | Required. True if setting is a default control. |
| isSuperseded | [boolean](#214-primitive-datatypes) | 1..1 | Required. True if this setting is superseded by a lower priority setting |
| fixedVar | [FixedVarType](#252-fixedvartype) | 1..1 | Required. Fixed Var setpoint |

##### 2.52. FixedVarType

Class

FixedVarType is used by: Common:FixedVarGetType , SetDERControlRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| priority | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Priority of setting (0=highest) |
| setpoint | [decimal](#214-primitive-datatypes) | 1..1 | Required. The value specifies a target var output interpreted as a signed percentage (-100 to 100). A negative value refers to charging, whereas a positive one refers to discharging. The value type is determined by the unit field. |
| unit | [DERUnitEnumType](#335-derunitenumtype) | 1..1 | Required. Unit of the setpoint. |
| startTime | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. Time when this setting becomes active. |
| duration | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Duration in seconds that this setting is active. |

##### 2.53. FreqDroopGetType

Class

FreqDroopGetType is used by: ReportDERControlRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [identifierString[0..36]](#214-primitive-datatypes) | 1..1 | Required. Id of setting |
| isDefault | [boolean](#214-primitive-datatypes) | 1..1 | Required. True if setting is a default control. |
| isSuperseded | [boolean](#214-primitive-datatypes) | 1..1 | Required. True if this setting is superseded by a higher priority setting (i.e. lower value of priority) |
| freqDroop | [FreqDroopType](#254-freqdrooptype) | 1..1 | Required. FreqDroop parameters |

##### 2.54. FreqDroopType

Class

FreqDroopType is used by: Common:FreqDroopGetType , SetDERControlRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| priority | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Priority of setting (0=highest) |
| overFreq | [decimal](#214-primitive-datatypes) | 1..1 | Required. Over-frequency start of droop |
| underFreq | [decimal](#214-primitive-datatypes) | 1..1 | Required. Under-frequency start of droop |
| overDroop | [decimal](#214-primitive-datatypes) | 1..1 | Required. Over-frequency droop per unit, oFDroop |
| underDroop | [decimal](#214-primitive-datatypes) | 1..1 | Required. Under-frequency droop per unit, uFDroop |
| responseTime | [decimal](#214-primitive-datatypes) | 1..1 | Required. Open loop response time in seconds |
| startTime | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. Time when this setting becomes active |
| duration | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Duration in seconds that this setting is active |

##### 2.55. GetVariableDataType

Class

Class to hold parameters for GetVariables request.

GetVariableDataType is used by: GetVariablesRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| attributeType | [AttributeEnumType](#32-attributeenumtype) | 0..1 | Optional. Attribute type for which value is requested. When absent, default Actual is assumed. |
| component | [ComponentType](#225-componenttype) | 1..1 | Required. Component for which the Variable is requested. |
| variable | [VariableType](#2119-variabletype) | 1..1 | Required. Variable for which the attribute value is requested. |

##### 2.56. GetVariableResultType

Class

Class to hold results of GetVariables request.

GetVariableResultType is used by: GetVariablesResponse

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| attributeStatus | [GetVariableStatusEnumType](#349-getvariablestatusenumtype) | 1..1 | Required. |
| attributeType | [AttributeEnumType](#32-attributeenumtype) | 0..1 | Optional. |
| attributeValue | [string[0..2500]](#214-primitive-datatypes) | 0..1 | Optional. Value of requested attribute type of component- variable. This field can only be empty when the given status is NOT accepted.<br><br>The Configuration Variable ReportingValueSize can be used to limit GetVariableResult.attributeValue, VariableAttribute.value and EventData.actualValue. The max size of these values will always remain equal. |
| component | [ComponentType](#225-componenttype) | 1..1 | Required. Component for which the Variable is requested. |
| variable | [VariableType](#2119-variabletype) | 1..1 | Required. Variable for which the attribute value is requested. |
| attributeStatusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed attribute status information. |

##### 2.57. GradientGetType

Class

GradientGetType is used by: ReportDERControlRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [identifierString[0..36]](#214-primitive-datatypes) | 1..1 | Required. Id of setting |
| gradient | [GradientType](#258-gradienttype) | 1..1 | Required. Gradient setting |

##### 2.58. GradientType

Class

GradientType is used by: Common:GradientGetType , SetDERControlRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| priority | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Id of setting |
| gradient | [decimal](#214-primitive-datatypes) | 1..1 | Required. Default ramp rate in seconds (0 if not applicable) |
| softGradient | [decimal](#214-primitive-datatypes) | 1..1 | Required. Soft-start ramp rate in seconds (0 if not applicable) |

> **Errata 2026-09, item 2.27: Page 653 - (2026-09) - Fixed descriptions of GradientType [1346]**
>
> The field priority had the wrong description. It has been changed to "Priority of the setting".
>
> The fields gradient and softGradient in GradientType match fields setGradW and setSoftGradW from IEEE 2030.5. These
> fields are supposed to contain a percentage of the set power of DER per second (%setWMax/s). If a DER’s power is set
> at 100 kW, then a value of 10 % means that the ramp rate (gradient) is 10 kW/s.
>
> gradient is the default gradient (ramp) for changing power levels, whereas softGradient is the gradient for a soft
> start when starting from 0 to energize the grid.
>
> GradientType
>
> | Field Name | Field Type | Card. | Description |
> | --- | --- | --- | --- |
> | priority | integer, 0 <= val | 1..1 | Required. ~~Id of setting~~ Priority of setting (0=highest) |
> | gradient | decimal | 1..1 | Required. ~~Default ramp rate in seconds~~ The default gradient (ramp) for changing power levels. The value is the percentage of the (new) power level per second.<br>For example, if power is set at 100 kW, then a value of 10 means 10%, thus the ramp rate (gradient) is 10 kW/s. (Range 0 - 100, 0 if not applicable). |
> | softGradient | decimal | 1..1 | Required. ~~Soft-start ramp rate in seconds~~ Similar to gradient . This is a soft-start ramp rate when starting from zero to energize the grid. (Range 0 - 100, 0 if not applicable). |

##### 2.59. HysteresisType

Class

HysteresisType is used by: Common:DERCurveType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| hysteresisHigh | [decimal](#214-primitive-datatypes) | 0..1 | Optional. High value for return to normal operation after a grid event, in absolute value. This value adopts the same unit as defined by yUnit |
| hysteresisLow | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Low value for return to normal operation after a grid event, in absolute value. This value adopts the same unit as defined by yUnit |
| hysteresisDelay | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Delay in seconds, once grid parameter within HysteresisLow and HysteresisHigh, for the EV to return to normal operation after a grid event. |
| hysteresisGradient | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Set default rate of change (ramp rate %/s) for the EV to return to normal operation after a grid event |

##### 2.60. IdTokenInfoType

Class

Contains status information about an identifier. It is advised to not stop charging for a token that expires during
charging, as ExpiryDate is only used for caching purposes. If ExpiryDate is not given, the status has no end date.

IdTokenInfoType is used by: Common:AuthorizationData , AuthorizeResponse , TransactionEventResponse

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| status | [AuthorizationStatusEnumType](#33-authorizationstatusenumtype) | 1..1 | Required. Current status of the ID Token. |
| cacheExpiryDateTime | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. Date and Time after which the token must be considered invalid. |
| chargingPriority | [integer](#214-primitive-datatypes) | 0..1 | Optional. Priority from a business point of view. Default priority is 0, The range is from -9 to 9. Higher values indicate a higher priority. The chargingPriority in TransactionEventResponse overrules this one. |
| language1 | [string[0..8]](#214-primitive-datatypes) | 0..1 | Optional. Preferred user interface language of identifier user. Contains a language code as defined in [RFC5646]. |
| language2 | [string[0..8]](#214-primitive-datatypes) | 0..1 | Optional. Second preferred user interface language of identifier user. Don’t use when language1 is omitted, has to be different from language1. Contains a language code as defined in [RFC5646]. |
| evseId | [integer, 0 <= val](#214-primitive-datatypes) | 0..* | Optional. Only used when the IdToken is only valid for one or more specific EVSEs, not for the entire Charging Station. |
| groupIdToken | [IdTokenType](#261-idtokentype) | 0..1 | Optional. This contains the group identifier. |
| personalMessage | [MessageContentType](#266-messagecontenttype) | 0..1 | Optional. Personal message that can be shown to the EV Driver and can be used for tariff information, user greetings etc. |

##### 2.61. IdTokenType

Class

Contains a case insensitive identifier to use for the authorization and the type of authorization to support multiple
forms of identifiers.

IdTokenType is used by: Common:AuthorizationData , Common:IdTokenInfoType , RequestStartTransactionRequest ,
AuthorizeRequest , TransactionEventRequest , ReserveNowRequest , CustomerInformationRequest , BatterySwapRequest ,
RequestBatterySwapRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| idToken | [identifierString[0..255]](#214-primitive-datatypes) | 1..1 | Required. (2.1) IdToken is case insensitive. Might hold the hidden id of an RFID tag, but can for example also contain a UUID. |
| type | [string[0..20]](#214-primitive-datatypes) | 1..1 | Required. (2.1) Enumeration of possible idToken types. Values defined in Appendix as IdTokenEnumStringType. |
| additionalInfo | [AdditionalInfoType](#23-additionalinfotype) | 0..* | Optional. AdditionalInfo can be used to send extra information which can be validated by the CSMS in addition to the regular authorization with IdToken. AdditionalInfo contains one or more custom types, which need to be agreed upon by all parties involved. When AdditionalInfo is NOT implemented or a not supported AdditionalInfo.type is used, the CSMS/Charging Station MAY ignore the AdditionalInfo. |

##### 2.62. LimitAtSoCType

Class

LimitAtSoCType is used by: Common:ChargingScheduleType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| soc | [integer, 0 <= val <= 100](#214-primitive-datatypes) | 1..1 | Required. The SoC value beyond which the charging rate limit should be applied. |
| limit | [decimal](#214-primitive-datatypes) | 1..1 | Required. Charging rate limit beyond the SoC value. The unit is defined by chargingSchedule.chargingRateUnit. |

##### 2.63. LimitMaxDischargeGetType

Class

LimitMaxDischargeGetType is used by: ReportDERControlRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [identifierString[0..36]](#214-primitive-datatypes) | 1..1 | Required. Id of setting |
| isDefault | [boolean](#214-primitive-datatypes) | 1..1 | Required. True if setting is a default control. |
| isSuperseded | [boolean](#214-primitive-datatypes) | 1..1 | Required. True if this setting is superseded by a higher priority setting (i.e. lower value of priority) |
| limitMaxDischarge | [LimitMaxDischargeType](#264-limitmaxdischargetype) | 1..1 | Required. Maximum discharge power as percentage or rated capability |

##### 2.64. LimitMaxDischargeType

Class

LimitMaxDischargeType is used by: Common:LimitMaxDischargeGetType , SetDERControlRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| priority | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Priority of setting (0=highest) |
| pctMaxDischargePower | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Only for PowerMonitoring.<br>The value specifies a percentage (0 to 100) of the rated maximum discharge power of EV. The PowerMonitoring curve becomes active when power exceeds this percentage. |
| startTime | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. Time when this setting becomes active |
| duration | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Duration in seconds that this setting is active |
| powerMonitoringMustTrip | [DERCurveType](#237-dercurvetype) | 0..1 | Optional. The curve is an interpolation of data points where the x-axis values are time in seconds and the y-axis values refer to the percentage value of the rated EVMaximumDischargePower, reported in the ChargeParameterDiscoveryRequest message. The value lies between 0 and 100. The curve is activated when the power value measured via the ExternalMeter value reported in the ChargeLoopRes is higher than the pctMaxDischargePower defined above. If the power does not stay within the defined curve for the respective time period, the EV must trip. |

> **Errata 2026-09, item 2.28: Page 655 - (2026-06) - LimitMaxDischargeType pctMaxDischargePower should be required
> [1270]**
>
> The field pctMaxDischargePower is marked as optional in LimitMaxDischargeType, but that is not correct. It should be
> treated as a required field and it is not only for use in combination with a powerMonitoringMustTrip field.
>
> Update field description
>
> LimitMaxDischargeType
>
> | Field Name | Field Type | Card. | Description |
> | --- | --- | --- | --- |
> | priority | integer, 0 <= val | 1..1 | Required. Priority of setting (0=highest) |
> | pctMaxDischargePower | decimal | 0..1 | ~~Optional. Only for PowerMonitoring.~~<br>Should be treated as required. The value specifies a percentage (0 to 100) of the rated maximum discharge power of EV.<br>If present, the PowerMonitoring MonitoringMustTrip curve becomes active when power exceeds this percentage. |
> | startTime | dateTime | 0..1 | Optional. Time when this setting becomes active |
> | duration | decimal | 0..1 | Optional. Duration in seconds that this setting is active |
> | powerMonitoringMustTrip | DERCurveType | 0..1 | Optional. The curve is an interpolation of data points where the x-axis values are time in seconds and the y-axis values refer to the percentage value of the rated EVMaximumDischargePower, reported in the ChargeParameterDiscoveryRequest message. The value lies between 0 and 100. The curve is activated when the power value measured via the ExternalMeter value reported in the ChargeLoopRes is higher than the pctMaxDischargePower defined above. If the power does not stay within the defined curve for the respective time period, the EV must trip. |

##### 2.65. LogParametersType

Class

Generic class for the configuration of logging entries.

LogParametersType is used by: GetLogRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| remoteLocation | [string[0..2000]](#214-primitive-datatypes) | 1..1 | Required. The URL of the location at the remote system where the log should be stored. |
| oldestTimestamp | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. This contains the date and time of the oldest logging information to include in the diagnostics. |
| latestTimestamp | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. This contains the date and time of the latest logging information to include in the diagnostics. |

##### 2.66. MessageContentType

Class

Contains message details, for a message to be displayed on a Charging Station.

MessageContentType is used by: Common:IdTokenInfoType , Common:MessageInfoType , Common:TariffType ,
TransactionEventResponse

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| format | [MessageFormatEnumType](#360-messageformatenumtype) | 1..1 | Required. Format of the message. |
| language | [string[0..8]](#214-primitive-datatypes) | 0..1 | Optional. Message language identifier. Contains a language code as defined in [RFC5646]. |
| content | [string[0..1024]](#214-primitive-datatypes) | 1..1 | Required. (2.1) Required. Message contents.<br>Maximum length supported by Charging Station is given in<br>OCPPCommCtrlr.FieldLength["MessageContentType.cont ent"]. Maximum length defaults to 1024. |

##### 2.67. MessageInfoType

Class

Contains message details, for a message to be displayed on a Charging Station.

MessageInfoType is used by: SetDisplayMessageRequest , NotifyDisplayMessagesRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Unique id within an exchange context. It is defined within the OCPP context as a positive Integer value (greater or equal to zero). |
| priority | [MessagePriorityEnumType](#361-messagepriorityenumtype) | 1..1 | Required. With what priority should this message be shown |
| state | [MessageStateEnumType](#362-messagestateenumtype) | 0..1 | Optional. During what state should this message be shown. When omitted this message should be shown in any state of the Charging Station. |
| startDateTime | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. From what date-time should this message be shown. If omitted: directly. |
| endDateTime | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. Until what date-time should this message be shown, after this date/time this message SHALL be removed. |
| transactionId | [identifierString[0..36]](#214-primitive-datatypes) | 0..1 | Optional. During which transaction shall this message be shown. Message SHALL be removed by the Charging Station after transaction has ended. |
| message | [MessageContentType](#266-messagecontenttype) | 1..1 | Required. Contains message details for the message to be displayed on a Charging Station. |
| display | [ComponentType](#225-componenttype) | 0..1 | Optional. When a Charging Station has multiple Displays, this field can be used to define to which Display this message belongs. |
| messageExtra | [MessageContentType](#266-messagecontenttype) | 0..4 | Optional. (2.1) Contains message details for extra languages to be displayed on a Charging Station. |

##### 2.68. MeterValueType

Class

Collection of one or more sampled values in MeterValuesRequest and TransactionEvent. All sampled values in a MeterValue
are sampled at the same point in time.

MeterValueType is used by: MeterValuesRequest , TransactionEventRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| timestamp | [dateTime](#214-primitive-datatypes) | 1..1 | Required. Timestamp for measured value(s). |
| sampledValue | [SampledValueType](#287-sampledvaluetype) | 1..* | Required. One or more measured values |

##### 2.69. ModemType

Class

Defines parameters required for initiating and maintaining wireless communication with other devices.

ModemType is used by: BootNotificationRequest.ChargingStationType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| iccid | [identifierString[0..20]](#214-primitive-datatypes) | 0..1 | Optional. This contains the ICCID of the modem’s SIM card. |
| imsi | [identifierString[0..20]](#214-primitive-datatypes) | 0..1 | Optional. This contains the IMSI of the modem’s SIM card. |

##### 2.70. MonitoringDataType

Class

Class to hold parameters of SetVariableMonitoring request.

MonitoringDataType is used by: NotifyMonitoringReportRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| component | [ComponentType](#225-componenttype) | 1..1 | Required. Component for which monitoring report was requested. |
| variable | [VariableType](#2119-variabletype) | 1..1 | Required. Variable for which monitoring report was requested. |
| variableMonitoring | [VariableMonitoringType](#2118-variablemonitoringtype) | 1..* | Required. List of monitors for this Component-Variable pair. |

##### 2.71. NetworkConnectionProfileType

Class

The NetworkConnectionProfile defines the functional and technical parameters of a communication link.

NetworkConnectionProfileType is used by: SetNetworkProfileRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| ocppVersion | [OCPPVersionEnumType](#373-ocppversionenumtype) | 0..1 | Optional. (2.1) This field is ignored, since the OCPP version to use is determined during the websocket handshake. The field is only kept for backwards compatibility with the OCPP 2.0.1 JSON schema. |
| ocppInterface | [OCPPInterfaceEnumType](#371-ocppinterfaceenumtype) | 1..1 | Required. Applicable Network Interface. Charging Station is allowed to use a different network interface to connect if the given one does not work. |
| ocppTransport | [OCPPTransportEnumType](#372-ocpptransportenumtype) | 1..1 | Required. Defines the transport protocol (e.g. SOAP or JSON). Note: SOAP is not supported in OCPP 2.x, but is supported by earlier versions of OCPP. |
| messageTimeout | [integer](#214-primitive-datatypes) | 1..1 | Required. Duration in seconds before a message send by the Charging Station via this network connection times- out. The best setting depends on the underlying network and response times of the CSMS. If you are looking for a some guideline: use 30 seconds as a starting point. |
| ocppCsmsUrl | [string[0..2000]](#214-primitive-datatypes) | 1..1 | Required. URL of the CSMS(s) that this Charging Station communicates with, without the Charging Station identity part.<br>The SecurityCtrlr.Identity field is appended to ocppCsmsUrl to provide the full websocket URL. |
| securityProfile | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. This field specifies the security profile used when connecting to the CSMS with this NetworkConnectionProfile. |
| identity | [string[0..48]](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Charging Station identity to be used as the basic authentication username. |
| basicAuthPassword | [string[0..64]](#214-primitive-datatypes) | 0..1 | Optional. (2.1) BasicAuthPassword to use for security profile 1 or 2. |
| vpn | [VPNType](#2121-vpntype) | 0..1 | Optional. Settings to be used to set up the VPN connection |
| apn | [APNType](#26-apntype) | 0..1 | Optional. Collection of configuration data needed to make a data-connection over a cellular network. |

##### 2.72. OCSPRequestDataType

Class

Information about a certificate for an OCSP check.

OCSPRequestDataType is used by: AuthorizeRequest , GetCertificateStatusRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| hashAlgorithm | [HashAlgorithmEnumType](#351-hashalgorithmenumtype) | 1..1 | Required. Used algorithms for the hashes provided. |
| issuerNameHash | [identifierString[0..128]](#214-primitive-datatypes) | 1..1 | Required. The hash of the issuer’s distinguished name (DN), that must be calculated over the DER encoding of the issuer’s name field in the certificate being checked. |
| issuerKeyHash | [string[0..128]](#214-primitive-datatypes) | 1..1 | Required. The hash of the DER encoded public key: the value (excluding tag and length) of the subject public key field in the issuer’s certificate. |
| serialNumber | [identifierString[0..40]](#214-primitive-datatypes) | 1..1 | Required. The string representation of the hexadecimal value of the serial number without the prefix "0x" and without leading zeroes. |
| responderURL | [string[0..2000]](#214-primitive-datatypes) | 1..1 | Required. This contains the responder URL (Case insensitive). |

##### 2.73. OverstayRuleListType

Class

Part of ISO 15118-20 price schedule.

OverstayRuleListType is used by: Common:AbsolutePriceScheduleType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| overstayTimeThreshold | [integer](#214-primitive-datatypes) | 0..1 | Optional. Time till overstay is applied in seconds. |
| overstayPowerThreshold | [RationalNumberType](#281-rationalnumbertype) | 0..1 | Optional. Power threshold in W at which the overstay applies. |
| overstayRule | [OverstayRuleType](#274-overstayruletype) | 1..5 | Required. Overstay rules that will be applied. |

##### 2.74. OverstayRuleType

Class

Part of ISO 15118-20 price schedule.

OverstayRuleType is used by: Common:OverstayRuleListType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| overstayRuleDescription | [string[0..32]](#214-primitive-datatypes) | 0..1 | Optional. Human readable string to identify the overstay rule. |
| startTime | [integer](#214-primitive-datatypes) | 1..1 | Required. Time in seconds after trigger of the parent Overstay Rules for this particular fee to apply. |
| overstayFeePeriod | [integer](#214-primitive-datatypes) | 1..1 | Required. Time till overstay will be reapplied |
| overstayFee | [RationalNumberType](#281-rationalnumbertype) | 1..1 | Required. Fee that applies to this overstay. |

##### 2.75. PeriodicEventStreamParamsType

Class

PeriodicEventStreamParamsType is used by: Common:ConstantStreamDataType , AdjustPeriodicEventStreamRequest ,
SetVariableMonitoringRequest.SetMonitoringDataType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| interval | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. Time in seconds after which stream data is sent. |
| values | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. Number of items to be sent together in stream. |

##### 2.76. PriceLevelScheduleEntryType

Class

Part of ISO 15118-20 price schedule.

PriceLevelScheduleEntryType is used by: Common:PriceLevelScheduleType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| duration | [integer](#214-primitive-datatypes) | 1..1 | Required. The amount of seconds that define the duration of this given PriceLevelScheduleEntry. |
| priceLevel | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Defines the price level of this PriceLevelScheduleEntry (referring to NumberOfPriceLevels). Small values for the PriceLevel represent a cheaper PriceLevelScheduleEntry. Large values for the PriceLevel represent a more expensive PriceLevelScheduleEntry. |

##### 2.77. PriceLevelScheduleType

Class

The PriceLevelScheduleType is modeled after the same type that is defined in ISO 15118-20, such that if it is supplied
by an EMSP as a signed EXI message, the conversion from EXI to JSON (in OCPP) and back to EXI (for ISO 15118-20) does
not change the digest and therefore does not invalidate the signature.

PriceLevelScheduleType is used by: Common:ChargingScheduleType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| timeAnchor | [dateTime](#214-primitive-datatypes) | 1..1 | Required. Starting point of this price schedule. |
| priceScheduleId | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Unique ID of this price schedule. |
| priceScheduleDescription | [string[0..32]](#214-primitive-datatypes) | 0..1 | Optional. Description of the price schedule. |
| numberOfPriceLevels | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Defines the overall number of distinct price level elements used across all PriceLevelSchedules. |
| priceLevelScheduleEntries | [PriceLevelScheduleEntryType](#276-pricelevelscheduleentrytype) | 1..100 | Required. List of entries of the schedule. |

##### 2.78. PriceRuleStackType

Class

Part of ISO 15118-20 price schedule.

PriceRuleStackType is used by: Common:AbsolutePriceScheduleType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| duration | [integer](#214-primitive-datatypes) | 1..1 | Required. Duration of the stack of price rules. he amount of seconds that define the duration of the given PriceRule(s). |
| priceRule | [PriceRuleType](#279-priceruletype) | 1..8 | Required. Contains the price rules. |

##### 2.79. PriceRuleType

Class

Part of ISO 15118-20 price schedule.

PriceRuleType is used by: Common:PriceRuleStackType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| parkingFeePeriod | [integer](#214-primitive-datatypes) | 0..1 | Optional. The duration of the parking fee period (in seconds). When the time enters into a ParkingFeePeriod, the ParkingFee will apply to the session. . |
| carbonDioxideEmission | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. Number of grams of CO2 per kWh. |
| renewableGenerationPercentage | [integer, 0 <= val <= 100](#214-primitive-datatypes) | 0..1 | Optional. Percentage of the power that is created by renewable resources. |
| energyFee | [RationalNumberType](#281-rationalnumbertype) | 1..1 | Required. Cost per kWh. Use zero for free energy. |
| parkingFee | [RationalNumberType](#281-rationalnumbertype) | 0..1 | Optional. Optional. Cost of parking. Mandatory whenever a parking fee applies. |
| powerRangeStart | [RationalNumberType](#281-rationalnumbertype) | 1..1 | Required. For values 0 and above, this is the power level above which this price rule applies. If there is another PriceRule with a higher value, and the current power is above that value, then that other PriceRule applies.For negative values, this is the power level below which this price rule applies. If there is another PriceRule with a lower value, and the current power is below that value, then that other PriceRule applies. |

##### 2.80. PriceType

Class

Price with and without tax. At least one of exclTax, inclTax must be present.

PriceType is used by: Common:TariffType , Common:TotalCostType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| exclTax | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Price/cost excluding tax. Can be absent if inclTax is present. |
| inclTax | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Price/cost including tax. Can be absent if exclTax is present. |
| taxRates | [TaxRateType](#2105-taxratetype) | 0..5 | Optional. Tax percentages that were used to calculate inclTax from exclTax (for displaying/printing on invoices). |

##### 2.81. RationalNumberType

Class

Part of ISO 15118-20 price schedule.

RationalNumberType is used by: Common:AbsolutePriceScheduleType , Common:AdditionalSelectedServicesType ,
Common:OverstayRuleListType , Common:OverstayRuleType , Common:PriceRuleType , Common:TaxRuleType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| exponent | [integer](#214-primitive-datatypes) | 1..1 | Required. The exponent to base 10 (dec) |
| value | [integer](#214-primitive-datatypes) | 1..1 | Required. Value which shall be multiplied. |

##### 2.82. ReactivePowerParamsType

Class

ReactivePowerParamsType is used by: Common:DERCurveType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| vRef | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Only for VoltVar curve: The nominal ac voltage (rms) adjustment to the voltage curve points for Volt-Var curves (percentage). |
| autonomousVRefEnable | [boolean](#214-primitive-datatypes) | 0..1 | Optional. Only for VoltVar: Enable/disable autonomous VRef adjustment |
| autonomousVRefTimeConstant | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Only for VoltVar: Adjustment range for VRef time constant |

##### 2.83. RelativeTimeIntervalType

Class

RelativeTimeIntervalType is used by: Common:SalesTariffEntryType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| start | [integer](#214-primitive-datatypes) | 1..1 | Required. Start of the interval, in seconds from NOW. |
| duration | [integer](#214-primitive-datatypes) | 0..1 | Optional. Duration of the interval, in seconds. |

##### 2.84. ReportDataType

Class

Class to report components, variables and variable attributes and characteristics.

ReportDataType is used by: NotifyReportRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| component | [ComponentType](#225-componenttype) | 1..1 | Required. Component for which a report of Variable is requested. |
| variable | [VariableType](#2119-variabletype) | 1..1 | Required. Variable for which report is requested. |
| variableAttribute | [VariableAttributeType](#2116-variableattributetype) | 1..4 | Required. Attribute data of a variable. |
| variableCharacteristics | [VariableCharacteristicsType](#2117-variablecharacteristicstype) | 0..1 | Optional. Fixed read-only parameters of a variable. |

##### 2.85. SalesTariffEntryType

Class

SalesTariffEntryType is used by: Common:SalesTariffType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| ePriceLevel | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. Defines the price level of this SalesTariffEntry (referring to NumEPriceLevels). Small values for the EPriceLevel represent a cheaper TariffEntry. Large values for the EPriceLevel represent a more expensive TariffEntry. |
| relativeTimeInterval | [RelativeTimeIntervalType](#283-relativetimeintervaltype) | 1..1 | Required. Defines the time interval the SalesTariffEntry is valid for, based upon relative times. |
| consumptionCost | [ConsumptionCostType](#229-consumptioncosttype) | 0..3 | Optional. Defines additional means for further relative price information and/or alternative costs. |

##### 2.86. SalesTariffType

Class

A SalesTariff provided by a Mobility Operator (EMSP) . NOTE: This dataType is based on dataTypes from ISO 15118-2.

SalesTariffType is used by: Common:ChargingScheduleType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. SalesTariff identifier used to identify one sales tariff. An SAID remains a unique identifier for one schedule throughout a charging session. |
| salesTariffDescription | [string[0..32]](#214-primitive-datatypes) | 0..1 | Optional. A human readable title/short description of the sales tariff e.g. for HMI display purposes. |
| numEPriceLevels | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. Defines the overall number of distinct price levels used across all provided SalesTariff elements. |
| salesTariffEntry | [SalesTariffEntryType](#285-salestariffentrytype) | 1..1024 | Required. Encapsulating element describing all relevant details for one time interval of the SalesTariff. The number of SalesTariffEntry elements is limited by the parameter maxScheduleTuples. |

##### 2.87. SampledValueType

Class

Single sampled value in MeterValues. Each value can be accompanied by optional fields.

To save on mobile data usage, default values of all of the optional fields are such that. The value without any
additional fields will be interpreted, as a register reading of active import energy in Wh (Watt-hour) units.

SampledValueType is used by: Common:MeterValueType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| value | [decimal](#214-primitive-datatypes) | 1..1 | Required. Indicates the measured value. |
| measurand | [MeasurandEnumType](#359-measurandenumtype) | 0..1 | Optional. Type of measurement. Default = "Energy.Active.Import.Register" |
| context | [ReadingContextEnumType](#382-readingcontextenumtype) | 0..1 | Optional. Type of detail value: start, end or sample. Default = "Sample.Periodic" |
| phase | [PhaseEnumType](#377-phaseenumtype) | 0..1 | Optional. Indicates how the measured value is to be interpreted. For instance between L1 and neutral (L1-N) Please note that not all values of phase are applicable to all Measurands. When phase is absent, the measured value is interpreted as an overall value. |
| location | [LocationEnumType](#356-locationenumtype) | 0..1 | Optional. Indicates where the measured value has been sampled. Default = "Outlet" |
| signedMeterValue | [SignedMeterValueType](#292-signedmetervaluetype) | 0..1 | Optional. Contains the MeterValueSignature with sign/encoding method information. |
| unitOfMeasure | [UnitOfMeasureType](#2112-unitofmeasuretype) | 0..1 | Optional. Represents a UnitOfMeasure including a multiplier |

##### 2.88. SetMonitoringDataType

Class

Class to hold parameters of SetVariableMonitoring request.

SetMonitoringDataType is used by: SetVariableMonitoringRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. An id SHALL only be given to replace an existing monitor. The Charging Station handles the generation of id’s for new monitors. |
| transaction | [boolean](#214-primitive-datatypes) | 0..1 | Optional. Monitor only active when a transaction is ongoing on a component relevant to this transaction. Default = false. |
| value | [decimal](#214-primitive-datatypes) | 1..1 | Required. Value for threshold or delta monitoring. For Periodic or PeriodicClockAligned this is the interval in seconds. |
| type | [MonitorEnumType](#365-monitorenumtype) | 1..1 | Required. The type of this monitor, e.g. a threshold, delta or periodic monitor. |
| severity | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. The severity that will be assigned to an event that is triggered by this monitor. The severity range is 0-9, with 0 as the highest and 9 as the lowest severity level.<br><br>The severity levels have the following meaning:<br>0-Danger<br>Indicates lives are potentially in danger. Urgent attention is needed and action should be taken immediately. 1-Hardware Failure<br>Indicates that the Charging Station is unable to continue regular operations due to Hardware issues. Action is required.<br>2-System Failure<br>Indicates that the Charging Station is unable to continue regular operations due to software or minor hardware issues. Action is required.<br>3-Critical<br>Indicates a critical error. Action is required.<br>4-Error<br>Indicates a non-urgent error. Action is required. 5-Alert<br>Indicates an alert event. Default severity for any type of monitoring event.<br>6-Warning<br>Indicates a warning event. Action may be required. 7-Notice<br>Indicates an unusual event. No immediate action is required.<br>8-Informational<br>Indicates a regular operational event. May be used for reporting, measuring throughput, etc. No action is required.<br>9-Debug<br>Indicates information useful to developers for debugging, not useful during operations. |
| component | [ComponentType](#225-componenttype) | 1..1 | Required. Component for which monitor is set. |
| variable | [VariableType](#2119-variabletype) | 1..1 | Required. Variable for which monitor is set. |
| periodicEventStream | [PeriodicEventStreamParamsType](#275-periodiceventstreamparamstype) | 0..1 | Optional. (2.1) Optional. When present, events from a monitor will be sent via a periodic event stream. Used for monitors of type Periodic, PeriodicClockAligned or Delta. |

##### 2.89. SetMonitoringResultType

Class

Class to hold result of SetVariableMonitoring request.

SetMonitoringResultType is used by: SetVariableMonitoringResponse

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. Id given to the VariableMonitor by the Charging Station. The Id is only returned when status is accepted. Installed VariableMonitors should have unique id’s but the id’s of removed Installed monitors should have unique id’s but the id’s of removed monitors MAY be reused. |
| status | [SetMonitoringStatusEnumType](#393-setmonitoringstatusenumtype) | 1..1 | Required. Status is OK if a value could be returned. Otherwise this will indicate the reason why a value could not be returned. |
| type | [MonitorEnumType](#365-monitorenumtype) | 1..1 | Required. The type of this monitor, e.g. a threshold, delta or periodic monitor. |
| severity | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. The severity that will be assigned to an event that is triggered by this monitor. The severity range is 0-9, with 0 as the highest and 9 as the lowest severity level.<br><br>The severity levels have the following meaning:<br>0-Danger<br>Indicates lives are potentially in danger. Urgent attention is needed and action should be taken immediately. 1-Hardware Failure<br>Indicates that the Charging Station is unable to continue regular operations due to Hardware issues. Action is required.<br>2-System Failure<br>Indicates that the Charging Station is unable to continue regular operations due to software or minor hardware issues. Action is required.<br>3-Critical<br>Indicates a critical error. Action is required.<br>4-Error<br>Indicates a non-urgent error. Action is required. 5-Alert<br>Indicates an alert event. Default severity for any type of monitoring event.<br>6-Warning<br>Indicates a warning event. Action may be required. 7-Notice<br>Indicates an unusual event. No immediate action is required.<br>8-Informational<br>Indicates a regular operational event. May be used for reporting, measuring throughput, etc. No action is required.<br>9-Debug<br>Indicates information useful to developers for debugging, not useful during operations. |
| component | [ComponentType](#225-componenttype) | 1..1 | Required. Component for which status is returned. |
| variable | [VariableType](#2119-variabletype) | 1..1 | Required. Variable for which status is returned. |
| statusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed status information. |

##### 2.90. SetVariableDataType

Class

SetVariableDataType is used by: SetVariablesRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| attributeType | [AttributeEnumType](#32-attributeenumtype) | 0..1 | Optional. Type of attribute: Actual, Target, MinSet, MaxSet. Default is Actual when omitted. |
| attributeValue | [string[0..2500]](#214-primitive-datatypes) | 1..1 | Required. Value to be assigned to attribute of variable. This value is allowed to be an empty string ("").<br><br>The Configuration Variable ConfigurationValueSize can be used to limit SetVariableData.attributeValue and VariableCharacteristics.valuesList. The max size of these values will always remain equal. |
| component | [ComponentType](#225-componenttype) | 1..1 | Required. The component for which the variable data is set. |
| variable | [VariableType](#2119-variabletype) | 1..1 | Required. Specifies the that needs to be set. |

##### 2.91. SetVariableResultType

Class

SetVariableResultType is used by: SetVariablesResponse

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| attributeType | [AttributeEnumType](#32-attributeenumtype) | 0..1 | Optional. Type of attribute: Actual, Target, MinSet, MaxSet. Default is Actual when omitted. |
| attributeStatus | [SetVariableStatusEnumType](#395-setvariablestatusenumtype) | 1..1 | Required. Result status of setting the variable. |
| component | [ComponentType](#225-componenttype) | 1..1 | Required. The component for which result is returned. |
| variable | [VariableType](#2119-variabletype) | 1..1 | Required. The variable for which the result is returned. |
| attributeStatusInfo | [StatusInfoType](#293-statusinfotype) | 0..1 | Optional. Detailed attribute status information. |

##### 2.92. SignedMeterValueType

Class

Represent a signed version of the meter value.

SignedMeterValueType is used by: Common:SampledValueType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| signedMeterData | [string[0..32768]](#214-primitive-datatypes) | 1..1 | Required. Base64 encoded, contains the signed data from the meter in the format specified in encodingMethod, which might contain more then just the meter value. It can contain information like timestamps, reference to a customer etc. |
| signingMethod | [string[0..50]](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Method used to create the digital signature. Optional, if already included in signedMeterData. Standard values for this are defined in Appendix as SigningMethodEnumStringType. |
| encodingMethod | [string[0..50]](#214-primitive-datatypes) | 1..1 | Required. Format used by the energy meter to encode the meter data. For example: OCMF or EDL. |
| publicKey | [string[0..2500]](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Base64 encoded, sending depends on configuration variable PublicKeyWithSignedMeterValue. |

##### 2.93. StatusInfoType

Class

Element providing more information about the status.

StatusInfoType is used by: Common:ClearTariffsResultType , BootNotificationResponse , CancelReservationResponse ,
TriggerMessageResponse , ChangeTransactionTariffResponse , GetTariffsResponse , OpenPeriodicEventStreamResponse ,
AdjustPeriodicEventStreamResponse , SetDERControlResponse , GetDERControlResponse , UnlockConnectorResponse ,
ClearDERControlResponse , UpdateFirmwareResponse , ClearDisplayMessageResponse , LogStatusNotificationRequest ,
Get15118EVCertificateResponse , GetCompositeScheduleResponse , ChangeAvailabilityResponse , GetLogResponse ,
ClearChargingProfileResponse , NotifyEVChargingNeedsResponse , ClearCacheResponse , NotifyEVChargingScheduleResponse ,
RequestStartTransactionResponse , RequestStopTransactionResponse , SetChargingProfileResponse ,
SetDisplayMessageResponse , SetNetworkProfileResponse , SignCertificateResponse , DataTransferResponse ,
FirmwareStatusNotificationRequest , CertificateSignedResponse , DeleteCertificateResponse , GetChargingProfilesResponse
, GetInstalledCertificateIdsResponse , InstallCertificateResponse ,
ClearVariableMonitoringResponse.ClearMonitoringResultType , GetBaseReportResponse , GetMonitoringReportResponse ,
GetReportResponse , GetVariablesResponse.GetVariableResultType , ReserveNowResponse , SetMonitoringBaseResponse ,
SetMonitoringLevelResponse , SetVariableMonitoringResponse.SetMonitoringResultType ,
SetVariablesResponse.SetVariableResultType , PublishFirmwareResponse , PublishFirmwareStatusNotificationRequest ,
GetCertificateStatusResponse , ResetResponse , GetDisplayMessagesResponse , CustomerInformationResponse ,
NotifyAllowedEnergyTransferResponse , UsePriorityChargingResponse , PullDynamicScheduleUpdateResponse ,
UpdateDynamicScheduleResponse , SendLocalListResponse , AFRRSignalResponse , RequestBatterySwapResponse ,
VatNumberValidationResponse , SetDefaultTariffResponse

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| reasonCode | [string[0..20]](#214-primitive-datatypes) | 1..1 | Required. A predefined code for the reason why the status is returned in this response. The string is case- insensitive. |
| additionalInfo | [string[0..1024]](#214-primitive-datatypes) | 0..1 | Optional. Additional text to provide detailed information. |

##### 2.94. StreamDataElementType

Class

StreamDataElementType is used by: NotifyPeriodicEventStream

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| t | [decimal](#214-primitive-datatypes) | 1..1 | Required. Offset relative to basetime of this message. basetime + t is timestamp of recorded value. |
| v | [string[0..2500]](#214-primitive-datatypes) | 1..1 | Required. |

> **Errata 2026-09, item 2.29: Page 666 - (2026-02) - Updated description of StreamDataElementType [1160]**
>
> Added the unit (seconds) to description of t.
>
> StreamDataElementType
>
> | Field Name | Field Type | Card. | Description |
> | --- | --- | --- | --- |
> | t | decimal | 1..1 | Required. Offset in seconds relative to basetime of this message. basetime + t is timestamp of recorded value. |
> | v | string[0..2500] | 1..1 | Required. |

##### 2.95. TariffAssignmentType

Class

Shows assignment of tariffs to EVSE or IdToken.

TariffAssignmentType is used by: GetTariffsResponse

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| tariffId | [string[0..60]](#214-primitive-datatypes) | 1..1 | Required. Tariff id. |
| tariffKind | [TariffKindEnumType](#3100-tariffkindenumtype) | 1..1 | Required. Kind of tariff (driver/default) |
| validFrom | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. Date/time when this tariff become active. |
| evseIds | [integer, 0 <= val](#214-primitive-datatypes) | 0..* | Optional. |
| idTokens | [identifierString[0..255]](#214-primitive-datatypes) | 0..* | Optional. IdTokens related to tariff |

##### 2.96. TariffConditionsFixedType

Class

These conditions describe if a FixedPrice applies at start of the transaction.

When more than one restriction is set, they are to be treated as a logical AND. All need to be valid before this price
is active.

> **NOTE**: startTimeOfDay and endTimeOfDay are in local time, because it is the time in the tariff as it is shown to
> the EV driver at the Charging Station. A Charging Station will convert this to the internal time zone that it uses
> (which is recommended to be UTC, see section Generic chapter 3.1) when performing cost calculation.

TariffConditionsFixedType is used by: Common:TariffFixedPriceType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| startTimeOfDay | [string](#214-primitive-datatypes) | 0..1 | Optional. Start time of day in local time.<br>Format as per RFC 3339: time-hour ":" time-minute Must be in 24h format with leading zeros. Hour/Minute separator: ":" Regex: (\[0-1\]\[0-9\]\|2[0-3]):\[0-5\]\[0-9\] |
| endTimeOfDay | [string](#214-primitive-datatypes) | 0..1 | Optional. End time of day in local time. Same syntax as startTimeOfDay.<br>If end time < start time then the period wraps around to the next day.<br>To stop at end of the day use: 00:00. |
| dayOfWeek | [DayOfWeekEnumType](#331-dayofweekenumtype) | 0..7 | Optional. Day(s) of the week this is tariff applies. |
| validFromDate | [string](#214-primitive-datatypes) | 0..1 | Optional. Start date in local time, for example: 2015-12- 24. Valid from this day (inclusive).<br>Format as per RFC 3339: full-date<br><br>Regex: (\[12\]\[0-9\]{3})-(0[1-9]\|1[0-2])-(0[1-9]\|\[12\]\[0-9\]\|3[01]) |
| validToDate | [string](#214-primitive-datatypes) | 0..1 | Optional. End date in local time, for example: 2015-12-27. Valid until this day (exclusive). Same syntax as validFromDate. |
| evseKind | [EvseKindEnumType](#340-evsekindenumtype) | 0..1 | Optional. Type of EVSE (AC, DC) this tariff applies to. |
| paymentBrand | [string[0..20]](#214-primitive-datatypes) | 0..1 | Optional. For which payment brand this (adhoc) tariff applies. Can be used to add a surcharge for certain payment brands. Based on value of additionalIdToken from idToken.additionalInfo.type = "PaymentBrand". |
| paymentRecognition | [string[0..20]](#214-primitive-datatypes) | 0..1 | Optional. Type of adhoc payment, e.g. CC, Debit. Based on value of additionalIdToken from idToken.additionalInfo.type = "PaymentRecognition". |

##### 2.97. TariffConditionsType

Class

These conditions describe if and when a TariffEnergyType or TariffTimeType applies during a transaction.

When more than one restriction is set, they are to be treated as a logical AND. All need to be valid before this price
is active.

For reverse energy flow (discharging) negative values of energy, power and current are used.

> **NOTE**: minXXX (where XXX = Kwh/A/Kw) must be read as "closest to zero", and maxXXX as "furthest from zero". For
> example, a charging power range from 10 kW to 50 kWh is given by minPower = 10000 and maxPower = 50000, and a
> discharging power range from -10 kW to -50 kW is given by minPower = -10 and maxPower = -50.

<!-- -->

> **NOTE**: startTimeOfDay and endTimeOfDay are in local time, because it is the time in the tariff as it is shown to
> the EV driver at the Charging Station. A Charging Station will convert this to the internal time zone that it uses
> (which is recommended to be UTC, see section Generic chapter 3.1) when performing cost calculation.

TariffConditionsType is used by: Common:TariffEnergyPriceType , Common:TariffTimePriceType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| startTimeOfDay | [string](#214-primitive-datatypes) | 0..1 | Optional. Start time of day in local time.<br>Format as per RFC 3339: time-hour ":" time-minute Must be in 24h format with leading zeros. Hour/Minute separator: ":" Regex: (\[0-1\]\[0-9\]\|2[0-3]):\[0-5\]\[0-9\] |
| endTimeOfDay | [string](#214-primitive-datatypes) | 0..1 | Optional. End time of day in local time. Same syntax as startTimeOfDay.<br>If end time < start time then the period wraps around to the next day.<br>To stop at end of the day use: 00:00. |
| dayOfWeek | [DayOfWeekEnumType](#331-dayofweekenumtype) | 0..7 | Optional. Day(s) of the week this is tariff applies. |
| validFromDate | [string](#214-primitive-datatypes) | 0..1 | Optional. Start date in local time, for example: 2015-12- 24. Valid from this day (inclusive).<br>Format as per RFC 3339: full-date<br><br>Regex: (\[12\]\[0-9\]{3})-(0[1-9]\|1[0-2])-(0[1-9]\|\[12\]\[0-9\]\|3[01]) |
| validToDate | [string](#214-primitive-datatypes) | 0..1 | Optional. End date in local time, for example: 2015-12-27. Valid until this day (exclusive). Same syntax as validFromDate. |
| evseKind | [EvseKindEnumType](#340-evsekindenumtype) | 0..1 | Optional. Type of EVSE (AC, DC) this tariff applies to. |
| minEnergy | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Minimum consumed energy in Wh, for example 20000 Wh. Valid from this amount of energy (inclusive) being used. |
| maxEnergy | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum consumed energy in Wh, for example 50000 Wh. Valid until this amount of energy (exclusive) being used. |
| minCurrent | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Sum of the minimum current (in Amperes) over all phases, for example 5 A. When the EV is charging with more than, or equal to, the defined amount of current, this price is/becomes active. If the charging current is or becomes lower, this price is not or no longer valid and becomes inactive.<br>This is NOT about the minimum current over the entire transaction. |
| maxCurrent | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Sum of the maximum current (in Amperes) over all phases, for example 20 A. When the EV is charging with less than the defined amount of current, this price becomes/is active. If the charging current is or becomes higher, this price is not or no longer valid and becomes inactive. This is NOT about the maximum current over the entire transaction. |
| minPower | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Minimum power in W, for example 5000 W. When the EV is charging with more than, or equal to, the defined amount of power, this price is/becomes active. If the charging power is or becomes lower, this price is not or no longer valid and becomes inactive. This is NOT about the minimum power over the entire transaction. |
| maxPower | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum power in W, for example 20000 W. When the EV is charging with less than the defined amount of power, this price becomes/is active. If the charging power is or becomes higher, this price is not or no longer valid and becomes inactive. This is NOT about the maximum power over the entire transaction. |
| minTime | [integer](#214-primitive-datatypes) | 0..1 | Optional. Minimum duration in seconds the transaction (charging & idle) MUST last (inclusive). When the duration of a transaction is longer than the defined value, this price is or becomes active. Before that moment, this price is not yet active. |
| maxTime | [integer](#214-primitive-datatypes) | 0..1 | Optional. Maximum duration in seconds the transaction (charging & idle) MUST last (exclusive). When the duration of a transaction is shorter than the defined value, this price is or becomes active. After that moment, this price is no longer active. |
| minChargingTime | [integer](#214-primitive-datatypes) | 0..1 | Optional. Minimum duration in seconds the charging MUST last (inclusive). When the duration of a charging is longer than the defined value, this price is or becomes active. Before that moment, this price is not yet active. |
| maxChargingTime | [integer](#214-primitive-datatypes) | 0..1 | Optional. Maximum duration in seconds the charging MUST last (exclusive). When the duration of a charging is shorter than the defined value, this price is or becomes active. After that moment, this price is no longer active. |
| minIdleTime | [integer](#214-primitive-datatypes) | 0..1 | Optional. Minimum duration in seconds the idle period (i.e. not charging) MUST last (inclusive). When the duration of the idle time is longer than the defined value, this price is or becomes active. Before that moment, this price is not yet active. |
| maxIdleTime | [integer](#214-primitive-datatypes) | 0..1 | Optional. Maximum duration in seconds the idle period (i.e. not charging) MUST last (exclusive). When the duration of idle time is shorter than the defined value, this price is or becomes active. After that moment, this price is no longer active. |

##### 2.98. TariffEnergyPriceType

Class

Tariff with optional conditions for an energy price.

TariffEnergyPriceType is used by: Common:TariffEnergyType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| priceKwh | [decimal](#214-primitive-datatypes) | 1..1 | Required. Price per kWh (excl. tax) for this element. |
| conditions | [TariffConditionsType](#297-tariffconditionstype) | 0..1 | Optional. Conditions when this tariff element price is applicable. When absent always applicable, |

##### 2.99. TariffEnergyType

Class

Price elements and tax for energy

TariffEnergyType is used by: Common:TariffType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| taxRates | [TaxRateType](#2105-taxratetype) | 0..5 | Optional. Applicable tax percentages for this tariff dimension. If omitted, no tax is applicable. Not providing a tax is different from 0% tax, which would be a value of 0.0 here. |
| prices | [TariffEnergyPriceType](#298-tariffenergypricetype) | 1..* | Required. Element tariff price and conditions |

##### 2.100. TariffFixedPriceType

Class

Tariff with optional conditions for a fixed price.

TariffFixedPriceType is used by: Common:TariffFixedType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| priceFixed | [decimal](#214-primitive-datatypes) | 1..1 | Required. Fixed price for this element e.g. a start fee. |
| conditions | [TariffConditionsFixedType](#296-tariffconditionsfixedtype) | 0..1 | Optional. Conditions when this tariff element price is applicable. When absent always applicable, |

##### 2.101. TariffFixedType

Class

TariffFixedType is used by: Common:TariffType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| prices | [TariffFixedPriceType](#2100-tarifffixedpricetype) | 1..* | Required. |
| taxRates | [TaxRateType](#2105-taxratetype) | 0..5 | Optional. Applicable tax percentages for this tariff dimension. If omitted, no tax is applicable. Not providing a tax is different from 0% tax, which would be a value of 0.0 here. |

##### 2.102. TariffTimePriceType

Class

Tariff with optional conditions for a time duration price.

TariffTimePriceType is used by: Common:TariffTimeType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| priceMinute | [decimal](#214-primitive-datatypes) | 1..1 | Required. Price per minute (excl. tax) for this element. |
| conditions | [TariffConditionsType](#297-tariffconditionstype) | 0..1 | Optional. Conditions when this tariff element price is applicable. When absent always applicable, |

##### 2.103. TariffTimeType

Class

Price elements and tax for time

TariffTimeType is used by: Common:TariffType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| prices | [TariffTimePriceType](#2102-tarifftimepricetype) | 1..* | Required. Element tariff price and conditions |
| taxRates | [TaxRateType](#2105-taxratetype) | 0..5 | Optional. Applicable tax percentages for this tariff dimension. If omitted, no tax is applicable. Not providing a tax is different from 0% tax, which would be a value of 0.0 here. |

##### 2.104. TariffType

Class

A tariff is described by fields with prices for: energy, charging time, idle time, fixed fee, reservation time,
reservation fixed fee. Each of these fields may have (optional) conditions that specify when a price is applicable. The
description contains a human-readable explanation of the tariff to be shown to the user. The other fields are parameters
that define the tariff. These are used by the charging station to calculate the price.

TariffType is used by: ChangeTransactionTariffRequest , AuthorizeResponse , SetDefaultTariffRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| tariffId | [string[0..60]](#214-primitive-datatypes) | 1..1 | Required. Unique id of tariff |
| currency | [string[0..3]](#214-primitive-datatypes) | 1..1 | Required. Currency code according to ISO 4217 |
| validFrom | [dateTime](#214-primitive-datatypes) | 0..1 | Optional. Time when this tariff becomes active. When absent, it is immediately active. |
| description | [MessageContentType](#266-messagecontenttype) | 0..10 | Optional. List of multi-language tariff information texts to be shown to the user. |
| energy | [TariffEnergyType](#299-tariffenergytype) | 0..1 | Optional. Energy tariff |
| chargingTime | [TariffTimeType](#2103-tarifftimetype) | 0..1 | Optional. Charging time tariff |
| idleTime | [TariffTimeType](#2103-tarifftimetype) | 0..1 | Optional. Idle time tariff |
| fixedFee | [TariffFixedType](#2101-tarifffixedtype) | 0..1 | Optional. Fixed fee tariff |
| minCost | [PriceType](#280-pricetype) | 0..1 | Optional. The minimal cost for a transaction with this tariff including and excluding taxes. Minimum can be including tax or excluding tax, or both. |
| maxCost | [PriceType](#280-pricetype) | 0..1 | Optional. The maximum cost for a transaction with this tariff. Maximum can be including tax or excluding tax, or both. |
| reservationTime | [TariffTimeType](#2103-tarifftimetype) | 0..1 | Optional. Reservation time tariff |
| reservationFixed | [TariffFixedType](#2101-tarifffixedtype) | 0..1 | Optional. Fixed fee for a reservation |

##### 2.105. TaxRateType

Class

Tax percentage

TaxRateType is used by: Common:PriceType , Common:TariffEnergyType , Common:TariffFixedType , Common:TariffTimeType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| type | [string[0..20]](#214-primitive-datatypes) | 1..1 | Required. Type of this tax, e.g. "Federal ", "State", for information on receipt. |
| tax | [decimal](#214-primitive-datatypes) | 1..1 | Required. Tax percentage |
| stack | [integer, 0 <= val](#214-primitive-datatypes) | 0..1 | Optional. Stack level for this type of tax. Default value, when absent, is 0. stack = 0: tax on net price; stack = 1: tax added on top of stack 0; stack = 2: tax added on top of stack 1, etc. |

##### 2.106. TaxRuleType

Class

Part of ISO 15118-20 price schedule.

TaxRuleType is used by: Common:AbsolutePriceScheduleType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| taxRuleID | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Id for the tax rule. |
| taxRuleName | [string[0..100]](#214-primitive-datatypes) | 0..1 | Optional. Human readable string to identify the tax rule. |
| taxIncludedInPrice | [boolean](#214-primitive-datatypes) | 0..1 | Optional. Indicates whether the tax is included in any price or not. |
| appliesToEnergyFee | [boolean](#214-primitive-datatypes) | 1..1 | Required. Indicates whether this tax applies to Energy Fees. |
| appliesToParkingFee | [boolean](#214-primitive-datatypes) | 1..1 | Required. Indicates whether this tax applies to Parking Fees. |
| appliesToOverstayFee | [boolean](#214-primitive-datatypes) | 1..1 | Required. Indicates whether this tax applies to Overstay Fees. |
| appliesToMinimumMaximumCost | [boolean](#214-primitive-datatypes) | 1..1 | Required. Indicates whether this tax applies to Minimum/Maximum Cost. |
| taxRate | [RationalNumberType](#281-rationalnumbertype) | 1..1 | Required. Percentage of the total amount of applying fee (energy, parking, overstay, MinimumCost and/or MaximumCost). |

##### 2.107. TotalCostType

Class

This contains the cost calculated during a transaction. It is used both for running cost and final cost of the
transaction.

TotalCostType is used by: Common:CostDetailsType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| currency | [string[0..3]](#214-primitive-datatypes) | 1..1 | Required. Currency of the costs in ISO 4217 Code. |
| typeOfCost | [TariffCostEnumType](#398-tariffcostenumtype) | 1..1 | Required. Type of cost: normal or the minimum or maximum cost. |
| fixed | [PriceType](#280-pricetype) | 0..1 | Optional. Total sum of all flat fees in the specified currency, except for TariffFixedPriceTypes with conditions.isReservation = true (counted in reservation). |
| energy | [PriceType](#280-pricetype) | 0..1 | Optional. Total sum of all the cost of all the energy used, in the specified currency. |
| chargingTime | [PriceType](#280-pricetype) | 0..1 | Optional. Total sum of all the cost related to duration of charging during this transaction, in the specified currency. |
| idleTime | [PriceType](#280-pricetype) | 0..1 | Optional. Total sum of all the cost related to idle time of this transaction, including fixed price components, in the specified currency. |
| reservationTime | [PriceType](#280-pricetype) | 0..1 | Optional. Sum of all time-based cost related to reservation, i.e. TariffType.reservationTime, in the specified currency. |
| total | [TotalPriceType](#2108-totalpricetype) | 1..1 | Required. Total of associated cost elements for fixed, energy, chargingTime, idleTime and reservation. |
| reservationFixed | [PriceType](#280-pricetype) | 0..1 | Optional. Sum of fixed cost related to reservation, i.e. TariffType.reservationFixed, in the specified currency. |

##### 2.108. TotalPriceType

Class

Total cost with and without tax. Contains the total of energy, charging time, idle time, fixed and reservation costs
including and/or excluding tax.

TotalPriceType is used by: Common:TotalCostType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| exclTax | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Price/cost excluding tax. Can be absent if inclTax is present. |
| inclTax | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Price/cost including tax. Can be absent if exclTax is present. |

##### 2.109. TotalUsageType

Class

This contains the calculated usage of energy, charging time and idle time during a transaction.

TotalUsageType is used by: Common:CostDetailsType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| energy | [decimal](#214-primitive-datatypes) | 1..1 | Required. |
| chargingTime | [integer](#214-primitive-datatypes) | 1..1 | Required. Total duration of the charging session (including the duration of charging and not charging), in seconds. |
| idleTime | [integer](#214-primitive-datatypes) | 1..1 | Required. Total duration of the charging session where the EV was not charging (no energy was transferred between EVSE and EV), in seconds. |
| reservationTime | [integer](#214-primitive-datatypes) | 0..1 | Optional. Total time of reservation in seconds. |

##### 2.110. TransactionLimitType

Class

Cost, energy, time or SoC limit for a transaction.

TransactionLimitType is used by: Common:TransactionType , TransactionEventResponse

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| maxCost | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum allowed cost of transaction in currency of tariff. |
| maxEnergy | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum allowed energy in Wh to charge in transaction. |
| maxTime | [integer](#214-primitive-datatypes) | 0..1 | Optional. Maximum duration of transaction in seconds from start to end. |
| maxSoC | [integer, 0 <= val <= 100](#214-primitive-datatypes) | 0..1 | Optional. Maximum State of Charge of EV in percentage. |

##### 2.111. TransactionType

Class

TransactionType is used by: TransactionEventRequest

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| transactionId | [identifierString[0..36]](#214-primitive-datatypes) | 1..1 | Required. This contains the Id of the transaction. |
| chargingState | [ChargingStateEnumType](#318-chargingstateenumtype) | 0..1 | Optional. Current charging state, is required when state has changed. Omitted when there is no communication between EVSE and EV, because no cable is plugged in. |
| timeSpentCharging | [integer](#214-primitive-datatypes) | 0..1 | Optional. Contains the total time that energy flowed from EVSE to EV during the transaction (in seconds). Note that timeSpentCharging is smaller or equal to the duration of the transaction. |
| stoppedReason | [ReasonEnumType](#383-reasonenumtype) | 0..1 | Optional. The stoppedReason is the reason/event that initiated the process of stopping the transaction. It will normally be the user stopping authorization via card (Local or MasterPass) or app (Remote), but it can also be CSMS revoking authorization (DeAuthorized), or disconnecting the EV when TxStopPoint = EVConnected (EVDisconnected). Most other reasons are related to technical faults or energy limitations.<br>MAY only be omitted when stoppedReason is "Local" |
| remoteStartId | [integer](#214-primitive-datatypes) | 0..1 | Optional. The ID given to remote start request (RequestStartTransactionRequest. This enables to CSMS to match the started transaction to the given start request. |
| operationMode | [OperationModeEnumType](#375-operationmodeenumtype) | 0..1 | Optional. (2.1) The operationMode that is currently in effect for the transaction. |
| tariffId | [string[0..60]](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Id of tariff in use for transaction |
| transactionLimit | [TransactionLimitType](#2110-transactionlimittype) | 0..1 | Optional. (2.1) Maximum cost/energy/time allowed for this transaction. |

##### 2.112. UnitOfMeasureType

Class

Represents a UnitOfMeasure with a multiplier

UnitOfMeasureType is used by: Common:SampledValueType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| unit | [string[0..20]](#214-primitive-datatypes) | 0..1 | Optional. Unit of the value. Default = "Wh" if the (default) measurand is an "Energy" type. This field SHALL use a value from the list Standardized Units of Measurements in Part 2 Appendices. If an applicable unit is available in that list, otherwise a "custom" unit might be used. |
| multiplier | [integer](#214-primitive-datatypes) | 0..1 | Optional. Multiplier, this value represents the exponent to base 10. I.e. multiplier 3 means 10 raised to the 3rd power. Default is 0.<br>The multiplier only multiplies the value of the measurand. It does not specify a conversion between units, for example, kW and W. |

##### 2.113. V2XChargingParametersType

Class

Charging parameters for ISO 15118-20, also supporting V2X charging/discharging.+ All values are greater or equal to
zero, with the exception of EVMinEnergyRequest, EVMaxEnergyRequest, EVTargetEnergyRequest, EVMinV2XEnergyRequest and
EVMaxV2XEnergyRequest.

V2XChargingParametersType is used by: Common:ChargingNeedsType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| minChargePower | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Minimum charge power in W, defined by max(EV, EVSE). This field represents the sum of all phases, unless values are provided for L2 and L3, in which case this field represents phase L1. Relates to: ISO 15118-20:<br>BPT_AC/DC_CPDReqEnergyTransferModeType:<br>EVMinimumChargePower |
| minChargePower_L2 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Minimum charge power on phase L2 in W, defined by max(EV, EVSE). Relates to: ISO 15118-20: BPT_AC/DC_CPDReqEnergyTransferModeType:<br>EVMinimumChargePower_L2 |
| minChargePower_L3 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Minimum charge power on phase L3 in W, defined by max(EV, EVSE). Relates to: ISO 15118-20: BPT_AC/DC_CPDReqEnergyTransferModeType:<br>EVMinimumChargePower_L3 |
| maxChargePower | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum charge (absorbed) power in W, defined by min(EV, EVSE) at unity power factor.<br>This field represents the sum of all phases, unless values are provided for L2 and L3, in which case this field represents phase L1. It corresponds to the ChaWMax attribute in the IEC 61850. It is usually equivalent to the rated apparent power of the EV when discharging (ChaVAMax) in IEC 61850.<br><br>Relates to: ISO 15118-20:<br>BPT_AC/DC_CPDReqEnergyTransferModeType:<br>EVMaximumChargePower |
| maxChargePower_L2 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum charge power on phase L2 in W, defined by min(EV, EVSE) Relates to: ISO 15118-20: BPT_AC/DC_CPDReqEnergyTransferModeType:<br>EVMaximumChargePower_L2 |
| maxChargePower_L3 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum charge power on phase L3 in W, defined by min(EV, EVSE) Relates to: ISO 15118-20: BPT_AC/DC_CPDReqEnergyTransferModeType:<br>EVMaximumChargePower_L3 |
| minDischargePower | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Minimum discharge (injected) power in W, defined by max(EV, EVSE) at unity power factor. Value >= 0.<br>This field represents the sum of all phases, unless values are provided for L2 and L3, in which case this field represents phase L1.<br>It corresponds to the WMax attribute in the IEC 61850. It is usually equivalent to the rated apparent power of the EV when discharging (VAMax attribute in the IEC 61850).<br><br>Relates to: ISO 15118-20:<br>BPT_AC/DC_CPDReqEnergyTransferModeType:<br>EVMinimumDischargePower |
| minDischargePower_L2 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Minimum discharge power on phase L2 in W, defined by max(EV, EVSE). Value >= 0. Relates to: ISO 15118-20:<br>BPT_AC/DC_CPDReqEnergyTransferModeType:<br>EVMinimumDischargePower_L2 |
| minDischargePower_L3 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Minimum discharge power on phase L3 in W, defined by max(EV, EVSE). Value >= 0. Relates to: ISO 15118-20:<br>BPT_AC/DC_CPDReqEnergyTransferModeType:<br>EVMinimumDischargePower_L3 |
| maxDischargePower | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum discharge (injected) power in W, defined by min(EV, EVSE) at unity power factor. Value >= 0. This field represents the sum of all phases, unless values are provided for L2 and L3, in which case this field represents phase L1. Relates to: ISO 15118-20:<br>BPT_AC/DC_CPDReqEnergyTransferModeType:<br>EVMaximumDischargePower |
| maxDischargePower_L2 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum discharge power on phase L2 in W, defined by min(EV, EVSE). Value >= 0. Relates to: ISO 15118-20:<br>BPT_AC/DC_CPDReqEnergyTransferModeType:<br>EVMaximumDischargePowe_L2 |
| maxDischargePower_L3 | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum discharge power on phase L3 in W, defined by min(EV, EVSE). Value >= 0. Relates to: ISO 15118-20:<br>BPT_AC/DC_CPDReqEnergyTransferModeType:<br>EVMaximumDischargePower_L3 |
| minChargeCurrent | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Minimum charge current in A, defined by max(EV, EVSE) Relates to: ISO 15118-20:<br>BPT_DC_CPDReqEnergyTransferModeType:<br>EVMinimumChargeCurrent |
| maxChargeCurrent | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum charge current in A, defined by min(EV, EVSE) Relates to: ISO 15118-20:<br>BPT_DC_CPDReqEnergyTransferModeType:<br>EVMaximumChargeCurrent |
| minDischargeCurrent | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Minimum discharge current in A, defined by max(EV, EVSE). Value >= 0. Relates to: ISO 15118-20: BPT_DC_CPDReqEnergyTransferModeType:<br>EVMinimumDischargeCurrent |
| maxDischargeCurrent | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum discharge current in A, defined by min(EV, EVSE). Value >= 0. Relates to: ISO 15118-20: BPT_DC_CPDReqEnergyTransferModeType:<br>EVMaximumDischargeCurrent |
| minVoltage | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Minimum voltage in V, defined by max(EV, EVSE) Relates to: ISO 15118-20:<br>BPT_DC_CPDReqEnergyTransferModeType:<br>EVMinimumVoltage |
| maxVoltage | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum voltage in V, defined by min(EV, EVSE) Relates to: ISO 15118-20:<br>BPT_DC_CPDReqEnergyTransferModeType:<br>EVMaximumVoltage |
| evTargetEnergyRequest | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Energy to requested state of charge in Wh Relates to: ISO 15118-20:<br>Dynamic/Scheduled_SEReqControlModeType:<br>EVTargetEnergyRequest |
| evMinEnergyRequest | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Energy to minimum allowed state of charge in Wh Relates to: ISO 15118-20:<br>Dynamic/Scheduled_SEReqControlModeType:<br>EVMinimumEnergyRequest |
| evMaxEnergyRequest | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Energy to maximum state of charge in Wh Relates to: ISO 15118-20:<br>Dynamic/Scheduled_SEReqControlModeType:<br>EVMaximumEnergyRequest |
| evMinV2XEnergyRequest | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Energy (in Wh) to minimum state of charge for cycling (V2X) activity. Positive value means that current state of charge is below V2X range. Relates to: ISO 15118-20: Dynamic_SEReqControlModeType:<br>EVMinimumV2XEnergyRequest |
| evMaxV2XEnergyRequest | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Energy (in Wh) to maximum state of charge for cycling (V2X) activity. Negative value indicates that current state of charge is above V2X range. Relates to: ISO 15118-20: Dynamic_SEReqControlModeType:<br>EVMaximumV2XEnergyRequest |
| targetSoC | [integer, 0 <= val <= 100](#214-primitive-datatypes) | 0..1 | Optional. Target state of charge at departure as percentage. Relates to: ISO 15118-20:<br>BPT_DC_CPDReqEnergyTransferModeType: TargetSOC |

##### 2.114. V2XFreqWattPointType

Class

(2.1) A point of a frequency-watt curve.

V2XFreqWattPointType is used by: Common:ChargingSchedulePeriodType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| frequency | [decimal](#214-primitive-datatypes) | 1..1 | Required. Net frequency in Hz. |
| power | [decimal](#214-primitive-datatypes) | 1..1 | Required. Power in W to charge (positive) or discharge (negative) at specified frequency. |

##### 2.115. V2XSignalWattPointType

Class

(2.1) A point of a signal-watt curve.

V2XSignalWattPointType is used by: Common:ChargingSchedulePeriodType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| signal | [integer](#214-primitive-datatypes) | 1..1 | Required. Signal value from an AFRRSignalRequest. |
| power | [decimal](#214-primitive-datatypes) | 1..1 | Required. Power in W to charge (positive) or discharge (negative) at specified frequency. |

##### 2.116. VariableAttributeType

Class

Attribute data of a variable.

VariableAttributeType is used by: NotifyReportRequest.ReportDataType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| type | [AttributeEnumType](#32-attributeenumtype) | 0..1 | Optional. Attribute: Actual, MinSet, MaxSet, etc. Defaults to Actual if absent. |
| value | [string[0..2500]](#214-primitive-datatypes) | 0..1 | Optional. Value of the attribute. May only be omitted when mutability is set to 'WriteOnly'.<br><br>The Configuration Variable ReportingValueSize can be used to limit GetVariableResult.attributeValue, VariableAttribute.value and EventData.actualValue. The max size of these values will always remain equal. |
| mutability | [MutabilityEnumType](#368-mutabilityenumtype) | 0..1 | Optional. Defines the mutability of this attribute. Default is ReadWrite when omitted. |
| persistent | [boolean](#214-primitive-datatypes) | 0..1 | Optional. If true, value will be persistent across system reboots or power down. Default when omitted is false. |
| constant | [boolean](#214-primitive-datatypes) | 0..1 | Optional. If true, value that will never be changed by the Charging Station at runtime. Default when omitted is false. |

##### 2.117. VariableCharacteristicsType

Class

Fixed read-only parameters of a variable.

VariableCharacteristicsType is used by: NotifyReportRequest.ReportDataType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| unit | [string[0..16]](#214-primitive-datatypes) | 0..1 | Optional. Unit of the variable. When the transmitted value has a unit, this field SHALL be included. |
| dataType | [DataEnumType](#329-dataenumtype) | 1..1 | Required. Data type of this variable. |
| minLimit | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Minimum possible value of this variable. |
| maxLimit | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Maximum possible value of this variable. When the datatype of this Variable is String, OptionList, SequenceList or MemberList, this field defines the maximum length of the (CSV) string. |
| maxElements | [integer, 1 <= val](#214-primitive-datatypes) | 0..1 | Optional. (2.1) Maximum number of elements from valuesList that are supported as attributeValue. |
| valuesList | [string[0..1000]](#214-primitive-datatypes) | 0..1 | Optional. Mandatory when dataType = OptionList, MemberList or SequenceList. In that case valuesList specifies the allowed values for the type.<br><br>The length of this field can be limited by DeviceDataCtrlr.ConfigurationValueSize.<br><br>\* OptionList: The (Actual) Variable value must be a single value from the reported (CSV) enumeration list.<br><br>\* MemberList: The (Actual) Variable value may be an (unordered) (sub-)set of the reported (CSV) valid values list.<br><br>\* SequenceList: The (Actual) Variable value may be an ordered (priority, etc) (sub-)set of the reported (CSV) valid values.<br><br>This is a comma separated list.<br><br>The Configuration Variable ConfigurationValueSize can be used to limit SetVariableData.attributeValue and VariableCharacteristics.valuesList. The max size of these values will always remain equal. |
| supportsMonitoring | [boolean](#214-primitive-datatypes) | 1..1 | Required. Flag indicating if this variable supports monitoring. |

##### 2.118. VariableMonitoringType

Class

A monitoring setting for a variable.

VariableMonitoringType is used by: NotifyMonitoringReportRequest.MonitoringDataType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| id | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. Identifies the monitor. |
| transaction | [boolean](#214-primitive-datatypes) | 1..1 | Required. Monitor only active when a transaction is ongoing on a component relevant to this transaction. |
| value | [decimal](#214-primitive-datatypes) | 1..1 | Required. Value for threshold or delta monitoring. For Periodic or PeriodicClockAligned this is the interval in seconds. |
| type | [MonitorEnumType](#365-monitorenumtype) | 1..1 | Required. The type of this monitor, e.g. a threshold, delta or periodic monitor. |
| severity | [integer, 0 <= val](#214-primitive-datatypes) | 1..1 | Required. The severity that will be assigned to an event that is triggered by this monitor. The severity range is 0-9, with 0 as the highest and 9 as the lowest severity level.<br><br>The severity levels have the following meaning:<br>0-Danger<br>Indicates lives are potentially in danger. Urgent attention is needed and action should be taken immediately. 1-Hardware Failure<br>Indicates that the Charging Station is unable to continue regular operations due to Hardware issues. Action is required.<br>2-System Failure<br>Indicates that the Charging Station is unable to continue regular operations due to software or minor hardware issues. Action is required.<br>3-Critical<br>Indicates a critical error. Action is required.<br>4-Error<br>Indicates a non-urgent error. Action is required. 5-Alert<br>Indicates an alert event. Default severity for any type of monitoring event.<br>6-Warning<br>Indicates a warning event. Action may be required. 7-Notice<br>Indicates an unusual event. No immediate action is required.<br>8-Informational<br>Indicates a regular operational event. May be used for reporting, measuring throughput, etc. No action is required.<br>9-Debug<br>Indicates information useful to developers for debugging, not useful during operations. |
| eventNotificationType | [EventNotificationEnumType](#338-eventnotificationenumtype) | 1..1 | Required. (2.1) Type of monitor. |

##### 2.119. VariableType

Class

Reference key to a component-variable.

VariableType is used by: Common:ComponentVariableType , GetVariablesRequest.GetVariableDataType ,
GetVariablesResponse.GetVariableResultType , NotifyMonitoringReportRequest.MonitoringDataType ,
NotifyReportRequest.ReportDataType , SetVariableMonitoringRequest.SetMonitoringDataType ,
SetVariableMonitoringResponse.SetMonitoringResultType , SetVariablesRequest.SetVariableDataType ,
SetVariablesResponse.SetVariableResultType , NotifyEventRequest.EventDataType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| name | [identifierString[0..50]](#214-primitive-datatypes) | 1..1 | Required. Name of the variable. Name should be taken from the list of standardized variable names whenever possible. Case Insensitive. strongly advised to use Camel Case. |
| instance | [identifierString[0..50]](#214-primitive-datatypes) | 0..1 | Optional. Name of instance in case the variable exists as multiple instances. Case Insensitive. strongly advised to use Camel Case. |

##### 2.120. VoltageParamsType

Class

VoltageParamsType is used by: Common:DERCurveType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| hv10MinMeanValue | [decimal](#214-primitive-datatypes) | 0..1 | Optional. EN 50549-1 chapter 4.9.3.4 Voltage threshold for the 10 min time window mean value monitoring. The 10 min mean is recalculated up to every 3 s. If the present voltage is above this threshold for more than the time defined by hv10MinMeanValue, the EV must trip. This value is mandatory if hv10MinMeanTripDelay is set. |
| hv10MinMeanTripDelay | [decimal](#214-primitive-datatypes) | 0..1 | Optional. Time for which the voltage is allowed to stay above the 10 min mean value. After this time, the EV must trip. This value is mandatory if OverVoltageMeanValue10min is set. |
| powerDuringCessation | [PowerDuringCessationEnumType](#378-powerduringcessationenumtype) | 0..1 | Optional. Parameter is only sent, if the EV has to feed-in power or reactive power during fault-ride through (FRT) as defined by HVMomCess curve and LVMomCess curve. |

##### 2.121. VPNType

Class

VPN Configuration settings

VPNType is used by: SetNetworkProfileRequest.NetworkConnectionProfileType

| Field Name | Field Type | Card. | Description |
| ---------- | ---------- | ----- | ----------- |
| server | [string[0..2000]](#214-primitive-datatypes) | 1..1 | Required. VPN Server Address |
| user | [string[0..50]](#214-primitive-datatypes) | 1..1 | Required. VPN User |
| group | [string[0..50]](#214-primitive-datatypes) | 0..1 | Optional. VPN group. |
| password | [string[0..64]](#214-primitive-datatypes) | 1..1 | Required. (2.1) VPN Password. |
| key | [string[0..255]](#214-primitive-datatypes) | 1..1 | Required. VPN shared secret. |
| type | [VPNEnumType](#3110-vpnenumtype) | 1..1 | Required. Type of VPN |

#### 3. Enumerations

##### 3.1. APNAuthenticationEnumType

Enumeration

APNAuthenticationEnumType is used by: setNetworkProfile:SetNetworkProfileRequest.APNType

| Value | Description |
| ----- | ----------- |
| PAP | Use PAP authentication |
| CHAP | Use CHAP authentication |
| NONE | Use no authentication |
| AUTO | Sequentially try CHAP, PAP, NONE. |

##### 3.2. AttributeEnumType

Enumeration

AttributeEnumType is used by: Common:VariableAttributeType , getVariables:GetVariablesRequest.GetVariableDataType ,
getVariables:GetVariablesResponse.GetVariableResultType , setVariables:SetVariablesRequest.SetVariableDataType ,
setVariables:SetVariablesResponse.SetVariableResultType

| Value | Description |
| ----- | ----------- |
| Actual | The actual value of the variable. |
| Target | The target value for this variable. |
| MinSet | The minimal allowed value for this variable |
| MaxSet | The maximum allowed value for this variable |

##### 3.3. AuthorizationStatusEnumType

Enumeration

Status of an authorization response.

AuthorizationStatusEnumType is used by: Common:IdTokenInfoType

| Value | Description |
| ----- | ----------- |
| Accepted | Identifier is allowed for charging. |
| Blocked | Identifier has been blocked. Not allowed for charging. |
| ConcurrentTx | Identifier is already involved in another transaction and multiple transactions are not allowed. (Only relevant for the response to a TransactionEventRequest(eventType=Started).) |
| Expired | Identifier has expired. Not allowed for charging. |
| Invalid | Identifier is invalid. Not allowed for charging. |
| NoCredit | Identifier is valid, but EV Driver doesn’t have enough credit to start charging. Not allowed for charging. |
| NotAllowedTypeEVSE | Identifier is valid, but not allowed to charge at this type of EVSE. |
| NotAtThisLocation | Identifier is valid, but not allowed to charge at this location. |
| NotAtThisTime | Identifier is valid, but not allowed to charge at this location at this time. |
| Unknown | Identifier is unknown. Not allowed for charging. |

##### 3.4. AuthorizeCertificateStatusEnumType

Enumeration

Status of the EV Contract certificate.

AuthorizeCertificateStatusEnumType is used by: authorize:AuthorizeResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Positive response |
| SignatureError | <not used> |
| CertificateExpired | If the contract certificate in the AuthorizeRequest is expired. |
| CertificateRevoked | If the Charging Station or CSMS determine (via a CRL or OCSP response) that the contract certificate in the AuthorizeRequest is marked as revoked. |
| NoCertificateAvailable | <not used> |
| CertChainError | If the contract certificate contained in the AuthorizeRequest message is not valid. |
| ContractCancelled | If the EMAID provided by EVCC is invalid, unknown, expired or blocked. |

##### 3.5. BatterySwapEventEnumType

Enumeration

(2.1) Battery in/out event at a swap station.

BatterySwapEventEnumType is used by: batterySwap:BatterySwapRequest

| Value | Description |
| ----- | ----------- |
| BatteryIn | Battery (or set of batteries) is inserted. |
| BatteryOut | Battery (or set of batteries) is removed. |
| BatteryOutTimeout | The offered batteries have not been removed within timeout. |

##### 3.6. BootReasonEnumType

Enumeration

BootReasonEnumType is used by: bootNotification:BootNotificationRequest

| Value | Description |
| ----- | ----------- |
| ApplicationReset | The Charging Station rebooted due to an application error. |
| FirmwareUpdate | The Charging Station rebooted due to a firmware update. |
| LocalReset | The Charging Station rebooted due to a local reset command. |
| PowerUp | The Charging Station powered up and registers itself with the CSMS. |
| RemoteReset | The Charging Station rebooted due to a remote reset command. |
| ScheduledReset | The Charging Station rebooted due to a scheduled reset command. |
| Triggered | Requested by the CSMS via a TriggerMessage |
| Unknown | The boot reason is unknown. |
| Watchdog | The Charging Station rebooted due to an elapsed watchdog timer. |

##### 3.7. CancelReservationStatusEnumType

Enumeration

Status in CancelReservationResponse.

CancelReservationStatusEnumType is used by: cancelReservation:CancelReservationResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Reservation for the identifier has been canceled. |
| Rejected | Reservation could not be canceled, because there is no reservation active for the identifier. |

##### 3.8. CertificateActionEnumType

Enumeration

CertificateActionEnumType is used by: get15118EVCertificate:Get15118EVCertificateRequest

| Value | Description |
| ----- | ----------- |
| Install | Install the provided certificate. |
| Update | Update the provided certificate. |

##### 3.9. CertificateSignedStatusEnumType

Enumeration

CertificateSignedStatusEnumType is used by: certificateSigned:CertificateSignedResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Signed certificate is valid. |
| Rejected | Signed certificate is invalid or requestId is unknown. |

##### 3.10. CertificateSigningUseEnumType

Enumeration

CertificateSigningUseEnumType is used by: signCertificate:SignCertificateRequest ,
certificateSigned:CertificateSignedRequest

| Value | Description |
| ----- | ----------- |
| ChargingStationCertificate | Client side certificate used by the Charging Station to connect the the CSMS. |
| V2GCertificate | Use for certificate for ISO 15118-2 connections. This means that the certificate should be derived from the V2G root. |
| V2G20Certificate | (2.1) Use for certificate for ISO 15118-20 connections. This means that the certificate should be derived from the V2G root. |

##### 3.11. CertificateStatusEnumType

Enumeration

OCSP or CRL status of certificate.

CertificateStatusEnumType is used by: Common:CertificateStatusType

| Value | Description |
| ----- | ----------- |
| Good | Certificate has not been revoked. |
| Revoked | Certificate has been revoked. |
| Unknown | Certificate is unknown. |
| Failed | The request to OCSP responder or CRL distribution point failed. |

##### 3.12. CertificateStatusSourceEnumType

Enumeration

Source of certificate status, OCSP or CRL.

CertificateStatusSourceEnumType is used by: Common:CertificateStatusRequestInfoType , Common:CertificateStatusType

| Value | Description |
| ----- | ----------- |
| CRL | Checked in a certificate revocation list. |
| OCSP | Checked via OCSP request. |

##### 3.13. ChangeAvailabilityStatusEnumType

Enumeration

Status returned in response to ChangeAvailabilityRequest.

ChangeAvailabilityStatusEnumType is used by: changeAvailability:ChangeAvailabilityResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Request has been accepted and will be executed. |
| Rejected | Request has not been accepted and will not be executed. |
| Scheduled | Request has been accepted and will be executed when transaction(s) in progress have finished. |

##### 3.14. ChargingProfileKindEnumType

Enumeration

Kind of charging profile.

ChargingProfileKindEnumType is used by: Common:ChargingProfileType

| Value | Description |
| ----- | ----------- |
| Absolute | Schedule periods are relative to a fixed point in time defined in the schedule. This requires that startSchedule is set to a starting point in time. |
| Recurring | The schedule restarts periodically at the first schedule period. To be most useful, this requires that startSchedule is set to a starting point in time. |
| Relative | Charging schedule periods start when the EVSE is ready to deliver energy. i.e. when the EV driver is authorized and the EV is connected. When a ChargingProfile is received for a transaction that is already charging, then the charging schedule periods remain relative to the PowerPathClosed moment. No value for startSchedule must be supplied. |
| Dynamic | (2.1) The schedule consists of only one charging schedule period, which is updated dynamically by CSMS. |

##### 3.15. ChargingProfilePurposeEnumType

Enumeration

Purpose of the charging profile.

ChargingProfilePurposeEnumType is used by: Common:ChargingProfileType ,
clearChargingProfile:ClearChargingProfileRequest.ClearChargingProfileType ,
getChargingProfiles:GetChargingProfilesRequest.ChargingProfileCriterionType

| Value | Description |
| ----- | ----------- |
| ChargingStationExternalConstraints | Additional constraints from an external source (e.g. an EMS) that will be incorporated into a local power schedule. When applied to evse.Id = 0 it sets a limit to the entire Charging Station. Note: In OCPP 2.0.1 this purpose was only allowed on evse.Id = 0. In OCPP 2.1 it can be set to an individual EVSE. |
| ChargingStationMaxProfile | Configuration for the maximum power or current available for an entire Charging Station. |
| TxDefaultProfile | Default profile that can be configured in the Charging Station. When a new transaction is started, this profile SHALL be used, unless it was a transaction that was started by a RequestStartTransactionRequest with a ChargingProfile that is accepted by the Charging Station. |
| TxProfile | Profile with constraints to be imposed by the Charging Station on the current transaction, or on a new transaction when this is started via a RequestStartTransactionRequest with a ChargingProfile. A profile with this purpose SHALL cease to be valid when the transaction terminates. |
| PriorityCharging | (2.1) This profile is used in place of a Tx(Default)Profile, when priority charging is requested, either locally on Charging Station or via a request from CSMS. |
| LocalGeneration | (2.1) This profile adds capacity from local generation. Its capacity is added on top of other charging profiles. |

##### 3.16. ChargingProfileStatusEnumType

Enumeration

Status returned in response to SetChargingProfileRequest.

ChargingProfileStatusEnumType is used by: setChargingProfile:SetChargingProfileResponse ,
pullDynamicScheduleUpdate:PullDynamicScheduleUpdateResponse , updateDynamicSchedule:UpdateDynamicScheduleResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Request has been accepted and will be executed. |
| Rejected | Request has not been accepted and will not be executed. |

##### 3.17. ChargingRateUnitEnumType

Enumeration

Unit in which a charging schedule is defined.

ChargingRateUnitEnumType is used by: Common:ChargingScheduleType , Common:CompositeScheduleType ,
getCompositeSchedule:GetCompositeScheduleRequest

| Value | Description |
| ----- | ----------- |
| W | Watts (power). This is the TOTAL allowed charging power. If used for AC Charging, the phase current should be calculated via: Current per phase = Power / (Line Voltage * Number of Phases). The "Line Voltage" used in the calculation is not the measured voltage, but the set voltage for the area (hence, 230 of 110 volt). The "Number of Phases" is the numberPhases from the ChargingSchedulePeriod. It is usually more convenient to use this for DC charging. Note that if numberPhases in a ChargingSchedulePeriod is absent, 3 SHALL be assumed. |
| A | Amperes (current). The amount of Ampere per phase, not the sum of all phases. It is usually more convenient to use this for AC charging. |

##### 3.18. ChargingStateEnumType

Enumeration

The state of the charging process.

ChargingStateEnumType is used by: Common:TransactionType

| Value | Description |
| ----- | ----------- |
| EVConnected | There is a connection between EV and EVSE, in case the protocol used between EV and the Charging Station can detect a connection, the protocol needs to detect this for the state to become active. The connection can either be wired or wireless.<br>Authorization is required to proceed to state Charging. |
| Charging | The contactor of the Connector is closed and energy is flowing to between EVSE and EV. |
| SuspendedEV | When the EV is connected to the EVSE and the EVSE is offering energy but the EV is not taking any energy. |
| SuspendedEVSE | When the EV is connected to the EVSE but the EVSE is not offering energy to the EV, e.g. due to a smart charging restrictions or local supply power constraints. |
| Idle | There is no connection between EV and EVSE. |

##### 3.19. ClearCacheStatusEnumType

Enumeration

Status returned in response to ClearCacheRequest.

ClearCacheStatusEnumType is used by: clearCache:ClearCacheResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Command has been executed. |
| Rejected | Command has not been executed. |

##### 3.20. ClearChargingProfileStatusEnumType

Enumeration

Status returned in response to ClearChargingProfileRequest.

ClearChargingProfileStatusEnumType is used by: clearChargingProfile:ClearChargingProfileResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Request has been accepted. |
| Unknown | No Charging Profile(s) were found matching the request. |

##### 3.21. ClearMessageStatusEnumType

Enumeration

Result for a ClearDisplayMessageRequest as used in a ClearDisplayMessageResponse.

ClearMessageStatusEnumType is used by: clearDisplayMessage:ClearDisplayMessageResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Request successfully executed: message cleared. |
| Unknown | Given message (based on the id) not known. |
| Rejected | (2.1) Request could not be executed. |

##### 3.22. ClearMonitoringStatusEnumType

Enumeration

ClearMonitoringStatusEnumType is used by:
clearVariableMonitoring:ClearVariableMonitoringResponse.ClearMonitoringResultType

| Value | Description |
| ----- | ----------- |
| Accepted | Monitor successfully cleared. |
| Rejected | Clearing of monitor rejected. |
| NotFound | Monitor Id is not found. |

##### 3.23. ComponentCriterionEnumType

Enumeration

ComponentCriterionEnumType is used by: getReport:GetReportRequest

| Value | Description |
| ----- | ----------- |
| Active | Components that are active, i.e. having Active = 1 |
| Available | Components that are available, i.e. having Available = 1 |
| Enabled | Components that are enabled, i.e. having Enabled = 1 |
| Problem | Components that reported a problem, i.e. having Problem = 1 |

##### 3.24. ConnectorStatusEnumType

Enumeration

A status can be reported for the Connector of an EVSE of a Charging Station. States considered Operative are: Available,
Reserved and Occupied. States considered Inoperative are: Unavailable, Faulted.

ConnectorStatusEnumType is used by: statusNotification:StatusNotificationRequest

| Value | Description |
| ----- | ----------- |
| Available | When a Connector becomes available for a new User (Operative) |
| Occupied | When a Connector becomes occupied, so it is not available for a new EV driver. (Operative) |
| Reserved | When a Connector becomes reserved as a result of ReserveNow command (Operative) |
| Unavailable | When a Connector becomes unavailable as the result of a Change Availability command or an event upon which the Charging Station transitions to unavailable at its discretion. Upon receipt of ChangeAvailability message command, the status MAY change immediately or the change MAY be scheduled. When scheduled, StatusNotification SHALL be send when the availability change becomes effective (Inoperative) |
| Faulted | When a Connector (or the EVSE or the entire Charging Station it belongs to) has reported an error and is not available for energy delivery. (Inoperative). |

##### 3.25. ControlModeEnumType

Enumeration

(2.1) ISO 15118-20 service parameter for control mode

ControlModeEnumType is used by: Common:ChargingNeedsType

| Value | Description |
| ----- | ----------- |
| ScheduledControl | Scheduled control mode, EVSE provides up to three schedules for EV to choose from. EV follows the selected schedule. |
| DynamicControl | Dynamic control mode, EVSE executes a single schedule by sending setpoints to EV at every interval. |

##### 3.26. CostDimensionEnumType

Enumeration

Usage dimension for cost in charging period.

CostDimensionEnumType is used by: Common:CostDimensionType

| Value | Description |
| ----- | ----------- |
| Energy | Total amount of energy (dis-)charged during this charging period, defined in Wh (kiloWatt-hours). When negative, more energy was feed into the grid then charged into the EV. |
| MaxCurrent | Sum of the maximum current over all phases, reached during this charging period, defined in A (Ampere). |
| MinCurrent | Sum of the minimum current over all phases, reached during this charging period, when negative, current has flowed from the EV to the grid. Defined in A (Ampere). |
| MaxPower | Maximum power reached during this charging period: defined in W (Watt). |
| MinPower | Minimum power reached during this charging period: defined in W (Watt), when negative, the power has flowed from the EV to the grid. |
| IdleTIme | Time not charging during this charging period: defined in seconds. |
| ChargingTime | Time charging during this charging period: defined in seconds. |

##### 3.27. CostKindEnumType

Enumeration

CostKindEnumType is used by: Common:CostType

| Value | Description |
| ----- | ----------- |
| CarbonDioxideEmission | Absolute value. Carbon Dioxide emissions, in grams per kWh |
| RelativePricePercentage | Relative value. Percentage of renewable generation within total generation. |
| RenewableGenerationPercentage | Relative value. Price per kWh, as percentage relative to the maximum price stated in any of all tariffs indicated to the EV. |

##### 3.28. CustomerInformationStatusEnumType

Enumeration

Status in CancelReservationResponse.

CustomerInformationStatusEnumType is used by: customerInformation:CustomerInformationResponse

| Value | Description |
| ----- | ----------- |
| Accepted | The Charging Station accepted the message. |
| Rejected | When the Charging Station is in a state where it cannot process this request. |
| Invalid | In a request to the Charging Station no reference to a customer is included. |

##### 3.29. DataEnumType

Enumeration

DataEnumType is used by: Common:VariableCharacteristicsType

| Value | Description |
| ----- | ----------- |
| string | This variable is of the type string. |
| decimal | This variable is of the type decimal. |
| integer | This variable is of the type integer. |
| dateTime | DateTime following the [RFC3339] specification. |
| boolean | This variable is of the type boolean. |
| OptionList | Supported/allowed values for a single choice, enumerated, text variable. |
| SequenceList | Supported/allowed values for an ordered sequence variable. |
| MemberList | Supported/allowed values for a mathematical set variable. |

##### 3.30. DataTransferStatusEnumType

Enumeration

Status in DataTransferResponse.

DataTransferStatusEnumType is used by: dataTransfer:DataTransferResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Message has been accepted and the contained request is accepted. |
| Rejected | Message has been accepted but the contained request is rejected. |
| UnknownMessageId | Message could not be interpreted due to unknown messageId string. |
| UnknownVendorId | Message could not be interpreted due to unknown vendorId string. |

##### 3.31. DayOfWeekEnumType

Enumeration

DayOfWeekEnumType is used by: Common:TariffConditionsFixedType , Common:TariffConditionsType

| Value | Description |
| ----- | ----------- |
| Monday |  |
| Tuesday |  |
| Wednesday |  |
| Thursday |  |
| Friday |  |
| Saturday |  |
| Sunday |  |

##### 3.32. DeleteCertificateStatusEnumType

Enumeration

DeleteCertificateStatusEnumType is used by: deleteCertificate:DeleteCertificateResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Normal successful completion (no errors). |
| Failed | The Charging Station either failed to remove the certificate or rejected the request. A Charging Station may reject the request to prevent the deletion of a certificate, if it is the last one of its certificate type. |
| NotFound | Requested resource not found. |

##### 3.33. DERControlEnumType

Enumeration

Enumeration of DER controls

DERControlEnumType is used by: Common:DERChargingParametersType , Common:DERCurveGetType ,
setDERControl:SetDERControlRequest , getDERControl:GetDERControlRequest , clearDERControl:ClearDERControlRequest ,
notifyDERAlarm:NotifyDERAlarmRequest

| Value | Description |
| ----- | ----------- |
| EnterService | Enter Service parameters setting |
| FreqDroop | Frequency droop settings |
| FreqWatt | Frequency-Watt curve |
| FixedPFAbsorb | Fixed power factor when absorbing power setting |
| FixedPFInject | Fixed power factor when injecting power setting |
| FixedVar | Fixed reactive power setpoint |
| Gradients | Gradient settings |
| HFMustTrip | High Frequency Must Trip curve |
| HFMayTrip | High Frequency May Trip curve (ride-through) |
| HVMustTrip | High Voltage Must Trip curve |
| HVMomCess | High Voltage Momentary Cessation curve |
| HVMayTrip | High Voltage May Trip curve (ride-through) |
| LimitMaxDischarge | Limit discharge power to percentage of rated discharge power |
| LFMustTrip | Low Frequency Must Trip curve |
| LVMustTrip | Low Voltage Must Trip curve |
| LVMomCess | Low Voltage Momentary Cessation curve |
| LVMayTrip | Low Voltage May Trip curve (ride-through) |
| PowerMonitoringMustTrip | Power Monitoring curve according to VDE-AR-N 4105 section 5.5.2 |
| VoltVar | Volt-Var curve |
| VoltWatt | Volt-Watt curve |
| WattPF | Watt-PowerFactor curve |
| WattVar | Watt-Var curve |

> **Errata 2026-09, item 2.30: Page 687 - (2026-06) - DERControlEnumType value PowerMonitoringMustTrip is not a DER
> control [1270]**
>
> The DER control PowerMonitoringMustTrip is not a valid DER control. This curve only exists are part of the DER Control
> LimitMaxDischarge.
>
> It cannot be removed from the existing enumeration, but it has been marked as a value that cannot be used.
>
> | Value | Description |
> | --- | --- |
> | … | … |
> | PowerMonitoringMustTrip | Not valid as a DER control! The PowerMonitoringMustTrip DER control only exists as part of a LimitMaxDischarge DER control. It cannot be defined stand-alone. |
> | … | … |

##### 3.34. DERControlStatusEnumType

Enumeration

DERControlStatusEnumType is used by: setDERControl:SetDERControlResponse , getDERControl:GetDERControlResponse ,
clearDERControl:ClearDERControlResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Operation successful |
| Rejected | Operation failed |
| NotSupported | Type of DER setting or curve is not supported |
| NotFound | Type or Id in clear/get request was not found |

##### 3.35. DERUnitEnumType

Enumeration

DERUnitEnumType is used by: Common:DERCurveType , Common:FixedVarType

| Value | Description |
| ----- | ----------- |
| Not_Applicable | No unit applicable (e.g. for ride-through curves) |
| PctMaxW | Percentage of configured active power |
| PctMaxVar | Percentage of configured reactive power |
| PctWAvail | Percentage of available reserve active power |
| PctVarAvail | Percentage of available reserve reactive power |
| PctEffectiveV | Percentage of effective voltage |

##### 3.36. DisplayMessageStatusEnumType

Enumeration

Result for a SetDisplayMessageRequest as used in a SetDisplayMessageResponse.

DisplayMessageStatusEnumType is used by: setDisplayMessage:SetDisplayMessageResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Request to display message accepted. |
| NotSupportedMessageFormat | None of the formats in the given message are supported. |
| Rejected | Request cannot be handled. |
| NotSupportedPriority | The given MessagePriority not supported for displaying messages by Charging Station. |
| NotSupportedState | The given MessageState not supported for displaying messages by Charging Station. |
| UnknownTransaction | Given Transaction not known/ongoing. |
| LanguageNotSupported | (2.1) Message contains one or more languages that are not supported by Charging Station. |

##### 3.37. EnergyTransferModeEnumType

Enumeration

Enumeration of energy transfer modes.

EnergyTransferModeEnumType is used by: Common:ChargingNeedsType , authorize:AuthorizeResponse ,
notifyAllowedEnergyTransfer:NotifyAllowedEnergyTransferRequest

| Value | Description |
| ----- | ----------- |
| AC_single_phase | AC single phase charging according to IEC 62196. |
| AC_two_phase | AC two phase charging according to IEC 62196. |
| AC_three_phase | AC three phase charging according to IEC 62196. |
| DC | DC charging. |
| AC_BPT | (2.1) AC bidirectional (no DER control), ISO 15118-20 |
| AC_BPT_DER | (2.1) AC bidirectional with DER control, ISO 15118-20 (amendment to -20) |
| AC_DER | (2.1) AC charging-only with DER control, ISO 15118-20 (amendment to -20) Note: at time of writing (July 2024) not yet defined for ISO 15118-20. |
| DC_BPT | (2.1) DC bidirectional power transfer, ISO 15118-20 |
| DC_ACDP | (2.1) DC via ACDP connector (pantograph), ISO 15118-20 |
| DC_ACDP_BPT | (2.1) DC bidirectional via ACDP connector (pantograph), ISO 15118-20 |
| WPT | (2.1) Wireless power transfer, ISO 15118-20 |

##### 3.38. EventNotificationEnumType

Enumeration

Specifies the event notification type of the message.

EventNotificationEnumType is used by: Common:VariableMonitoringType , notifyEvent:NotifyEventRequest.EventDataType

| Value | Description |
| ----- | ----------- |
| HardWiredNotification | The software implemented by the manufacturer triggered a hardwired notification. |
| HardWiredMonitor | Triggered by a monitor, which is hardwired by the manufacturer. |
| PreconfiguredMonitor | Triggered by a monitor, which is preconfigured by the manufacturer. |
| CustomMonitor | Triggered by a monitor, which is set with the setvariablemonitoringrequest message by the Charging Station Operator. |

##### 3.39. EventTriggerEnumType

Enumeration

EventTriggerEnumType is used by: notifyEvent:NotifyEventRequest.EventDataType

| Value | Description |
| ----- | ----------- |
| Alerting | Monitored variable has passed a Lower or Upper Threshold. Also used as trigger type for a HardwiredNotification. |
| Delta | Delta Monitored Variable value has changed by more than specified amount |
| Periodic | Periodic Monitored Variable has been sampled for reporting at the specified interval |

##### 3.40. EvseKindEnumType

Enumeration

EvseKindEnumType is used by: Common:TariffConditionsFixedType , Common:TariffConditionsType

| Value | Description |
| ----- | ----------- |
| AC | AC current EVSE |
| DC | DC current EVSE |

##### 3.41. FirmwareStatusEnumType

Enumeration

Status of a firmware download.

A value with "Intermediate state" in the description, is an intermediate state, update process is not finished.

A value with "Failure end state" in the description, is an end state, update process has stopped, update failed.

A value with "Successful end state" in the description, is an end state, update process has stopped, update successful.

FirmwareStatusEnumType is used by: firmwareStatusNotification:FirmwareStatusNotificationRequest

| Value | Description |
| ----- | ----------- |
| Downloaded | Intermediate state. New firmware has been downloaded by Charging Station. |
| DownloadFailed | Failure end state. Charging Station failed to download firmware. |
| Downloading | Intermediate state. Firmware is being downloaded. |
| DownloadScheduled | Intermediate state. Downloading of new firmware has been scheduled. |
| DownloadPaused | Intermediate state. Downloading has been paused. |
| Idle | Charging Station is not performing firmware update related tasks. Status Idle SHALL only be used as in a FirmwareStatusNotificationRequest that was triggered by TriggerMessageRequest. |
| InstallationFailed | Failure end state. Installation of new firmware has failed. |
| Installing | Intermediate state. Firmware is being installed. |
| Installed | Successful end state. New firmware has successfully been installed in Charging Station. |
| InstallRebooting | Intermediate state. If sent before installing the firmware, it indicates the Charging Station is about to reboot to start installing new firmware.<br>If sent after installing the new firmware, it indicates the Charging Station has finished installing, but requires a reboot to activate the new firmware, which will be done automatically when idle. This status MAY be omitted if a reboot is an integral part of the installation and cannot be reported separately. |
| InstallScheduled | Intermediate state. Installation of the downloaded firmware is scheduled to take place on installDateTime given in UpdateFirmware request. |
| InstallVerificationFailed | Failure end state. Verification of the new firmware (e.g. using a checksum or some other means) has failed and installation will not proceed. (Final failure state) |
| InvalidSignature | Failure end state. The firmware signature is not valid. |
| SignatureVerified | Intermediate state. Provide signature successfully verified. |

##### 3.42. GenericDeviceModelStatusEnumType

Enumeration

GenericDeviceModelStatusEnumType is used by: getBaseReport:GetBaseReportResponse ,
getMonitoringReport:GetMonitoringReportResponse , getReport:GetReportResponse ,
setMonitoringBase:SetMonitoringBaseResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Request has been accepted and will be executed. |
| Rejected | Request has not been accepted and will not be executed. |
| NotSupported | The content of the request message is not supported. |
| EmptyResultSet | If the combination of received criteria result in an empty result set. |

##### 3.43. GenericStatusEnumType

Enumeration

Generic message response status

GenericStatusEnumType is used by: openPeriodicEventStream:OpenPeriodicEventStreamResponse ,
adjustPeriodicEventStream:AdjustPeriodicEventStreamResponse , getCompositeSchedule:GetCompositeScheduleResponse ,
notifyEVChargingSchedule:NotifyEVChargingScheduleResponse , signCertificate:SignCertificateResponse ,
setMonitoringLevel:SetMonitoringLevelResponse , publishFirmware:PublishFirmwareResponse , aFRRSignal:AFRRSignalResponse
, requestBatterySwap:RequestBatterySwapResponse , vatNumberValidation:VatNumberValidationResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Request has been accepted and will be executed. |
| Rejected | Request has not been accepted and will not be executed. |

##### 3.44. GetCertificateIdUseEnumType

Enumeration

GetCertificateIdUseEnumType is used by: Common:CertificateHashDataChainType ,
getInstalledCertificateIds:GetInstalledCertificateIdsRequest

| Value | Description |
| ----- | ----------- |
| V2GRootCertificate | Use for certificate of the ISO 15118 V2G Root. |
| MORootCertificate | Use for certificate from an eMobility Service provider. To support PnC charging with contracts from service providers that not derived their certificates from the V2G root. |
| CSMSRootCertificate | Root certificate for verification of the CSMS certificate. |
| V2GCertificateChain | ISO 15118 V2G certificate chain (excluding the V2GRootCertificate). |
| ManufacturerRootCertificate | Root certificate for verification of the Manufacturer certificate. |
| OEMRootCertificate | (2.1) OEM root certificate for 2-way TLS with EV. |

##### 3.45. GetCertificateStatusEnumType

Enumeration

GetCertificateStatusEnumType is used by: getCertificateStatus:GetCertificateStatusResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Successfully retrieved the OCSP certificate status. |
| Failed | Failed to retrieve the OCSP certificate status. |

##### 3.46. GetChargingProfileStatusEnumType

Enumeration

GetChargingProfileStatusEnumType is used by: getChargingProfiles:GetChargingProfilesResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Normal successful completion (no errors). |
| NoProfiles | No ChargingProfiles found that match the information in the GetChargingProfilesRequest. |

##### 3.47. GetDisplayMessagesStatusEnumType

Enumeration

GetDisplayMessagesStatusEnumType is used by: getDisplayMessages:GetDisplayMessagesResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Request accepted, there are Display Messages found that match all the requested criteria. The Charging Station will send NotifyDisplayMessagesRequest messages to report the requested Display Messages. |
| Unknown | No messages found that match the given criteria. |

##### 3.48. GetInstalledCertificateStatusEnumType

Enumeration

GetInstalledCertificateStatusEnumType is used by: getInstalledCertificateIds:GetInstalledCertificateIdsResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Normal successful completion (no errors). |
| NotFound | Requested resource not found. |

##### 3.49. GetVariableStatusEnumType

Enumeration

GetVariableStatusEnumType is used by: getVariables:GetVariablesResponse.GetVariableResultType

| Value | Description |
| ----- | ----------- |
| Accepted | Variable successfully retrieved. |
| Rejected | Request is rejected. |
| UnknownComponent | Component is not known. |
| UnknownVariable | Variable is not known. |
| NotSupportedAttributeType | The AttributeType is not supported. |

##### 3.50. GridEventFaultEnumType

Enumeration

GridEventFaultEnumType is used by: notifyDERAlarm:NotifyDERAlarmRequest

| Value | Description |
| ----- | ----------- |
| CurrentImbalance | Current imbalance detected |
| LocalEmergency | A local emergency detected |
| LowInputPower | Low input power detected |
| OverCurrent | Overcurrent detected |
| OverFrequency | Over frequency detected |
| OverVoltage | Over voltage detected |
| PhaseRotation | Phase rotation detected |
| RemoteEmergency | A remote emergency detected |
| UnderFrequency | Under frequency detected |
| UnderVoltage | Under voltage detected |
| VoltageImbalance | Voltage imbalance detected |

##### 3.51. HashAlgorithmEnumType

Enumeration

HashAlgorithmEnumType is used by: Common:CertificateHashDataType , Common:OCSPRequestDataType

| Value | Description |
| ----- | ----------- |
| SHA256 | SHA-256 hash algorithm. |
| SHA384 | SHA-384 hash algorithm. |
| SHA512 | SHA-512 hash algorithm. |

##### 3.52. InstallCertificateStatusEnumType

Enumeration

InstallCertificateStatusEnumType is used by: installCertificate:InstallCertificateResponse

| Value | Description |
| ----- | ----------- |
| Accepted | The installation of the certificate succeeded. |
| Rejected | The certificate is invalid and/or incorrect OR the CSO tries to install more certificates than allowed. |
| Failed | The certificate is valid and correct, but there is another reason the installation did not succeed. |

##### 3.53. InstallCertificateUseEnumType

Enumeration

InstallCertificateUseEnumType is used by: installCertificate:InstallCertificateRequest

| Value | Description |
| ----- | ----------- |
| V2GRootCertificate | Use for certificate of the ISO 15118 V2G Root. A V2G Charging Station Certificate MUST be derived from one of the installed V2GRootCertificate certificates. |
| MORootCertificate | Use for certificate from an eMobility Service provider. To support PnC charging with contracts from service providers that not derived their certificates from the V2G root. |
| ManufacturerRootCertificate | Root certificate for verification of the Manufacturer certificate. |
| CSMSRootCertificate | Root certificate, used by the CA to sign the CSMS and Charging Station certificate. |
| OEMRootCertificate | (2.1) OEM root certificate for 2-way TLS with EV. |

##### 3.54. IslandingDetectionEnumType

Enumeration

Methods of islanding detection

IslandingDetectionEnumType is used by: Common:DERChargingParametersType

| Value | Description |
| ----- | ----------- |
| NoAntiIslandingSupport | No anti-island detection supported |
| RoCoF | RoCoF - Rate of Change of Frequency |
| UVP_OVP | Under/over voltage (UVP/OVP) |
| UFP_OFP | Under/over frequency (UFP/OFP) |
| VoltageVectorShift | Voltage Vector Shift |
| ZeroCrossingDetection | Zero Crossing Detection |
| OtherPassive | Other passive anti-island detection method supported |
| ImpedanceMeasurement | Impedance measurement |
| ImpedanceAtFrequency | Impedance detection at a specific frequency |
| SlipModeFrequencyShift | Slip-mode frequency shift |
| SandiaFrequencyShift | Frequency bias/Sandia frequency shift |
| SandiaVoltageShift | Sandia voltage shift |
| FrequencyJump | Frequency jump |
| RCLQFactor | RCL Q factor |
| OtherActive | Other active anti-island detection method supported |

##### 3.55. Iso15118EVCertificateStatusEnumType

Enumeration

Iso15118EVCertificateStatusEnumType is used by: get15118EVCertificate:Get15118EVCertificateResponse

| Value | Description |
| ----- | ----------- |
| Accepted | exiResponse included. This is no indication whether the update was successful, just that the message was processed properly. |
| Failed | Processing of the message was not successful, no exiResponse included. |

##### 3.56. LocationEnumType

Enumeration

Allowable values of the optional "location" field of a value element.

LocationEnumType is used by: Common:SampledValueType

| Value | Description |
| ----- | ----------- |
| Body | Measurement inside body of Charging Station (e.g. Temperature). |
| Cable | Measurement taken from cable between EV and Charging Station. |
| EV | Measurement taken by EV. |
| Inlet | For the Charging Station (evseId = 0): measurement at network ("grid") inlet connection of the station. For measurements with evseId > 0, these are measurements taken at the EVSE inlet (This can be useful for a DC charger). |
| Outlet | Measurement at a Connector. Default value. |
| Upstream | (2.1) Measurement taken from an upstream local grid meter of the premise. This can be useful for charging stations that are connected "behind the meter" of a building, and that are able to read the building energy meter. |

##### 3.57. LogEnumType

Enumeration

LogEnumType is used by: getLog:GetLogRequest

| Value | Description |
| ----- | ----------- |
| DiagnosticsLog | This contains the field definition of a diagnostics log file |
| SecurityLog | Sent by the CSMS to the Charging Station to request that the Charging Station uploads the security log. |
| DataCollectorLog | (2.1) The log of sampled measurements from the DataCollector component. |

##### 3.58. LogStatusEnumType

Enumeration

Generic message response status

LogStatusEnumType is used by: getLog:GetLogResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Accepted this log upload. This does not mean the log file is uploaded is successfully, the Charging Station will now start the log file upload. |
| Rejected | Log update request rejected. |
| AcceptedCanceled | Accepted this log upload, but in doing this has canceled an ongoing log file upload. |

##### 3.59. MeasurandEnumType

Enumeration

Allowable values of the optional "measurand" field of a Value element, as used in MeterValuesRequest and
TransactionEventRequest with eventTypes Started, Ended and Updated. Default value of "measurand" is always
"Energy.Active.Import.Register".

Note 1: Two measurands (Current.Offered and Power.Offered) are available that are strictly speaking no measured values.
They indicate the maximum amount of current/power that is being offered to the EV and are intended for use in smart
charging applications. The measurands with .Setpoint are not measured values, but are a value that should be followed as
closely as possible.

Note 2: Import is energy flow from the Grid to the Charging Station, EV or other load. Export is energy flow from the EV
to the Charging Station and/or from the Charging Station to the Grid. Except in the case of a meter replacement, all
"Register" values relating to a single charging transaction, or a non-transactional consumer (e.g. Charging Station
internal power supply, overall supply) MUST be monotonically increasing in time.

Note 3: The actual quantity of energy corresponding to a reported ".Register" value is computed as the register value in
question minus the register value recorded/reported at the start of the transaction or other relevant starting reference
point in time. For improved auditability, ".Register" values SHOULD be reported exactly as they are directly read from a
non-volatile register in the electrical metering hardware, and SHOULD NOT be re-based to zero at the start of
transactions. This allows any "missing energy" between sequential transactions, due to hardware fault, meter
replacement, mis-wiring, fraud, etc. to be identified, by allowing the CSMS to confirm that the starting register value
of any transaction is identical to the finishing register value of the preceding transaction on the same connector.

Note 4: Measurands that have a direction as part of the name (.Import or .Export) have non-negative values. Measurands
with .Setpoint, .Net or .Residual in the name can have negative values.

Note 5: Measurands starting with Display represent the optional ISO 15118-20 DisplayParameters.

MeasurandEnumType is used by: Common:SampledValueType

| Value | Description |
| ----- | ----------- |
| Current.Export | Instantaneous current flow from EV |
| Current.Export.Offered | (2.1) Maximum current EV is offered to export. Min(EV, EVSE) |
| Current.Export.Minimum | (2.1) Minimum current EV can discharge with. Max(EV, EVSE) |
| Current.Import | Instantaneous current flow to EV |
| Current.Import.Offered | (2.1) Maximum current offered to EV. |
| Current.Import.Minimum | (2.1) Minimum current EV can be charged with. Max(EV, EVSE). |
| Current.Offered | Maximum current offered to EV. Synonymous to Current.Import.Offered. |
| Display.PresentSOC | (2.1) Current state of charge of the EV battery. |
| Display.MinimumSOC | (2.1) Minimum State of Charge EV needs after charging of the EV battery the EV to keep throughout the charging session. |
| Display.TargetSOC | (2.1) Target State of Charge of the EV battery EV needs after charging. |
| Display.MaximumSOC | (2.1) The SOC at which the EV will prohibit any further charging. |
| Display.RemainingTimeToMinimumSOC | (2.1) The remaining time it takes to reach the minimum SOC. It is communicated as the offset in seconds from the point in time this value was received from EV. |
| Display.RemainingTimeToTargetSOC | (2.1) The remaining time it takes to reach the TargetSOC. It is communicated as the offset in seconds from the point in time this value was received from EV. |
| Display.RemainingTimeToMaximumSOC | (2.1) The remaining time it takes to reach the maximum SOC. It is communicated as the offset in seconds from the point in time this value was received from EV. |
| Display.ChargingComplete | (2.1) Indication if the charging is complete from EV point of view (value = 1). |
| Display.BatteryEnergyCapacity | (2.1) The calculated amount of electrical Energy in Wh stored in the battery when the displayed SOC equals 100 %. |
| Display.InletHot | (2.1) Inlet temperature too high to accept specific operating condition. |
| Energy.Active.Export.Interval | Absolute amount of "active electrical energy" (Wh or kWh) exported (to the grid) during an associated time "interval", specified by a Metervalues ReadingContext, and applicable interval duration configuration values (in seconds) for ClockAlignedDataInterval and TxnMeterValueSampleInterval. |
| Energy.Active.Export.Register | Numerical value read from the "active electrical energy" (Wh or kWh) register of the (most authoritative) electrical meter measuring energy exported (to the grid). |
| Energy.Active.Import.Interval | Absolute amount of "active electrical energy" (Wh or kWh) imported (from the grid supply) during an associated time "interval", specified by a Metervalues ReadingContext, and applicable interval duration configuration values (in seconds) for ClockAlignedDataInterval and TxnMeterValueSampleInterval. |
| Energy.Active.Import.Register | Numerical value read from the "active electrical energy" (Wh or kWh) register of the (most authoritative) electrical meter measuring energy imported (from the grid supply). |
| Energy.Active.Import.CableLoss | (2.1) Calculated energy loss after energy meter. Will be reset to 0 at start of transaction. Unit is Wh. |
| Energy.Active.Import.LocalGeneration.Register | (2.1) Cumulative amount of imported energy that was from local generation. Value will be cumulative during a transaction, but is allowed to be reset to 0 at start of a transaction. |
| Energy.Active.Net | Numerical value read from the “net active electrical energy" (Wh or kWh) register. |
| Energy.Active.Setpoint.Interval | (2.1) Energy during interval when Setpoint would be followed exactly, as calculated by Charging Station. Relevant when Setpoint changes frequently during an interval as result of LocalLoadBalancing or LocalFrequencyControl. Can be negative if energy was exported. |
| Energy.Apparent.Export | Numerical value read from the "apparent electrical export energy" (VAh or kVAh) register. |
| Energy.Apparent.Import | Numerical value read from the "apparent electrical import energy" (VAh or kVAh) register. |
| Energy.Apparent.Net | Numerical value read from the "apparent electrical energy" (VAh or kVAh) register. |
| Energy.Reactive.Export.Interval | Absolute amount of "reactive electrical energy" (varh or kvarh) exported (to the grid) during an associated time "interval", specified by a Metervalues ReadingContext, and applicable interval duration configuration values (in seconds) for ClockAlignedDataInterval and TxnMeterValueSampleInterval. |
| Energy.Reactive.Export.Register | Numerical value read from the "reactive electrical energy" (varh or kvarh) register of the (most authoritative) electrical meter measuring energy exported (to the grid). |
| Energy.Reactive.Import.Interval | Absolute amount of "reactive electrical energy" (varh or kvarh) imported (from the grid supply) during an associated time "interval", specified by a Metervalues ReadingContext, and applicable interval duration configuration values (in seconds) for ClockAlignedDataInterval and TxnMeterValueSampleInterval. |
| Energy.Reactive.Import.Register | Numerical value read from the "reactive electrical energy" (varh or kvarh) register of the (most authoritative) electrical meter measuring energy imported (from the grid supply). |
| Energy.Reactive.Net | Numerical value read from the “net reactive electrical energy" (varh or kvarh) register. |
| EnergyRequest.Target | (2.1) Energy to requested state of charge. (Wh) |
| EnergyRequest.Minimum | (2.1) Energy to minimum allowed state of charge. (Wh) |
| EnergyRequest.Maximum | (2.1) Energy to maximum allowed state of charge. (Wh) |
| EnergyRequest.Minimum.V2X | (2.1) Energy to minimum state of charge for cycling (V2X) activity. Positive value means that current state of charge is below V2X range. (Wh) |
| EnergyRequest.Maximum.V2X | (2.1) Energy to maximum state of charge for cycling (V2X) activity. Negative value means that current state of charge is above V2X range. (Wh) |
| EnergyRequest.Bulk | (2.1) Energy to end of bulk charging. (Wh) |
| Frequency | Instantaneous reading of powerline frequency. |
| Power.Active.Export | Instantaneous active power exported by EV. (W or kW) |
| Power.Active.Import | Instantaneous active power imported by EV. (W or kW) |
| Power.Active.Setpoint | (2.1) Power setpoint for charging or discharging (negative for discharging), that should be followed as close as possible. |
| Power.Active.Residual | (2.1) Difference between the given charging setpoint and the actual power measured. Can be negative. |
| Power.Export.Minimum | (2.1) Minimum power the EV can be discharged with. Max(EV, EVSE) |
| Power.Export.Offered | (2.1) Power offered to EV for discharging. Min(EV, EVSE) |
| Power.Factor | Instantaneous power factor of total energy flow |
| Power.Import.Offered | (2.1) Power offered to EV for charging. Min(EV, EVSE) |
| Power.Import.Minimum | (2.1) Minimum power the EV can be charged with. Max(EV, EVSE) |
| Power.Offered | Maximum power offered to EV. Synonymous to Power.Import.Offered. |
| Power.Reactive.Export | Instantaneous reactive power exported by EV. (var or kvar) |
| Power.Reactive.Import | Instantaneous reactive power imported by EV. (var or kvar) |
| SoC | State of charge of charging vehicle in percentage |
| Voltage | Instantaneous DC or AC RMS supply voltage. For location = Inlet and evseId = 0: voltage at charging station grid connection. For location = Outlet and evseId > 0: voltage at EVSE outlet towards the EV. |
| Voltage.Minimum | (2.1) Minimum voltage the EV can be charged or discharged with. Max(EV, EVSE) |
| Voltage.Maximum | (2.1) Maximum voltage the EV can be charged or discharged with. Min(EV, EVSE) |

##### 3.60. MessageFormatEnumType

Enumeration

Format of a message to be displayed on the display of the Charging Station.

MessageFormatEnumType is used by: Common:MessageContentType

| Value | Description |
| ----- | ----------- |
| ASCII | Message content is ASCII formatted, only 7-bit printable ASCII allowed. |
| HTML | Message content is HTML formatted. |
| URI | Message content is URI that Charging Station should download and use to display. for example a HTML page to be shown in a web-browser. |
| UTF8 | Message content is UTF-8 formatted. |
| QRCODE | Message content is a text (usually a URL) that Charging Station will display as a QR code on the display. Note: this is not a dynamic QR code and should not be used for payments. |

##### 3.61. MessagePriorityEnumType

Enumeration

Priority with which a message should be displayed on a Charging Station.

MessagePriorityEnumType is used by: Common:MessageInfoType , getDisplayMessages:GetDisplayMessagesRequest

| Value | Description |
| ----- | ----------- |
| AlwaysFront | Show this message always in front. Highest priority, don’t cycle with other messages. When a newer message with this MessagePriority is received, this message is replaced. No Charging Station own message may override this message. |
| InFront | Show this message in front of the normal cycle of messages. When more messages with this priority are to be shown, they SHALL be cycled. |
| NormalCycle | Show this message in the cycle of messages. |

##### 3.62. MessageStateEnumType

Enumeration

State of the Charging Station during which a message SHALL be displayed.

MessageStateEnumType is used by: Common:MessageInfoType , getDisplayMessages:GetDisplayMessagesRequest

| Value | Description |
| ----- | ----------- |
| Charging | Message only to be shown while the Charging Station is charging. |
| Faulted | Message only to be shown while the Charging Station is in faulted state. |
| Idle | Message only to be shown while the Charging Station is idle (no transaction active). |
| Unavailable | Message only to be shown while the Charging Station is in unavailable state. |
| Suspended | (2.1) Message only to be shown when Charging Station (or EV) has suspending the charging during a transaction. |
| Discharging | (2.1) Message only to be shown while the EV is discharging. |

##### 3.63. MessageTriggerEnumType

Enumeration

Type of request to be triggered by trigger messages.

MessageTriggerEnumType is used by: triggerMessage:TriggerMessageRequest

| Value | Description |
| ----- | ----------- |
| BootNotification | To trigger BootNotification. |
| LogStatusNotification | To trigger LogStatusNotification. |
| FirmwareStatusNotification | To trigger FirmwareStatusNotification. |
| Heartbeat | To trigger Heartbeat. |
| MeterValues | To trigger MeterValues. |
| SignChargingStationCertificate | To trigger a SignCertificate with typeOfCertificate: ChargingStationCertificate. |
| SignV2GCertificate | To trigger a SignCertificate with typeOfCertificate: V2GCertificate |
| SignV2G20Certificate | (2.1) Same as SignV2GCertificate, but this triggers Charging Station explicitly to only sign V2G certificate for ISO 15118-20. |
| StatusNotification | To trigger StatusNotification. |
| TransactionEvent | To trigger TransactionEvent. |
| SignCombinedCertificate | To trigger a SignCertificate with typeOfCertificate: ChargingStationCertificate AND V2GCertificate |
| PublishFirmwareStatusNotification | To trigger PublishFirmwareStatusNotification. |
| CustomTrigger | (2.1) To trigger the message referred to in customTrigger field. |

##### 3.64. MobilityNeedsModeEnumType

Enumeration

(2.1) ISO 15118-20 service parameter for mobility needs mode.

MobilityNeedsModeEnumType is used by: Common:ChargingNeedsType

| Value | Description |
| ----- | ----------- |
| EVCC | Only EV determines min/target SOC and departure time. |
| EVCC_SECC | Charging station or CSMS may also update min/target SOC and departure time. |

##### 3.65. MonitorEnumType

Enumeration

MonitorEnumType is used by: Common:VariableMonitoringType ,
setVariableMonitoring:SetVariableMonitoringRequest.SetMonitoringDataType ,
setVariableMonitoring:SetVariableMonitoringResponse.SetMonitoringResultType

| Value | Description |
| ----- | ----------- |
| UpperThreshold | Triggers an event notice when the actual value of the Variable rises above value. |
| LowerThreshold | Triggers an event notice when the actual value of the Variable drops below value. |
| Delta | Triggers an event notice when the actual value has changed more than plus or minus value since the time that this monitor was set or since the last time this event notice was sent, whichever was last. For variables that are not numeric, like boolean, string or enumerations, a monitor of type Delta will trigger an event notice whenever the variable changes, regardless of the value of value. |
| Periodic | Triggers an event notice every value seconds interval, starting from the time that this monitor was set. |
| PeriodicClockAligned | Triggers an event notice every value seconds interval, starting from the nearest clock-aligned interval after this monitor was set. For example, a value of 900 will trigger event notices at 0, 15, 30 and 45 minutes after the hour, every hour. |
| TargetDelta | (2.1) Triggers an event notice when the actual value differs from the target value more than plus or minus value since the time that this monitor was set or since the last time this event notice was sent, whichever was last. Behavior of this type of monitor for a variable that is not numeric, is not defined. Example: when target = 100, value = 10, then an event is triggered when actual < 90 or actual > 110. |
| TargetDeltaRelative | (2.1) Triggers an event notice when the actual value differs from the target value more than plus or minus (value * target value) since the time that this monitor was set or since the last time this event notice was sent, whichever was last. Behavior of this type of monitor for a variable that is not numeric, is not defined. Example: when target = 100, value = 0.1, then an event is triggered when actual < 90 or actual > 110. |

##### 3.66. MonitoringBaseEnumType

Enumeration

MonitoringBaseEnumType is used by: setMonitoringBase:SetMonitoringBaseRequest

| Value | Description |
| ----- | ----------- |
| All | Activate all pre-configured monitors while leaving custom monitors intact, including those that overrule a pre-configured monitor. |
| FactoryDefault | (Re)activate the default monitors of the charging station and remove all custom monitors. |
| HardWiredOnly | Removes all custom monitors and disables all pre-configured monitors. |

##### 3.67. MonitoringCriterionEnumType

Enumeration

MonitoringCriterionEnumType is used by: getMonitoringReport:GetMonitoringReportRequest

| Value | Description |
| ----- | ----------- |
| ThresholdMonitoring | Report variables and components with a monitor of type UpperThreshold or LowerThreshold. |
| DeltaMonitoring | Report variables and components with a monitor of type Delta. |
| PeriodicMonitoring | Report variables and components with a monitor of type Periodic or PeriodicClockAligned. |

##### 3.68. MutabilityEnumType

Enumeration

MutabilityEnumType is used by: Common:VariableAttributeType

| Value | Description |
| ----- | ----------- |
| ReadOnly | This variable is read-only. |
| WriteOnly | This variable is write-only. |
| ReadWrite | This variable is read-write. |

##### 3.69. NotifyAllowedEnergyTransferStatusEnumType

Enumeration

(2.1) Status result of a NotifyAllowedEnergyTransferRequest

NotifyAllowedEnergyTransferStatusEnumType is used by: notifyAllowedEnergyTransfer:NotifyAllowedEnergyTransferResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Request has been accepted. |
| Rejected | Request has been rejected. Should not occur, unless there are some technical problems. |

##### 3.70. NotifyEVChargingNeedsStatusEnumType

Enumeration

NotifyEVChargingNeedsStatusEnumType is used by: notifyEVChargingNeeds:NotifyEVChargingNeedsResponse

| Value | Description |
| ----- | ----------- |
| Accepted | A schedule will be provided momentarily. |
| Rejected | (2.1) Service not available. No charging profile can be provided. For an ISO 15118-20 session this is used to convey that the requested energy transfer type is not possible. |
| Processing | The CSMS is gathering information to provide a schedule. |
| NoChargingProfile | (2.1) CSMS will not provide a charging profile at this time. CS should not wait for it. For an ISO 15118-20 session this value is used instead of Rejected to differentiate between the situation where no charging profile is available (NoChargingProfile) and requested energy transfer type is not available (Rejected). |

##### 3.71. OCPPInterfaceEnumType

Enumeration

Enumeration of network interfaces.

OCPPInterfaceEnumType is used by: setNetworkProfile:SetNetworkProfileRequest.NetworkConnectionProfileType

| Value | Description |
| ----- | ----------- |
| Wired0 | Use wired connection 0 |
| Wired1 | Use wired connection 1 |
| Wired2 | Use wired connection 2 |
| Wired3 | Use wired connection 3 |
| Wireless0 | Use wireless connection 0 |
| Wireless1 | Use wireless connection 1 |
| Wireless2 | Use wireless connection 2 |
| Wireless3 | Use wireless connection 3 |
| Any | (2.1) Use any interface. |

##### 3.72. OCPPTransportEnumType

Enumeration

Enumeration of OCPP transport mechanisms. SOAP is currently not a valid value for OCPP 2.0.

OCPPTransportEnumType is used by: setNetworkProfile:SetNetworkProfileRequest.NetworkConnectionProfileType

| Value | Description |
| ----- | ----------- |
| SOAP | Use SOAP for transport of OCPP PDU’s |
| JSON | Use JSON over WebSockets for transport of OCPP PDU’s |

##### 3.73. OCPPVersionEnumType

Enumeration

Enumeration of OCPP versions.

OCPPVersionEnumType is used by: setNetworkProfile:SetNetworkProfileRequest.NetworkConnectionProfileType

| Value | Description |
| ----- | ----------- |
| OCPP12 | OCPP version 1.2 |
| OCPP15 | OCPP version 1.5 |
| OCPP16 | OCPP version 1.6, websocket subprotocol: ocpp1.6 |
| OCPP20 | No longer in use. The OCPP 2.0 release of OCPP has been withdrawn. The value OCPP20 is treated as OCPP2.0.1. |
| OCPP201 | OCPP version 2.0.1, websocket subprotocol: ocpp2.0.1 |
| OCPP21 | (2.1) OCPP version 2.1, websocket subprotocol: ocpp2.1 |

##### 3.74. OperationalStatusEnumType

Enumeration

Requested availability change.

OperationalStatusEnumType is used by: changeAvailability:ChangeAvailabilityRequest

| Value | Description |
| ----- | ----------- |
| Inoperative | Charging Station is not available for charging. |
| Operative | Charging Station is available for charging. |

##### 3.75. OperationModeEnumType

Enumeration

(2.1) Operation mode for (bi-)directional charging during a charging schedule period.

OperationModeEnumType is used by: Common:ChargingSchedulePeriodType , Common:TransactionType

| Value | Description |
| ----- | ----------- |
| Idle | Minimize energy consumption by having the EV either on standby or in sleep. |
| ChargingOnly | Classic charging or smart charging mode. (default) |
| CentralSetpoint | Control of setpoint by CSMS or some secondary actor that relays through the CSMS. |
| ExternalSetpoint | Control of setpoint by an external actor directly on the Charging Station. |
| ExternalLimits | Control of (dis)charging limits by an external actor on the Charging Station. |
| CentralFrequency | Frequency support with control by CSMS or some secondary actor that relays through the CSMS. |
| LocalFrequency | Frequency support with control in the Charging Station. |
| LocalLoadBalancing | Load-balancing performed by the Charging Station. |

##### 3.76. PaymentStatusEnumType

Enumeration

(2.1) Status of the settlement of an ad hoc payment.

PaymentStatusEnumType is used by: notifySettlement:NotifySettlementRequest

| Value | Description |
| ----- | ----------- |
| Settled | Settled successfully by the PSP. |
| Canceled | No billable part of the OCPP transaction, cancelation sent to the PSP. |
| Rejected | Rejected by the PSP. |
| Failed | Sent after the final attempt that fails due to communication problems. |

##### 3.77. PhaseEnumType

Enumeration

Phase specifies how a measured value is to be interpreted. Please note that not all values of Phase are applicable to
all Measurands.

PhaseEnumType is used by: Common:SampledValueType

| Value | Description |
| ----- | ----------- |
| L1 | Measured on L1 |
| L2 | Measured on L2 |
| L3 | Measured on L3 |
| N | Measured on Neutral |
| L1-N | Measured on L1 with respect to Neutral conductor |
| L2-N | Measured on L2 with respect to Neutral conductor |
| L3-N | Measured on L3 with respect to Neutral conductor |
| L1-L2 | Measured between L1 and L2 |
| L2-L3 | Measured between L2 and L3 |
| L3-L1 | Measured between L3 and L1 |

##### 3.78. PowerDuringCessationEnumType

Enumeration

PowerDuringCessationEnumType is used by: Common:VoltageParamsType

| Value | Description |
| ----- | ----------- |
| Active | Active power |
| Reactive | Reactive power |

##### 3.79. PreconditioningStatusEnumType

Enumeration

(2.1) Preconditioning status of the battery

PreconditioningStatusEnumType is used by: transactionEvent:TransactionEventRequest

| Value | Description |
| ----- | ----------- |
| Unknown | No information available on the status of preconditioning |
| Ready | The battery is preconditioned and ready to react directly on a given setpoint for charging (and discharging when available). |
| NotReady | Busy with preconditioning the BMS. When done will move to status Ready. |
| Preconditioning | The battery is not preconditioned and not able to directly react to given setpoint. |

##### 3.80. PriorityChargingStatusEnumType

Enumeration

(2.1) Status of a UsePriorityChargingRequest

PriorityChargingStatusEnumType is used by: usePriorityCharging:UsePriorityChargingResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Request has been accepted. |
| Rejected | Request has been rejected. |
| NoProfile | No priority charging profile present. |

##### 3.81. PublishFirmwareStatusEnumType

Enumeration

Status for when publishing a Firmware.

PublishFirmwareStatusEnumType is used by: publishFirmwareStatusNotification:PublishFirmwareStatusNotificationRequest

| Value | Description |
| ----- | ----------- |
| Idle |  |
| DownloadScheduled | Intermediate state. Downloading of new firmware has been scheduled. |
| Downloading | Intermediate state. Firmware is being downloaded. |
| Downloaded | Intermediate state. New firmware has been downloaded by Charging Station. |
| Published | The firmware has been successfully published. |
| DownloadFailed | Failure end state. Charging Station failed to download firmware. |
| DownloadPaused | Intermediate state. Downloading has been paused. |
| InvalidChecksum | Failure end state. The firmware checksum is not matching. |
| ChecksumVerified | Intermediate state. The Firmware checksum is successfully verified. |
| PublishFailed | Publishing the new firmware has failed. |

##### 3.82. ReadingContextEnumType

Enumeration

Values of the context field.

ReadingContextEnumType is used by: Common:SampledValueType

| Value | Description |
| ----- | ----------- |
| Interruption.Begin | Value taken at start of interruption. |
| Interruption.End | Value taken when resuming after interruption. |
| Other | Value for any other situations. |
| Sample.Clock | Value taken at clock aligned interval. |
| Sample.Periodic | Value taken as periodic sample relative to start time of transaction. |
| Transaction.Begin | Value taken at start of transaction. |
| Transaction.End | Value taken at end of transaction. |
| Trigger | Value taken in response to TriggerMessageRequest. |

##### 3.83. ReasonEnumType

Enumeration

Reason for stopping a transaction.

Each reason has a (Failed) or (Successful) label, that indicates whether this situation refers to a failed or successful
charging session according to Charging Station. There may be situations, though, where a transaction is ended normally
(e.g. stoppedReason = Local), but no energy was delivered because of a failure in EVSE or EV.

ReasonEnumType is used by: Common:TransactionType

| Value | Description |
| ----- | ----------- |
| DeAuthorized | The transaction was stopped because of the authorization status in the response to a TransactionEventRequest. (Failed) |
| EmergencyStop | Emergency stop button was used. (Failed) |
| EnergyLimitReached | (2.1) Deprecated, because it stops energy transfer, not the transaction. EV charging session reached a locally enforced maximum energy transfer limit. (Successful) |
| EVDisconnected | Disconnecting of cable, vehicle moved away from inductive charge unit. (Successful) |
| GroundFault | A GroundFault has occurred. (Failed) |
| ImmediateReset | A Reset(Immediate) command was received. (Failed) |
| MasterPass | The transaction was stopped using a token that belongs to the MasterPassGroupId. (Successful) |
| Local | Stopped locally on request of the EV Driver at the Charge Point. This is a regular termination of a transaction. Examples: presenting an IdToken tag, pressing a button to stop. (Successful) |
| LocalOutOfCredit | (2.1) Deprecated, because it stops energy transfer, not the transaction. A local credit limit enforced through the Charging Station has been exceeded. (Successful) |
| Other | Any other reason. (Failed) |
| OvercurrentFault | A larger than intended electric current has occurred. (Failed) |
| PowerLoss | Complete loss of power. (Failed) |
| PowerQuality | Quality of power too low, e.g. voltage too low/high, phase imbalance, etc. (Failed) |
| Reboot | A locally initiated reset/reboot occurred. (for instance watchdog kicked in). (Failed) |
| Remote | Stopped remotely on request of the CSMS. This is a regular termination of a transaction. Examples: termination using a smartphone app, exceeding a (non local) prepaid credit. (Successful) |
| SOCLimitReached | (2.1) Deprecated, because it stops energy transfer, not the transaction. Electric vehicle has reported reaching a locally enforced maximum battery State of Charge (SOC). (Successful) |
| StoppedByEV | The transaction was stopped by the EV. (Successful) |
| TimeLimitReached | (2.1) Deprecated, because it stops energy transfer, not the transaction. EV charging session reached a locally enforced time limit. (Successful) |
| Timeout | EV not connected within timeout. (Failed) |
| ReqEnergyTransferRejected | (2.1) CSMS cannot accept the requested energy transfer type. (Failed) |

##### 3.84. RecurrencyKindEnumType

Enumeration

RecurrencyKindEnumType is used by: Common:ChargingProfileType

| Value | Description |
| ----- | ----------- |
| Daily | The schedule restarts every 24 hours, at the same time as in the startSchedule. |
| Weekly | The schedule restarts every 7 days, at the same time and day-of-the-week as in the startSchedule. |

##### 3.85. RegistrationStatusEnumType

Enumeration

Result of registration in response to BootNotificationRequest.

RegistrationStatusEnumType is used by: bootNotification:BootNotificationResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Charging Station is accepted by the CSMS. |
| Pending | CSMS is not yet ready to accept the Charging Station. CSMS may send messages to retrieve information or prepare the Charging Station. |
| Rejected | Charging Station is not accepted by CSMS. This may happen when the Charging Station id is not known by CSMS. |

##### 3.86. ReportBaseEnumType

Enumeration

ReportBaseEnumType is used by: getBaseReport:GetBaseReportRequest

| Value | Description |
| ----- | ----------- |
| ConfigurationInventory | Required. A (configuration) report that lists all Components/Variables that can be set by the operator. |
| FullInventory | Required. A (full) report that lists everything except monitoring settings. |
| SummaryInventory | Optional. A (summary) report that lists Components/Variables relating to the Charging Station’s current charging availability, and to any existing problem conditions.<br><br>For the Charging Station Component:<br>- AvailabilityState.<br>For each EVSE Component:<br>- AvailabilityState.<br>For each Connector Component:<br>- AvailabilityState (if known and different from EVSE). For all Components in an abnormal State:<br>- Active (Problem, Tripped, Overload, Fallback) variables.<br>- Any other diagnostically relevant Variables of the Components.<br>- Include TechCode and TechInfo where available.<br><br>All monitored Component.Variables in Critical or Alert state shall also be included.<br>- Charging Stations that do not have Monitoring implemented are NOT REQUIRED to include Connector Availability, monitoring alerts, and MAY limit problem reporting detail to just the active Problem boolean Variable. |

##### 3.87. RequestStartStopStatusEnumType

Enumeration

The result of a RequestStartTransactionRequest or RequestStopTransactionRequest.

RequestStartStopStatusEnumType is used by: requestStartTransaction:RequestStartTransactionResponse ,
requestStopTransaction:RequestStopTransactionResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Command will be executed. |
| Rejected | Command will not be executed. |

##### 3.88. ReservationUpdateStatusEnumType

Enumeration

ReservationUpdateStatusEnumType is used by: reservationStatusUpdate:ReservationStatusUpdateRequest

| Value | Description |
| ----- | ----------- |
| Expired | The reservation is expired. |
| Removed | The reservation is removed. |
| NoTransaction | (2.1) The reservation was used, but no transaction was started. |

##### 3.89. ReserveNowStatusEnumType

Enumeration

Status in ReserveNowResponse.

ReserveNowStatusEnumType is used by: reserveNow:ReserveNowResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Reservation has been made. |
| Faulted | Reservation has not been made, because evse, connectors or specified connector are in a faulted state. |
| Occupied | Reservation has not been made. The evse or the specified connector is occupied. |
| Rejected | Reservation has not been made. Charging Station is not configured to accept reservations. |
| Unavailable | Reservation has not been made, because evse, connectors or specified connector are in an unavailable state. |

##### 3.90. ResetEnumType

Enumeration

Type of reset requested.

ResetEnumType is used by: reset:ResetRequest

| Value | Description |
| ----- | ----------- |
| Immediate | Immediate reset of the Charging Station or EVSE. |
| OnIdle | Delay reset until no more transactions are active. |
| ImmediateAndResume | (2.1) Immediate reset and resume transaction(s) afterwards |

##### 3.91. ResetStatusEnumType

Enumeration

Result of ResetRequest.

ResetStatusEnumType is used by: reset:ResetResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Command will be executed. |
| Rejected | Command will not be executed. |
| Scheduled | Reset command is scheduled, Charging Station is busy with a process that cannot be interrupted at the moment. Reset will be executed when process is finished. |

##### 3.92. SendLocalListStatusEnumType

Enumeration

Type of update for SendLocalListRequest.

SendLocalListStatusEnumType is used by: sendLocalList:SendLocalListResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Local Authorization List successfully updated. |
| Failed | Failed to update the Local Authorization List. |
| VersionMismatch | Version number in the request for a differential update is less or equal then version number of current list. |

##### 3.93. SetMonitoringStatusEnumType

Enumeration

SetMonitoringStatusEnumType is used by: setVariableMonitoring:SetVariableMonitoringResponse.SetMonitoringResultType

| Value | Description |
| ----- | ----------- |
| Accepted | Monitor successfully set. |
| UnknownComponent | Component is not known. |
| UnknownVariable | Variable is not known. |
| UnsupportedMonitorType | Requested monitor type is not supported. |
| Rejected | Request is rejected. |
| Duplicate | A monitor already exists for the given type/severity combination. |

##### 3.94. SetNetworkProfileStatusEnumType

Enumeration

Possible values of SetNetworkProfileStatus as used in SetNetworkProfileResponse.

SetNetworkProfileStatusEnumType is used by: setNetworkProfile:SetNetworkProfileResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Setting new data successful |
| Rejected | Setting new data rejected |
| Failed | Setting new data failed |

##### 3.95. SetVariableStatusEnumType

Enumeration

SetVariableStatusEnumType is used by: setVariables:SetVariablesResponse.SetVariableResultType

| Value | Description |
| ----- | ----------- |
| Accepted | Variable successfully set. |
| Rejected | Request is rejected. |
| UnknownComponent | Component is not known. |
| UnknownVariable | Variable is not known. |
| NotSupportedAttributeType | The AttributeType is not supported. |
| RebootRequired | A reboot is required. |

##### 3.96. TariffChangeStatusEnumType

Enumeration

TariffChangeStatusEnumType is used by: changeTransactionTariff:ChangeTransactionTariffResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Tariff has been accepted. |
| Rejected | Tariff has been rejected. More info in statusInfo. |
| TooManyElements | Tariff has too many elements and cannot be processed. |
| ConditionNotSupported | A condition is not supported, or conditions are not supported at all. |
| TxNotFound | Transaction does not exist or has already ended |
| NoCurrencyChange | Cannot change currency during a transaction |

##### 3.97. TariffClearStatusEnumType

Enumeration

TariffClearStatusEnumType is used by: Common:ClearTariffsResultType

| Value | Description |
| ----- | ----------- |
| Accepted | Clearing tariff has been accepted. |
| Rejected | Clearing tariff has been rejected. More info in statusInfo. |
| NoTariff | No tariff for EVSE of IdToken |

##### 3.98. TariffCostEnumType

Enumeration

Type of cost: normal cost calculation, or limited to a min or max value.

TariffCostEnumType is used by: Common:TotalCostType

| Value | Description |
| ----- | ----------- |
| NormalCost | Cost is result of normal cost calculation. |
| MinCost | Cost is the minimum cost for this tariff. |
| MaxCost | Cost is the maximum cost for this tariff. |

##### 3.99. TariffGetStatusEnumType

Enumeration

TariffGetStatusEnumType is used by: getTariffs:GetTariffsResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Tariff has been accepted. |
| Rejected | Tariff has been rejected. More info in statusInfo. |
| NoTariff | No tariff present on Charging Station or EVSE. |

##### 3.100. TariffKindEnumType

Enumeration

TariffKindEnumType is used by: Common:TariffAssignmentType

| Value | Description |
| ----- | ----------- |
| DefaultTariff | Default tariff |
| DriverTariff | Driver-specific tariff |

##### 3.101. TariffSetStatusEnumType

Enumeration

TariffSetStatusEnumType is used by: setDefaultTariff:SetDefaultTariffResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Tariff has been accepted. |
| Rejected | Tariff has been rejected. More info in statusInfo. |
| TooManyElements | Tariff has too many elements and cannot be processed. |
| ConditionNotSupported | A condition is not supported, or conditions are not supported at all. |
| DuplicateTariffId | TariffId already exists in Charging Station. |

##### 3.102. TransactionEventEnumType

Enumeration

TransactionEventEnumType is used by: transactionEvent:TransactionEventRequest

| Value | Description |
| ----- | ----------- |
| Ended | Last event of a transaction |
| Started | First event of a transaction. |
| Updated | Transaction event in between 'Started' and 'Ended'. |

##### 3.103. TriggerMessageStatusEnumType

Enumeration

Status in TriggerMessageResponse.

TriggerMessageStatusEnumType is used by: triggerMessage:TriggerMessageResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Requested message will be sent. |
| Rejected | Requested message will not be sent. |
| NotImplemented | Requested message cannot be sent because it is either not implemented or unknown. |

##### 3.104. TriggerReasonEnumType

Enumeration

Reason that triggered a transactionEventRequest.

TriggerReasonEnumType is used by: transactionEvent:TransactionEventRequest

| Value | Description |
| ----- | ----------- |
| AbnormalCondition | An Abnormal Error or Fault Condition has occurred. |
| Authorized | Charging is authorized, by any means. Might be an RFID, or other authorization means. |
| CablePluggedIn | Cable is plugged in and EVDetected. |
| ChargingRateChanged | Rate of charging changed by more than LimitChangeSignificance by an external actor (e.g. an EMS). |
| ChargingStateChanged | Charging State changed. |
| CostLimitReached | (2.1) Maximum cost has been reached, as defined by transactionLimit.maxCost. |
| Deauthorized | The transaction was stopped because of the authorization status in the response to a transactionEventRequest. |
| EnergyLimitReached | Maximum energy of charging reached as defined by transactionLimit.maxEnergy. |
| EVCommunicationLost | Communication with EV lost, for example: cable disconnected. |
| EVConnectTimeout | EV not connected before the connection is timed out. |
| EVDeparted | EV departed. For example: When a departing EV triggers a parking bay detector. |
| EVDetected | EV detected. For example: When an arriving EV triggers a parking bay detector. |
| LimitSet | (2.1) Limit of cost/time/energy/SoC for transaction has set or changed. |
| MeterValueClock | Needed to send a clock aligned meter value |
| MeterValuePeriodic | Needed to send a periodic meter value |
| OperationModeChanged | (2.1) V2X operation mode has changed (at start of a new charging schedule period). |
| RemoteStart | A RequestStartTransactionRequest has been sent. |
| RemoteStop | A RequestStopTransactionRequest has been sent. |
| ResetCommand | CSMS sent a Reset Charging Station command. |
| RunningCost | (2.1) Trigger used when TransactionEvent is sent (only) to report a running cost update. |
| SignedDataReceived | Signed data is received from the energy meter. |
| SoCLimitReached | (2.1) State of charge limit has been reached, as defined by transactionLimit.maxSoC. |
| StopAuthorized | An EV Driver has been authorized to stop charging. For example: By swiping an RFID card. |
| TariffChanged | (2.1) Tariff for transaction has changed. |
| TariffNotAccepted | (2.1) Trigger to notify that EV Driver has not accepted the tariff for transaction. idToken becomes deauthorized. |
| TimeLimitReached | (2.1) Maximum time of charging reached, as defined by transactionLimit.maxTime. |
| Trigger | Requested by the CSMS via a TriggerMessageRequest. |
| TxResumed | (2.1) Transaction has resumed after reset or power outage. |
| UnlockCommand | CSMS sent an Unlock Connector command. |

##### 3.105. UnlockStatusEnumType

Enumeration

Status in response to UnlockConnectorRequest.

UnlockStatusEnumType is used by: unlockConnector:UnlockConnectorResponse

| Value | Description |
| ----- | ----------- |
| Unlocked | Connector has successfully been unlocked. |
| UnlockFailed | Failed to unlock the connector. |
| OngoingAuthorizedTransaction | The connector is not unlocked, because there is still an authorized transaction ongoing. |
| UnknownConnector | The specified connector is not known by the Charging Station. |

##### 3.106. UnpublishFirmwareStatusEnumType

Enumeration

Status for when publishing a Firmware.

UnpublishFirmwareStatusEnumType is used by: unpublishFirmware:UnpublishFirmwareResponse

| Value | Description |
| ----- | ----------- |
| DownloadOngoing | Intermediate state. Firmware is being downloaded. |
| NoFirmware | There is no published file. |
| Unpublished | Successful end state. Firmware file no longer being published. |

##### 3.107. UpdateEnumType

Enumeration

UpdateEnumType is used by: sendLocalList:SendLocalListRequest

| Value | Description |
| ----- | ----------- |
| Differential | Indicates that the current Local Authorization List must be updated with the values in this message. |
| Full | Indicates that the current Local Authorization List must be replaced by the values in this message. |

##### 3.108. UpdateFirmwareStatusEnumType

Enumeration

Generic message response status

UpdateFirmwareStatusEnumType is used by: updateFirmware:UpdateFirmwareResponse

| Value | Description |
| ----- | ----------- |
| Accepted | Accepted this firmware update request. This does not mean the firmware update is successful, the Charging Station will now start the firmware update process. |
| Rejected | Firmware update request rejected. |
| AcceptedCanceled | Accepted this firmware update request, but in doing this has canceled an ongoing firmware update. |
| InvalidCertificate | The certificate is invalid. |
| RevokedCertificate | Failure end state. The Firmware Signing certificate has been revoked. |

##### 3.109. UploadLogStatusEnumType

Enumeration

UploadLogStatusEnumType is used by: logStatusNotification:LogStatusNotificationRequest

| Value | Description |
| ----- | ----------- |
| BadMessage | A badly formatted packet or other protocol incompatibility was detected. |
| Idle | The Charging Station is not uploading a log file. Idle SHALL only be used when the message was triggered by a TriggerMessageRequest. |
| NotSupportedOperation | The server does not support the operation |
| PermissionDenied | Insufficient permissions to perform the operation. |
| Uploaded | File has been uploaded successfully. |
| UploadFailure | Failed to upload the requested file. |
| Uploading | File is being uploaded. |
| AcceptedCanceled | On-going log upload is canceled and new request to upload log has been accepted. |

##### 3.110. VPNEnumType

Enumeration

Enumeration of VPN Types.

VPNEnumType is used by: setNetworkProfile:SetNetworkProfileRequest.VPNType

| Value | Description |
| ----- | ----------- |
| IKEv2 | IKEv2 VPN |
| IPSec | IPSec VPN |
| L2TP | L2TP VPN |
| PPTP | PPTP VPN |
