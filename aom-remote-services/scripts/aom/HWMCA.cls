
	/*--------------------------------------------------------------*
	 * HWMCA.CLS - Object REXX Class Definition for HWMC API        *
	 * (c)  Copyright Christian Kulovits 2002. All Rights Reserved. *
	 *--------------------------------------------------------------*/

if RxFuncQuery('RxHwmcaLoadFuncs') then do
  	RC = RxFuncAdd( 'RxHwmcaLoadFuncs', 'hwmcaorx', 'RxHwmcaLoadFuncs' )
	call RxHwmcaLoadFuncs
   end



::CLASS hwmca PUBLIC

::METHOD Target		ATTRIBUTE
::METHOD Community	ATTRIBUTE
::METHOD EventMask	ATTRIBUTE

--
::METHOD init

	expose InitVar. ReInitVar. Log. GLB.,
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Data Exchange                  */
,	/* Return Code Values.                                                        */
,	/******************************************************************************/
		HWMCA_DE_NO_ERROR,                     /*  0                               */
		HWMCA_DE_NO_SUCH_OBJECT,               /*  1                               */
		HWMCA_DE_INVALID_DATA_TYPE,            /*  2                               */
		HWMCA_DE_INVALID_DATA_LENGTH,          /*  3                               */
		HWMCA_DE_INVALID_DATA_PTR,             /*  4                               */
		HWMCA_DE_INVALID_DATA_VALUE,           /*  5                               */
		HWMCA_DE_INVALID_INIT_PTR,             /*  6                               */
		HWMCA_DE_INVALID_ID_PTR,               /*  7                               */
		HWMCA_DE_INVALID_BUF_PTR,              /*  8                               */
		HWMCA_DE_INVALID_BUF_SIZE,             /*  9                               */
		HWMCA_DE_INVALID_DATATYPE_PTR,         /*  10                              */
		HWMCA_DE_INVALID_TARGET,               /*  11                              */
		HWMCA_DE_INVALID_EVENT_MASK,           /*  12                              */
		HWMCA_DE_INVALID_PARAMETER,            /*  13                              */
		HWMCA_DE_READ_ONLY_OBJECT,             /*  14                              */
		HWMCA_DE_SNMP_INIT_ERROR,              /*  15                              */
		HWMCA_DE_INVALID_OBJECT_ID,            /*  16                              */
		HWMCA_DE_REQUEST_ALLOC_ERROR,          /*  17                              */
		HWMCA_DE_REQUEST_SEND_ERROR,           /*  18                              */
		HWMCA_DE_TIMEOUT,                      /*  19                              */
		HWMCA_DE_REQUEST_RECV_ERROR,           /*  20                              */
		HWMCA_DE_SNMP_ERROR,                   /*  21                              */
		HWMCA_DE_INVALID_TIMEOUT,              /*  22                              */
		HWMCA_DE_OBJECT_BUSY,                  /*  24                              */
		HWMCA_DE_INVALID_HOST,                 /*  28                              */
		HWMCA_DE_INVALID_COMMUNITY,            /*  29                              */
		HWMCA_DE_INVALID_QUALIFIER,            /*  30                              */
		HWMCA_DE_REQUIRES_QUALIFIER,           /*  98                              */
		HWMCA_DE_TRANSPORT_ERROR,              /*  99                              */
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Command Return Code Values.    */
,	/******************************************************************************/
		HWMCA_CMD_NO_ERROR,                    /*  0                               */
		HWMCA_CMD_NO_SUCH_OBJECT,              /*  1                               */
		HWMCA_CMD_INVALID_DATA_TYPE,           /*  2                               */
		HWMCA_CMD_INVALID_DATA_LENGTH,         /*  3                               */
		HWMCA_CMD_INVALID_DATA_PTR,            /*  4                               */
		HWMCA_CMD_INVALID_DATA_VALUE,          /*  5                               */
		HWMCA_CMD_INVALID_INIT_PTR,            /*  6                               */
		HWMCA_CMD_INVALID_ID_PTR,              /*  7                               */
		HWMCA_CMD_INVALID_DATATYPE_PTR,        /*  10                              */
		HWMCA_CMD_INVALID_PARAMETER,           /*  13                              */
		HWMCA_CMD_REQUEST_ALLOC_ERROR,         /*  17                              */
		HWMCA_CMD_REQUEST_SEND_ERROR,          /*  18                              */
		HWMCA_CMD_TIMEOUT,                     /*  19                              */
		HWMCA_CMD_REQUEST_RECV_ERROR,          /*  20                              */
		HWMCA_CMD_SNMP_ERROR,                  /*  21                              */
		HWMCA_CMD_INVALID_TIMEOUT,             /*  22                              */
		HWMCA_CMD_INVALID_CMD,                 /*  23                              */
		HWMCA_CMD_OBJECT_BUSY,                 /*  24                              */
		HWMCA_CMD_INVALID_OBJECT,              /*  25                              */
		HWMCA_CMD_COMMAND_FAILED,              /*  26                              */
		HWMCA_CMD_INITTERM_OK,                 /*  27                              */
		HWMCA_CMD_CBU_DISRUPTIVE_OK,           /*  28                              */
		HWMCA_CMD_CBU_PARTIAL_HW,              /*  29                              */
		HWMCA_CMD_CBU_NO_SPARES,               /*  30                              */
		HWMCA_CMD_CBU_TEMPORARY,               /*  31                              */
		HWMCA_CMD_CBU_NOT_ENABLED,             /*  32                              */
		HWMCA_CMD_CBU_NOT_AUTHORIZED,          /*  33                              */
		HWMCA_CMD_CBU_FAILED,                  /*  34                              */
		HWMCA_CMD_CBU_ALREADY_ACTIVE,          /*  35                              */
		HWMCA_CMD_CBU_INPROGRESS,              /*  36                              */
		HWMCA_CMD_CBU_CPSAP_SPLIT_CHG,         /*  37                              */
		HWMCA_CMD_INVALID_MACHINE_STATE,       /*  38                              */
		HWMCA_CMD_NO_RECORDID,                 /*  39                              */
		HWMCA_CMD_NO_SW_MODEL,                 /*  40                              */
		HWMCA_CMD_NOT_ENOUGH_RESOURCES,        /*  41                              */
		HWMCA_CMD_NOT_ENOUGH_ACTIVE_RESOURCES, /*  42                              */
		HWMCA_CMD_ACT_LESS_RESOURCES,          /*  43                              */
		HWMCA_CMD_DEACT_MORE_RESOURCES,        /*  44                              */
		HWMCA_CMD_ACT_TYPE_MISMATCH,           /*  45                              */
		HWMCA_CMD_API_NOT_ALLOWED,             /*  46                              */
		HWMCA_CMD_CDU_IN_PROGRESS,             /*  47                              */
		HWMCA_CMD_MIRRORING_RUNNING,           /*  48                              */
		HWMCA_CMD_COMMUNICATIONS_NOT_ACTIVE,   /*  49                              */
		HWMCA_CMD_RECORD_EXPIRED,              /*  50                              */
		HWMCA_CMD_PARTIAL_CAPACITY,            /*  51                              */
		HWMCA_CMD_ALREADY_ACTIVE,              /*  52                              */
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Rexx I/F Return Code Values.   */
,	/******************************************************************************/
		HWMCA_RX_INVALID_STEM_VAR,             /*  1000                            */
,	/******************************************************************************/
,	/* Miscellaneous defines for the Hardware Management Console APIs.            */
,	/******************************************************************************/
		HWMCA_INFINITE_WAIT,                   /*  -1                              */
		HWMCA_MAX_ID_LEN,                      /*  80                              */
		HWMCA_MAX_COMMUNITY_LEN,               /*  16                              */
		HWMCA_MIN_EVENT_BUF_SIZE,              /*                                  */
		HWMCA_MAX_EVENT_BUF_SIZE,              /*                                  */
		HWMCA_TRUE,                            /*  1                               */
		HWMCA_FALSE,                           /*  0                               */
		HWMCA_API_PORT,                        /*  3161                            */
		HWMCA_QUALIFIER_TYPE_NAME,             /*  1                               */
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Object Data Types.             */
,	/******************************************************************************/
		HWMCA_TYPE_SEQUENCE,                   /*  0x30                            */
		HWMCA_TYPE_INTEGER,                    /*  0x02                            */
		HWMCA_TYPE_OCTETSTRING,                /*  0x04                            */
		HWMCA_TYPE_NULL,                       /*  0x05                            */
		HWMCA_TYPE_OBJECTID,                   /*  0x06                            */
		HWMCA_TYPE_IPADDRESS,                  /*  0x40                            */
		HWMCA_TYPE_COUNTER,                    /*  0x41                            */
		HWMCA_TYPE_GAUGE,                      /*  0x42                            */
		HWMCA_TYPE_TIMETICKS,                  /*  0x43                            */
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Event Notification Types.      */
,	/******************************************************************************/
		HWMCA_EVENT_COMMAND_RESPONSE,          /*  0x00000000                      */
		HWMCA_EVENT_MESSAGE,                   /*  0x00000001                      */
		HWMCA_EVENT_STATUS_CHANGE,             /*  0x00000002                      */
		HWMCA_EVENT_NAME_CHANGE,               /*  0x00000004                      */
		HWMCA_EVENT_ACTIVATE_PROF_CHANGE,      /*  0x00000008                      */
		HWMCA_EVENT_CREATED,                   /*  0x00000010                      */
		HWMCA_EVENT_DESTROYED,                 /*  0x00000020                      */
		HWMCA_EVENT_EXCEPTION_STATE,           /*  0x00000040                      */
		HWMCA_EVENT_ENDED,                     /*  0x00000080                      */
		HWMCA_EVENT_HARDWARE_MESSAGE,          /*  0x00000100                      */
		HWMCA_EVENT_OPSYS_MESSAGE,             /*  0x00000200                      */
		HWMCA_EVENT_NO_REFRESH_MESSAGE,        /*  0x00000400                      */
		HWMCA_EVENT_STARTED,                   /*  0x00000800                      */
		HWMCA_EVENT_HARDWARE_MESSAGE_DELETE,   /*  0x00001000                      */
		HWMCA_EVENT_ALERT,                     /*  0x00002000                      */
		HWMCA_EVENT_SECURITY_EVENT,            /*  0x00004000                      */
		HWMCA_EVENT_CAPACITY_CHANGE,           /*  0x00008000                      */
		HWMCA_EVENT_CAPACITY_RECORD_CHANGE,    /*  0x00010000                      */
		HWMCA_EVENT_DISABLED_WAIT,             /*  0x00040000                      */
		HWMCA_EVENT_ALL_EVENTS,                /*  0x0005FFFF                      */
		HWMCA_DIRECT_INITIALIZE,               /*  0x20000000                      */
		HWMCA_FORCE_CLIENT_PATH,               /*  0x10000000                      */
		HWMCA_SNMP_VERSION_2,                  /*  0x08000000                      */
		HWMCA_TOLERATE_LOST_EVENTS,            /*  0x02000000                      */
		HWMCA_QUALIFIER_SPECIFIED,             /*  0x00800000                      */
		HWMCA_SNMP_USING_TCP,                  /*  0x00400000                      */
		HWMCA_EVENT_NO_COMMAND_RESPONSE,       /*  0x00020000                      */
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Static Object IDs.             */
,	/******************************************************************************/
		HWMCA_OBJECT_PREFIX,             /* "1.3.6.1.4.1.2.6.42."                  */
		HWMCA_CONSOLE_ID,                /* "1.3.6.1.4.1.2.6.42.0"      .x.x       */
		HWMCA_CFG_CPC_GROUP_ID,          /* "1.3.6.1.4.1.2.6.42.1"      .x.x       */
		HWMCA_CFG_CPC_ID,                /* "1.3.6.1.4.1.2.6.42.1.0"    .x.x.*     */
		HWMCA_CPC_IMAGE_GROUP_ID,        /* "1.3.6.1.4.1.2.6.42.2"      .x.x       */
		HWMCA_CPC_IMAGE_ID,              /* "1.3.6.1.4.1.2.6.42.2.0"    .x.x.*     */
		HWMCA_GROUPS_GROUP_ID,           /* "1.3.6.1.4.1.2.6.42.3"      .x.x.*     */
		HWMCA_GROUPS_OBJECT_ID,          /* "1.3.6.1.4.1.2.6.42.3.0"    .x.x.*.*   */
		HWMCA_COMMAND_PREFIX,            /* "1.3.6.1.4.1.2.6.42.4."                */
		HWMCA_ACT_RESET_OBJECT_ID,       /* "1.3.6.1.4.1.2.6.42.5.0"    .x.x.*.*   */
		HWMCA_ACT_IMAGE_OBJECT_ID,       /* "1.3.6.1.4.1.2.6.42.6.0"    .x.x.*.*   */
		HWMCA_ACT_LOAD_OBJECT_ID,        /* "1.3.6.1.4.1.2.6.42.7.0"    .x.x.*.*   */
		HWMCA_ACT_GROUP_OBJECT_ID,       /* "1.3.6.1.4.1.2.6.42.8.0"    .x.x.*.*   */
		HWMCA_CAPACITY_RECORD_OBJECT_ID, /* "1.3.6.1.4.1.2.6.42.9.0"    .x.x.*.*   */
		HWMCA_CFG_VM_GROUP_ID,           /* "1.3.6.1.4.1.2.6.42.10"     .x.x       */
		HWMCA_VM_OBJECT_ID,              /* "1.3.6.1.4.1.2.6.42.10.0"   .x.x.*     */
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Object Attribute ID suffixes.  */
,	/******************************************************************************/
		HWMCA_COMMAND_OBJECT_ID_SUFFIX,             /* "0.1"                       */
		HWMCA_COMMAND_CONDITION_CODE_SUFFIX,        /* "0.2"                       */
		HWMCA_COMMAND_LAST_INDICATOR_SUFFIX,        /* "0.3"                       */
		HWMCA_ENDED_REASON_SUFFIX,                  /* "0.4"                       */
		HWMCA_ENDED_COMPONENT_SUFFIX,               /* "0.5"                       */
		HWMCA_ENDED_TYPE_SUFFIX,                    /* "0.6"                       */
		HWMCA_NAME_SUFFIX,                          /* "1.0"                       */
		HWMCA_PARENT_NAME_SUFFIX,                   /* "2.0"                       */
		HWMCA_OPSYS_NAME_SUFFIX,                    /* "3.0"                       */
		HWMCA_OPSYS_TYPE_SUFFIX,                    /* "4.0"                       */
		HWMCA_OPSYS_LEVEL_SUFFIX,                   /* "5.0"                       */
		HWMCA_SYSPLEX_NAME_SUFFIX,                  /* "6.0"                       */
		HWMCA_STATUS_ERROR_SUFFIX,                  /* "7.0"                       */
		HWMCA_BUSY_SUFFIX,                          /* "8.0"                       */
		HWMCA_MESSAGE_SUFFIX,                       /* "9.0"                       */
		HWMCA_MESSAGE_TYPE_SUFFIX,                  /* "9.1"                       */
		HWMCA_MESSAGE_TEXT_SUFFIX,                  /* "9.2"                       */
		HWMCA_MESSAGE_MSG_ID_SUFFIX,                /* "9.3"                       */
		HWMCA_MESSAGE_DATE_SUFFIX,                  /* "9.4"                       */
		HWMCA_MESSAGE_TIME_SUFFIX,                  /* "9.5"                       */
		HWMCA_MESSAGE_ALARM_SUFFIX,                 /* "9.6"                       */
		HWMCA_MESSAGE_PRIORITY_SUFFIX,              /* "9.7"                       */
		HWMCA_MESSAGE_HELD_SUFFIX,                  /* "9.8"                       */
		HWMCA_MESSAGE_PROMPT_TEXT_SUFFIX,           /* "9.9"                       */
		HWMCA_MESSAGE_OSNAME_TEXT_SUFFIX,           /* "9.10"                      */
		HWMCA_MESSAGE_REFRESH_SUFFIX,               /* "9.11"                      */
		HWMCA_MESSAGE_TIMESTAMP,                    /* "9.12"                      */
		HWMCA_MESSAGE_IMAGE_LIST,                   /* "9.13"                      */
		HWMCA_STATUS_SUFFIX,                        /* "10.0"                      */
		HWMCA_EXPECTED_STATUS_SUFFIX,               /* "11.0"                      */
		HWMCA_IMLMODE_SUFFIX,                       /* "12.0"                      */
		HWMCA_ACTIVATION_PROFILE_SUFFIX,            /* "13.0"                      */
		HWMCA_LAST_ACT_PROFILE_SUFFIX,              /* "14.0"                      */
		HWMCA_IP_ADDRESS_SUFFIX,                    /* "15.0"                      */
		HWMCA_SNA_ADDRESS_SUFFIX,                   /* "16.0"                      */
		HWMCA_MODEL_SUFFIX,                         /* "17.0"                      */
		HWMCA_TYPE_SUFFIX,                          /* "18.0"                      */
		HWMCA_MACHINE_SERIAL_SUFFIX,                /* "19.0"                      */
		HWMCA_CPC_SERIAL_SUFFIX,                    /* "20.0"                      */
		HWMCA_CPC_ID_SUFFIX,                        /* "21.0"                      */
		HWMCA_OBJECT_TYPE_SUFFIX,                   /* "22.0"                      */
		HWMCA_GROUP_CONTENTS_SUFFIX,                /* "23.0"                      */
		HWMCA_ACT_RESET_LIST_SUFFIX,                /* "24.0"                      */
		HWMCA_ACT_IMAGE_LIST_SUFFIX,                /* "25.0"                      */
		HWMCA_ACT_LOAD_LIST_SUFFIX,                 /* "26.0"                      */
		HWMCA_ACT_PROFILE_IOCDS_SUFFIX,             /* "27.0"                      */
		HWMCA_ACT_PROFILE_IPLADDR_SUFFIX,           /* "28.0"                      */
		HWMCA_ACT_PROFILE_IPLPARM_SUFFIX,           /* "29.0"                      */
		HWMCA_WEIGHT_SUFFIX,                        /* "30.0"                      */
		HWMCA_CAPPED_SUFFIX,                        /* "31.0"                      */
		HWMCA_CBU_INSTALLED_SUFFIX,                 /* "32.0"                      */
		HWMCA_CBU_ACTIVATED_SUFFIX,                 /* "33.0"                      */
		HWMCA_CBU_ACTIVATION_DATE_SUFFIX,           /* "34.0"                      */
		HWMCA_CBU_EXPIRATION_DATE_SUFFIX,           /* "35.0"                      */
		HWMCA_NUMBER_CBU_TEST_LEFT_SUFFIX,          /* "36.0"                      */
		HWMCA_REAL_CBU_ACTIVATION_AVAILABLE_SUFFIX, /* "37.0"                      */
		HWMCA_MINIMUM_WEIGHT_SUFFIX,                /* "38.0"                      */
		HWMCA_MAXIMUM_WEIGHT_SUFFIX,                /* "39.0"                      */
		HWMCA_WLM_MANAGED_SUFFIX,                   /* "40.0"                      */
		HWMCA_CURRENT_WEIGHT_SUFFIX,                /* "41.0"                      */
		HWMCA_CURRENT_CAPPED_SUFFIX,                /* "42.0"                      */
		HWMCA_DEFINED_CAPACITY_SUFFIX,              /* "43.0"                      */
		HWMCA_RESERVE_ID_SUFFIX,                    /* "44.0"                      */
		HWMCA_ALERT_SUFFIX,                         /* "45.0"                      */
		HWMCA_SERVICE_REQUIRED_SUFFIX,              /* "46.0"                      */
		HWMCA_DEGRADED_SUFFIX,                      /* "47.0"                      */
		HWMCA_CBU_ENABLED_SUFFIX,                   /* "48.0"                      */
		HWMCA_CLUSTER_NAME_SUFFIX,                  /* "49.0"                      */
		HWMCA_CLUSTER_LIST_SUFFIX,                  /* "50.0"                      */
		HWMCA_PARTITION_ID_SUFFIX,                  /* "51.0"                      */
		HWMCA_ACT_PROFILE_IPLTYPE_SUFFIX,           /* "52.0"                      */
		HWMCA_ACT_PROFILE_WWPN_SUFFIX,              /* "53.0"                      */
		HWMCA_ACT_PROFILE_BPS_SUFFIX,               /* "54.0"                      */
		HWMCA_ACT_PROFILE_LUN_SUFFIX,               /* "55.0"                      */
		HWMCA_ACT_PROFILE_BRLBA_SUFFIX,             /* "56.0"                      */
		HWMCA_ACT_PROFILE_OSLOADPARM_SUFFIX,        /* "57.0"                      */
		HWMCA_EVENT_TEXT_SUFFIX,                    /* "58.0"                      */
		HWMCA_EVENT_TIMESTAMP_SUFFIX,               /* "59.0"                      */
		HWMCA_IFA_WEIGHT_SUFFIX,                    /* "60.0"                      */
		HWMCA_IFA_CAPPED_SUFFIX,                    /* "61.0"                      */
		HWMCA_IFA_MINIMUM_WEIGHT_SUFFIX,            /* "62.0"                      */
		HWMCA_IFA_MAXIMUM_WEIGHT_SUFFIX,            /* "63.0"                      */
		HWMCA_IFA_CURRENT_WEIGHT_SUFFIX,            /* "64.0"                      */
		HWMCA_IFA_CURRENT_CAPPED_SUFFIX,            /* "65.0"                      */
		HWMCA_IFL_WEIGHT_SUFFIX,                    /* "66.0"                      */
		HWMCA_IFL_CAPPED_SUFFIX,                    /* "67.0"                      */
		HWMCA_IFL_MINIMUM_WEIGHT_SUFFIX,            /* "68.0"                      */
		HWMCA_IFL_MAXIMUM_WEIGHT_SUFFIX,            /* "69.0"                      */
		HWMCA_IFL_CURRENT_WEIGHT_SUFFIX,            /* "70.0"                      */
		HWMCA_IFL_CURRENT_CAPPED_SUFFIX,            /* "71.0"                      */
		HWMCA_ICF_WEIGHT_SUFFIX,                    /* "72.0"                      */
		HWMCA_ICF_CAPPED_SUFFIX,                    /* "73.0"                      */
		HWMCA_ICF_MINIMUM_WEIGHT_SUFFIX,            /* "74.0"                      */
		HWMCA_ICF_MAXIMUM_WEIGHT_SUFFIX,            /* "75.0"                      */
		HWMCA_ICF_CURRENT_WEIGHT_SUFFIX,            /* "76.0"                      */
		HWMCA_ICF_CURRENT_CAPPED_SUFFIX,            /* "77.0"                      */
		HWMCA_PROCESSOR_RUNNING_TIME_TYPE,          /* "78.0"                      */
		HWMCA_PROCESSOR_RUNNING_TIME,               /* "79.0"                      */
		HWMCA_END_TIMESLICE_IF_WAITSTATE,           /* "80.0"                      */
		HWMCA_IIP_WEIGHT_SUFFIX,                    /* "81.0"                      */
		HWMCA_IIP_CAPPED_SUFFIX,                    /* "82.0"                      */
		HWMCA_IIP_MINIMUM_WEIGHT_SUFFIX,            /* "83.0"                      */
		HWMCA_IIP_MAXIMUM_WEIGHT_SUFFIX,            /* "84.0"                      */
		HWMCA_IIP_CURRENT_WEIGHT_SUFFIX,            /* "85.0"                      */
		HWMCA_IIP_CURRENT_CAPPED_SUFFIX,            /* "86.0"                      */
		HWMCA_OOCOD_INSTALLED_SUFFIX,               /* "87.0"                      */
		HWMCA_OOCOD_ACTIVATED_SUFFIX,               /* "88.0"                      */
		HWMCA_OOCOD_ENABLED_SUFFIX,                 /* "89.0"                      */
		HWMCA_OOCOD_ACTIVATION_DATE_SUFFIX,         /* "90.0"                      */
		HWMCA_ACT_GROUP_LIST_SUFFIX,                /* "91.0"                      */
		HWMCA_ACT_PROFILE_CAPACITY_SUFFIX,          /* "92.0"                      */
		HWMCA_GROUP_PROFILE_NAME_SUFFIX,            /* "93.0"                      */
		HWMCA_ACT_PROFILE_LOAD_AT_ACTIVATION_SUFFIX,         /* "94.0"             */
		HWMCA_ACT_PROFILE_CENTRAL_STORAGE_SUFFIX,            /* "95.0"             */
		HWMCA_ACT_PROFILE_CENTRAL_STORAGE_RESERVED_SUFFIX,   /* "96.0"             */
		HWMCA_ACT_PROFILE_EXPANDED_STORAGE_SUFFIX,           /* "97.0"             */
		HWMCA_ACT_PROFILE_EXPANDED_STORAGE_RESERVED_SUFFIX,  /* "98.0"             */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_CP_SUFFIX,           /* "99.0"             */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_CP_RESERVED_SUFFIX,  /* "100.0"            */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_IFA_SUFFIX,          /* "101.0"            */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_IFA_RESERVED_SUFFIX, /* "102.0"            */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_IFL_SUFFIX,          /* "103.0"            */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_IFL_RESERVED_SUFFIX, /* "104.0"            */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_ICF_SUFFIX,          /* "105.0"            */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_ICF_RESERVED_SUFFIX, /* "106.0"            */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_IIP_SUFFIX,          /* "107.0"            */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_IIP_RESERVED_SUFFIX, /* "108.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_CP_SUFFIX,              /* "109.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_CP_RESERVED_SUFFIX,     /* "110.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_IFA_SUFFIX,             /* "111.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_IFA_RESERVED_SUFFIX,    /* "112.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_IFL_SUFFIX,             /* "113.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_IFL_RESERVED_SUFFIX,    /* "114.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_ICF_SUFFIX,             /* "115.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_ICF_RESERVED_SUFFIX,    /* "116.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_IIP_SUFFIX,             /* "117.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_IIP_RESERVED_SUFFIX,    /* "118.0"            */
		HWMCA_CAPACITY_RECORD_LIST_SUFFIX,                   /* "119.0"            */
		HWMCA_PERM_SOFTWARE_MODEL_SUFFIX,                    /* "120.0"            */
		HWMCA_PERMBILL_SOFTWARE_MODEL_SUFFIX,                /* "121.0"            */
		HWMCA_PERMALL_SOFTWARE_MODEL_SUFFIX,                 /* "122.0"            */
		HWMCA_PERM_MSU_SUFFIX,                               /* "123.0"            */
		HWMCA_PERMBILL_MSU_SUFFIX,                           /* "124.0"            */
		HWMCA_PERMALL_MSU_SUFFIX,                            /* "125.0"            */
		HWMCA_GEN_PROCESSOR_NUM_SUFFIX,                      /* "126.0"            */
		HWMCA_SAP_PROCESSOR_NUM_SUFFIX,                      /* "127.0"            */
		HWMCA_IFA_PROCESSOR_NUM_SUFFIX,                      /* "128.0"            */
		HWMCA_IFL_PROCESSOR_NUM_SUFFIX,                      /* "129.0"            */
		HWMCA_ICF_PROCESSOR_NUM_SUFFIX,                      /* "130.0"            */
		HWMCA_IIP_PROCESSOR_NUM_SUFFIX,                      /* "131.0"            */
		HWMCA_DEFECTIVE_PROCESSOR_NUM_SUFFIX,                /* "132.0"            */
		HWMCA_SPARE_PROCESSOR_NUM_SUFFIX,                    /* "133.0"            */
		HWMCA_PENDING_PROCESSOR_NUM_SUFFIX,                  /* "134.0"            */
		HWMCA_RECORD_ID_SUFFIX,                              /* "135.0"            */
		HWMCA_RECORD_TYPE_SUFFIX,                            /* "136.0"            */
		HWMCA_RECORD_ACTIVATION_STATUS_SUFFIX,               /* "137.0"            */
		HWMCA_RECORD_ACTIVATION_DATE_SUFFIX,                 /* "138.0"            */
		HWMCA_RECORD_EXPIRE_DATE_SUFFIX,                     /* "139.0"            */
		HWMCA_RECORD_ACT_EXPIRE_DATE_SUFFIX,                 /* "140.0"            */
		HWMCA_RECORD_MAX_REAL_ACT_DAYS_SUFFIX,               /* "141.0"            */
		HWMCA_RECORD_MAX_TEST_ACT_DAYS_SUFFIX,               /* "142.0"            */
		HWMCA_RECORD_REM_REAL_ACT_DAYS_SUFFIX,               /* "143.0"            */
		HWMCA_RECORD_REM_TEST_ACT_DAYS_SUFFIX,               /* "144.0"            */
		HWMCA_CAPACITY_CHANGE_TYPE_SUFFIX,                   /* "145.0"            */
		HWMCA_RECORD_CHANGE_TYPE_SUFFIX,                     /* "146.0"            */
		HWMCA_RECORD_REM_REAL_COUNT_SUFFIX,                  /* "147.0"            */
		HWMCA_RECORD_REM_TEST_COUNT_SUFFIX,                  /* "148.0"            */
		HWMCA_CAPACITY_CHANGE_ALLOWED_SUFFIX,                /* "149.0"            */
		HWMCA_PSW_SUFFIX,                                    /* "150.0"            */
		HWMCA_PROCESSOR_SUFFIX,                              /* "150.1"            */
		HWMCA_VERSION_SUFFIX,                                /* "151.0"            */
		HWMCA_POWER_VERSION_INFO_SUFFIX,                     /* "152.0"            */
		HWMCA_POWER_BUFFER_TAG_SUFFIX,                       /* "153.0"            */
		HWMCA_POWER_STATUS_REGISTER_SUFFIX,                  /* "154.0"            */
		HWMCA_POWER_EVENT_REGISTER_SUFFIX,                   /* "155.0"            */
		HWMCA_POWER_ERROR_REGISTER_SUFFIX,                   /* "156.0"            */
		HWMCA_POWER_EXHAUST_HEAT_INDEX_SUFFIX,               /* "157.0"            */
		HWMCA_POWER_INLET_TEMP_SUFFIX,                       /* "158.0"            */
		HWMCA_POWER_AVG_POWER_SAMPLES_SUFFIX,                /* "159.0"            */
		HWMCA_POWER_PEAK_POWER_SAMPLES_SUFFIX,               /* "160.0"            */
		HWMCA_ALL_IP_ADDRESSES_SUFFIX,                       /* "161.0"            */
		HWMCA_EC_MCL_INFO_SUFFIX,                            /* "162.0"            */
		HWMCA_AUTO_SWITCH_ENABLED_SUFFIX,                    /* "163.0"            */
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Command Object IDs.            */
,	/******************************************************************************/
		HWMCA_ACTIVATE_COMMAND,                /*  "1.3.6.1.4.1.2.6.42.4.1"        */
		HWMCA_DEACTIVATE_COMMAND,              /*  "1.3.6.1.4.1.2.6.42.4.2"        */
		HWMCA_SEND_OPSYS_COMMAND,              /*  "1.3.6.1.4.1.2.6.42.4.3"        */
		HWMCA_RESETNORMAL_COMMAND,             /*  "1.3.6.1.4.1.2.6.42.4.4"        */
		HWMCA_START_COMMAND,                   /*  "1.3.6.1.4.1.2.6.42.4.5"        */
		HWMCA_STOP_COMMAND,                    /*  "1.3.6.1.4.1.2.6.42.4.6"        */
		HWMCA_PSWRESTART_COMMAND,              /*  "1.3.6.1.4.1.2.6.42.4.7"        */
		HWMCA_INITIALIZE_API,                  /*  "1.3.6.1.4.1.2.6.42.4.8"        */
		HWMCA_TERMINATE_API,                   /*  "1.3.6.1.4.1.2.6.42.4.9"        */
		HWMCA_LOAD_COMMAND,                    /*  "1.3.6.1.4.1.2.6.42.4.10"       */
		HWMCA_HW_MESSAGE_REFRESH_COMMAND,      /*  "1.3.6.1.4.1.2.6.42.4.11"       */
		HWMCA_RESETCLEAR_COMMAND,              /*  "1.3.6.1.4.1.2.6.42.4.12"       */
		HWMCA_HW_MESSAGE_DELETE_COMMAND,       /*  "1.3.6.1.4.1.2.6.42.4.13"       */
		HWMCA_ACTIVATE_CBU_COMMAND,            /*  "1.3.6.1.4.1.2.6.42.4.14"       */
		HWMCA_UNDO_CBU_COMMAND,                /*  "1.3.6.1.4.1.2.6.42.4.15"       */
		HWMCA_IMPORT_PROFILE_COMMAND,          /*  "1.3.6.1.4.1.2.6.42.4.16"       */
		HWMCA_EXPORT_PROFILE_COMMAND,          /*  "1.3.6.1.4.1.2.6.42.4.17"       */
		HWMCA_RESERVE_COMMAND,                 /*  "1.3.6.1.4.1.2.6.42.4.18"       */
		HWMCA_EXTERNAL_INTERRUPT_COMMAND,      /*  "1.3.6.1.4.1.2.6.42.4.19"       */
   	HWMCA_SCSI_LOAD_COMMAND,               /*  "1.3.6.1.4.1.2.6.42.4.20"       */
		HWMCA_SCSI_DUMP_COMMAND,               /*  "1.3.6.1.4.1.2.6.42.4.21"       */
		HWMCA_SHUTDOWN_RESTART_COMMAND,        /*  "1.3.6.1.4.1.2.6.42.4.22"       */
		HWMCA_ACTIVATE_OOCOD_COMMAND,          /*  "1.3.6.1.4.1.2.6.42.4.23"       */
		HWMCA_UNDO_OOCOD_COMMAND,              /*  "1.3.6.1.4.1.2.6.42.4.24"       */
		HWMCA_ADD_CAPACITY_COMMAND,            /*  "1.3.6.1.4.1.2.6.42.4.25"       */
		HWMCA_REMOVE_CAPACITY_COMMAND,         /*  "1.3.6.1.4.1.2.6.42.4.26"       */
		HWMCA_LOAD_FROM_CDROM_COMMAND,         /*  "1.3.6.1.4.1.2.6.42.4.99"       */
		HWMCA_ACTIVATE_COMMAND_SUFFIX,           /*  "1"                           */
		HWMCA_DEACTIVATE_COMMAND_SUFFIX,         /*  "2"                           */
		HWMCA_SEND_OPSYS_COMMAND_SUFFIX,         /*  "3"                           */
		HWMCA_RESETNORMAL_COMMAND_SUFFIX,        /*  "4"                           */
		HWMCA_START_COMMAND_SUFFIX,              /*  "5"                           */
		HWMCA_STOP_COMMAND_SUFFIX,               /*  "6"                           */
		HWMCA_PSWRESTART_COMMAND_SUFFIX,         /*  "7"                           */
		HWMCA_INITIALIZE_API_SUFFIX,             /*  "8"                           */
		HWMCA_TERMINATE_API_SUFFIX,              /*  "9"                           */
		HWMCA_LOAD_COMMAND_SUFFIX,               /*  "10"                          */
		HWMCA_HW_MESSAGE_REFRESH_COMMAND_SUFFIX, /*  "11"                          */
		HWMCA_RESETCLEAR_COMMAND_SUFFIX,         /*  "12"                          */
		HWMCA_HW_MESSAGE_DELETE_COMMAND_SUFFIX,  /*  "13"                          */
		HWMCA_ACTIVATE_CBU_COMMAND_SUFFIX,       /*  "14"                          */
		HWMCA_UNDO_CBU_COMMAND_SUFFIX,           /*  "15"                          */
		HWMCA_IMPORT_PROFILE_COMMAND_SUFFIX,     /*  "16"                          */
		HWMCA_EXPORT_PROFILE_COMMAND_SUFFIX,     /*  "17"                          */
		HWMCA_RESERVE_COMMAND_SUFFIX,            /*  "18"                          */
		HWMCA_EXTERNAL_INTERRUPT_COMMAND_SUFFIX, /*  "19"                          */
		HWMCA_SCSI_LOAD_COMMAND_SUFFIX,          /*  "20"                          */
		HWMCA_SCSI_DUMP_COMMAND_SUFFIX,          /*  "21"                          */
		HWMCA_SHUTDOWN_RESTART_COMMAND_SUFFIX,   /*  "22"                          */
		HWMCA_ACTIVATE_OOCOD_COMMAND_SUFFIX,     /*  "23"                          */
		HWMCA_UNDO_OOCOD_COMMAND_SUFFIX,         /*  "24"                          */
		HWMCA_ADD_CAPACITY_COMMAND_SUFFIX,       /*  "25"                          */
		HWMCA_REMOVE_CAPACITY_COMMAND_SUFFIX,    /*  "26"                          */
		HWMCA_LOAD_FROM_CDROM_COMMAND_SUFFIX,    /*  "99"                          */
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Message Event Types.           */
,	/******************************************************************************/
		HWMCA_HARDWARE_MESSAGE,                /*  1                               */
		HWMCA_OPSYS_MESSAGE,                   /*  2                               */
,	/******************************************************************************/
,	/* Defines for the CPC Managed Object Degraded Indicator.                     */
,	/******************************************************************************/
		HWMCA_NOT_DEGRADED,                    /*  0x0000                          */
		HWMCA_DEGRADED_MEM,                    /*  0x0001                          */
		HWMCA_DEGRADED_MBA,                    /*  0x0002                          */
		HWMCA_DEGRADED_NODE,                   /*  0x0004                          */
		HWMCA_DEGRADED_RING,                   /*  0x0008                          */
		HWMCA_DEGRADED_CBU,                    /*  0x0010                          */
		HWMCA_DEGRADED_MRU,                    /*  0x0020                          */
		HWMCA_DEGRADED_AMBIENT,                /*  0x0040                          */
		HWMCA_DEGRADED_MRU_IML,                /*  0x0080                          */
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Status Values.                 */
,	/******************************************************************************/
		HWMCA_STATUS_OPERATING,                /*  0x00000001                      */
		HWMCA_STATUS_NOT_OPERATING,            /*  0x00000002                      */
		HWMCA_STATUS_NO_POWER,                 /*  0x00000004                      */
		HWMCA_STATUS_NOT_ACTIVATED,            /*  0x00000008                      */
		HWMCA_STATUS_EXCEPTIONS,               /*  0x00000010                      */
		HWMCA_STATUS_STATUS_CHECK,             /*  0x00000020                      */
		HWMCA_STATUS_SERVICE,                  /*  0x00000040                      */
		HWMCA_STATUS_LINKNOTACTIVE,            /*  0x00000080                      */
		HWMCA_STATUS_POWERSAVE,                /*  0x00000100                      */
		HWMCA_STATUS_SERIOUSALERT,             /*  0x00000200                      */
		HWMCA_STATUS_ALERT,                    /*  0x00000400                      */
		HWMCA_STATUS_ENVALERT,                 /*  0x00000800                      */
		HWMCA_STATUS_SERVICE_REQ,              /*  0x00001000                      */
		HWMCA_STATUS_DEGRADED,                 /*  0x00002000                      */
		HWMCA_STATUS_STORAGE_EXCEEDED,         /*  0x01000000                      */
		HWMCA_STATUS_LOGOFF_TIMEOUT,           /*  0x02000000                      */
		HWMCA_STATUS_FORCED_SLEEP,             /*  0x04000000                      */
		HWMCA_STATUS_IMAGE_NOT_OPERATING,      /*  0x08000000                      */
		HWMCA_STATUS_IMAGE_NOT_ACTIVATED,      /*  0x10000000                      */
		HWMCA_STATUS_IMAGE_NOT_CAPABLE,        /*  0x20000000                      */
		HWMCA_STATUS_UNKNOWN,                  /*  0x40000000                      */
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console IML Mode Values.               */
,	/******************************************************************************/
		HWMCA_IML_ESA390_MODE,                 /*  1                               */
		HWMCA_IML_S370_MODE,                   /*  2                               */
		HWMCA_IML_FM_MODE,                     /*  6                               */
		HWMCA_IML_FMAE_MODE,                   /*  7                               */
		HWMCA_IML_HM_MODE,                     /*  8                               */
		HWMCA_IML_HMEA_MODE,                   /*  9                               */
		HWMCA_IML_HMEX_MODE,                   /*  10                              */
		HWMCA_IML_LPAR_MODE,                   /*  11                              */
		HWMCA_IML_ESA390TPF_MODE,              /*  12                              */
		HWMCA_IML_CF_PROD_MODE,                /*  13                              */
		HWMCA_IML_FMEX_MODE,                   /*  14                              */
		HWMCA_IML_HMAS_MODE,                   /*  15                              */
		HWMCA_IML_LINUXO_MODE,                 /*  16                              */
		HWMCA_IML_ZVM_MODE,                    /*  18                              */
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console IPL Type Values.               */
,	/******************************************************************************/
		HWMCA_IPLTYPE_STANDARD,                /*   1                              */
		HWMCA_IPLTYPE_SCSI,                    /*   2                              */
		HWMCA_IPLTYPE_SCSIDUMP,                /*   3                             */
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Object Type Values.            */
,	/******************************************************************************/
		HWMCA_CPC_GROUP,                       /*   1                              */
		HWMCA_CPC_IMAGE_GROUP,                 /*   2                              */
		HWMCA_CPC_USER_GROUP,                  /*   3                              */
		HWMCA_CPC_IMAGE_USER_GROUP,            /*   4                              */
		HWMCA_CPC_OBJECT,                      /*   5                              */
		HWMCA_CPC_IMAGE_OBJECT,                /*   6                              */
		HWMCA_CF_OBJECT,                       /*   7                              */
		HWMCA_ACT_PROFILE_RESET,               /*   8                              */
		HWMCA_ACT_PROFILE_IMAGE,               /*   9                              */
		HWMCA_ACT_PROFILE_LOAD,                /*  10                              */
		HWMCA_ACT_PROFILE_GROUP,               /*  11                              */
		HWMCA_CAPACITY_RECORD,                 /*  12                              */
		HWMCA_VM_GROUP,                        /*  13                              */
		HWMCA_VM_OBJECT,                       /*  14                              */
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Shutdown/Restart Types.        */
,	/******************************************************************************/
		HWMCA_RESTART_APPLICATION,             /*   1                              */
		HWMCA_RESTART_CONSOLE,                 /*   2                              */
		HWMCA_SHUTDOWN_CONSOLE,                /*   3                              */
		HWMCA_RESTART_APPLICATION_ALTERNATE,   /*   4                              */
		HWMCA_RESTART_CONSOLE_ALTERNATE,       /*   5                              */
		HWMCA_SHUTDOWN_CONSOLE_ALTERNATE,      /*   6                              */
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Ended Event Reasons.           */
,	/******************************************************************************/
		HWMCA_ENDED_USER,                      /*   1                              */
		HWMCA_ENDED_AUTOMATION,                /*   2                              */
		HWMCA_ENDED_OTHER,                     /*   3                              */
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Processor Running Time types.  */
,	/******************************************************************************/
		HWMCA_DETERMINED_SYSTEM,               /*   0                              */
		HWMCA_DETERMINED_USER,                 /*   1                              */
,	/******************************************************************************/
,	/* Defines for the type of capacity record.                                   */
,	/******************************************************************************/
		HWMCA_CAPACITY_RECORD_TYPE_CBU,                /*  1                       */
		HWMCA_CAPACITY_RECORD_TYPE_OOCOD,              /*  2                       */
		HWMCA_CAPACITY_RECORD_TYPE_PLANNED_EVENT,      /*  3                       */
		HWMCA_CAPACITY_RECORD_TYPE_LOANER,             /*  4                       */
,	/******************************************************************************/
,	/* Defines for the activation status of a capacity record.                    */
,	/******************************************************************************/
		HWMCA_CAPACITY_RECORD_STATUS_NOT_ACTIVATED,    /*  1                       */
		HWMCA_CAPACITY_RECORD_STATUS_REAL,             /*  2                       */
		HWMCA_CAPACITY_RECORD_STATUS_TEST,             /*  3                       */
		HWMCA_CAPACITY_RECORD_STATUS_CAN_BE_ACTIVATED, /*  4                       */
,	/******************************************************************************/
,	/* Defines for the type of change for a HWMCA_EVENT_CAPACITY_CHANGE event.    */
,	/******************************************************************************/
		HWMCA_CAPACITY_FENCED_BOOK,                    /*  0                       */
		HWMCA_CAPACITY_DEFECTIVE_PROCESSOR,            /*  1                       */
		HWMCA_CAPACITY_CONCURRENT_BOOK_REPLACE,        /*  2                       */
		HWMCA_CAPACITY_CONCURRENT_BOOK_ADD,            /*  3                       */
		HWMCA_CAPACITY_CHECK_STOP,                     /*  4                       */
		HWMCA_CAPACITY_CHANGES_ALLOWED,                /*  5                       */
		HWMCA_CAPACITY_CHANGES_NOT_ALLOWED,            /*  6                       */
,	/******************************************************************************/
,	/* Defines for the type of change for a HWMCA_EVENT_CAPACITY_RECORD_CHANGE    */
,	/* event.                                                                     */
,	/******************************************************************************/
		HWMCA_CAPACITY_RECORD_ADD,                     /*  0                       */
		HWMCA_CAPACITY_RECORD_DELTA,                   /*  1                       */
		HWMCA_CAPACITY_RECORD_DELETE,                  /*  2                       */
		HWMCA_CAPACITY_RECORD_ACCOUNTING,              /*  3                       */
		HWMCA_CAPACITY_ACTIVATION_LEVEL,               /*  4                       */
		HWMCA_CAPACITY_PRIORITY_PENDING,               /*  5                       */
		HWMCA_CAPACITY_RECORD_OTHER                    /*  6                       */


	HWMCA_API_PORT = 3161

	use arg argTarget, argCommunity, argEventMask, argTimeOut, argOptions

   if arg() < 3 then raise syntax 93.901 array ( '3-5' )
   if arg() > 5 then raise syntax 93.902 array ( '3-5' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'MIBid' )
   if arg(2,'Omitted') then raise syntax 93.903 array ( 'Suffix' )
   if arg(3,'Omitted') then raise syntax 93.903 array ( 'EventMask' )

	GLB.TraceOpt = 'o'
	GLB.LoggingOpt = .TRUE
   GLB.Terminate = .FALSE

   if arg(5,'Exists') then do
		do while length(argOptions) > 0
			parse var argOptions Option argOptions
			select
				when abbrev('TRACE', Option) then GLB.TraceOpt = 'i'
				when abbrev('NOTRACE', Option, 3) then GLB.TraceOpt = 'o'
				when abbrev('LOG', Option) then GLB.LoggingOpt = .TRUE
				when abbrev('NOLOG', Option, 3) then GLB.LoggingOpt = .FALSE
				otherwise
				raise syntax 93.914 array ('Options', "TRACE, NOTRACE", Option)
				end
			end
		end

	RC = trace(GLB.TraceOpt)

	call RxHwmcaDefineVars

	InitVar.EventMask = 0
	do i = 1 to words(argEventMask)
		wEventMask = word(argEventMask,i)
   	select
   		when wEventMask = 'HWMCA_EVENT_COMMAND_RESPONSE'        then InitVar.EventMask = InitVar.EventMask + HWMCA_EVENT_COMMAND_RESPONSE
   		when wEventMask = 'HWMCA_EVENT_MESSAGE'                 then InitVar.EventMask = InitVar.EventMask + HWMCA_EVENT_MESSAGE
   		when wEventMask = 'HWMCA_EVENT_STATUS_CHANGE'           then InitVar.EventMask = InitVar.EventMask + HWMCA_EVENT_STATUS_CHANGE
   		when wEventMask = 'HWMCA_EVENT_NAME_CHANGE'             then InitVar.EventMask = InitVar.EventMask + HWMCA_EVENT_NAME_CHANGE
   		when wEventMask = 'HWMCA_EVENT_ACTIVATE_PROF_CHANGE'    then InitVar.EventMask = InitVar.EventMask + HWMCA_EVENT_ACTIVATE_PROF_CHANGE
   		when wEventMask = 'HWMCA_EVENT_CREATED'                 then InitVar.EventMask = InitVar.EventMask + HWMCA_EVENT_CREATED
   		when wEventMask = 'HWMCA_EVENT_DESTROYED'               then InitVar.EventMask = InitVar.EventMask + HWMCA_EVENT_DESTROYED
   		when wEventMask = 'HWMCA_EVENT_EXCEPTION_STATE'         then InitVar.EventMask = InitVar.EventMask + HWMCA_EVENT_EXCEPTION_STATE
   		when wEventMask = 'HWMCA_EVENT_ENDED'                   then InitVar.EventMask = InitVar.EventMask + HWMCA_EVENT_ENDED
   		when wEventMask = 'HWMCA_EVENT_HARDWARE_MESSAGE'        then InitVar.EventMask = InitVar.EventMask + HWMCA_EVENT_HARDWARE_MESSAGE
   		when wEventMask = 'HWMCA_EVENT_OPSYS_MESSAGE'           then InitVar.EventMask = InitVar.EventMask + HWMCA_EVENT_OPSYS_MESSAGE
   		when wEventMask = 'HWMCA_EVENT_NO_REFRESH_MESSAGE'      then InitVar.EventMask = InitVar.EventMask + HWMCA_EVENT_NO_REFRESH_MESSAGE
   		when wEventMask = 'HWMCA_EVENT_STARTED'                 then InitVar.EventMask = InitVar.EventMask + HWMCA_EVENT_STARTED
   		when wEventMask = 'HWMCA_EVENT_HARDWARE_MESSAGE_DELETE' then InitVar.EventMask = InitVar.EventMask + HWMCA_EVENT_HARDWARE_MESSAGE_DELETE
   		when wEventMask = 'HWMCA_EVENT_SECURITY_EVENTS'         then InitVar.EventMask = InitVar.EventMask + HWMCA_EVENT_SECURITY_EVENTS
   		when wEventMask = 'HWMCA_EVENT_ALL_EVENTS'              then InitVar.EventMask = InitVar.EventMask + HWMCA_EVENT_ALL_EVENTS
   		when wEventMask = 'HWMCA_DIRECT_INITIALIZE'             then InitVar.EventMask = InitVar.EventMask + HWMCA_DIRECT_INITIALIZE
   		when wEventMask = 'HWMCA_FORCE_CLIENT_PATH'             then InitVar.EventMask = InitVar.EventMask + HWMCA_FORCE_CLIENT_PATH
   		when wEventMask = 'HWMCA_SNMP_VERSION_2'                then InitVar.EventMask = InitVar.EventMask + HWMCA_SNMP_VERSION_2
   		when wEventMask = 'HWMCA_TOLERATE_LOST_EVENTS'          then InitVar.EventMask = InitVar.EventMask + HWMCA_TOLERATE_LOST_EVENTS
   		otherwise
   		InitVar.EventMask = argEventMask
   		leave
   		end
   	end

	InitVar.Target = argTarget
	InitVar.Community = argCommunity

	ReInitVar.EventMask = InitVar.EventMask
	ReInitVar.Target = InitVar.Target
	ReInitVar.Community = InitVar.Community

	self~Target = InitVar.Target
	self~Community = InitVar.Community
	self~EventMask = InitVar.EventMask

	if arg(4,'Exists') then GLB.TimeOut = argTimeOut

  	parse source Src.Env Src.Mode Src.Path
  	Src.Exec = filespec('name', Src.Path)
   LogId = left('['SysQueryProcess('PID')'/'SysQueryProcess('TID')']',15)
  	Log.Header = LogId left(Src.Exec,12)  '  '


--
::METHOD Log

	expose Log. GLB.

	RC = trace(GLB.TraceOpt)

	use arg LogRecord
--	Log.Stream~say(substr(date('S'),1,4)'.'right(date('D'),3,'0') time() Log.Header LogRecord)
	say substr(date('S'),1,4)'.'right(date('D'),3,'0') time() Log.Header LogRecord
	return 0


--
::METHOD TraceOpt

	expose GLB.

	use arg argTraceOpt

   if arg() > 1 then raise syntax 93.902 array ( '1' )

	if arg(1,'Exists') then do
		GLB.TraceOpt = argTraceOpt
		RC = trace(GLB.TraceOpt)
		end

	return GLB.TraceOpt


--
::METHOD Timeout

	expose GLB.

	use arg argTimeOut

   if arg() > 1 then raise syntax 93.902 array ( '1' )
	if arg(1,'Exists') then do
		GLB.TimeOut = argTimeOut
		RC = trace(GLB.TraceOpt)
		end

	return GLB.TimeOut


--
::METHOD Initialize

	expose InitVar. GLB.,
		HWMCA_DE_NO_ERROR

	RC = trace(GLB.TraceOpt)

	use arg argTimeOut

   if arg() > 1 then raise syntax 93.902 array ( 1 )

	if arg(1,'Exists') then do
		GLB.TimeOut = argTimeOut
		end
	else do
		if GLB.TimeOut = '' then GLB.TimeOut = '7000'
		end

   InitVar.Reserved = 0

	if glb.TraceOpt~translate = 'I' then do InitVarid over InitVar.
		say InitVarid InitVar.InitVarid
		end

   RC = RxHwmcaInitialize('INITVAR.', GLB.TimeOut);
   if RC = HWMCA_DE_NO_ERROR then GLB.Terminate = .TRUE
	self~EventMask = InitVar.EventMask
	return RC


--
::METHOD ReInitialize

	expose InitVar. ReInitVar. GLB.

	RC = trace(GLB.TraceOpt)

	use arg argTimeOut

   if arg() > 1 then raise syntax 93.902 array ( 1 )

	InitVar.EventMask = ReInitVar.EventMask
	InitVar.Target = ReInitVar.Target
	InitVar.Community = ReInitVar.Community

	self~Initialize(argTimeOut)
	return RC

--
::METHOD uninit

	expose InitVar. GLB.

	RC = trace(GLB.TraceOpt)

   if GLB.Terminate then self~Terminate
	return


--
::METHOD Command PRIVATE

	expose InitVar. GLB.,
		HWMCA_CMD_NO_ERROR,
		HWMCA_EVENT_COMMAND_RESPONSE

	RC = trace(GLB.TraceOpt)

	use arg Objectid, CommandId, CMDINPUT.

	RC = RxHwmcaCommand('INITVAR.', ObjectId, CommandId, 'CMDINPUT.', GLB.TimeOut)
	if RC = HWMCA_CMD_NO_ERROR then do
		RC = RxHwmcaWaitEvent('INITVAR.', 'OUTPUT.', GLB.TimeOut);
--do i = 1 to OUTPUT.0
--	say "OUTPUT."i".TYPE =" OUTPUT.i.TYPE
--	say "OUTPUT."i".DATA =" OUTPUT.i.DATA
--	end
		if RC = HWMCA_CMD_NO_ERROR then do
			OUTPUT. = self~C2Rexx(OUTPUT.)
			if OUTPUT.2.DATA = HWMCA_EVENT_COMMAND_RESPONSE then do
				if OUTPUT.1.DATA = ObjectId then do
					if OUTPUT.4.DATA = CommandId then do
						RC = OUTPUT.6.DATA
						end
					end
				end
			end
		end

--	MsgId = "HWMC4"CommandId~substr(CommandId~lastpos('.')+1)~right(3,'0')
--	MsgText = self~TranslateCommand(CommandId) "Command issued for MIB" Objectid
--	self~log(MsgId MsgText "RC =" RC)

	return RC


--
::METHOD Get

	expose InitVar. GLB.,
		HWMCA_CFG_CPC_GROUP_ID,
		HWMCA_GROUP_CONTENTS_SUFFIX,
		HWMCA_DE_NO_ERROR

	RC = trace(GLB.TraceOpt)

	use arg argObjectId, argTimeOut

   if arg() < 1 then raise syntax 93.901 array ( '1-2' )
   if arg() > 2 then raise syntax 93.902 array ( '1-2' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectId' )

	if arg(2,'Exists') then do
		TimeOut = argTimeOut
		end
	else TimeOut = GLB.TimeOut

   RC = RxHwmcaGet('INITVAR.', argObjectId, OUTPUT., TimeOut)
   if RC \= HWMCA_DE_NO_ERROR  then raise syntax 44.1 array ('RxHwmcaGet in Get. ObjectId='argObjectId', RC='RC) return
  	OUTPUT. = self~C2Rexx(OUTPUT.)
	return OUTPUT.


--
::METHOD GetNext

	expose InitVar. GLB.,
		HWMCA_CFG_CPC_GROUP_ID,
		HWMCA_GROUP_CONTENTS_SUFFIX,
		HWMCA_DE_NO_ERROR,
		HWMCA_DE_NO_SUCH_OBJECT,
		HWMCA_DE_TIMEOUT

	RC = trace(GLB.TraceOpt)

	use arg argObjectId, argTimeOut

   if arg() < 1 then raise syntax 93.901 array ( '1-2' )
   if arg() > 2 then raise syntax 93.902 array ( '1-2' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectId' )

	if arg(2,'Exists') then do
		TimeOut = argTimeOut
		end
	else TimeOut = GLB.TimeOut

   do 3
   	RC = RxHwmcaGetNext('INITVAR.', argObjectId, OUTPUT., TimeOut)
   	select
	   	when RC = HWMCA_DE_NO_ERROR then leave
   		when RC = HWMCA_DE_NO_SUCH_OBJECT then do
   			OUTPUT.0 = 0
   			leave
   			end
   		when RC = HWMCA_DE_TIMEOUT then do
   			OUTPUT.0 = 0
   			iterate
   			end
   		otherwise
   		raise syntax 44.1 array ('RxHwmcaGetNext in GetNext. ObjectId='argObjectId', RC='RC) return
   		leave
   		end
   	end
	OUTPUT. = self~C2Rexx(OUTPUT.)
	return OUTPUT.


--
::METHOD Set

	expose InitVar. GLB.,
		HWMCA_DE_NO_ERROR,
		HWMCA_TYPE_INTEGER,                    /*  0x02                            */
		HWMCA_TYPE_OCTETSTRING,                /*  0x04                            */

	RC = trace(GLB.TraceOpt)

	use arg argObjectId, argDataType, argData, argTimeOut

   if arg() < 3 then raise syntax 93.901 array ( '3-4' )
   if arg() > 4 then raise syntax 93.902 array ( '3-4' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectId' )
   if arg(2,'Omitted') then raise syntax 93.903 array ( 'Data Type' )
   if arg(3,'Omitted') then raise syntax 93.903 array ( 'Data' )

	if arg(4,'Exists') then do
		TimeOut = argTimeOut
		end
	else TimeOut = GLB.TimeOut

	select
		when argDataType = 'HWMCA_TYPE_INTEGER' then argDataType = HWMCA_TYPE_INTEGER
		when argDataType = 'HWMCA_TYPE_OCTETSTRING' then argDataType = HWMCA_TYPE_OCTETSTRING
		when argDataType = HWMCA_TYPE_INTEGER then nop
		when argDataType = HWMCA_TYPE_OCTETSTRING then nop
		otherwise
		raise syntax 93.914 array ('Data Type', "HWMCA_TYPE_INTEGER, HWMCA_TYPE_OCTETSTRING", argDataType)
		end

   RC = RxHwmcaSet('INITVAR.', argObjectId, argDataType, argData, TimeOut)
   if RC \= HWMCA_DE_NO_ERROR  then raise syntax 44.1 array ('RxHwmcaSet in Set. ObjectId='argObjectId', RC='RC) return

	return RC


--
::METHOD BuildId


--
::METHOD BuildAttributeId

	expose GLB. MIB.,
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Static Object IDs.             */
,	/******************************************************************************/
		HWMCA_OBJECT_PREFIX,           /*  "1.3.6.1.4.1.2.6.42."                   */
		HWMCA_CONSOLE_ID,              /*  "1.3.6.1.4.1.2.6.42.0"      .x.x        */
		HWMCA_CFG_CPC_GROUP_ID,        /*  "1.3.6.1.4.1.2.6.42.1"      .x.x        */
		HWMCA_CFG_CPC_ID,              /*  "1.3.6.1.4.1.2.6.42.1.0"    .x.x.*      */
		HWMCA_CPC_IMAGE_GROUP_ID,      /*  "1.3.6.1.4.1.2.6.42.2"      .x.x        */
		HWMCA_CPC_IMAGE_ID,            /*  "1.3.6.1.4.1.2.6.42.2.0"    .x.x.*      */
		HWMCA_GROUPS_GROUP_ID,         /*  "1.3.6.1.4.1.2.6.42.3"      .x.x.*      */
		HWMCA_GROUPS_OBJECT_ID,        /*  "1.3.6.1.4.1.2.6.42.3.0"    .x.x.*.*    */
		HWMCA_COMMAND_PREFIX,          /*  "1.3.6.1.4.1.2.6.42.4."                 */
		HWMCA_ACT_RESET_OBJECT_ID,     /*  "1.3.6.1.4.1.2.6.42.5.0"    .x.x.*.*    */
		HWMCA_ACT_IMAGE_OBJECT_ID,     /*  "1.3.6.1.4.1.2.6.42.6.0"    .x.x.*.*    */
		HWMCA_ACT_LOAD_OBJECT_ID,      /*  "1.3.6.1.4.1.2.6.42.7.0"    .x.x.*.*    */
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Object Attribute ID suffixes.  */
,	/******************************************************************************/
		HWMCA_COMMAND_OBJECT_ID_SUFFIX,             /* "0.1"                       */
		HWMCA_COMMAND_CONDITION_CODE_SUFFIX,        /* "0.2"                       */
		HWMCA_COMMAND_LAST_INDICATOR_SUFFIX,        /* "0.3"                       */
		HWMCA_NAME_SUFFIX,                          /* "1.0"                       */
		HWMCA_PARENT_NAME_SUFFIX,                   /* "2.0"                       */
		HWMCA_OPSYS_NAME_SUFFIX,                    /* "3.0"                       */
		HWMCA_OPSYS_TYPE_SUFFIX,                    /* "4.0"                       */
		HWMCA_OPSYS_LEVEL_SUFFIX,                   /* "5.0"                       */
		HWMCA_SYSPLEX_NAME_SUFFIX,                  /* "6.0"                       */
		HWMCA_STATUS_ERROR_SUFFIX,                  /* "7.0"                       */
		HWMCA_BUSY_SUFFIX,                          /* "8.0"                       */
		HWMCA_MESSAGE_SUFFIX,                       /* "9.0"                       */
		HWMCA_MESSAGE_TYPE_SUFFIX,                  /* "9.1"                       */
		HWMCA_MESSAGE_TEXT_SUFFIX,                  /* "9.2"                       */
		HWMCA_MESSAGE_MSG_ID_SUFFIX,                /* "9.3"                       */
		HWMCA_MESSAGE_DATE_SUFFIX,                  /* "9.4"                       */
		HWMCA_MESSAGE_TIME_SUFFIX,                  /* "9.5"                       */
		HWMCA_MESSAGE_ALARM_SUFFIX,                 /* "9.6"                       */
		HWMCA_MESSAGE_PRIORITY_SUFFIX,              /* "9.7"                       */
		HWMCA_MESSAGE_HELD_SUFFIX,                  /* "9.8"                       */
		HWMCA_MESSAGE_PROMPT_TEXT_SUFFIX,           /* "9.9"                       */
		HWMCA_MESSAGE_OSNAME_TEXT_SUFFIX,           /* "9.10"                      */
		HWMCA_MESSAGE_REFRESH_SUFFIX,               /* "9.11"                      */
		HWMCA_MESSAGE_TIMESTAMP,                    /* "9.12"                      */
		HWMCA_MESSAGE_IMAGE_LIST,                   /* "9.13"                      */
		HWMCA_STATUS_SUFFIX,                        /* "10.0"                      */
		HWMCA_EXPECTED_STATUS_SUFFIX,               /* "11.0"                      */
		HWMCA_IMLMODE_SUFFIX,                       /* "12.0"                      */
		HWMCA_ACTIVATION_PROFILE_SUFFIX,            /* "13.0"                      */
		HWMCA_LAST_ACT_PROFILE_SUFFIX,              /* "14.0"                      */
		HWMCA_IP_ADDRESS_SUFFIX,                    /* "15.0"                      */
		HWMCA_SNA_ADDRESS_SUFFIX,                   /* "16.0"                      */
		HWMCA_MODEL_SUFFIX,                         /* "17.0"                      */
		HWMCA_TYPE_SUFFIX,                          /* "18.0"                      */
		HWMCA_MACHINE_SERIAL_SUFFIX,                /* "19.0"                      */
		HWMCA_CPC_SERIAL_SUFFIX,                    /* "20.0"                      */
		HWMCA_CPC_ID_SUFFIX,                        /* "21.0"                      */
		HWMCA_OBJECT_TYPE_SUFFIX,                   /* "22.0"                      */
		HWMCA_GROUP_CONTENTS_SUFFIX,                /* "23.0"                      */
		HWMCA_ACT_RESET_LIST_SUFFIX,                /* "24.0"                      */
		HWMCA_ACT_IMAGE_LIST_SUFFIX,                /* "25.0"                      */
		HWMCA_ACT_LOAD_LIST_SUFFIX,                 /* "26.0"                      */
		HWMCA_ACT_PROFILE_IOCDS_SUFFIX,             /* "27.0"                      */
		HWMCA_ACT_PROFILE_IPLADDR_SUFFIX,           /* "28.0"                      */
		HWMCA_ACT_PROFILE_IPLPARM_SUFFIX,           /* "29.0"                      */
		HWMCA_WEIGHT_SUFFIX,                        /* "30.0"                      */
		HWMCA_CAPPED_SUFFIX,                        /* "31.0"                      */
		HWMCA_CBU_INSTALLED_SUFFIX,                 /* "32.0"                      */
		HWMCA_CBU_ACTIVATED_SUFFIX,                 /* "33.0"                      */
		HWMCA_CBU_ACTIVATION_DATE_SUFFIX,           /* "34.0"                      */
		HWMCA_CBU_EXPIRATION_DATE_SUFFIX,           /* "35.0"                      */
		HWMCA_NUMBER_CBU_TEST_LEFT_SUFFIX,          /* "36.0"                      */
		HWMCA_REAL_CBU_ACTIVATION_AVAILABLE_SUFFIX, /* "37.0"                      */
		HWMCA_MINIMUM_WEIGHT_SUFFIX,                /* "38.0"                      */
		HWMCA_MAXIMUM_WEIGHT_SUFFIX,                /* "39.0"                      */
		HWMCA_WLM_MANAGED_SUFFIX,                   /* "40.0"                      */
		HWMCA_CURRENT_WEIGHT_SUFFIX,                /* "41.0"                      */
		HWMCA_CURRENT_CAPPED_SUFFIX,                /* "42.0"                      */
		HWMCA_DEFINED_CAPACITY_SUFFIX,              /* "43.0"                      */
		HWMCA_RESERVE_ID_SUFFIX,                    /* "44.0"                      */
		HWMCA_ALERT_SUFFIX,                         /* "45.0"                      */
		HWMCA_SERVICE_REQUIRED_SUFFIX,              /* "46.0"                      */
		HWMCA_DEGRADED_SUFFIX,                      /* "47.0"                      */
		HWMCA_CBU_ENABLED_SUFFIX,                   /* "48.0"                      */
		HWMCA_CLUSTER_NAME_SUFFIX,                  /* "49.0"                      */
		HWMCA_CLUSTER_LIST_SUFFIX,                  /* "50.0"                      */
		HWMCA_PARTITION_ID_SUFFIX,                  /* "51.0"                      */
		HWMCA_ACT_PROFILE_IPLTYPE_SUFFIX,           /* "52.0"                      */
		HWMCA_ACT_PROFILE_WWPN_SUFFIX,              /* "53.0"                      */
		HWMCA_ACT_PROFILE_BPS_SUFFIX,               /* "54.0"                      */
		HWMCA_ACT_PROFILE_LUN_SUFFIX,               /* "55.0"                      */
		HWMCA_ACT_PROFILE_BRLBA_SUFFIX,             /* "56.0"                      */
		HWMCA_ACT_PROFILE_OSLOADPARM_SUFFIX,        /* "57.0"                      */
		HWMCA_EVENT_TEXT_SUFFIX,                    /* "58.0"                      */
		HWMCA_EVENT_TIMESTAMP_SUFFIX,               /* "59.0"                      */
		HWMCA_IFA_WEIGHT_SUFFIX,                    /* "60.0"                      */
		HWMCA_IFA_CAPPED_SUFFIX,                    /* "61.0"                      */
		HWMCA_IFA_MINIMUM_WEIGHT_SUFFIX,            /* "62.0"                      */
		HWMCA_IFA_MAXIMUM_WEIGHT_SUFFIX,            /* "63.0"                      */
		HWMCA_IFA_CURRENT_WEIGHT_SUFFIX,            /* "64.0"                      */
		HWMCA_IFA_CURRENT_CAPPED_SUFFIX,            /* "65.0"                      */
		HWMCA_IFL_WEIGHT_SUFFIX,                    /* "66.0"                      */
		HWMCA_IFL_CAPPED_SUFFIX,                    /* "67.0"                      */
		HWMCA_IFL_MINIMUM_WEIGHT_SUFFIX,            /* "68.0"                      */
		HWMCA_IFL_MAXIMUM_WEIGHT_SUFFIX,            /* "69.0"                      */
		HWMCA_IFL_CURRENT_WEIGHT_SUFFIX,            /* "70.0"                      */
		HWMCA_IFL_CURRENT_CAPPED_SUFFIX,            /* "71.0"                      */
		HWMCA_ICF_WEIGHT_SUFFIX,                    /* "72.0"                      */
		HWMCA_ICF_CAPPED_SUFFIX,                    /* "73.0"                      */
		HWMCA_ICF_MINIMUM_WEIGHT_SUFFIX,            /* "74.0"                      */
		HWMCA_ICF_MAXIMUM_WEIGHT_SUFFIX,            /* "75.0"                      */
		HWMCA_ICF_CURRENT_WEIGHT_SUFFIX,            /* "76.0"                      */
		HWMCA_ICF_CURRENT_CAPPED_SUFFIX,            /* "77.0"                      */
		HWMCA_PROCESSOR_RUNNING_TIME_TYPE,          /* "78.0"                      */
		HWMCA_PROCESSOR_RUNNING_TIME,               /* "79.0"                      */
		HWMCA_END_TIMESLICE_IF_WAITSTATE,           /* "80.0"                      */
		HWMCA_IIP_WEIGHT_SUFFIX,                    /* "81.0"                      */
		HWMCA_IIP_CAPPED_SUFFIX,                    /* "82.0"                      */
		HWMCA_IIP_MINIMUM_WEIGHT_SUFFIX,            /* "83.0"                      */
		HWMCA_IIP_MAXIMUM_WEIGHT_SUFFIX,            /* "84.0"                      */
		HWMCA_IIP_CURRENT_WEIGHT_SUFFIX,            /* "85.0"                      */
		HWMCA_IIP_CURRENT_CAPPED_SUFFIX,            /* "86.0"                      */
		HWMCA_OOCOD_INSTALLED_SUFFIX,               /* "87.0"                      */
		HWMCA_OOCOD_ACTIVATED_SUFFIX,               /* "88.0"                      */
		HWMCA_OOCOD_ENABLED_SUFFIX,                 /* "89.0"                      */
		HWMCA_OOCOD_ACTIVATION_DATE_SUFFIX,         /* "90.0"                      */
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Command Object IDs.            */
,	/******************************************************************************/
		HWMCA_ACTIVATE_COMMAND,                /*  "1.3.6.1.4.1.2.6.42.4.1"        */
		HWMCA_DEACTIVATE_COMMAND,              /*  "1.3.6.1.4.1.2.6.42.4.2"        */
		HWMCA_SEND_OPSYS_COMMAND,              /*  "1.3.6.1.4.1.2.6.42.4.3"        */
		HWMCA_RESETNORMAL_COMMAND,             /*  "1.3.6.1.4.1.2.6.42.4.4"        */
		HWMCA_START_COMMAND,                   /*  "1.3.6.1.4.1.2.6.42.4.5"        */
		HWMCA_STOP_COMMAND,                    /*  "1.3.6.1.4.1.2.6.42.4.6"        */
		HWMCA_PSWRESTART_COMMAND,              /*  "1.3.6.1.4.1.2.6.42.4.7"        */
		HWMCA_INITIALIZE_API,                  /*  "1.3.6.1.4.1.2.6.42.4.8"        */
		HWMCA_TERMINATE_API,                   /*  "1.3.6.1.4.1.2.6.42.4.9"        */
		HWMCA_LOAD_COMMAND,                    /*  "1.3.6.1.4.1.2.6.42.4.10"       */
		HWMCA_HW_MESSAGE_REFRESH_COMMAND,      /*  "1.3.6.1.4.1.2.6.42.4.11"       */
		HWMCA_RESETCLEAR_COMMAND,              /*  "1.3.6.1.4.1.2.6.42.4.12"       */
		HWMCA_HW_MESSAGE_DELETE_COMMAND,       /*  "1.3.6.1.4.1.2.6.42.4.13"       */
		HWMCA_ACTIVATE_CBU_COMMAND,            /*  "1.3.6.1.4.1.2.6.42.4.14"       */
		HWMCA_UNDO_CBU_COMMAND,                /*  "1.3.6.1.4.1.2.6.42.4.15"       */
		HWMCA_IMPORT_PROFILE_COMMAND,          /*  "1.3.6.1.4.1.2.6.42.4.16"       */
		HWMCA_EXPORT_PROFILE_COMMAND,          /*  "1.3.6.1.4.1.2.6.42.4.17"       */
		HWMCA_RESERVE_COMMAND,                 /*  "1.3.6.1.4.1.2.6.42.4.18"       */
		HWMCA_EXTERNAL_INTERRUPT_COMMAND,      /*  "1.3.6.1.4.1.2.6.42.4.19"       */
		HWMCA_SCSI_LOAD_COMMAND,               /*  "1.3.6.1.4.1.2.6.42.4.20"       */
		HWMCA_SCSI_DUMP_COMMAND,               /*  "1.3.6.1.4.1.2.6.42.4.21"       */
		HWMCA_SHUTDOWN_RESTART_COMMAND,        /*  "1.3.6.1.4.1.2.6.42.4.22"       */
		HWMCA_ACTIVATE_OOCOD_COMMAND,          /*  "1.3.6.1.4.1.2.6.42.4.23"       */
		HWMCA_UNDO_OOCOD_COMMAND,              /*  "1.3.6.1.4.1.2.6.42.4.24"       */
		HWMCA_LOAD_FROM_CDROM_COMMAND,         /*  "1.3.6.1.4.1.2.6.42.4.99"       */
		HWMCA_ACTIVATE_COMMAND_SUFFIX,           /*  "1"                           */
		HWMCA_DEACTIVATE_COMMAND_SUFFIX,         /*  "2"                           */
		HWMCA_SEND_OPSYS_COMMAND_SUFFIX,         /*  "3"                           */
		HWMCA_RESETNORMAL_COMMAND_SUFFIX,        /*  "4"                           */
		HWMCA_START_COMMAND_SUFFIX,              /*  "5"                           */
		HWMCA_STOP_COMMAND_SUFFIX,               /*  "6"                           */
		HWMCA_PSWRESTART_COMMAND_SUFFIX,         /*  "7"                           */
		HWMCA_INITIALIZE_API_SUFFIX,             /*  "8"                           */
		HWMCA_TERMINATE_API_SUFFIX,              /*  "9"                           */
		HWMCA_LOAD_COMMAND_SUFFIX,               /*  "10"                          */
		HWMCA_HW_MESSAGE_REFRESH_COMMAND_SUFFIX, /*  "11"                          */
		HWMCA_RESETCLEAR_COMMAND_SUFFIX,         /*  "12"                          */
		HWMCA_HW_MESSAGE_DELETE_COMMAND_SUFFIX,  /*  "13"                          */
		HWMCA_ACTIVATE_CBU_COMMAND_SUFFIX,       /*  "14"                          */
		HWMCA_UNDO_CBU_COMMAND_SUFFIX,           /*  "15"                          */
		HWMCA_IMPORT_PROFILE_COMMAND_SUFFIX,     /*  "16"                          */
		HWMCA_EXPORT_PROFILE_COMMAND_SUFFIX,     /*  "17"                          */
		HWMCA_RESERVE_COMMAND_SUFFIX,            /*  "18"                          */
		HWMCA_EXTERNAL_INTERRUPT_COMMAND_SUFFIX, /*  "19"                          */
		HWMCA_SCSI_LOAD_COMMAND_SUFFIX,          /*  "20"                          */
		HWMCA_SCSI_DUMP_COMMAND_SUFFIX,          /*  "21"                          */
		HWMCA_SHUTDOWN_RESTART_COMMAND_SUFFIX,   /*  "22"                          */
		HWMCA_ACTIVATE_OOCOD_COMMAND_SUFFIX,     /*  "23"                          */
		HWMCA_UNDO_OOCOD_COMMAND_SUFFIX,         /*  "24"                          */
		HWMCA_LOAD_FROM_CDROM_COMMAND_SUFFIX,    /*  "99"                          */

	RC = trace(GLB.TraceOpt)

   use arg MIBid, Suffix

   if arg() < 2 then raise syntax 93.901 array ( '2' )
   if arg() > 2 then raise syntax 93.902 array ( '2' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'MIBid' )
   if arg(2,'Omitted') then raise syntax 93.903 array ( 'Suffix' )

	select
		when MIBid = 'HWMCA_CONSOLE_ID' then MIBid = HWMCA_CONSOLE_ID
		when MIBid = 'HWMCA_CFG_CPC_GROUP_ID' then MIBid = HWMCA_CFG_CPC_GROUP_ID
		when MIBid = 'HWMCA_CFG_CPC_ID' then MIBid = HWMCA_CFG_CPC_ID
		when MIBid = 'HWMCA_CPC_IMAGE_GROUP_ID' then MIBid = HWMCA_CPC_IMAGE_GROUP_ID
		when MIBid = 'HWMCA_CPC_IMAGE_ID' then MIBid = HWMCA_CPC_IMAGE_ID
		when MIBid = 'HWMCA_GROUPS_GROUP_ID' then MIBid = HWMCA_GROUPS_GROUP_ID
		when MIBid = 'HWMCA_GROUPS_OBJECT_ID' then MIBid = HWMCA_GROUPS_OBJECT_ID
		when MIBid = 'HWMCA_COMMAND_PREFIX' then MIBid = HWMCA_COMMAND_PREFIX
		when MIBid = 'HWMCA_ACT_RESET_OBJECT_ID' then MIBid = HWMCA_ACT_RESET_OBJECT_ID
		when MIBid = 'HWMCA_ACT_IMAGE_OBJECT_ID' then MIBid = HWMCA_ACT_IMAGE_OBJECT_ID
		when MIBid = 'HWMCA_ACT_LOAD_OBJECT_ID' then MIBid = HWMCA_ACT_LOAD_OBJECT_ID
		otherwise
		end

	select
		when Suffix = 'HWMCA_COMMAND_OBJECT_ID_SUFFIX' then Suffix = HWMCA_COMMAND_OBJECT_ID_SUFFIX
		when Suffix = 'HWMCA_COMMAND_CONDITION_CODE_SUFFIX' then Suffix = HWMCA_COMMAND_CONDITION_CODE_SUFFIX
		when Suffix = 'HWMCA_COMMAND_LAST_INDICATOR_SUFFIX' then Suffix = HWMCA_COMMAND_LAST_INDICATOR_SUFFIX
		when Suffix = 'HWMCA_NAME_SUFFIX' then Suffix = HWMCA_NAME_SUFFIX
		when Suffix = 'HWMCA_PARENT_NAME_SUFFIX' then Suffix = HWMCA_PARENT_NAME_SUFFIX
		when Suffix = 'HWMCA_OPSYS_NAME_SUFFIX' then Suffix = HWMCA_OPSYS_NAME_SUFFIX
		when Suffix = 'HWMCA_OPSYS_TYPE_SUFFIX' then Suffix = HWMCA_OPSYS_TYPE_SUFFIX
		when Suffix = 'HWMCA_OPSYS_LEVEL_SUFFIX' then Suffix = HWMCA_OPSYS_LEVEL_SUFFIX
		when Suffix = 'HWMCA_SYSPLEX_NAME_SUFFIX' then Suffix = HWMCA_SYSPLEX_NAME_SUFFIX
		when Suffix = 'HWMCA_STATUS_ERROR_SUFFIX' then Suffix = HWMCA_STATUS_ERROR_SUFFIX
		when Suffix = 'HWMCA_BUSY_SUFFIX' then Suffix = HWMCA_BUSY_SUFFIX
		when Suffix = 'HWMCA_MESSAGE_SUFFIX' then Suffix = HWMCA_MESSAGE_SUFFIX
		when Suffix = 'HWMCA_MESSAGE_TYPE_SUFFIX' then Suffix = HWMCA_MESSAGE_TYPE_SUFFIX
		when Suffix = 'HWMCA_MESSAGE_TEXT_SUFFIX' then Suffix = HWMCA_MESSAGE_TEXT_SUFFIX
		when Suffix = 'HWMCA_MESSAGE_MSG_ID_SUFFIX' then Suffix = HWMCA_MESSAGE_MSG_ID_SUFFIX
		when Suffix = 'HWMCA_MESSAGE_DATE_SUFFIX' then Suffix = HWMCA_MESSAGE_DATE_SUFFIX
		when Suffix = 'HWMCA_MESSAGE_TIME_SUFFIX' then Suffix = HWMCA_MESSAGE_TIME_SUFFIX
		when Suffix = 'HWMCA_MESSAGE_ALARM_SUFFIX' then Suffix = HWMCA_MESSAGE_ALARM_SUFFIX
		when Suffix = 'HWMCA_MESSAGE_PRIORITY_SUFFIX' then Suffix = HWMCA_MESSAGE_PRIORITY_SUFFIX
		when Suffix = 'HWMCA_MESSAGE_HELD_SUFFIX' then Suffix = HWMCA_MESSAGE_HELD_SUFFIX
		when Suffix = 'HWMCA_MESSAGE_PROMPT_TEXT_SUFFIX' then Suffix = HWMCA_MESSAGE_PROMPT_TEXT_SUFFIX
		when Suffix = 'HWMCA_MESSAGE_OSNAME_TEXT_SUFFIX' then Suffix = HWMCA_MESSAGE_OSNAME_TEXT_SUFFIX
		when Suffix = 'HWMCA_MESSAGE_REFRESH_SUFFIX' then Suffix = HWMCA_MESSAGE_REFRESH_SUFFIX
		when Suffix = 'HWMCA_MESSAGE_TIMESTAMP' then Suffix = HWMCA_MESSAGE_TIMESTAMP
		when Suffix = 'HWMCA_MESSAGE_IMAGE_LIST' then Suffix = HWMCA_MESSAGE_IMAGE_LIST
		when Suffix = 'HWMCA_STATUS_SUFFIX' then Suffix = HWMCA_STATUS_SUFFIX
		when Suffix = 'HWMCA_EXPECTED_STATUS_SUFFIX' then Suffix = HWMCA_EXPECTED_STATUS_SUFFIX
		when Suffix = 'HWMCA_IMLMODE_SUFFIX' then Suffix = HWMCA_IMLMODE_SUFFIX
		when Suffix = 'HWMCA_ACTIVATION_PROFILE_SUFFIX' then Suffix = HWMCA_ACTIVATION_PROFILE_SUFFIX
		when Suffix = 'HWMCA_LAST_ACT_PROFILE_SUFFIX' then Suffix = HWMCA_LAST_ACT_PROFILE_SUFFIX
		when Suffix = 'HWMCA_IP_ADDRESS_SUFFIX' then Suffix = HWMCA_IP_ADDRESS_SUFFIX
		when Suffix = 'HWMCA_SNA_ADDRESS_SUFFIX' then Suffix = HWMCA_SNA_ADDRESS_SUFFIX
		when Suffix = 'HWMCA_MODEL_SUFFIX' then Suffix = HWMCA_MODEL_SUFFIX
		when Suffix = 'HWMCA_TYPE_SUFFIX' then Suffix = HWMCA_TYPE_SUFFIX
		when Suffix = 'HWMCA_MACHINE_SERIAL_SUFFIX' then Suffix = HWMCA_MACHINE_SERIAL_SUFFIX
		when Suffix = 'HWMCA_CPC_SERIAL_SUFFIX' then Suffix = HWMCA_CPC_SERIAL_SUFFIX
		when Suffix = 'HWMCA_CPC_ID_SUFFIX' then Suffix = HWMCA_CPC_ID_SUFFIX
		when Suffix = 'HWMCA_OBJECT_TYPE_SUFFIX' then Suffix = HWMCA_OBJECT_TYPE_SUFFIX
		when Suffix = 'HWMCA_GROUP_CONTENTS_SUFFIX' then Suffix = HWMCA_GROUP_CONTENTS_SUFFIX
		when Suffix = 'HWMCA_ACT_RESET_LIST_SUFFIX' then Suffix = HWMCA_ACT_RESET_LIST_SUFFIX
		when Suffix = 'HWMCA_ACT_IMAGE_LIST_SUFFIX' then Suffix = HWMCA_ACT_IMAGE_LIST_SUFFIX
		when Suffix = 'HWMCA_ACT_LOAD_LIST_SUFFIX' then Suffix = HWMCA_ACT_LOAD_LIST_SUFFIX
		when Suffix = 'HWMCA_ACT_PROFILE_IOCDS_SUFFIX' then Suffix = HWMCA_ACT_PROFILE_IOCDS_SUFFIX
		when Suffix = 'HWMCA_ACT_PROFILE_IPLADDR_SUFFIX' then Suffix = HWMCA_ACT_PROFILE_IPLADDR_SUFFIX
		when Suffix = 'HWMCA_ACT_PROFILE_IPLPARM_SUFFIX' then Suffix = HWMCA_ACT_PROFILE_IPLPARM_SUFFIX
		when Suffix = 'HWMCA_WEIGHT_SUFFIX' then Suffix = HWMCA_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_CAPPED_SUFFIX' then Suffix = HWMCA_CAPPED_SUFFIX
		when Suffix = 'HWMCA_CBU_INSTALLED_SUFFIX' then Suffix = HWMCA_CBU_INSTALLED_SUFFIX
		when Suffix = 'HWMCA_CBU_ACTIVATED_SUFFIX' then Suffix = HWMCA_CBU_ACTIVATED_SUFFIX
		when Suffix = 'HWMCA_CBU_ACTIVATION_DATE_SUFFIX' then Suffix = HWMCA_CBU_ACTIVATION_DATE_SUFFIX
		when Suffix = 'HWMCA_CBU_EXPIRATION_DATE_SUFFIX' then Suffix = HWMCA_CBU_EXPIRATION_DATE_SUFFIX
		when Suffix = 'HWMCA_NUMBER_CBU_TEST_LEFT_SUFFIX' then Suffix = HWMCA_NUMBER_CBU_TEST_LEFT_SUFFIX
		when Suffix = 'HWMCA_REAL_CBU_ACTIVATION_AVAILABLE_SUFFIX' then Suffix = HWMCA_REAL_CBU_ACTIVATION_AVAILABLE_SUFFIX
		when Suffix = 'HWMCA_MINIMUM_WEIGHT_SUFFIX' then Suffix = HWMCA_MINIMUM_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_MAXIMUM_WEIGHT_SUFFIX' then Suffix = HWMCA_MAXIMUM_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_WLM_MANAGED_SUFFIX' then Suffix = HWMCA_WLM_MANAGED_SUFFIX
		when Suffix = 'HWMCA_CURRENT_WEIGHT_SUFFIX' then Suffix = HWMCA_CURRENT_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_CURRENT_CAPPED_SUFFIX' then Suffix = HWMCA_CURRENT_CAPPED_SUFFIX
		when Suffix = 'HWMCA_DEFINED_CAPACITY_SUFFIX' then Suffix = HWMCA_DEFINED_CAPACITY_SUFFIX
		when Suffix = 'HWMCA_RESERVE_ID_SUFFIX' then Suffix = HWMCA_RESERVE_ID_SUFFIX
		when Suffix = 'HWMCA_ALERT_SUFFIX' then Suffix = HWMCA_ALERT_SUFFIX
		when Suffix = 'HWMCA_SERVICE_REQUIRED_SUFFIX' then Suffix = HWMCA_SERVICE_REQUIRED_SUFFIX
		when Suffix = 'HWMCA_DEGRADED_SUFFIX' then Suffix = HWMCA_DEGRADED_SUFFIX
		when Suffix = 'HWMCA_CBU_ENABLED_SUFFIX' then Suffix = HWMCA_CBU_ENABLED_SUFFIX
		when Suffix = 'HWMCA_CLUSTER_NAME_SUFFIX' then Suffix = HWMCA_CLUSTER_NAME_SUFFIX
		when Suffix = 'HWMCA_CLUSTER_LIST_SUFFIX' then Suffix = HWMCA_CLUSTER_LIST_SUFFIX
		when Suffix = 'HWMCA_PARTITION_ID_SUFFIX' then Suffix = HWMCA_PARTITION_ID_SUFFIX
		when Suffix = 'HWMCA_ACT_PROFILE_IPLTYPE_SUFFIX' then Suffix = HWMCA_ACT_PROFILE_IPLTYPE_SUFFIX
		when Suffix = 'HWMCA_ACT_PROFILE_WWPN_SUFFIX' then Suffix = HWMCA_ACT_PROFILE_WWPN_SUFFIX
		when Suffix = 'HWMCA_ACT_PROFILE_BPS_SUFFIX' then Suffix = HWMCA_ACT_PROFILE_BPS_SUFFIX
		when Suffix = 'HWMCA_ACT_PROFILE_LUN_SUFFIX' then Suffix = HWMCA_ACT_PROFILE_LUN_SUFFIX
		when Suffix = 'HWMCA_ACT_PROFILE_BRLBA_SUFFIX' then Suffix = HWMCA_ACT_PROFILE_BRLBA_SUFFIX
		when Suffix = 'HWMCA_ACT_PROFILE_OSLOADPARM_SUFFIX' then Suffix = HWMCA_ACT_PROFILE_OSLOADPARM_SUFFIX
		when Suffix = 'HWMCA_EVENT_TEXT_SUFFIX' then Suffix = HWMCA_EVENT_TEXT_SUFFIX
		when Suffix = 'HWMCA_EVENT_TIMESTAMP_SUFFIX' then Suffix = HWMCA_EVENT_TIMESTAMP_SUFFIX
		when Suffix = 'HWMCA_IFA_WEIGHT_SUFFIX' then Suffix = HWMCA_IFA_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_IFA_CAPPED_SUFFIX' then Suffix = HWMCA_IFA_CAPPED_SUFFIX
		when Suffix = 'HWMCA_IFA_MINIMUM_WEIGHT_SUFFIX' then Suffix = HWMCA_IFA_MINIMUM_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_IFA_MAXIMUM_WEIGHT_SUFFIX' then Suffix = HWMCA_IFA_MAXIMUM_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_IFA_CURRENT_WEIGHT_SUFFIX' then Suffix = HWMCA_IFA_CURRENT_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_IFA_CURRENT_CAPPED_SUFFIX' then Suffix = HWMCA_IFA_CURRENT_CAPPED_SUFFIX
		when Suffix = 'HWMCA_IFL_WEIGHT_SUFFIX' then Suffix = HWMCA_IFL_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_IFL_CAPPED_SUFFIX' then Suffix = HWMCA_IFL_CAPPED_SUFFIX
		when Suffix = 'HWMCA_IFL_MINIMUM_WEIGHT_SUFFIX' then Suffix = HWMCA_IFL_MINIMUM_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_IFL_MAXIMUM_WEIGHT_SUFFIX' then Suffix = HWMCA_IFL_MAXIMUM_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_IFL_CURRENT_WEIGHT_SUFFIX' then Suffix = HWMCA_IFL_CURRENT_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_IFL_CURRENT_CAPPED_SUFFIX' then Suffix = HWMCA_IFL_CURRENT_CAPPED_SUFFIX
		when Suffix = 'HWMCA_ICF_WEIGHT_SUFFIX' then Suffix = HWMCA_ICF_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_ICF_CAPPED_SUFFIX' then Suffix = HWMCA_ICF_CAPPED_SUFFIX
		when Suffix = 'HWMCA_ICF_MINIMUM_WEIGHT_SUFFIX' then Suffix = HWMCA_ICF_MINIMUM_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_ICF_MAXIMUM_WEIGHT_SUFFIX' then Suffix = HWMCA_ICF_MAXIMUM_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_ICF_CURRENT_WEIGHT_SUFFIX' then Suffix = HWMCA_ICF_CURRENT_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_ICF_CURRENT_CAPPED_SUFFIX' then Suffix = HWMCA_ICF_CURRENT_CAPPED_SUFFIX
		when Suffix = 'HWMCA_PROCESSOR_RUNNING_TIME_TYPE' then Suffix = HWMCA_PROCESSOR_RUNNING_TIME_TYPE
		when Suffix = 'HWMCA_PROCESSOR_RUNNING_TIME' then Suffix = HWMCA_PROCESSOR_RUNNING_TIME
		when Suffix = 'HWMCA_END_TIMESLICE_IF_WAITSTATE' then Suffix = HWMCA_END_TIMESLICE_IF_WAITSTATE
		when Suffix = 'HWMCA_IIP_WEIGHT_SUFFIX' then Suffix = HWMCA_IIP_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_IIP_CAPPED_SUFFIX' then Suffix = HWMCA_IIP_CAPPED_SUFFIX
		when Suffix = 'HWMCA_IIP_MINIMUM_WEIGHT_SUFFIX' then Suffix = HWMCA_IIP_MINIMUM_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_IIP_MAXIMUM_WEIGHT_SUFFIX' then Suffix = HWMCA_IIP_MAXIMUM_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_IIP_CURRENT_WEIGHT_SUFFIX' then Suffix = HWMCA_IIP_CURRENT_WEIGHT_SUFFIX
		when Suffix = 'HWMCA_IIP_CURRENT_CAPPED_SUFFIX' then Suffix = HWMCA_IIP_CURRENT_CAPPED_SUFFIX
		when Suffix = 'HWMCA_OOCOD_INSTALLED_SUFFIX' then Suffix = HWMCA_OOCOD_INSTALLED_SUFFIX
		when Suffix = 'HWMCA_OOCOD_ACTIVATED_SUFFIX' then Suffix = HWMCA_OOCOD_ACTIVATED_SUFFIX
		when Suffix = 'HWMCA_OOCOD_ENABLED_SUFFIX' then Suffix = HWMCA_OOCOD_ENABLED_SUFFIX
		when Suffix = 'HWMCA_OOCOD_ACTIVATION_DATE_SUFFIX' then Suffix = HWMCA_OOCOD_ACTIVATION_DATE_SUFFIX

		when Suffix = 'HWMCA_ACTIVATE_COMMAND_SUFFIX' then Suffix = HWMCA_ACTIVATE_COMMAND_SUFFIX
		when Suffix = 'HWMCA_DEACTIVATE_COMMAND_SUFFIX' then Suffix = HWMCA_DEACTIVATE_COMMAND_SUFFIX
		when Suffix = 'HWMCA_SEND_OPSYS_COMMAND_SUFFIX' then Suffix = HWMCA_SEND_OPSYS_COMMAND_SUFFIX
		when Suffix = 'HWMCA_RESETNORMAL_COMMAND_SUFFIX' then Suffix = HWMCA_RESETNORMAL_COMMAND_SUFFIX
		when Suffix = 'HWMCA_START_COMMAND_SUFFIX' then Suffix = HWMCA_START_COMMAND_SUFFIX
		when Suffix = 'HWMCA_STOP_COMMAND_SUFFIX' then Suffix = HWMCA_STOP_COMMAND_SUFFIX
		when Suffix = 'HWMCA_PSWRESTART_COMMAND_SUFFIX' then Suffix = HWMCA_PSWRESTART_COMMAND_SUFFIX
		when Suffix = 'HWMCA_INITIALIZE_API_SUFFIX' then Suffix = HWMCA_INITIALIZE_API_SUFFIX
		when Suffix = 'HWMCA_TERMINATE_API_SUFFIX' then Suffix = HWMCA_TERMINATE_API_SUFFIX
		when Suffix = 'HWMCA_LOAD_COMMAND_SUFFIX' then Suffix = HWMCA_LOAD_COMMAND_SUFFIX
		when Suffix = 'HWMCA_HW_MESSAGE_REFRESH_COMMAND_SUFFIX' then Suffix = HWMCA_HW_MESSAGE_REFRESH_COMMAND_SUFFIX
		when Suffix = 'HWMCA_RESETCLEAR_COMMAND_SUFFIX' then Suffix = HWMCA_RESETCLEAR_COMMAND_SUFFIX
		when Suffix = 'HWMCA_HW_MESSAGE_DELETE_COMMAND_SUFFIX' then Suffix = HWMCA_HW_MESSAGE_DELETE_COMMAND_SUFFIX
		when Suffix = 'HWMCA_ACTIVATE_CBU_COMMAND_SUFFIX' then Suffix = HWMCA_ACTIVATE_CBU_COMMAND_SUFFIX
		when Suffix = 'HWMCA_UNDO_CBU_COMMAND_SUFFIX' then Suffix = HWMCA_UNDO_CBU_COMMAND_SUFFIX
		when Suffix = 'HWMCA_IMPORT_PROFILE_COMMAND_SUFFIX' then Suffix = HWMCA_IMPORT_PROFILE_COMMAND_SUFFIX
		when Suffix = 'HWMCA_EXPORT_PROFILE_COMMAND_SUFFIX' then Suffix = HWMCA_EXPORT_PROFILE_COMMAND_SUFFIX
		when Suffix = 'HWMCA_RESERVE_COMMAND_SUFFIX' then Suffix = HWMCA_RESERVE_COMMAND_SUFFIX
		when Suffix = 'HWMCA_EXTERNAL_INTERRUPT_COMMAND_SUFFIX' then Suffix = HWMCA_EXTERNAL_INTERRUPT_COMMAND_SUFFIX
		when Suffix = 'HWMCA_SCSI_LOAD_COMMAND_SUFFIX' then Suffix = HWMCA_SCSI_LOAD_COMMAND_SUFFIX
		when Suffix = 'HWMCA_SCSI_DUMP_COMMAND_SUFFIX' then Suffix = HWMCA_SCSI_DUMP_COMMAND_SUFFIX
		when Suffix = 'HWMCA_SHUTDOWN_RESTART_COMMAND_SUFFIX' then Suffix = HWMCA_SHUTDOWN_RESTART_COMMAND_SUFFIX
		when Suffix = 'HWMCA_ACTIVATE_OOCOD_COMMAND_SUFFIX' then Suffix = HWMCA_ACTIVATE_OOCOD_COMMAND_SUFFIX
		when Suffix = 'HWMCA_UNDO_OOCOD_COMMAND_SUFFIX' then Suffix = HWMCA_UNDO_OOCOD_COMMAND_SUFFIX
		when Suffix = 'HWMCA_LOAD_FROM_CDROM_COMMAND_SUFFIX' then Suffix = HWMCA_LOAD_FROM_CDROM_COMMAND_SUFFIX
		otherwise
--		raise syntax 93.914 array ('Suffix', "the valid suffix constants definitions", Suffix)
		end

   RC = RxHwmcaBuildAttributeId('ATTRIBUTEOBJECTID', MIBid, Suffix)
   return ATTRIBUTEOBJECTID


--
::METHOD WaitEvent

	expose InitVar. GLB.

	RC = trace(GLB.TraceOpt)

	use arg argTimeOut

   if arg() > 1 then raise syntax 93.902 array ( 1 )

	if arg(1,'Exists') then do
		TimeOut = argTimeOut
		end
	else TimeOut = HWMCA_INFINITE_WAIT

   RC = RxHwmcaWaitEvent('INITVAR.', 'OUTPUT.', TimeOut)
	cc = 'RC'
	OUTPUT.cc = RC
	OUTPUT. = self~C2Rexx(OUTPUT.)
	return OUTPUT.


--
::METHOD Terminate

	expose InitVar. GLB.

	RC = trace(GLB.TraceOpt)

	RC = RxHwmcaTerminate('INITVAR.', GLB.TimeOut)
   GLB.Terminate = .FALSE

	return RC


--
::METHOD ActivateCommand

	expose InitVar. GLB.,
		HWMCA_STATUS_OPERATING,
		HWMCA_CPC_OBJECT,
		HWMCA_CPC_IMAGE_OBJECT,
		HWMCA_CF_OBJECT,
		HWMCA_CMD_COMMAND_FAILED,
		HWMCA_ACTIVATE_COMMAND,
		HWMCA_TYPE_OCTETSTRING

	RC = trace(GLB.TraceOpt)

	use arg ObjectName, ActivationProfile, argForce

   if arg() < 1 then raise syntax 93.901 array ( '1-3' )
   if arg() > 3 then raise syntax 93.902 array ( '1-3' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )
   if arg(3,'Exists') then do
   	argForce = argForce~strip~left(1)~translate
   	select
   		when argForce = 'Y' then Force = argForce
   		when argForce = 'N' then Force = argForce
   		otherwise
			raise syntax 93.914 array ( 'Force Option','Y, N', argForce )
			end
   	end
   else Force = 'N'

	ObjectId = self~GetObjectId(ObjectName)
	if ObjectId \= 0 then do

   	if Force = 'N' then do
   	   ObjectStatus = self~GetObjectStatus(ObjectId)~d2c(2)
			if ObjectStatus~bitand(HWMCA_STATUS_OPERATING~d2c(2))~c2d > 0 then return HWMCA_CMD_COMMAND_FAILED

   	   ObjectType = self~GetObjectType(ObjectId)
      	if ObjectType = HWMCA_CPC_OBJECT then do
      		CPC. = self~GetCPCImageStatus(ObjectId)
      		do y = 1 to CPC.1.IMAGE.0
      			if CPC.1.IMAGE.y.STATUS~d2c(2)~bitand(HWMCA_STATUS_OPERATING~d2c(2))~c2d then return HWMCA_CMD_COMMAND_FAILED
      			end
   	  		end
	  		end

		if arg(2, 'Exists') & ActivationProfile \= '' then do
			CMDINPUT.0 = 1
			CMDINPUT.1.TYPE = HWMCA_TYPE_OCTETSTRING
			CMDINPUT.1.DATA = ActivationProfile
			end
		else CMDINPUT.0 = 0
		RC = self~Command(ObjectId, HWMCA_ACTIVATE_COMMAND, CMDINPUT.)
		end
  	else raise syntax 93.953 array (ObjectName, 'CPC Object Id, CPC Image Object Id, or CF Object Id') return (HWMCA_CMD_COMMAND_FAILED)

	return RC


--
::METHOD DeactivateCommand

	expose InitVar. GLB.,
		HWMCA_STATUS_OPERATING,
		HWMCA_CPC_OBJECT,
		HWMCA_CPC_IMAGE_OBJECT,
		HWMCA_CF_OBJECT,
		HWMCA_CMD_COMMAND_FAILED,
		HWMCA_DEACTIVATE_COMMAND

	RC = trace(GLB.TraceOpt)

	use arg ObjectName, argForce

   if arg() < 1 then raise syntax 93.901 array ( '1-2' )
   if arg() > 2 then raise syntax 93.902 array ( '1-2' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )
   if arg(2,'Exists') then do
   	argForce = argForce~strip~left(1)~translate
   	select
   		when argForce = 'Y' then Force = argForce
   		when argForce = 'N' then Force = argForce
   		otherwise
			raise syntax 93.914 array ( 'Force Option','Y, N', argForce )
			end
   	end
   else Force = 'N'

	ObjectId = self~GetObjectId(ObjectName)
	if ObjectId \= 0 then do

   	if Force = 'N' then do
   	   ObjectStatus = self~GetObjectStatus(ObjectId)~d2c(2)
			if ObjectStatus~bitand(HWMCA_STATUS_OPERATING~d2c(2))~c2d > 0 then return HWMCA_CMD_COMMAND_FAILED

   	   ObjectType = self~GetObjectType(ObjectId)
      	if ObjectType = HWMCA_CPC_OBJECT then do
      		CPC. = self~GetCPCImageStatus(ObjectId)
      		do y = 1 to CPC.1.IMAGE.0
      			if CPC.1.IMAGE.y.STATUS~d2c(2)~bitand(HWMCA_STATUS_OPERATING~d2c(2))~c2d then return HWMCA_CMD_COMMAND_FAILED
      			end
   	  		end
	  		end

		CMDINPUT.0 = 0
		RC = self~Command(ObjectId, HWMCA_DEACTIVATE_COMMAND, CMDINPUT.)
		end
  	else raise syntax 93.953 array (ObjectName, 'CPC Object Id, CPC Image Object Id, or CF Object Id') return (HWMCA_CMD_COMMAND_FAILED)

	return RC


--
::METHOD ResetNormalCommand

	expose InitVar. GLB.,
		HWMCA_CPC_IMAGE_OBJECT,
		HWMCA_STATUS_OPERATING,
		HWMCA_CMD_COMMAND_FAILED,
		HWMCA_RESETNORMAL_COMMAND

	RC = trace(GLB.TraceOpt)

	use arg ObjectName, argForce

   if arg() < 1 then raise syntax 93.901 array ( '1-2' )
   if arg() > 2 then raise syntax 93.902 array ( '1-2' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )
   if arg(2,'Exists') then do
   	argForce = argForce~strip~left(1)~translate
   	select
   		when argForce = 'Y' then Force = argForce
   		when argForce = 'N' then Force = argForce
   		otherwise
			raise syntax 93.914 array ( 'Force Option','Y, N', argForce )
			end
   	end
   else Force = 'N'

	ObjectId = self~GetObjectId(ObjectName, HWMCA_CPC_IMAGE_OBJECT)
	if ObjectId \= 0 then do

  		if Force = 'N' then do
  		   ObjectStatus = self~GetObjectStatus(ObjectId)~d2c(2)
  		   if ObjectStatus~bitand(HWMCA_STATUS_OPERATING~d2c(2))~c2d then return HWMCA_CMD_COMMAND_FAILED
  	  		end

		CMDINPUT.0 = 0
		RC = self~Command(ObjectId, HWMCA_RESETNORMAL_COMMAND, CMDINPUT.)
		end

  	else raise syntax 93.953 array (ObjectName, 'CPC Image Object Id') return (HWMCA_CMD_COMMAND_FAILED)

	return RC


--
::METHOD ResetClearCommand

	expose InitVar. GLB.,
		HWMCA_CPC_IMAGE_OBJECT,
		HWMCA_STATUS_OPERATING,
		HWMCA_CMD_COMMAND_FAILED,
		HWMCA_RESETCLEAR_COMMAND

	RC = trace(GLB.TraceOpt)

	use arg ObjectName, argForce

   if arg() < 1 then raise syntax 93.901 array ( '1-2' )
   if arg() > 2 then raise syntax 93.902 array ( '1-2' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )
   if arg(2,'Exists') then do
   	argForce = argForce~strip~left(1)~translate
   	select
   		when argForce = 'Y' then Force = argForce
   		when argForce = 'N' then Force = argForce
   		otherwise
			raise syntax 93.914 array ( 'Force Option','Y, N', argForce )
			end
   	end
   else Force = 'N'

	ObjectId = self~GetObjectId(ObjectName, HWMCA_CPC_IMAGE_OBJECT)
	if ObjectId \= 0 then do

  		if Force = 'N' then do
 		   ObjectStatus = self~GetObjectStatus(ObjectId)~d2c(2)
  		   if ObjectStatus~bitand(HWMCA_STATUS_OPERATING~d2c(2))~c2d then return HWMCA_CMD_COMMAND_FAILED
  	  		end

		CMDINPUT.0 = 0
		RC = self~Command(ObjectId, HWMCA_RESETCLEAR_COMMAND, CMDINPUT.)
		end

  	else raise syntax 93.953 array (ObjectName, 'CPC Image Object Id') return (HWMCA_CMD_COMMAND_FAILED)

	return RC


--
::METHOD StartCommand

	expose InitVar. GLB.,
		HWMCA_CPC_IMAGE_OBJECT,
		HWMCA_STATUS_NOT_OPERATING,
		HWMCA_CMD_COMMAND_FAILED,
		HWMCA_START_COMMAND

	RC = trace(GLB.TraceOpt)

	use arg ObjectName

   if arg() < 1 then raise syntax 93.901 array ( '1' )
   if arg() > 1 then raise syntax 93.902 array ( '1' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )

	ObjectId = self~GetObjectId(ObjectName, HWMCA_CPC_IMAGE_OBJECT)
	if ObjectId \= 0 then do
		CMDINPUT.0 = 0
		RC = self~Command(ObjectId, HWMCA_START_COMMAND, CMDINPUT.)
		end
  	else raise syntax 93.953 array (ObjectName, 'CPC Image Object Id') return (HWMCA_CMD_COMMAND_FAILED)

	return RC


--
::METHOD StopCommand

	expose InitVar. GLB.,
		HWMCA_CPC_IMAGE_OBJECT,
		HWMCA_STATUS_OPERATING,
		HWMCA_CMD_COMMAND_FAILED,
		HWMCA_STOP_COMMAND

	RC = trace(GLB.TraceOpt)

	use arg ObjectName

   if arg() < 1 then raise syntax 93.901 array ( '1' )
   if arg() > 1 then raise syntax 93.902 array ( '1' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )

	ObjectId = self~GetObjectId(ObjectName, HWMCA_CPC_IMAGE_OBJECT)
	if ObjectId \= 0 then do
		CMDINPUT.0 = 0
		RC = self~Command(ObjectId, HWMCA_STOP_COMMAND, CMDINPUT.)
		end
  	else raise syntax 93.953 array (ObjectName, 'CPC Image Object Id') return (HWMCA_CMD_COMMAND_FAILED)

	return RC


--
::METHOD PSWRestartCommand

	expose InitVar. GLB.,
		HWMCA_CPC_IMAGE_OBJECT,
		HWMCA_STATUS_OPERATING,
		HWMCA_STATUS_NOT_OPERATING,
		HWMCA_CMD_COMMAND_FAILED,
		HWMCA_PSWRESTART_COMMAND

	RC = trace(GLB.TraceOpt)

	use arg ObjectName

   if arg() < 1 then raise syntax 93.901 array ( '1' )
   if arg() > 1 then raise syntax 93.902 array ( '1' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )

	ObjectId = self~GetObjectId(ObjectName, HWMCA_CPC_IMAGE_OBJECT)
	if ObjectId \= 0 then do
		CMDINPUT.0 = 0
		RC = self~Command(ObjectId, HWMCA_PSWRESTART_COMMAND, CMDINPUT.)
		end
  	else raise syntax 93.953 array (ObjectName, 'CPC Image Object Id') return (HWMCA_CMD_COMMAND_FAILED)

	return RC


--
::METHOD SendOpSysCommand

	expose InitVar. GLB.,
		HWMCA_CMD_COMMAND_FAILED,
		HWMCA_CPC_IMAGE_OBJECT,
		HWMCA_CF_OBJECT,
		HWMCA_TYPE_INTEGER,
		HWMCA_TYPE_OCTETSTRING,
		HWMCA_TRUE,
		HWMCA_FALSE,
		HWMCA_SEND_OPSYS_COMMAND

	RC = trace(GLB.TraceOpt)

	use arg ObjectName, Priority, Command

   if arg() < 3 then raise syntax 93.901 array ( 3 )
   if arg() > 3 then raise syntax 93.902 array ( 3 )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )
   if arg(2,'Omitted') then raise syntax 93.903 array ( 'Priority' )
   if arg(3,'Omitted') then raise syntax 93.903 array ( 'Command' )

	ObjectId = self~GetObjectId(ObjectName, HWMCA_CPC_IMAGE_OBJECT HWMCA_CF_OBJECT)
	if ObjectId \= 0 then do
		CMDINPUT.0 = 2
		CMDINPUT.1.TYPE = HWMCA_TYPE_INTEGER
		Priority = translate(Priority)
		select
			when Priority = 'Y' then CMDINPUT.1.DATA = HWMCA_TRUE
			when Priority = 'N' then CMDINPUT.1.DATA = HWMCA_FALSE
			otherwise
			raise syntax 93.914 array ('Priority', 'Y, N', Priority)
			end
		CMDINPUT.2.TYPE = HWMCA_TYPE_OCTETSTRING
		CMDINPUT.2.DATA = Command

		RC = self~Command(ObjectId, HWMCA_SEND_OPSYS_COMMAND, CMDINPUT.)
		end
  	else raise syntax 93.953 array (ObjectName, 'CPC Image Object Id or CF Object Id') return (HWMCA_CMD_COMMAND_FAILED)
	return RC


--
::METHOD LoadCommand

	expose InitVar. GLB.,
		HWMCA_CPC_IMAGE_OBJECT,
		HWMCA_STATUS_OPERATING,
		HWMCA_STATUS_NOT_OPERATING,
		HWMCA_STATUS_NO_POWER,
		HWMCA_STATUS_NOT_ACTIVATED,
		HWMCA_STATUS_EXCEPTIONS,
		HWMCA_STATUS_STATUS_CHECK,
		HWMCA_STATUS_SERVICE,
		HWMCA_STATUS_LINKNOTACTIVE,
		HWMCA_STATUS_POWERSAVE,
		HWMCA_STATUS_SERIOUSALERT,
		HWMCA_STATUS_ALERT,
		HWMCA_STATUS_ENVALERT,
		HWMCA_CMD_COMMAND_FAILED,
		HWMCA_TYPE_INTEGER,
		HWMCA_TYPE_OCTETSTRING,
		HWMCA_TYPE_NULL,
		HWMCA_TRUE,
		HWMCA_FALSE,
		HWMCA_LOAD_COMMAND

	RC = trace(GLB.TraceOpt)

	use arg ObjectName, LoadAddr, LoadParm, LoadClear, LoadTimeOut, LoadStoreStatus, argForce

   if arg() < 1 then raise syntax 93.901 array ( '1-7' )
   if arg() > 7 then raise syntax 93.902 array ( '1-7' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )
   if arg(7,'Exists') then do
   	argForce = argForce~strip~left(1)~translate
   	select
   		when argForce = 'Y' then Force = argForce
   		when argForce = 'N' then Force = argForce
   		otherwise
			raise syntax 93.914 array ( 'Force Option','Y, N', argForce )
			end
   	end
   else Force = 'N'

	ObjectId = self~GetObjectId(ObjectName,HWMCA_CPC_IMAGE_OBJECT)
	if ObjectId \= 0 then do
	   ObjectStatus = self~GetObjectStatus(ObjectId)~d2c(2)
	   BadStati = (HWMCA_STATUS_NO_POWER+,
	            	HWMCA_STATUS_NOT_ACTIVATED+,
	            	HWMCA_STATUS_SERVICE+,
	            	HWMCA_STATUS_LINKNOTACTIVE+,
	            	HWMCA_STATUS_POWERSAVE+,
	            	HWMCA_STATUS_SERIOUSALERT+,
	            	HWMCA_STATUS_ALERT+,
	            	HWMCA_STATUS_ENVALERT)~d2c(2)

	   if ObjectStatus~bitand(BadStati)~c2d > 0 then return HWMCA_CMD_COMMAND_FAILED

		CMDINPUT.0 = 6

		if Force = 'N' then do
  		   if ObjectStatus~bitand(HWMCA_STATUS_OPERATING~d2c(2))~c2d > 0 then return HWMCA_CMD_COMMAND_FAILED
			CMDINPUT.6.DATA = HWMCA_FALSE
	  		end
	  	else do
			CMDINPUT.6.DATA = HWMCA_TRUE
			end
		CMDINPUT.6.TYPE = HWMCA_TYPE_INTEGER

		if arg(2,'Exists') & arg(2) \= '' then do
			LoadAddr = translate(LoadAddr)
			i = verify(LoadAddr, '0123456789ABCDEF')
			if i > 0 then raise syntax 93.912 array ('LoadAddr', substr(LoadAddr,i,1))
			i = length(LoadAddr)
			if i > 4 then raise syntax 93.914 array ('LoadAddr', "'0000'x - 'FFFF'x", 'bad length')
			CMDINPUT.1.TYPE = HWMCA_TYPE_OCTETSTRING
			CMDINPUT.1.DATA = LoadAddr
			end
		else do
			CMDINPUT.1.TYPE = HWMCA_TYPE_NULL
			CMDINPUT.1.DATA = ''
			end

		if arg(3,'Exists') & arg(3) \= '' then do
			LoadParm = translate(LoadParm)
/* These tests are only valid for MVS, not for SADUMP, etc...
			i = length(LoadParm)
			if i > 8 then raise syntax 93.914 array ('LoadParm', "'IODFXXPN'", 'bad length')

			LoadParm.IODF = substr(LoadParm,1,4)
			LoadParm.LOADxx = substr(LoadParm,5,2)
			LoadParm.IMSI = substr(LoadParm,7,1)
			LoadParm.ALTNUC = substr(LoadParm,8,1)

			i = verify(LoadParm.IODF, '0123456789ABCDEF')
			if i > 0 then raise syntax 93.912 array ('LoadParm.IODF', substr(LoadParm.IODF,i,1))
			i = length(LoadParm.IODF)
			if i \= 4 then raise syntax 93.914 array ('LoadParm.IODF', "'0000'x - 'FFFF'x", 'bad length')

			i = verify(LoadParm.IMSI, 'ACDMPST')
			if i > 0 then raise syntax 93.914 array ('LoadParm.IMSI', "A, C, D, M, P, S, T", LoadParm.IMSI)
*/
			CMDINPUT.2.TYPE = HWMCA_TYPE_OCTETSTRING
			CMDINPUT.2.DATA = LoadParm
			end
		else do
			CMDINPUT.2.TYPE = HWMCA_TYPE_NULL
			CMDINPUT.2.DATA = ''
			end

		if arg(4,'Exists') & arg(4) \= '' then do
			LoadClear = translate(LoadClear)
			select
				when LoadClear = 'Y' then CMDINPUT.3.DATA = HWMCA_TRUE
				when LoadClear = 'N' then CMDINPUT.3.DATA = HWMCA_FALSE
				otherwise
				raise syntax 93.914 array ('Clear Indicator', 'Y, N', LoadClear)
				end
			CMDINPUT.3.TYPE = HWMCA_TYPE_INTEGER
			end
		else do
			CMDINPUT.3.TYPE = HWMCA_TYPE_NULL
			CMDINPUT.3.DATA = ''
			end

		if arg(5,'Exists') & arg(5) \= '' then do
			if verify(LoadTimeOut, '0123456789') > 0 then raise syntax 93.905 array ('TimeOut', LoadTimeOut)
			if LoadTimeOut < 60 | LoadTimeOut > 600 then raise syntax 93.908 array ('TimeOut', '60 - 600', LoadTimeOut)
			CMDINPUT.4.TYPE = HWMCA_TYPE_INTEGER
			CMDINPUT.4.DATA = LoadTimeOut
			end
		else do
			CMDINPUT.4.TYPE = HWMCA_TYPE_NULL
			CMDINPUT.4.DATA = ''
			end

		if arg(6,'Exists') & arg(6) \= '' then do
			LoadStoreStatus = translate(LoadStoreStatus)
			select
				when LoadStoreStatus = 'Y' then CMDINPUT.5.DATA = HWMCA_TRUE
				when LoadStoreStatus = 'N' then CMDINPUT.5.DATA = HWMCA_FALSE
				otherwise
				raise syntax 93.914 array ('Store Status Indicator', 'Y, N', LoadStoreStatus)
				end
			CMDINPUT.5.TYPE = HWMCA_TYPE_INTEGER
			end
		else do
			CMDINPUT.5.TYPE = HWMCA_TYPE_NULL
			CMDINPUT.5.DATA = ''
			end

		RC = self~Command(ObjectId, HWMCA_LOAD_COMMAND, CMDINPUT.)
		end

  	else raise syntax 93.953 array (ObjectName, 'CPC Image Object Id')

	return RC


--
::METHOD HWMessageRefreshCommand

	expose InitVar. GLB.,
		HWMCA_CPC_OBJECT,
		HWMCA_CMD_COMMAND_FAILED,
		HWMCA_HW_MESSAGE_REFRESH_COMMAND

	RC = trace(GLB.TraceOpt)

	use arg ObjectName

   if arg() < 1 then raise syntax 93.901 array ( '1' )
   if arg() > 1 then raise syntax 93.902 array ( '1' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )

	ObjectId = self~GetObjectId(ObjectName, HWMCA_CPC_OBJECT)
	if ObjectId \= 0 then do
		CMDINPUT.0 = 0
		RC = self~Command(ObjectId, HWMCA_HW_MESSAGE_REFRESH_COMMAND, CMDINPUT.)
		end
  	else raise syntax 93.953 array (ObjectName, 'CPC Object Id') return (HWMCA_CMD_COMMAND_FAILED)

	return RC


--
::METHOD HWMessageDeleteCommand

	expose InitVar. GLB.,
		HWMCA_CPC_OBJECT,
		HWMCA_TYPE_OCTETSTRING,
		HWMCA_CMD_COMMAND_FAILED,
		HWMCA_HW_MESSAGE_DELETE_COMMAND

	RC = trace(GLB.TraceOpt)

	use arg ObjectName, TimeStamp

   if arg() < 2 then raise syntax 93.901 array ( '2' )
   if arg() > 2 then raise syntax 93.902 array ( '2' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )
   if arg(2,'Omitted') then raise syntax 93.903 array ( 'TimeStamp' )

	ObjectId = self~GetObjectId(ObjectName, HWMCA_CPC_OBJECT)
	if ObjectId \= 0 then do
		CMDINPUT.0 = 1
		CMDINPUT.1.TYPE = HWMCA_TYPE_OCTETSTRING
		CMDINPUT.1.DATA = TimeStamp

		RC = self~Command(ObjectId, HWMCA_HW_MESSAGE_DELETE_COMMAND, CMDINPUT.)
		end
  	else raise syntax 93.953 array (ObjectName, 'CPC Object Id') return (HWMCA_CMD_COMMAND_FAILED)
	return RC


--
::METHOD ActivateCBUCommand

	expose InitVar. GLB.,
		HWMCA_CPC_OBJECT,
		HWMCA_CMD_COMMAND_FAILED,
		HWMCA_TYPE_INTEGER,
		HWMCA_TRUE,
		HWMCA_FALSE,
		HWMCA_ACTIVATE_CBU_COMMAND

	RC = trace(GLB.TraceOpt)

	use arg ObjectName, argReal

   if arg() < 1 then raise syntax 93.901 array ( '1-2' )
   if arg() > 2 then raise syntax 93.902 array ( '1-2' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )
	if arg(2,'Exists') & arg(2) \= '' then do
		argReal = translate(argReal)
		select
			when argReal = 'Y' then CMDINPUT.1.DATA = HWMCA_TRUE
			when argReal = 'N' then CMDINPUT.1.DATA = HWMCA_FALSE
			otherwise
			raise syntax 93.914 array ('Real CBU Activation Option', 'Y, N', argReal)
			end
		end
	else do
		CMDINPUT.1.DATA = HWMCA_TRUE
		end

	ObjectId = self~GetObjectId(ObjectName, HWMCA_CPC_OBJECT)
	if ObjectId \= 0 then do
		CMDINPUT.0 = 1
		CMDINPUT.1.TYPE = HWMCA_TYPE_INTEGER
		RC = self~Command(ObjectId, HWMCA_ACTIVATE_CBU_COMMAND, CMDINPUT.)
		end
  	else raise syntax 93.953 array (ObjectName, 'CPC Object Id') return (HWMCA_CMD_COMMAND_FAILED)

	return RC


--
::METHOD UndoCBUCommand

	expose InitVar. GLB.,
		HWMCA_CPC_OBJECT,
		HWMCA_CMD_COMMAND_FAILED,
		HWMCA_UNDO_CBU_COMMAND

	RC = trace(GLB.TraceOpt)

	use arg ObjectName

   if arg() < 1 then raise syntax 93.901 array ( '1' )
   if arg() > 1 then raise syntax 93.902 array ( '1' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )

	ObjectId = self~GetObjectId(ObjectName, HWMCA_CPC_OBJECT)
	if ObjectId \= 0 then do
		CMDINPUT.0 = 0
		RC = self~Command(ObjectId, HWMCA_UNDO_CBU_COMMAND, CMDINPUT.)
		end
  	else raise syntax 93.953 array (ObjectName, 'CPC Object Id') return (HWMCA_CMD_COMMAND_FAILED)

	return RC


--
::METHOD ImportProfileCommand

	expose InitVar. GLB.,
		HWMCA_CPC_OBJECT,
		HWMCA_TYPE_INTEGER,
		HWMCA_IMPORT_PROFILE_COMMAND

	RC = trace(GLB.TraceOpt)

	use arg ObjectName, DataArea

   if arg() < 1 then raise syntax 93.901 array ( '1-2' )
   if arg() > 2 then raise syntax 93.901 array ( '1-2' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )
	if arg(2,'Exists') then do
		DataArea = strip(DataArea)
		if \datatype(DataArea, 'Number') then raise syntax 93.904 array (DataArea)
		if DataArea < 1 | DataArea > 4 then raise syntax 93.914 array ('Data Area', '1, 2, 3, or 4', DataArea)
		end
	else DataArea = 1

	ObjectId = self~GetObjectId(ObjectName, HWMCA_CPC_OBJECT)
	if ObjectId \= 0 then do
     	CMDINPUT.0 = 1
     	CMDINPUT.1.TYPE = HWMCA_TYPE_INTEGER
     	CMDINPUT.1.DATA = DataArea
		RC = self~Command(ObjectId, HWMCA_IMPORT_PROFILE_COMMAND, CMDINPUT.)
		end
  	else raise syntax 93.953 array (ObjectName, 'CPC Object Id')
	return RC


--
::METHOD ExportProfileCommand

	expose InitVar. GLB.,
		HWMCA_CPC_OBJECT,
		HWMCA_TYPE_INTEGER,
		HWMCA_EXPORT_PROFILE_COMMAND

	RC = trace(GLB.TraceOpt)

	use arg ObjectName, DataArea

   if arg() < 1 then raise syntax 93.901 array ( '1-2' )
   if arg() > 2 then raise syntax 93.901 array ( '1-2' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )
	if arg(2,'Exists') then do
		DataArea = strip(DataArea)
		if \datatype(DataArea, 'Number') then raise syntax 93.904 array (DataArea)
		if DataArea < 1 | DataArea > 4 then raise syntax 93.914 array ('Data Area', '1, 2, 3, or 4', DataArea)
		end
	else DataArea = 1

	ObjectId = self~GetObjectId(ObjectName, HWMCA_CPC_OBJECT)
	if ObjectId \= 0 then do
     	CMDINPUT.0 = 1
     	CMDINPUT.1.TYPE = HWMCA_TYPE_INTEGER
     	CMDINPUT.1.DATA = DataArea
		RC = self~Command(ObjectId, HWMCA_EXPORT_PROFILE_COMMAND, CMDINPUT.)
		end
  	else raise syntax 93.953 array (ObjectName, 'CPC Object Id')
	return RC


--
::METHOD ReserveCommand
	return RC


--
::METHOD ExternalInterruptCommand
	return RC


--
::METHOD SCSILoadCommand
	return RC


--
::METHOD SCSIDumpCommand

	return RC


--
::METHOD ShutdownRestartCommand

	expose InitVar. GLB.,
		HWMCA_CMD_COMMAND_FAILED,
		HWMCA_CPC_OBJECT,
		HWMCA_TYPE_INTEGER,
		HWMCA_RESTART_APPLICATION,
		HWMCA_RESTART_CONSOLE,
		HWMCA_SHUTDOWN_CONSOLE,
		HWMCA_RESTART_APPLICATION_ALTERNATE,
		HWMCA_RESTART_CONSOLE_ALTERNATE,
		HWMCA_SHUTDOWN_CONSOLE_ALTERNATE,
		HWMCA_SHUTDOWN_RESTART_COMMAND

	RC = trace(GLB.TraceOpt)

	use arg ObjectName, ShutdownType

   if arg() < 2 then raise syntax 93.901 array ( 2 )
   if arg() > 2 then raise syntax 93.902 array ( 2 )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )
   if arg(2,'Omitted') then raise syntax 93.903 array ( 'ShutdownType' )

	select
		when ShutdownType = HWMCA_RESTART_APPLICATION then nop
		when ShutdownType = HWMCA_RESTART_CONSOLE then nop
		when ShutdownType = HWMCA_SHUTDOWN_CONSOLE then nop
		when ShutdownType = HWMCA_RESTART_APPLICATION_ALTERNATE then nop
		when ShutdownType = HWMCA_RESTART_CONSOLE_ALTERNATE then nop
		when ShutdownType = HWMCA_SHUTDOWN_CONSOLE_ALTERNATE then nop
		otherwise
		raise syntax 93.914 array ('Type of Shutdown or Restart', HWMCA_RESTART_APPLICATION', ',
																					 HWMCA_RESTART_CONSOLE', ',
																					 HWMCA_SHUTDOWN_CONSOLE', ',
																					 HWMCA_RESTART_APPLICATION_ALTERNATE', ',
																					 HWMCA_RESTART_CONSOLE_ALTERNATE', ',
																					 HWMCA_SHUTDOWN_CONSOLE_ALTERNATE, argReal)
		end

	ObjectId = self~GetObjectId(ObjectName, HWMCA_CPC_OBJECT)
	if ObjectId \= 0 then do
		CMDINPUT.0 = 1
		CMDINPUT.1.TYPE = HWMCA_TYPE_INTEGER
		CMDINPUT.1.DATA = ShutdownType

		RC = self~Command(ObjectId, HWMCA_SHUTDOWN_RESTART_COMMAND, CMDINPUT.)
		end
  	else raise syntax 93.953 array (ObjectName, 'CPC  Object Idd') return (HWMCA_CMD_COMMAND_FAILED)
	return RC


--
::METHOD ActivateOOCODCommand

	expose InitVar. GLB.,
		HWMCA_CMD_COMMAND_FAILED,
		HWMCA_CPC_OBJECT,
		HWMCA_TYPE_OCTETSTRING,
		HWMCA_ACTIVATE_OOCOD_COMMAND

	RC = trace(GLB.TraceOpt)

	use arg ObjectName, OrderNumber

   if arg() < 2 then raise syntax 93.901 array ( 2 )
   if arg() > 2 then raise syntax 93.902 array ( 2 )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )
   if arg(2,'Omitted') then raise syntax 93.903 array ( 'OrderNumber' )

	ObjectId = self~GetObjectId(ObjectName, HWMCA_CPC_OBJECT)
	if ObjectId \= 0 then do
		CMDINPUT.0 = 1
		CMDINPUT.1.TYPE = HWMCA_TYPE_OCTETSTRING
		CMDINPUT.1.DATA = OrderNumber

		RC = self~Command(ObjectId, HWMCA_ACTIVATE_OOCOD_COMMAND, CMDINPUT.)
		end
  	else raise syntax 93.953 array (ObjectName, 'CPC Object Id') return (HWMCA_CMD_COMMAND_FAILED)
	return RC


--
::METHOD UndoOOCODCommand

	expose InitVar. GLB.,
		HWMCA_CPC_OBJECT,
		HWMCA_CMD_COMMAND_FAILED,
		HWMCA_UNDO_OOCOD_COMMAND

	RC = trace(GLB.TraceOpt)

	use arg ObjectName

   if arg() < 1 then raise syntax 93.901 array ( '1' )
   if arg() > 1 then raise syntax 93.902 array ( '1' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )

	ObjectId = self~GetObjectId(ObjectName, HWMCA_CPC_OBJECT)
	if ObjectId \= 0 then do
		CMDINPUT.0 = 0
		RC = self~Command(ObjectId, HWMCA_UNDO_OOCOD_COMMAND, CMDINPUT.)
		end
  	else raise syntax 93.953 array (ObjectName, 'CPC Object Id') return (HWMCA_CMD_COMMAND_FAILED)

	return RC


--
::METHOD GetConfig

	expose InitVar. GLB.,
		HWMCA_IML_LPAR_MODE,
		HWMCA_IML_ESA390_MODE

	RC = trace(GLB.TraceOpt)

	CPC. = self~GetCPCs
	CPCIMAGE. = self~GetCPCImages

   /* if CPC object in LPAR or Native make sure to thread image */

	do x = 1 to CPC.0

  /*
     If CPC is set to LPAR mode get images for CPC, Cross reference
     image and CPC name and status
  */

		if (CPC.x.IMLMODE = HWMCA_IML_LPAR_MODE) | ,
			(CPC.x.IMLMODE = HWMCA_IML_ESA390_MODE) ,
		then do
			CPC.x.IMAGE.0 = 0
         do i = 1 to CPCIMAGE.0
--				if CPC.0 = 1 then do
--					CPCIMAGE.i.NAME = CPC.1.NAME CPCIMAGE.i.NAME
----				CPCIMAGE.i.PNAME = CPC.1.NAME
--					end
            if CPC.x.NAME = CPCIMAGE.i.PNAME then do
               CPC.x.IMAGE.0 = CPC.x.IMAGE.0 + 1
               y = CPC.x.IMAGE.0
					CPC.x.IMAGE.y.TYPE     = CPCIMAGE.i.TYPE
               CPC.x.IMAGE.y.NAME     = CPCIMAGE.i.NAME
               CPC.x.IMAGE.y.OBJID    = CPCIMAGE.i.OBJID
               CPC.x.IMAGE.y.PNAME    = CPCIMAGE.i.PNAME
               CPC.x.IMAGE.y.STATERR  = CPCIMAGE.i.STATERR
               CPC.x.IMAGE.y.STATUS   = CPCIMAGE.i.STATUS
               CPC.x.IMAGE.y.ASTATUS  = CPCIMAGE.i.ASTATUS
               CPC.x.IMAGE.y.ACTPROF  = CPCIMAGE.i.ACTPROF
               CPC.x.IMAGE.y.LACTPROF = CPCIMAGE.i.LACTPROF
               CPC.x.IMAGE.y.WEIGHT   = CPCIMAGE.i.WEIGHT
               CPC.x.IMAGE.y.CAPPED   = CPCIMAGE.i.CAPPED
               CPC.x.IMAGE.y.OSNAME   = CPCIMAGE.i.OSNAME
               CPC.x.IMAGE.y.OSTYPE   = CPCIMAGE.i.OSTYPE
               CPC.x.IMAGE.y.OSLEVEL  = CPCIMAGE.i.OSLEVEL
               CPC.x.IMAGE.y.IMLMODE  = CPCIMAGE.i.IMLMODE
               CPC.x.IMAGE.y.SYSPNAME = CPCIMAGE.i.SYSPNAME
               end
            end
         end
      end
   return CPC.


--
::METHOD GetHMC

	expose InitVar. GLB.,
		HWMCA_CONSOLE_ID,
		HWMCA_SNA_ADDRESS_SUFFIX,
		HWMCA_GROUP_CONTENTS_SUFFIX,
		HWMCA_VERSION_SUFFIX,
		HWMCA_ALL_IP_ADDRESSES_SUFFIX,
		HWMCA_EC_MCL_INFO_SUFFIX

	RC = trace(GLB.TraceOpt)

   HMC.NAME       	= self~GetObjectName(HWMCA_CONSOLE_ID)
   HMC.OBJID       	= HWMCA_CONSOLE_ID
   HMC.SNAADDRESS 	= self~GetAttribute(HWMCA_CONSOLE_ID, HWMCA_SNA_ADDRESS_SUFFIX)
   HMC.GroupContents = self~GetAttribute(HWMCA_CONSOLE_ID, HWMCA_GROUP_CONTENTS_SUFFIX)
   HMC.Version			= self~GetAttribute(HWMCA_CONSOLE_ID, HWMCA_VERSION_SUFFIX)
   HMC.IPADDRESS		= self~GetAttribute(HWMCA_CONSOLE_ID, HWMCA_ALL_IP_ADDRESSES_SUFFIX)
   HMC.ECMCL			= self~GetAttribute(HWMCA_CONSOLE_ID, HWMCA_EC_MCL_INFO_SUFFIX)
	return HMC.


--
::METHOD GetCPCObjects

	expose InitVar. GLB.,
		HWMCA_CFG_CPC_GROUP_ID,
		HWMCA_GROUP_CONTENTS_SUFFIX,
		HWMCA_DE_NO_ERROR

	RC = trace(GLB.TraceOpt)

	CPCObjects = ''

	ObjectId = HWMCA_CFG_CPC_GROUP_ID'.'HWMCA_GROUP_CONTENTS_SUFFIX
   RC = RxHwmcaGet('INITVAR.', ObjectId, OUTPUT., GLB.TimeOut)
   if RC = HWMCA_DE_NO_ERROR  then do
  		OUTPUT. = self~C2Rexx(OUTPUT.)
	   if OUTPUT.0.Data > 0 then CPCObjects = OUTPUT.1.DATA
   	end
	else raise syntax 44.1 array ('RxHwmcaGet in GetCPCObjects. ObjectId='ObjectId', RC='RC) return
	return CPCObjects


--
::METHOD GetCPCs

	expose InitVar. GLB.

	RC = trace(GLB.TraceOpt)

	CPCObjects = self~GetCPCObjects
   CPC.0 = WORDS(CPCObjects)
   do i = 1 to CPC.0
		parse var CPCObjects CPC.i.OBJID CPCObjects
     	RC = self~GetCPC(CPC.i.OBJID, CPC., i )
     	end

	return CPC.


--
::METHOD GetCPC

	expose InitVar. GLB.,
		HWMCA_NAME_SUFFIX,
		HWMCA_STATUS_ERROR_SUFFIX,
		HWMCA_STATUS_SUFFIX,
		HWMCA_EXPECTED_STATUS_SUFFIX,
		HWMCA_IMLMODE_SUFFIX,
		HWMCA_ACTIVATION_PROFILE_SUFFIX,
		HWMCA_LAST_ACT_PROFILE_SUFFIX,
		HWMCA_IP_ADDRESS_SUFFIX,
		HWMCA_SNA_ADDRESS_SUFFIX,
		HWMCA_MODEL_SUFFIX,
		HWMCA_TYPE_SUFFIX,
		HWMCA_CPC_SERIAL_SUFFIX,
		HWMCA_MACHINE_SERIAL_SUFFIX,
		HWMCA_CPC_ID_SUFFIX,
		HWMCA_OBJECT_TYPE_SUFFIX,
		HWMCA_ACT_RESET_LIST_SUFFIX,
		HWMCA_ACT_IMAGE_LIST_SUFFIX,
		HWMCA_ACT_LOAD_LIST_SUFFIX

	RC = trace(GLB.TraceOpt)

   use arg MIBid, CPC., x

   if arg() < 1 then raise syntax 93.901 array ( '1-3' )
   if arg() > 3 then raise syntax 93.902 array ( '1-3' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'MIBid' )
   if arg(2,'Omitted') then drop CPC.
   if arg(3,'Omitted') then x = 1

   CPC.x.NAME       = self~GetObjectName(MIBid)
   CPC.x.STATERR    = self~GetAttribute(MIBid, HWMCA_STATUS_ERROR_SUFFIX)
   CPC.x.STATUS     = self~GetAttribute(MIBid, HWMCA_STATUS_SUFFIX)
   CPC.x.ASTATUS    = self~GetAttribute(MIBid, HWMCA_EXPECTED_STATUS_SUFFIX)
   CPC.x.IMLMODE    = self~GetAttribute(MIBid, HWMCA_IMLMODE_SUFFIX)
   CPC.x.ACTPROF    = self~GetAttribute(MIBid, HWMCA_ACTIVATION_PROFILE_SUFFIX)
   CPC.x.LACTPROF   = self~GetAttribute(MIBid, HWMCA_LAST_ACT_PROFILE_SUFFIX)
   CPC.x.IPADDRESS  = self~GetAttribute(MIBid, HWMCA_IP_ADDRESS_SUFFIX)
   CPC.x.SNAADDRESS = self~GetAttribute(MIBid, HWMCA_SNA_ADDRESS_SUFFIX)
   CPC.x.CPCMODEL   = self~GetAttribute(MIBid, HWMCA_MODEL_SUFFIX)
   CPC.x.CPCTYPE    = self~GetAttribute(MIBid, HWMCA_TYPE_SUFFIX)
   CPC.x.CPCSERIAL  = self~GetAttribute(MIBid, HWMCA_CPC_SERIAL_SUFFIX)
   CPC.x.MSERIAL    = self~GetAttribute(MIBid, HWMCA_MACHINE_SERIAL_SUFFIX)
   CPC.x.CPCID      = self~GetAttribute(MIBid, HWMCA_CPC_ID_SUFFIX)
   CPC.x.TYPE       = self~GetAttribute(MIBid, HWMCA_OBJECT_TYPE_SUFFIX)
   CPC.x.RESPROF    = self~GetAttribute(MIBid, HWMCA_ACT_RESET_LIST_SUFFIX)
   CPC.x.IMAGPROF   = self~GetAttribute(MIBid, HWMCA_ACT_IMAGE_LIST_SUFFIX)
   CPC.x.LOADPROF   = self~GetAttribute(MIBid, HWMCA_ACT_LOAD_LIST_SUFFIX)
	CPC.x.IMAGE.0 = 0

	if verify(CPC.x.IPADDRESS, xrange('0','9'), 'Match') then do
      ABCD  = d2x(CPC.x.IPADDRESS,8)
      A = x2d(substr(ABCD,1,2))
      B = x2d(substr(ABCD,3,2))
      C = x2d(substr(ABCD,5,2))
      D = x2d(substr(ABCD,7,2))
      CPC.x.IPADDRESS  = space(A B C D,1,'.')
      end

   return CPC.


--
::METHOD GetCPCImageObjects

	expose InitVar. GLB.,
		HWMCA_CPC_IMAGE_GROUP_ID,
		HWMCA_GROUP_CONTENTS_SUFFIX,
		HWMCA_DE_NO_ERROR

	RC = trace(GLB.TraceOpt)

	CPCImageObjects = ''

	ObjectId = HWMCA_CPC_IMAGE_GROUP_ID'.'HWMCA_GROUP_CONTENTS_SUFFIX
   RC = RxHwmcaGet('INITVAR.', ObjectId, OUTPUT., GLB.TimeOut)
   if RC = HWMCA_DE_NO_ERROR  then do
  		OUTPUT. = self~C2Rexx(OUTPUT.)
	   if OUTPUT.0.Data > 0 then CPCImageObjects = OUTPUT.1.DATA
   	end
	else raise syntax 44.1 array ('RxHwmcaGet in GetCPCImageObjects. ObjectId='ObjectId', RC='RC) return
	return CPCImageObjects


--
::METHOD GetCPCImages

	expose InitVar. GLB.

	RC = trace(GLB.TraceOpt)

	CPCImageObjects = self~GetCPCImageObjects
   CPCIMAGE.0 = WORDS(CPCImageObjects)
   do i = 1 to CPCIMAGE.0
		parse var CPCImageObjects CPCIMAGE.i.OBJID CPCImageObjects
     	RC = self~GetCPCImage(CPCIMAGE.i.OBJID, CPCIMAGE., i )
     	end

   return CPCIMAGE.


--
::METHOD GetCPCImageId

	expose InitVar. GLB.,
		HWMCA_NAME_SUFFIX,
		HWMCA_PARENT_NAME_SUFFIX

	RC = trace(GLB.TraceOpt)

	use arg argCPCName, argCPCImageName

   if arg() < 2 then raise syntax 93.901 array ( 2 )
   if arg() > 2 then raise syntax 93.902 array ( 2 )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'CPC Name' )
   if arg(2,'Omitted') then raise syntax 93.903 array ( 'CPCImage Name' )

	CPCImageId = ''
	CPCImageObjects = self~GetCPCImageObjects
   do i = 1 to WORDS(CPCImageObjects)
		parse var CPCImageObjects MIBid CPCImageObjects
		MIBid.NAME  = self~GetAttribute(MIBid, HWMCA_NAME_SUFFIX)
   	MIBid.PNAME = self~GetAttribute(MIBid, HWMCA_PARENT_NAME_SUFFIX)
   	if MIBid.NAME = argCPCImageName,
   	 & MIBid.PNAME = argCPCName then do
	   	 CPCImageId = MIBid
	   	 leave
	   	 end
   	if MIBid.NAME = argCPCName || '0A'x || argCPCImageName,
   	 & MIBid.PNAME = argCPCName then do
	   	 CPCImageId = MIBid
	   	 leave
	   	 end
   	if MIBid.NAME = argCPCImageName,
   	 & MIBid.PNAME = argCPCImageName then do
	   	 CPCImageId = MIBid
	   	 leave
	   	 end
     	end

   return CPCImageId


--
::METHOD GetCPCImage

	expose InitVar. GLB.,
		HWMCA_CPC_IMAGE_OBJECT,
		HWMCA_OBJECT_TYPE_SUFFIX,
		HWMCA_PARENT_NAME_SUFFIX,
		HWMCA_STATUS_ERROR_SUFFIX,
		HWMCA_STATUS_SUFFIX,
		HWMCA_EXPECTED_STATUS_SUFFIX,
		HWMCA_ACTIVATION_PROFILE_SUFFIX,
		HWMCA_LAST_ACT_PROFILE_SUFFIX,
		HWMCA_OPSYS_NAME_SUFFIX,
		HWMCA_OPSYS_TYPE_SUFFIX,
		HWMCA_OPSYS_LEVEL_SUFFIX,
		HWMCA_IMLMODE_SUFFIX,
		HWMCA_SYSPLEX_NAME_SUFFIX,
		HWMCA_WEIGHT_SUFFIX,
		HWMCA_CAPPED_SUFFIX

	RC = trace(GLB.TraceOpt)

   use arg MIBid, CPCIMAGE., x

   if arg() < 1 then raise syntax 93.901 array ( '1-3' )
   if arg() > 3 then raise syntax 93.902 array ( '1-3' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'MIBid' )
   if arg(2,'Omitted') then drop CPCIMAGE.
   if arg(3,'Omitted') then x = 1

   CPCIMAGE.x.TYPE     = self~GetAttribute(MIBid, HWMCA_OBJECT_TYPE_SUFFIX)

   CPCIMAGE.x.NAME     = self~GetObjectName(MIBid)
   CPCIMAGE.x.PNAME    = self~GetAttribute(MIBid, HWMCA_PARENT_NAME_SUFFIX)

   CPCIMAGE.x.STATERR  = self~GetAttribute(MIBid, HWMCA_STATUS_ERROR_SUFFIX)
   CPCIMAGE.x.STATUS   = self~GetAttribute(MIBid, HWMCA_STATUS_SUFFIX)
   CPCIMAGE.x.ASTATUS  = self~GetAttribute(MIBid, HWMCA_EXPECTED_STATUS_SUFFIX)
   CPCIMAGE.x.ACTPROF  = self~GetAttribute(MIBid, HWMCA_ACTIVATION_PROFILE_SUFFIX)
   CPCIMAGE.x.LACTPROF = self~GetAttribute(MIBid, HWMCA_LAST_ACT_PROFILE_SUFFIX)
   CPCIMAGE.x.WEIGHT   = self~GetAttribute(MIBid, HWMCA_WEIGHT_SUFFIX)
   CPCIMAGE.x.CAPPED   = self~GetAttribute(MIBid, HWMCA_CAPPED_SUFFIX)

	if CPCIMAGE.x.TYPE  = HWMCA_CPC_IMAGE_OBJECT then do
	  	CPCIMAGE.x.OSNAME   = self~GetAttribute(MIBid, HWMCA_OPSYS_NAME_SUFFIX)
	  	CPCIMAGE.x.OSTYPE   = self~GetAttribute(MIBid, HWMCA_OPSYS_TYPE_SUFFIX)
	  	CPCIMAGE.x.OSLEVEL  = self~GetAttribute(MIBid, HWMCA_OPSYS_LEVEL_SUFFIX)~c2x
	  	CPCIMAGE.x.IMLMODE  = self~GetAttribute(MIBid, HWMCA_IMLMODE_SUFFIX)
	  	CPCIMAGE.x.SYSPNAME = self~GetAttribute(MIBid, HWMCA_SYSPLEX_NAME_SUFFIX)
	  	end
	else do
	  	CPCIMAGE.x.OSNAME   = ''
	  	CPCIMAGE.x.OSTYPE   = ''
	  	CPCIMAGE.x.OSLEVEL  = ''
	  	CPCIMAGE.x.IMLMODE  = ''
	  	CPCIMAGE.x.SYSPNAME = ''
		end

   return CPCIMAGE.


--
::METHOD GetProfileObjects

	expose InitVar. GLB.,
		HWMCA_CPC_OBJECT,
		HWMCA_ACT_PROFILE_RESET,
		HWMCA_ACT_RESET_LIST_SUFFIX,
		HWMCA_ACT_PROFILE_IMAGE,
		HWMCA_ACT_IMAGE_LIST_SUFFIX,
		HWMCA_ACT_PROFILE_LOAD,
		HWMCA_ACT_LOAD_LIST_SUFFIX

	RC = trace(GLB.TraceOpt)

   use arg MIBid, ObjectType

   if arg() < 2 then raise syntax 93.901 array ( 2 )
   if arg() > 2 then raise syntax 93.902 array ( 2 )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'MIBid' )
   if arg(2,'Omitted') then raise syntax 93.903 array ( 'ObjectType' )

	select
		when ObjectType = 'HWMCA_ACT_PROFILE_RESET' then ObjectType = HWMCA_ACT_PROFILE_RESET
		when ObjectType = 'HWMCA_ACT_PROFILE_IMAGE' then ObjectType = HWMCA_ACT_PROFILE_IMAGE
		when ObjectType = 'HWMCA_ACT_PROFILE_LOAD'  then ObjectType = HWMCA_ACT_PROFILE_LOAD
		when ObjectType = HWMCA_ACT_PROFILE_RESET then nop
		when ObjectType = HWMCA_ACT_PROFILE_IMAGE then nop
		when ObjectType = HWMCA_ACT_PROFILE_LOAD  then nop
		otherwise
		raise syntax 93.914 array ( 'ObjectType', HWMCA_ACT_PROFILE_RESET', 'HWMCA_ACT_PROFILE_IMAGE', 'HWMCA_ACT_PROFILE_LOAD, ObjectType )
		end

   ObjectId = self~GetObjectId(MIBid, HWMCA_CPC_OBJECT)
   if ObjectId = 0 then raise syntax 93.953 array ( MIBid, 'CPC ObjectId' )
   MIBid = ObjectId

   MIBidType = self~GetObjectType(MIBid)
  	if MIBidType \= HWMCA_CPC_OBJECT then raise syntax 93.914 array ( 'MIBid', 'Type' HWMCA_CPC_OBJECT, MIBidType )

	select
		when ObjectType = HWMCA_ACT_PROFILE_RESET then do
		   ProfileObjects  = self~GetAttribute(MIBid, HWMCA_ACT_RESET_LIST_SUFFIX)
			end
		when ObjectType = HWMCA_ACT_PROFILE_IMAGE then do
		   ProfileObjects = self~GetAttribute(MIBid, HWMCA_ACT_IMAGE_LIST_SUFFIX)
			end
		when ObjectType = HWMCA_ACT_PROFILE_LOAD then do
		   ProfileObjects = self~GetAttribute(MIBid, HWMCA_ACT_LOAD_LIST_SUFFIX)
			end
		otherwise
		raise syntax 93.914 array ( 'ObjectType', HWMCA_ACT_PROFILE_RESET', 'HWMCA_ACT_PROFILE_IMAGE', 'HWMCA_ACT_PROFILE_LOAD, ObjectType )
		end

	return ProfileObjects


--
::METHOD GetProfiles

	expose InitVar. GLB.,
		HWMCA_ACT_PROFILE_RESET,
		HWMCA_ACT_PROFILE_IMAGE,
		HWMCA_ACT_PROFILE_LOAD


	RC = trace(GLB.TraceOpt)

   use arg MIBid, ObjectType

   if arg() < 1 then raise syntax 93.901 array ( '2' )
   if arg() > 2 then raise syntax 93.902 array ( '2' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'MIBid' )
   if arg(2,'Omitted') then raise syntax 93.903 array ( 'ObjectType' )

	select
		when ObjectType = 'HWMCA_ACT_PROFILE_RESET' then ObjectType = HWMCA_ACT_PROFILE_RESET
		when ObjectType = 'HWMCA_ACT_PROFILE_IMAGE' then ObjectType = HWMCA_ACT_PROFILE_IMAGE
		when ObjectType = 'HWMCA_ACT_PROFILE_LOAD'  then ObjectType = HWMCA_ACT_PROFILE_LOAD
		when ObjectType = HWMCA_ACT_PROFILE_RESET then nop
		when ObjectType = HWMCA_ACT_PROFILE_IMAGE then nop
		when ObjectType = HWMCA_ACT_PROFILE_LOAD  then nop
		otherwise
		raise syntax 93.914 array ( 'ObjectType', HWMCA_ACT_PROFILE_RESET', 'HWMCA_ACT_PROFILE_IMAGE', 'HWMCA_ACT_PROFILE_LOAD, ObjectType )
		end

	ProfileObjects = self~GetProfileObjects(MIBid, ObjectType)
   PROFILE.0 = 0
   do i = 1 to words(ProfileObjects)
		parse var ProfileObjects PROFILE.i.OBJID ProfileObjects
     	RC = self~GetProfile(PROFILE.i.OBJID, ObjectType, PROFILE., i )
     	end

   return PROFILE.


--
::METHOD GetProfile

	expose InitVar. GLB.,
		HWMCA_ACT_PROFILE_RESET,
		HWMCA_ACT_PROFILE_IMAGE,
		HWMCA_ACT_PROFILE_LOAD

	RC = trace(GLB.TraceOpt)

   use arg MIBid, ObjectType, PROFILE., x

   if arg() < 2 then raise syntax 93.901 array ( '2-4' )
   if arg() > 4 then raise syntax 93.902 array ( '2-4' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'MIBid' )
   if arg(2,'Omitted') then raise syntax 93.903 array ( 'ObjectType' )
   if arg(3,'Omitted') then do
   	drop PROFILE.
   	PROFILE.0 = 0
   	end
   if arg(4,'Omitted') then x = 1

	select
		when ObjectType = 'HWMCA_ACT_PROFILE_RESET' then ObjectType = HWMCA_ACT_PROFILE_RESET
		when ObjectType = 'HWMCA_ACT_PROFILE_IMAGE' then ObjectType = HWMCA_ACT_PROFILE_IMAGE
		when ObjectType = 'HWMCA_ACT_PROFILE_LOAD'  then ObjectType = HWMCA_ACT_PROFILE_LOAD
		when ObjectType = HWMCA_ACT_PROFILE_RESET then nop
		when ObjectType = HWMCA_ACT_PROFILE_IMAGE then nop
		when ObjectType = HWMCA_ACT_PROFILE_LOAD  then nop
		otherwise
		raise syntax 93.914 array ( 'ObjectType', HWMCA_ACT_PROFILE_RESET', 'HWMCA_ACT_PROFILE_IMAGE', 'HWMCA_ACT_PROFILE_LOAD, ObjectType )
		end

	select
		when ObjectType = HWMCA_ACT_PROFILE_RESET then do
		   PROFILE.  = self~GetResetProfile(MIBid, PROFILE., x)
			end
		when ObjectType = HWMCA_ACT_PROFILE_IMAGE then do
		   PROFILE.  = self~GetImageProfile(MIBid, PROFILE., x)
			end
		when ObjectType = HWMCA_ACT_PROFILE_LOAD then do
		   PROFILE.  = self~GetLoadProfile(MIBid, PROFILE., x)
			end
		otherwise
		raise syntax 93.914 array ( 'ObjectType', HWMCA_ACT_PROFILE_RESET', 'HWMCA_ACT_PROFILE_IMAGE', 'HWMCA_ACT_PROFILE_LOAD, ObjectType )
		end

   return PROFILE.


--
::METHOD GetResetProfile

	expose InitVar. GLB.,
		HWMCA_ACT_PROFILE_IOCDS_SUFFIX,
		HWMCA_PROCESSOR_RUNNING_TIME_TYPE,
		HWMCA_PROCESSOR_RUNNING_TIME,
		HWMCA_END_TIMESLICE_IF_WAITSTATE

	RC = trace(GLB.TraceOpt)

   use arg  MIBid, PROFILE., x

   if arg() < 1 then raise syntax 93.901 array ( '1-3' )
   if arg() > 3 then raise syntax 93.902 array ( '1-3' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'MIBid' )
   if arg(2,'Omitted') then do
   	drop PROFILE.
   	PROFILE.0 = 0
   	end
   if arg(3,'Omitted') then x = 1

   PROFILE.x.NAME    = self~GetObjectName(MIBid)
   PROFILE.x.TYPE    = self~GetObjectType(MIBid)
   PROFILE.x.IOCDS   = self~GetAttribute(MIBid, HWMCA_ACT_PROFILE_IOCDS_SUFFIX)
   PROFILE.x.PRTIMET = self~GetAttribute(MIBid, HWMCA_PROCESSOR_RUNNING_TIME_TYPE)
   PROFILE.x.PRTIME  = self~GetAttribute(MIBid, HWMCA_PROCESSOR_RUNNING_TIME)
   PROFILE.x.ETSWAIT = self~GetAttribute(MIBid, HWMCA_END_TIMESLICE_IF_WAITSTATE)

	PROFILE.0 = PROFILE.0 + 1
   return PROFILE.


--
::METHOD GetImageProfile

	expose InitVar. GLB.,
		HWMCA_ACT_PROFILE_IPLADDR_SUFFIX,
		HWMCA_ACT_PROFILE_IPLPARM_SUFFIX,
		HWMCA_WEIGHT_SUFFIX,
		HWMCA_CAPPED_SUFFIX

	RC = trace(GLB.TraceOpt)

   use arg  MIBid, PROFILE., x

   if arg() < 1 then raise syntax 93.901 array ( '1-3' )
   if arg() > 3 then raise syntax 93.902 array ( '1-3' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'MIBid' )
   if arg(2,'Omitted') then do
   	drop PROFILE.
   	PROFILE.0 = 0
   	end
   if arg(3,'Omitted') then x = 1

   PROFILE.x.NAME    = self~GetObjectName(MIBid)
   PROFILE.x.TYPE    = self~GetObjectType(MIBid)
   PROFILE.x.IPLADDR = self~GetAttribute(MIBid, HWMCA_ACT_PROFILE_IPLADDR_SUFFIX)
   PROFILE.x.IPLPARM = self~GetAttribute(MIBid, HWMCA_ACT_PROFILE_IPLPARM_SUFFIX)
   PROFILE.x.WEIGHT  = self~GetAttribute(MIBid, HWMCA_WEIGHT_SUFFIX)
   PROFILE.x.CAPPED  = self~GetAttribute(MIBid, HWMCA_CAPPED_SUFFIX)
--	PROFILE.x.MINWEIGHT  = self~GetAttribute(MIBid, HWMCA_WEIGHT_SUFFIX)  TODO
--	PROFILE.x.MAXWEIGHT  = self~GetAttribute(MIBid, HWMCA_WEIGHT_SUFFIX)
--	PROFILE.x.WLM  = self~GetAttribute(MIBid, HWMCA_WEIGHT_SUFFIX)

	PROFILE.0 = PROFILE.0 + 1
   return PROFILE.


--
::METHOD GetLoadProfile

	expose InitVar. GLB.,
		HWMCA_ACT_PROFILE_IPLADDR_SUFFIX,
		HWMCA_ACT_PROFILE_IPLPARM_SUFFIX,
		HWMCA_ACT_PROFILE_IPLTYPE_SUFFIX

	RC = trace(GLB.TraceOpt)

   use arg  MIBid, PROFILE., x

   if arg() < 1 then raise syntax 93.901 array ( '1-3' )
   if arg() > 3 then raise syntax 93.902 array ( '1-3' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'MIBid' )
   if arg(2,'Omitted') then do
   	drop PROFILE.
   	PROFILE.0 = 0
   	end
   if arg(3,'Omitted') then x = 1

   PROFILE.x.NAME    = self~GetObjectName(MIBid)
   PROFILE.x.TYPE    = self~GetObjectType(MIBid)
   PROFILE.x.IPLADDR = self~GetAttribute(MIBid, HWMCA_ACT_PROFILE_IPLADDR_SUFFIX)
   PROFILE.x.IPLPARM = self~GetAttribute(MIBid, HWMCA_ACT_PROFILE_IPLPARM_SUFFIX)
   PROFILE.x.IPLTYPE = self~GetAttribute(MIBid, HWMCA_ACT_PROFILE_IPLTYPE_SUFFIX)

	PROFILE.0 = PROFILE.0 + 1
   return PROFILE.


--
::METHOD GetObjectIdOld

	expose InitVar. GLB.,
		HWMCA_CPC_OBJECT,
		HWMCA_CPC_IMAGE_OBJECT,
		HWMCA_CF_OBJECT,
		HWMCA_ACT_PROFILE_RESET,
		HWMCA_ACT_PROFILE_IMAGE,
		HWMCA_ACT_PROFILE_LOAD,
		HWMCA_OPSYS_NAME_SUFFIX,
		HWMCA_PARENT_NAME_SUFFIX

	RC = trace(GLB.TraceOpt)

	use arg ObjectName, ObjectType, CPCObjectName

   if arg() < 1 then raise syntax 93.901 array ( '1-3' )
   if arg() > 3 then raise syntax 93.902 array ( '1-3' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )
   if arg(2,'Omitted') then do
		if words(ObjectName) = 1 then do
			select
				when pos(HWMCA_CFG_CPC_ID, ObjectName) = 1   then ObjectType = HWMCA_CPC_OBJECT
				when pos(HWMCA_CPC_IMAGE_ID, ObjectName) = 1 then ObjectType = HWMCA_CPC_IMAGE_OBJECT HWMCA_CF_OBJECT
				otherwise
				ObjectType = HWMCA_CPC_OBJECT
				end
			end
		else ObjectType = HWMCA_CPC_IMAGE_OBJECT HWMCA_CF_OBJECT
		end

	else do
		ObjectTypes = ObjectType
		ObjectType = ''
		do i = 1 to words(ObjectTypes)
			ObjectTyp = word(ObjectTypes,i)
      	select
      		when ObjectTyp = 'HWMCA_CPC_OBJECT'        then ObjectType = ObjectType HWMCA_CPC_OBJECT
      		when ObjectTyp = 'HWMCA_CPC_IMAGE_OBJECT'  then ObjectType = ObjectType HWMCA_CPC_IMAGE_OBJECT
      		when ObjectTyp = 'HWMCA_CF_OBJECT'         then ObjectType = ObjectType HWMCA_CF_OBJECT
      		when ObjectTyp = 'HWMCA_ACT_PROFILE_RESET' then ObjectType = ObjectType HWMCA_ACT_PROFILE_RESET
      		when ObjectTyp = 'HWMCA_ACT_PROFILE_IMAGE' then ObjectType = ObjectType HWMCA_ACT_PROFILE_IMAGE
      		when ObjectTyp = 'HWMCA_ACT_PROFILE_LOAD'  then ObjectType = ObjectType HWMCA_ACT_PROFILE_LOAD
      		otherwise
      		ObjectType = ObjectType ObjectTyp
      		end
      	end
      ObjectType = space(ObjectType)
		end

	select
		when ObjectType = HWMCA_CPC_OBJECT then do
			CPCObjects = self~GetCPCObjects
			if wordpos(ObjectName, CPCObjects) > 0 then do
				ObjectId = ObjectName
  				return ObjectId
				end
		   do i = 1 to words(CPCObjects)
  				parse var CPCObjects ObjectId CPCObjects
     			if ObjectName = self~GetObjectName(ObjectId) then return ObjectId
	      	end
			end
		when wordpos(HWMCA_CPC_IMAGE_OBJECT, ObjectType) > 0,
			| wordpos(HWMCA_CF_OBJECT, ObjectType) > 0 then do
			CPCImageObjects = self~GetCPCImageObjects
			if wordpos(ObjectName, CPCImageObjects) > 0 then do
				ObjectId = ObjectName
  				if wordpos(self~GetObjectType(ObjectId), ObjectType) > 0 then return ObjectId
     			                                                         else return 0
				end
		   do i = 1 to words(CPCImageObjects)
  				parse var CPCImageObjects ObjectId CPCImageObjects
     			if wordpos(self~GetObjectType(ObjectId), ObjectType) > 0 then do
     				if ObjectName = self~GetObjectName(ObjectId) then return ObjectId
     				if ObjectType = HWMCA_CPC_IMAGE_OBJECT & arg(3,'Exists') then do
					  	CPCObjectId = self~GetObjectId(CPCObjectName, HWMCA_CPC_OBJECT)
					  	if CPCObjectId \= 0 then do
					  		if ObjectName = self~GetAttribute(ObjectId, HWMCA_OPSYS_NAME_SUFFIX) then do
					  			if self~GetObjectName(CPCObjectId) = self~GetAttribute(ObjectId, HWMCA_PARENT_NAME_SUFFIX) then return ObjectId
					  			end
					  		end
     					end
     				end
	      	end
			end
		when ObjectType = HWMCA_ACT_PROFILE_RESET,
			| ObjectType = HWMCA_ACT_PROFILE_IMAGE,
			| ObjectType = HWMCA_ACT_PROFILE_LOAD then do
		   if arg(3,'Omitted') then raise syntax 93.903 array ( 'CPCObjectName' )
			ProfileObjects = self~GetProfileObjects(CPCObjectName, ObjectType)
			if wordpos(ObjectName, ProfileObjects) > 0 then do
				ObjectId = ObjectName
  				if ObjectType = self~GetObjectType(ObjectId) then return ObjectId
     			                                             else return 0
				end
		   do i = 1 to words(ProfileObjects)
  				parse var ProfileObjects ObjectId ProfileObjects
     			if ObjectType = self~GetObjectType(ObjectId) then do
     				if ObjectName = self~GetObjectName(ObjectId) then return ObjectId
     				end
	      	end
			end
		otherwise
		raise syntax 93.914 array ( 'ObjectType', HWMCA_CPC_OBJECT', 'HWMCA_CPC_IMAGE_OBJECT', 'HWMCA_CF_OBJECT', 'HWMCA_ACT_PROFILE_RESET', 'HWMCA_ACT_PROFILE_IMAGE', 'HWMCA_ACT_PROFILE_LOAD, ObjectType )
		end

	return 0


--
::METHOD GetObjectId

	expose InitVar. GLB.,
		HWMCA_CPC_OBJECT,
		HWMCA_CPC_IMAGE_OBJECT,
		HWMCA_CF_OBJECT,
		HWMCA_ACT_PROFILE_RESET,
		HWMCA_ACT_PROFILE_IMAGE,
		HWMCA_ACT_PROFILE_LOAD,
		HWMCA_OPSYS_NAME_SUFFIX,
		HWMCA_PARENT_NAME_SUFFIX

	RC = trace(GLB.TraceOpt)

	use arg ObjectName, ObjectType, CPCObjectName

   if arg() < 1 then raise syntax 93.901 array ( '1-3' )
   if arg() > 3 then raise syntax 93.902 array ( '1-3' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'ObjectName' )

--	if left(ObjectName,length(HWMCA_OBJECT_PREFIX)) == HWMCA_OBJECT_PREFIX then return ObjectName

   if arg(2,'Omitted') then do
		ObjectId = self~GetObjectId(ObjectName, HWMCA_CPC_OBJECT)
		if ObjectId \= 0 then return ObjectId
		ObjectId = self~GetObjectId(ObjectName, HWMCA_CPC_IMAGE_OBJECT)
		if ObjectId \= 0 then return ObjectId
		ObjectId = self~GetObjectId(ObjectName, HWMCA_CF_OBJECT)
		if ObjectId \= 0 then return ObjectId
		ObjectId = self~GetObjectId(ObjectName, HWMCA_ACT_PROFILE_RESET)
		if ObjectId \= 0 then return ObjectId
		ObjectId = self~GetObjectId(ObjectName, HWMCA_ACT_PROFILE_IMAGE)
		if ObjectId \= 0 then return ObjectId
		ObjectId = self~GetObjectId(ObjectName, HWMCA_ACT_PROFILE_LOAD)
		if ObjectId \= 0 then return ObjectId
		return 0
		end
	else do
		ObjectTypes = ObjectType
		ObjectType = ''
		do i = 1 to words(ObjectTypes)
			ObjectTyp = word(ObjectTypes,i)
      	select
      		when ObjectTyp = 'HWMCA_CPC_OBJECT'        then ObjectType = ObjectType HWMCA_CPC_OBJECT
      		when ObjectTyp = 'HWMCA_CPC_IMAGE_OBJECT'  then ObjectType = ObjectType HWMCA_CPC_IMAGE_OBJECT
      		when ObjectTyp = 'HWMCA_CF_OBJECT'         then ObjectType = ObjectType HWMCA_CF_OBJECT
      		when ObjectTyp = 'HWMCA_ACT_PROFILE_RESET' then ObjectType = ObjectType HWMCA_ACT_PROFILE_RESET
      		when ObjectTyp = 'HWMCA_ACT_PROFILE_IMAGE' then ObjectType = ObjectType HWMCA_ACT_PROFILE_IMAGE
      		when ObjectTyp = 'HWMCA_ACT_PROFILE_LOAD'  then ObjectType = ObjectType HWMCA_ACT_PROFILE_LOAD

      		when ObjectTyp = HWMCA_CPC_OBJECT        then ObjectType = ObjectType ObjectTyp
      		when ObjectTyp = HWMCA_CPC_IMAGE_OBJECT  then ObjectType = ObjectType ObjectTyp
      		when ObjectTyp = HWMCA_CF_OBJECT         then ObjectType = ObjectType ObjectTyp
      		when ObjectTyp = HWMCA_ACT_PROFILE_RESET then ObjectType = ObjectType ObjectTyp
      		when ObjectTyp = HWMCA_ACT_PROFILE_IMAGE then ObjectType = ObjectType ObjectTyp
      		when ObjectTyp = HWMCA_ACT_PROFILE_LOAD  then ObjectType = ObjectType ObjectTyp
      		otherwise
				raise syntax 93.914 array ( 'ObjectType', HWMCA_CPC_OBJECT', 'HWMCA_CPC_IMAGE_OBJECT', 'HWMCA_CF_OBJECT', 'HWMCA_ACT_PROFILE_RESET', 'HWMCA_ACT_PROFILE_IMAGE', 'HWMCA_ACT_PROFILE_LOAD, ObjectType )
      		end
      	end
      ObjectType = space(ObjectType)
		end

	if wordpos(HWMCA_CPC_OBJECT, ObjectType) > 0 then do
		-- get list of object ids for all CPC objects
		CPCObjects = self~GetCPCObjects
		if wordpos(ObjectName, CPCObjects) > 0 then do
			ObjectId = ObjectName
			return ObjectId
			end
	   do i = 1 to words(CPCObjects)
			parse var CPCObjects ObjectId CPCObjects
  			if ObjectName = self~GetObjectName(ObjectId) then return ObjectId
      	end
		end

	if wordpos(HWMCA_CPC_IMAGE_OBJECT, ObjectType) > 0,
	 | wordpos(HWMCA_CF_OBJECT, ObjectType) > 0 then do
		CPCImageObjects = self~GetCPCImageObjects
		if wordpos(ObjectName, CPCImageObjects) > 0 then do
			ObjectId = ObjectName
			if wordpos(self~GetObjectType(ObjectId), ObjectType) > 0 then return ObjectId
  			                                                         else return 0
			end
	   do i = 1 to words(CPCImageObjects)
			parse var CPCImageObjects ObjectId CPCImageObjects
  			if wordpos(self~GetObjectType(ObjectId), ObjectType) > 0 then do
  				if ObjectName = self~GetObjectName(ObjectId) then return ObjectId
  				if ObjectType = HWMCA_CPC_IMAGE_OBJECT & arg(3,'Exists') then do
				  	CPCObjectId = self~GetObjectId(CPCObjectName, HWMCA_CPC_OBJECT)
				  	if CPCObjectId \= 0 then do
				  		if ObjectName = self~GetAttribute(ObjectId, HWMCA_OPSYS_NAME_SUFFIX) then do
				  			if self~GetObjectName(CPCObjectId) = self~GetAttribute(ObjectId, HWMCA_PARENT_NAME_SUFFIX) then return ObjectId
				  			end
				  		end
  					end
  				end
      	end
		end

	if wordpos(HWMCA_ACT_PROFILE_RESET, ObjectType) > 0,
	 | wordpos(HWMCA_ACT_PROFILE_IMAGE, ObjectType) > 0,
	 | wordpos(HWMCA_ACT_PROFILE_LOAD, ObjectType) > 0 then do
	   if arg(3,'Omitted') then raise syntax 93.903 array ( 'CPCObjectName' )
		ProfileObjects = self~GetProfileObjects(CPCObjectName, ObjectType)
		if wordpos(ObjectName, ProfileObjects) > 0 then do
			ObjectId = ObjectName
			if ObjectType = self~GetObjectType(ObjectId) then return ObjectId
  			                                             else return 0
			end
	   do i = 1 to words(ProfileObjects)
			parse var ProfileObjects ObjectId ProfileObjects
  			if ObjectType = self~GetObjectType(ObjectId) then do
  				if ObjectName = self~GetObjectName(ObjectId) then return ObjectId
  				end
      	end
		end

	return 0

--
::METHOD GetObjectName

	expose InitVar. GLB.,
		HWMCA_NAME_SUFFIX

	RC = trace(GLB.TraceOpt)

   use arg MIBid

   if arg() < 1 then raise syntax 93.901 array ( 1 )
   if arg() > 1 then raise syntax 93.902 array ( 1 )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'MIBid' )

	Name = self~GetAttribute(MIBid, HWMCA_NAME_SUFFIX)
   Name = Name~translate(' ','0A'x)~strip('T', '00'x)   /*  remove '00' '0A'x(line feed) byte  */
   return Name


--
::METHOD GetObjectStatus

	expose InitVar. GLB.,
		HWMCA_STATUS_SUFFIX

	RC = trace(GLB.TraceOpt)

   use arg MIBid

   if arg() < 1 then raise syntax 93.901 array ( 1 )
   if arg() > 1 then raise syntax 93.902 array ( 1 )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'MIBid' )

	Status = self~GetAttribute(MIBid, HWMCA_STATUS_SUFFIX)
   return Status


--
::METHOD GetObjectType

	expose InitVar. GLB.,
		HWMCA_OBJECT_TYPE_SUFFIX

	RC = trace(GLB.TraceOpt)

   use arg MIBid

   if arg() < 1 then raise syntax 93.901 array ( 1 )
   if arg() > 1 then raise syntax 93.902 array ( 1 )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'MIBid' )

	ObjectType = self~GetAttribute(MIBid, HWMCA_OBJECT_TYPE_SUFFIX)
   return ObjectType


--
::METHOD GetCPCImageStatus

	expose InitVar. GLB.,
		HWMCA_CPC_IMAGE_GROUP_ID,
		HWMCA_GROUP_CONTENTS_SUFFIX,
		HWMCA_DE_NO_ERROR,
		HWMCA_PARENT_NAME_SUFFIX

	RC = trace(GLB.TraceOpt)

   use arg MIBid

   if arg() < 1 then raise syntax 93.901 array ( 1 )
   if arg() > 1 then raise syntax 93.902 array ( 1 )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'MIBid' )

   CPC.0 = 1
   CPC.1.NAME = self~GetObjectName(MIBid)
   CPC.1.IMAGE.0 = 0

	ObjectId = HWMCA_CPC_IMAGE_GROUP_ID'.'HWMCA_GROUP_CONTENTS_SUFFIX
   RC = RxHwmcaGet('INITVAR.', ObjectId, OUTPUT., GLB.TimeOut)
   if RC = HWMCA_DE_NO_ERROR  then do
  		OUTPUT. = self~C2Rexx(OUTPUT.)
	   do i = 1 to WORDS(OUTPUT.1.DATA)
     	parse var OUTPUT.1.DATA CPCIMAGE.i.OBJID OUTPUT.1.DATA
      	if self~GetAttribute(CPCIMAGE.i.OBJID, HWMCA_PARENT_NAME_SUFFIX) = CPC.1.NAME then do
			   CPC.1.IMAGE.0 = CPC.1.IMAGE.0 + 1
			   y = CPC.1.IMAGE.0
			   CPC.1.IMAGE.y.NAME = self~GetObjectName(CPCIMAGE.i.OBJID)
			   CPC.1.IMAGE.y.STATUS = self~GetObjectStatus(CPCIMAGE.i.OBJID)
      		end
	      end
   	end
	else raise syntax 44.1 array ('RxHwmcaGet in GetCPCImageStatus. ObjectId='ObjectId', RC='RC) return

	return CPC.


--
::METHOD GetAttribute

	expose InitVar. GLB.,
		HWMCA_DE_NO_ERROR,
		HWMCA_DE_TIMEOUT,
		HWMCA_DE_NO_SUCH_OBJECT,
		HWMCA_DE_SNMP_ERROR,
		HWMCA_TYPE_OCTETSTRING


	RC = trace(GLB.TraceOpt)

   use arg MIBid, Suffix, argTimeOut

   if arg() < 2 then raise syntax 93.901 array ( '2-3' )
   if arg() > 3 then raise syntax 93.902 array ( '2-3' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'MIBid' )
   if arg(2,'Omitted') then raise syntax 93.903 array ( 'Suffix' )
   if arg(3,'Exists') then do
		if verify(argTimeOut, '-0123456789') > 0 then raise syntax 93.905 array ('TimeOut', argTimeOut)
   	TimeOut = argTimeOut
   	end
   else TimeOut = GLB.TimeOut
	RC = RxHwmcaBuildAttributeId('OBJECTID', MIBid, Suffix)
	retries = 2
   if RC = HWMCA_DE_NO_ERROR then do i = 1 to retries
	   RC = RxHwmcaGet('INITVAR.', OBJECTID, OUTPUT., TimeOut)
   	if RC = HWMCA_DE_NO_ERROR then do
   		OUTPUT. = self~C2Rexx(OUTPUT.)
   		Attribute = OUTPUT.1.DATA
   		leave
   		end
 		else do
			if RC = HWMCA_DE_TIMEOUT,
			 | RC = HWMCA_DE_NO_SUCH_OBJECT, -- HMC3 returns such errors
		    | RC = HWMCA_DE_SNMP_ERROR then do
	 			if i < retries then iterate
	 			say 'RxHwmcaGet in GetAttribute. ObjectId='OBJECTID', RC='RC
 				Attribute = 'n/a'
 				end
 			else raise syntax 44.1 array ('RxHwmcaGet in GetAttribute. ObjectId='OBJECTID', RC='RC) return
 			end
   	end
	else raise syntax 44.1 array ('RxHwmcaBuildAttributeId. ObjectId='OBJECTID', Suffix='Suffix', RC='RC) return
   return Attribute~strip


--
::METHOD C2Rexx

	expose InitVar. GLB.,
		HWMCA_TYPE_OCTETSTRING,
		HWMCA_TYPE_OBJECTID

	RC = trace(GLB.TraceOpt)

   use arg OUTPUT.

   if arg(1,'Omitted') then raise syntax 93.903 array ( 'OUTPUT.' )

	if symbol('OUTPUT.0') = 'VAR' then do i = 1 to OUTPUT.0
  		if OUTPUT.i.TYPE = HWMCA_TYPE_OBJECTID,
  		 | OUTPUT.i.TYPE = HWMCA_TYPE_OCTETSTRING then do
   		OUTPUT.i.DATA = OUTPUT.i.DATA~strip('T', '00'x)
			end
--		say "OUTPUT."i".TYPE = "OUTPUT.i.TYPE
--		say "OUTPUT."i".DATA = "OUTPUT.i.DATA
		end

   return OUTPUT.


--
::METHOD GetMessageText

	use arg ReturnCode

   RCX = ReturnCode~d2x~right(8,'0')
   signal on error name Goon
   signal Goon

Goon:
	do l = sigl to sourceline()
		Line = sourceline(l)
		if Line~pos("<"||"msgs>") > 0 then m1 = l
		if Line~pos("<"||"/msgs>") > 0 then leave
		end
	m2 = l - 1

	MSG.0 = 1
	MSG.1 = "Unknown return code"
	do l = m1 to m2
		Line = sourceline(l)
		if Line~pos("<"||"msg>") > 0 then do
		   Line = sourceline(l+1)
		   if Line~word(2) = ReturnCode,
		    | Line~word(2) = RCX then do
		   	m = 0
		   	do l = l + 1 to m2
					Line = sourceline(l)
		   		if Line~pos("<"||"/msg>") > 0 then leave
		   		m = m + 1
		   		MSG.m = Line~subword(2)
		   		end
		   	MSG.0 = m
		   	leave
		   	end
			end
		end
  	return MSG.

--	<msgs>
--  <msg>
--   0  No error.
--  </msg>
--
--  <msg>
--   1  No such object.
--  </msg>
--
--  <msg>
--   2  Invalid data type.
--  </msg>
--
--  <msg>
--   3  invalid data length.
--  </msg>
--
--  <msg>
--   4  Invalid data ptr.
--  </msg>
--
--  <msg>
--   5  Invalid data value.
--  </msg>
--
--  <msg>
--   6  Invalid init ptr.
--  </msg>
--
--  <msg>
--   7  Invalid id ptr.
--  </msg>
--
--  <msg>
--   8  Invalid buf ptr.
--  </msg>
--
--  <msg>
--   9  Invalid buf size.
--  </msg>
--
--  <msg>
--   10  Invalid datatype ptr.
--  </msg>
--
--  <msg>
--   11  Invalid target.
--  </msg>
--
--  <msg>
--   12  Invalid event mask.
--  </msg>
--
--  <msg>
--   13  Invalid parameter.
--  </msg>
--
--  <msg>
--   14  Read only object.
--  </msg>
--
--  <msg>
--   15  Snmp init error.
--  </msg>
--
--  <msg>
--   16  Invalid object id.
--  </msg>
--
--  <msg>
--   17  Request alloc error.
--  </msg>
--
--  <msg>
--   18  Request send error.
--  </msg>
--
--  <msg>
--   19  Timeout.
--  </msg>
--
--  <msg>
--   20  Request recv error.
--  </msg>
--
--  <msg>
--   21  SNMP error.
--  </msg>
--
--  <msg>
--   22  Invalid timeout.
--  </msg>
--
--  <msg>
--   23  Invalid cmd.
--  </msg>
--
--  <msg>
--   24  Object busy.
--  </msg>
--
--  <msg>
--   25  Invalid object.
--  </msg>
--
--  <msg>
--   26  Command failed.
--  </msg>
--
--  <msg>
--   27  Initterm Ok.
--  </msg>
--
--  <msg>
--   28  Invalid host, or CBU disruptive ok.
--  </msg>
--
--  <msg>
--   29  Invalid Community, or CBU Partial HW.
--  </msg>
--
--  <msg>
--   30  CBU no spares.
--  </msg>
--
--  <msg>
--   31  CBU temporary.
--  </msg>
--
--  <msg>
--   32  CBU not enabled.
--  </msg>
--
--  <msg>
--   33  CBU not authorized.
--  </msg>
--
--  <msg>
--   34  CBU failed.
--  </msg>
--
--  <msg>
--   35  CBU already active.
--  </msg>
--
--  <msg>
--   99  Transport error.
--  </msg>
--
--  <msg>
--   0806000A (134610954) Resource unknown.
--   Explanation: The profile name specified in an operations command is not
--   recognized by the receiving node.
--   Programmer Response: Correct the configuration identifier and resend the
--   request.
--  </msg>
--
--  <msg>
--   08090000 (134807552) Mode inconsistency: The requested function cannot be
--   performed in the present state of the receiver.
--   Explanation: This command is prohibited because the target is in an
--   incompatible mode. For example, an ITIMER request is not accepted when the
--   system is power-on reset in LPAR mode.
--   Programmer Response: This function cannot be performed in the present state
--   of the receiver. Retry the request after the target mode status has
--   changed.
--  </msg>
--
--  <msg>
--   08090001 (134807553) Mode inconsistency: The requested function cannot be
--   performed in the present state of the receiver.
--   Explanation: Acceptance of the command is prohibited because the target is
--   in an incompatible mode.  For example, an ITIMER request is not accepted
--   when the system is power-on reset in LPAR mode.
--   Programmer Response: None.  This function cannot be performed in the
--   present state of the receiver.
--  </msg>
--
--  <msg>
--   080A000A (134873098) Permission rejected: The receiver had denied an
--   implicit or explicit request of the sender.
--   Explanation: A STATLEV request was rejected because it was not compatible
--   with the status reporting values set in the receiver.
--   Programmer Response:  Correct the STATLEV value and resend the request.
--  </msg>
--
--  <msg>
--   080C0005 (135004165) Procedure not supported: A procedure specified is not
--   supported in the receiver.
--   Explanation: The command is not supported.
--   Programmer Response: Resend the request using a supported command, if
--   possible.
--  </msg>
--
--  <msg>
--   080C0007 (135004167) Procedure not supported: A procedure specified is not
--   supported in the receiver.
--   Explanation: A request for a function is supported by the receiver, but the
--   resource identified in the request does not support that function.
--   Programmer Response: None. This function cannot be canceled.
--  </msg>
--
--  <msg>
--   08120000 (135397376) Insufficient resource: The receiver cannot act on the
--   request because of a temporary lack of resource.
--   Explanation: System resources are temporarily busy.
--   Programmer Response:  Resend command if required.
--  </msg>
--
--  <msg>
--   08120011 (135397393) Insufficient resource: The receiver cannot act on the
--   request because of a temporary lack of resource.
--   Explanation: Insufficient storage is available to the target component to
--   satisfy the request.
--   Programmer Response: Resend command.
--  </msg>
--
--  <msg>
--   08150001 (135593985) Function active: A request to activate an element or
--   procedure was received, but the element or procedure was already active.
--   Explanation: Unable to perform the command because the target CPC Subset or
--   CPC Image is operational and the force operand has not indicated the
--   override selection.
--   Programmer Response: Put the system in the appropriate state and resend the
--   command.
--  </msg>
--
--  <msg>
--   081A0000 (135921664) Request sequence error.
--   Explanation: Unable to perform the command because the target partition is
--   in the deactivated state.
--   Programmer Response: Activate the logical partition, then resend the
--   original request.
--  </msg>
--
--  <msg>
--   081A0009 (135921673) Request sequence error.
--   Explanation: Unable to perform command because power is not on.
--   Programmer Response: Send a POWERON or ACTIVATE command, then resend the
--   original request.
--  </msg>
--
--  <msg>
--   081A000A (135921674) Request sequence error.
--   Explanation: Unable to perform command because power-on reset is not
--   complete.
--   Programmer Response: Send a POWERON or ACTIVATE command, then resend the
--   original request.
--  </msg>
--
--  <msg>
--   081A000B (135921675) Request sequence error.
--   Explanation: Unable to perform command because the targeted CPU is not in
--   the stopped state.
--   Programmer Response: Send a STOP command, then resend the original request.
--  </msg>
--
--  <msg>
--   081A000E (135921678) Request sequence error.
--   Explanation: Unable to perform command because the interval timer is
--   present only when the CPC Image is operating in S/370™ mode.
--   Programmer Response: None. The requested command cannot be performed when
--   the system is power-on reset in either ESA/390 mode or LPAR mode.
--  </msg>
--
--  <msg>
--   081A0010 (135921680) Request sequence error.
--   Explanation: The request is rejected or failed because the target resource
--   is already in the state or condition that the request would have provided.
--   Programmer Response: None. The requested command has already been
--   performed.
--  </msg>
--
--  <msg>
--   081C0005 (136052741) Request not executable: The requested function cannot
--   be executed because of a permanent error condition in the receiver.
--   Explanation: A power-on request failed.
--   Programmer Response: Verify power is available and resend the command.
--  </msg>
--
--  <msg>
--   081C0006 (136052742) Request not executable: The requested function cannot
--   be executed because of a permanent error condition in the receiver.
--   Explanation: A POR(YES) or POR(IML) failed. This may be accompanied by a
--   hardware alert.
--   Programmer Response: Retry operation. Contact the IBM Service Support
--   System if the problem persists.
--  </msg>
--
--  <msg>
--   081C0007 (136052743) Request not executable: The requested function cannot
--   be executed because of a permanent error condition in the receiver.
--   Explanation: An operating system load request (for example, LOAD) failed.
--   Programmer Response: Retry operation. Contact the IBM Service Support
--   System if the problem persists.
--  </msg>
--
--  <msg>
--   081C000A (136052746) Request not executable: A POWEROFF request cannot be
--   performed because of a permanent error condition in the receiver.
--   Explanation: A power off request failed due to an unexpected power status.
--   Programmer Response: Reset any abnormal power conditions at the receiver,
--   such as tripped CBs, and retry the power off command. Call for service if
--   the problem persists.
--  </msg>
--
--  <msg>
--   081C00BA (136052922) Request not executable:  The requested function cannot
--   be executed because of a permanent error condition in the receiver.
--   Explanation: The receiver has an error resulting from licensed internal
--   code problem that prevents execution of the request.
--   Programmer Response:  Retry operation. Contact the IBM Service Support
--   System if the problem persists.
--  </msg>
--
--  <msg>
--   082D0001 (137166849) Busy.
--   Explanation: Resources needed to process the request are being used.
--   Programmer Response: Wait for the resources to be released, then resend the
--   request.
--  </msg>
--
--  <msg>
--   08380000 (137887744) Request not executable because of resource or
--   component state incompatibility: The request is not executable because it
--   is not compatible with the state of a resource or component in the
--   receiver.
--   Explanation: Unable to perform the command because the system is in an
--   invalid state.
--   Programmer Response: Put the system in a state that is compatible with the
--   requested command and resend the request.
--  </msg>
--
--  <msg>
--   0838001B (137887771) Request not executable because of resource or
--   component state incompatibility: The request is not executable because it
--   is not compatible with the state of a resource or component in the
--   receiver.
--   Explanation: Request will not be honored because it was submitted to a node
--   at a time when a local operator or other application reserved control of
--   the node.
--   Programmer Response: Request the local operator to release control (log
--   off), or retry later.
--  </msg>
--
--  <msg>
--   08380037 (137887799) MVS is not receiving. The request is not executable
--   because the MVS operating system is not able to respond because it is in an
--   inactive or quiesced state.
--   Explanation: Request will not be honored because it requires that the
--   resource that the resource operating system is in an active state.
--   Programmer Response: Reissue the command after the operating system has
--   been reactivated.
--  </msg>
--
--  <msg>
--   084F0000 (139395072) Resource not available: A requested resource is not
--   available to service the given request.
--   Explanation: A resource error exits which may indicate a configuration
--   problem or insufficient resource execute the command.
--   Programmer Response:  Retry operation. Contact the IBM Service Support
--   System if the problem persists.
--  </msg>
--
--  <msg>
--   085B0000 (140181504) Unknown resource name:  The identified resource
--   required to complete the requested command is not known.
--   Explanation: The profile name specified in the AUTOACT operand of the RESET
--   profile is not recognized by the receiving node.
--   Programmer Response:  Correct the profile name and resend the request.
--  </msg>
--
--  <msg>
--   085C0000 (140247040) System exception. The node experiences an exception
--   condition within a resident system or subsystem that inhibits further
--   processing by the component.
--   Explanation: An internal error has occurred with the processing of this
--   request. This may be accompanied by a hardware alert.
--   Programmer Response:  Retry operation. Contact the IBM Service SUpport
--   System if the problem persists.
--  </msg>
--
--  <msg>
--   085C0001 (140247041) System exception: The node experiences an exception
--   condition within a resident system or subsystem that inhibits further
--   processing by the component.
--   Explanation: The exception is identifiable as a system-related problem.
--   This may be accompanied by a hardware alert.
--   Programmer Response: Retry operation. Contact the IBM Service Support
--   System if the problem persists.
--  </msg>
--
--  <msg>
--   085C0002 (140247042) System exception: The node experiences an exception
--   condition within a resident system or subsystem that inhibits further
--   processing by the component.
--   Explanation: The exception is identified as a permanent system-related
--   problem. This may be accompanied by a hardware alert.
--   Programmer Response:  If the code is returned for an ACTIVATE request, to
--   complete activation, send another ACTIVATE request to complete the initial
--   program load.  For all other requests, retry the operation.  Contact the
--   IBM Service Support System if the problem persists.
--  </msg>
--
--  <msg>
--   08B20002 (145883138) Data transmission failure:  The data transmission
--   between an application in the support element and an application in the
--   processor was incomplete, causing abnormal termination of the function.
--   Explanation: A time-out has occurred while waiting for transmission of data
--   between two applications.
--   Programmer Response: Retry operation. Contact the IBM Service Support
--   System if the problem persists.
--  </msg>
--
--  <msg>
--   100B0001 (269156353) Required structure absent.
--   Explanation: An operand required by the command was not found in the
--   command string.
--   Programmer Response: Enter the required operand and resend the request.
--  </msg>
--
--  <msg>
--   100B0003 (269156355) Multiple occurrences of a nonrepeatable structure.
--   Explanation: A value that cannot be repeated was detected in the command
--   string.
--   Programmer Response: Change the duplicate value(s) to unique value(s) and
--   resend the request.
--  </msg>
--
--  <msg>
--   100B0006 (269156358) Length outside specified range.
--   Explanation: The length of the operand indicated in SDATA is outside the
--   allowable range.
--   Programmer Response: Correct the operand data value and resend the request.
--  </msg>
--
--  <msg>
--   100B000B (269156363) Precluded combination of structures and data values
--   present.
--   Explanation: One command operand or data value is in conflict with one or
--   more other operands or data values.
--   Programmer Response:  Remove the precluded operand(s) or correct the
--   command and resend the request. Also check the activation profile(s) used
--   for activation, as the error may be the result of incorrect profile data.
--  </msg>
--
--  <msg>
--   100B000C (269156364) Unknown or unsupported data value.
--   Explanation: The data value in the operand indicated by SDATA is either
--   unknown or unsupported.
--   Programmer Response: Correct the operand data value and resend the request.
--  </msg>
--
--  <msg>
--   100B000D (269156365) Incompatible data values.
--   Explanation: The data value in the operand indicated by SDATA is not
--   compatible with this or other values.
--   Programmer Response: Correct the conflicting operand data value and resend
--   the request.
--  </msg>
--
--  <msg>
--   100B0012 (269156370) Recognized but unsupported structure.
--   Explanation:  The operand indicated by SDATA is recognized but not
--   supported by the target support element.
--   Programmer Response: Remove the unsupported operand and resend the request.
--  </msg>
--
--  <msg>
--   80180002 (2149056514) Resource unknown.
--   Explanation: The secondary OCR specified in the OCFNAME operand is not
--   recognized.
--   Programmer Response: Ensure the system is power-on reset in LPAR mode and
--   the secondary name in the OCFNAME operand matches a logical partition name
--   in the active IOCDS.
--  </msg>
--	</msgs>


--
::METHOD TranslateMIB PRIVATE

	expose GLB. MIB.,
		HWMCA_NAME_SUFFIX

	RC = trace(GLB.TraceOpt)

	use arg MIB., argMIBid, argMIBdesc

	Flag = .FALSE
	l = length(argMIBid)
	if substr(MIB.Name,1,l) = argMIBid then do
		MIB.Desc = MIB.Desc argMIBdesc
		MIB.Name = substr(MIB.Name,l+2)
		Flag = .TRUE
		end
	l = length(HWMCA_NAME_SUFFIX)
	if substr(MIB.Name,1,l) = HWMCA_NAME_SUFFIX then do
		ObjectId = substr(MIB.Name,l+2)
		if ObjectId \= '' then MIB.ObjectId = translate(MIB.Value,'_','0A'x)
		end

	return Flag


--
::METHOD GetMIBs

	expose InitVar. GLB.,
		HWMCA_DE_NO_ERROR,
		HWMCA_DE_NO_SUCH_OBJECT,
		HWMCA_DE_TIMEOUT,
		HWMCA_TYPE_IPADDRESS,
		HWMCA_TYPE_OBJECTID,

	RC = trace(GLB.TraceOpt)

	use arg argTimeOut, argMIB

   if arg() > 2 then raise syntax 93.902 array ( '0-2' )

	if arg(1,'Exists') then do
		TimeOut = argTimeOut
		end
	else TimeOut = GLB.TimeOut

	if arg(2,'Exists') then do
  		MIBid = argMIB
		end
	else MIBid = '1.3.6.1.4.1.2.6.42.0.1.0'

	MIB. = ''

   do until OUTPUT.0 = 0
      do 3
      	RC = RxHwmcaGetNext('INITVAR.', MIBid, OUTPUT., TimeOut)
      	select
   	   	when RC = HWMCA_DE_NO_ERROR then do
		   		OUTPUT. = self~C2Rexx(OUTPUT.)
if MIBid == OUTPUT.1.DATA then do
	say 'RxHwmcaGetNext returned same MIBid: ObjectId='MIBid', Type='OUTPUT.1.TYPE', Data='OUTPUT.1.DATA', RC='RC
	say
	say
--	OUTPUT.0 = 0
--	leave
	end
else do
	say 'RxHwmcaGetNext returned MIBid: ObjectId='OUTPUT.1.DATA
	end
		   		MIBid = OUTPUT.1.DATA
--   				MIB.MIBid = OUTPUT.2.TYPE || '00'x || OUTPUT.2.DATA
   				MIB.MIBid = OUTPUT.2.DATA
   				MIB.MIBid.TYPE = OUTPUT.2.TYPE

         		select
         			when OUTPUT.2.TYPE = d2x(HWMCA_TYPE_IPADDRESS) then do
                     ABCD  = d2x(OUTPUT.2.DATA,8)
                     A = x2d(substr(ABCD,1,2))
                     B = x2d(substr(ABCD,3,2))
                     C = x2d(substr(ABCD,5,2))
                     D = x2d(substr(ABCD,7,2))
                     MIB.MIBid.DATA  = space(A B C D,1,'.')
         				end
         			when OUTPUT.2.TYPE = d2x(HWMCA_TYPE_OBJECTID) then do
         				MIB.MIBid.DATA = ''
         				do i = 1 to length(OUTPUT.2.DATA)
         					MIB.MIBid.DATA = MIB.MIBid.DATA x2d(c2x(substr(OUTPUT.2.DATA,i,1)))
         					end
                     MIB.MIBid.DATA = space(MIB.MIBid.DATA,1,'.')
         				end
         			otherwise
         			MIB.MIBid.DATA = ''
         			end
   	   		leave
   	   		end
      		when RC = HWMCA_DE_NO_SUCH_OBJECT then do
      			OUTPUT.0 = 0
      			leave
      			end
      		when RC = HWMCA_DE_TIMEOUT then do
      			OUTPUT.0 = 0
      			iterate
      			end
      		otherwise
--      		raise syntax 44.1 array ('RxHwmcaGetNext in GetMIBs. ObjectId='MIBid', RC='RC) return
--      		leave
      		say 'RxHwmcaGetNext in GetMIBs. ObjectId='MIBid', RC='RC
     			OUTPUT.0 = 0
     			leave
      		end
      	end
   	end
	return MIB.


--
::METHOD GetMIBDescription

	expose GLB. MIB.,
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Static Object IDs.             */
,	/******************************************************************************/
		HWMCA_OBJECT_PREFIX,             /* "1.3.6.1.4.1.2.6.42."                  */
		HWMCA_CONSOLE_ID,                /* "1.3.6.1.4.1.2.6.42.0"      .x.x       */
		HWMCA_CFG_CPC_GROUP_ID,          /* "1.3.6.1.4.1.2.6.42.1"      .x.x       */
		HWMCA_CFG_CPC_ID,                /* "1.3.6.1.4.1.2.6.42.1.0"    .x.x.*     */
		HWMCA_CPC_IMAGE_GROUP_ID,        /* "1.3.6.1.4.1.2.6.42.2"      .x.x       */
		HWMCA_CPC_IMAGE_ID,              /* "1.3.6.1.4.1.2.6.42.2.0"    .x.x.*     */
		HWMCA_GROUPS_GROUP_ID,           /* "1.3.6.1.4.1.2.6.42.3"      .x.x.*     */
		HWMCA_GROUPS_OBJECT_ID,          /* "1.3.6.1.4.1.2.6.42.3.0"    .x.x.*.*   */
		HWMCA_COMMAND_PREFIX,            /* "1.3.6.1.4.1.2.6.42.4."                */
		HWMCA_ACT_RESET_OBJECT_ID,       /* "1.3.6.1.4.1.2.6.42.5.0"    .x.x.*.*   */
		HWMCA_ACT_IMAGE_OBJECT_ID,       /* "1.3.6.1.4.1.2.6.42.6.0"    .x.x.*.*   */
		HWMCA_ACT_LOAD_OBJECT_ID,        /* "1.3.6.1.4.1.2.6.42.7.0"    .x.x.*.*   */
		HWMCA_ACT_GROUP_OBJECT_ID,       /* "1.3.6.1.4.1.2.6.42.8.0"    .x.x.*.*   */
		HWMCA_CAPACITY_RECORD_OBJECT_ID, /* "1.3.6.1.4.1.2.6.42.9.0"    .x.x.*.*   */
		HWMCA_CFG_VM_GROUP_ID,           /* "1.3.6.1.4.1.2.6.42.10"     .x.x       */
		HWMCA_VM_OBJECT_ID,              /* "1.3.6.1.4.1.2.6.42.10.0"   .x.x.*     */
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Object Attribute ID suffixes.  */
,	/******************************************************************************/
		HWMCA_COMMAND_OBJECT_ID_SUFFIX,             /* "0.1"                       */
		HWMCA_COMMAND_CONDITION_CODE_SUFFIX,        /* "0.2"                       */
		HWMCA_COMMAND_LAST_INDICATOR_SUFFIX,        /* "0.3"                       */
		HWMCA_ENDED_REASON_SUFFIX,                  /* "0.4"                       */
		HWMCA_ENDED_COMPONENT_SUFFIX,               /* "0.5"                       */
		HWMCA_ENDED_TYPE_SUFFIX,                    /* "0.6"                       */
		HWMCA_NAME_SUFFIX,                          /* "1.0"                       */
		HWMCA_PARENT_NAME_SUFFIX,                   /* "2.0"                       */
		HWMCA_OPSYS_NAME_SUFFIX,                    /* "3.0"                       */
		HWMCA_OPSYS_TYPE_SUFFIX,                    /* "4.0"                       */
		HWMCA_OPSYS_LEVEL_SUFFIX,                   /* "5.0"                       */
		HWMCA_SYSPLEX_NAME_SUFFIX,                  /* "6.0"                       */
		HWMCA_STATUS_ERROR_SUFFIX,                  /* "7.0"                       */
		HWMCA_BUSY_SUFFIX,                          /* "8.0"                       */
		HWMCA_MESSAGE_SUFFIX,                       /* "9.0"                       */
		HWMCA_MESSAGE_TYPE_SUFFIX,                  /* "9.1"                       */
		HWMCA_MESSAGE_TEXT_SUFFIX,                  /* "9.2"                       */
		HWMCA_MESSAGE_MSG_ID_SUFFIX,                /* "9.3"                       */
		HWMCA_MESSAGE_DATE_SUFFIX,                  /* "9.4"                       */
		HWMCA_MESSAGE_TIME_SUFFIX,                  /* "9.5"                       */
		HWMCA_MESSAGE_ALARM_SUFFIX,                 /* "9.6"                       */
		HWMCA_MESSAGE_PRIORITY_SUFFIX,              /* "9.7"                       */
		HWMCA_MESSAGE_HELD_SUFFIX,                  /* "9.8"                       */
		HWMCA_MESSAGE_PROMPT_TEXT_SUFFIX,           /* "9.9"                       */
		HWMCA_MESSAGE_OSNAME_TEXT_SUFFIX,           /* "9.10"                      */
		HWMCA_MESSAGE_REFRESH_SUFFIX,               /* "9.11"                      */
		HWMCA_MESSAGE_TIMESTAMP,                    /* "9.12"                      */
		HWMCA_MESSAGE_IMAGE_LIST,                   /* "9.13"                      */
		HWMCA_STATUS_SUFFIX,                        /* "10.0"                      */
		HWMCA_EXPECTED_STATUS_SUFFIX,               /* "11.0"                      */
		HWMCA_IMLMODE_SUFFIX,                       /* "12.0"                      */
		HWMCA_ACTIVATION_PROFILE_SUFFIX,            /* "13.0"                      */
		HWMCA_LAST_ACT_PROFILE_SUFFIX,              /* "14.0"                      */
		HWMCA_IP_ADDRESS_SUFFIX,                    /* "15.0"                      */
		HWMCA_SNA_ADDRESS_SUFFIX,                   /* "16.0"                      */
		HWMCA_MODEL_SUFFIX,                         /* "17.0"                      */
		HWMCA_TYPE_SUFFIX,                          /* "18.0"                      */
		HWMCA_MACHINE_SERIAL_SUFFIX,                /* "19.0"                      */
		HWMCA_CPC_SERIAL_SUFFIX,                    /* "20.0"                      */
		HWMCA_CPC_ID_SUFFIX,                        /* "21.0"                      */
		HWMCA_OBJECT_TYPE_SUFFIX,                   /* "22.0"                      */
		HWMCA_GROUP_CONTENTS_SUFFIX,                /* "23.0"                      */
		HWMCA_ACT_RESET_LIST_SUFFIX,                /* "24.0"                      */
		HWMCA_ACT_IMAGE_LIST_SUFFIX,                /* "25.0"                      */
		HWMCA_ACT_LOAD_LIST_SUFFIX,                 /* "26.0"                      */
		HWMCA_ACT_PROFILE_IOCDS_SUFFIX,             /* "27.0"                      */
		HWMCA_ACT_PROFILE_IPLADDR_SUFFIX,           /* "28.0"                      */
		HWMCA_ACT_PROFILE_IPLPARM_SUFFIX,           /* "29.0"                      */
		HWMCA_WEIGHT_SUFFIX,                        /* "30.0"                      */
		HWMCA_CAPPED_SUFFIX,                        /* "31.0"                      */
		HWMCA_CBU_INSTALLED_SUFFIX,                 /* "32.0"                      */
		HWMCA_CBU_ACTIVATED_SUFFIX,                 /* "33.0"                      */
		HWMCA_CBU_ACTIVATION_DATE_SUFFIX,           /* "34.0"                      */
		HWMCA_CBU_EXPIRATION_DATE_SUFFIX,           /* "35.0"                      */
		HWMCA_NUMBER_CBU_TEST_LEFT_SUFFIX,          /* "36.0"                      */
		HWMCA_REAL_CBU_ACTIVATION_AVAILABLE_SUFFIX, /* "37.0"                      */
		HWMCA_MINIMUM_WEIGHT_SUFFIX,                /* "38.0"                      */
		HWMCA_MAXIMUM_WEIGHT_SUFFIX,                /* "39.0"                      */
		HWMCA_WLM_MANAGED_SUFFIX,                   /* "40.0"                      */
		HWMCA_CURRENT_WEIGHT_SUFFIX,                /* "41.0"                      */
		HWMCA_CURRENT_CAPPED_SUFFIX,                /* "42.0"                      */
		HWMCA_DEFINED_CAPACITY_SUFFIX,              /* "43.0"                      */
		HWMCA_RESERVE_ID_SUFFIX,                    /* "44.0"                      */
		HWMCA_ALERT_SUFFIX,                         /* "45.0"                      */
		HWMCA_SERVICE_REQUIRED_SUFFIX,              /* "46.0"                      */
		HWMCA_DEGRADED_SUFFIX,                      /* "47.0"                      */
		HWMCA_CBU_ENABLED_SUFFIX,                   /* "48.0"                      */
		HWMCA_CLUSTER_NAME_SUFFIX,                  /* "49.0"                      */
		HWMCA_CLUSTER_LIST_SUFFIX,                  /* "50.0"                      */
		HWMCA_PARTITION_ID_SUFFIX,                  /* "51.0"                      */
		HWMCA_ACT_PROFILE_IPLTYPE_SUFFIX,           /* "52.0"                      */
		HWMCA_ACT_PROFILE_WWPN_SUFFIX,              /* "53.0"                      */
		HWMCA_ACT_PROFILE_BPS_SUFFIX,               /* "54.0"                      */
		HWMCA_ACT_PROFILE_LUN_SUFFIX,               /* "55.0"                      */
		HWMCA_ACT_PROFILE_BRLBA_SUFFIX,             /* "56.0"                      */
		HWMCA_ACT_PROFILE_OSLOADPARM_SUFFIX,        /* "57.0"                      */
		HWMCA_EVENT_TEXT_SUFFIX,                    /* "58.0"                      */
		HWMCA_EVENT_TIMESTAMP_SUFFIX,               /* "59.0"                      */
		HWMCA_IFA_WEIGHT_SUFFIX,                    /* "60.0"                      */
		HWMCA_IFA_CAPPED_SUFFIX,                    /* "61.0"                      */
		HWMCA_IFA_MINIMUM_WEIGHT_SUFFIX,            /* "62.0"                      */
		HWMCA_IFA_MAXIMUM_WEIGHT_SUFFIX,            /* "63.0"                      */
		HWMCA_IFA_CURRENT_WEIGHT_SUFFIX,            /* "64.0"                      */
		HWMCA_IFA_CURRENT_CAPPED_SUFFIX,            /* "65.0"                      */
		HWMCA_IFL_WEIGHT_SUFFIX,                    /* "66.0"                      */
		HWMCA_IFL_CAPPED_SUFFIX,                    /* "67.0"                      */
		HWMCA_IFL_MINIMUM_WEIGHT_SUFFIX,            /* "68.0"                      */
		HWMCA_IFL_MAXIMUM_WEIGHT_SUFFIX,            /* "69.0"                      */
		HWMCA_IFL_CURRENT_WEIGHT_SUFFIX,            /* "70.0"                      */
		HWMCA_IFL_CURRENT_CAPPED_SUFFIX,            /* "71.0"                      */
		HWMCA_ICF_WEIGHT_SUFFIX,                    /* "72.0"                      */
		HWMCA_ICF_CAPPED_SUFFIX,                    /* "73.0"                      */
		HWMCA_ICF_MINIMUM_WEIGHT_SUFFIX,            /* "74.0"                      */
		HWMCA_ICF_MAXIMUM_WEIGHT_SUFFIX,            /* "75.0"                      */
		HWMCA_ICF_CURRENT_WEIGHT_SUFFIX,            /* "76.0"                      */
		HWMCA_ICF_CURRENT_CAPPED_SUFFIX,            /* "77.0"                      */
		HWMCA_PROCESSOR_RUNNING_TIME_TYPE,          /* "78.0"                      */
		HWMCA_PROCESSOR_RUNNING_TIME,               /* "79.0"                      */
		HWMCA_END_TIMESLICE_IF_WAITSTATE,           /* "80.0"                      */
		HWMCA_IIP_WEIGHT_SUFFIX,                    /* "81.0"                      */
		HWMCA_IIP_CAPPED_SUFFIX,                    /* "82.0"                      */
		HWMCA_IIP_MINIMUM_WEIGHT_SUFFIX,            /* "83.0"                      */
		HWMCA_IIP_MAXIMUM_WEIGHT_SUFFIX,            /* "84.0"                      */
		HWMCA_IIP_CURRENT_WEIGHT_SUFFIX,            /* "85.0"                      */
		HWMCA_IIP_CURRENT_CAPPED_SUFFIX,            /* "86.0"                      */
		HWMCA_OOCOD_INSTALLED_SUFFIX,               /* "87.0"                      */
		HWMCA_OOCOD_ACTIVATED_SUFFIX,               /* "88.0"                      */
		HWMCA_OOCOD_ENABLED_SUFFIX,                 /* "89.0"                      */
		HWMCA_OOCOD_ACTIVATION_DATE_SUFFIX,         /* "90.0"                      */
		HWMCA_ACT_GROUP_LIST_SUFFIX,                /* "91.0"                      */
		HWMCA_ACT_PROFILE_CAPACITY_SUFFIX,          /* "92.0"                      */
		HWMCA_GROUP_PROFILE_NAME_SUFFIX,            /* "93.0"                      */
		HWMCA_ACT_PROFILE_LOAD_AT_ACTIVATION_SUFFIX,         /* "94.0"             */
		HWMCA_ACT_PROFILE_CENTRAL_STORAGE_SUFFIX,            /* "95.0"             */
		HWMCA_ACT_PROFILE_CENTRAL_STORAGE_RESERVED_SUFFIX,   /* "96.0"             */
		HWMCA_ACT_PROFILE_EXPANDED_STORAGE_SUFFIX,           /* "97.0"             */
		HWMCA_ACT_PROFILE_EXPANDED_STORAGE_RESERVED_SUFFIX,  /* "98.0"             */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_CP_SUFFIX,           /* "99.0"             */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_CP_RESERVED_SUFFIX,  /* "100.0"            */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_IFA_SUFFIX,          /* "101.0"            */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_IFA_RESERVED_SUFFIX, /* "102.0"            */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_IFL_SUFFIX,          /* "103.0"            */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_IFL_RESERVED_SUFFIX, /* "104.0"            */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_ICF_SUFFIX,          /* "105.0"            */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_ICF_RESERVED_SUFFIX, /* "106.0"            */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_IIP_SUFFIX,          /* "107.0"            */
		HWMCA_ACT_PROFILE_NUM_DEDICATED_IIP_RESERVED_SUFFIX, /* "108.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_CP_SUFFIX,              /* "109.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_CP_RESERVED_SUFFIX,     /* "110.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_IFA_SUFFIX,             /* "111.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_IFA_RESERVED_SUFFIX,    /* "112.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_IFL_SUFFIX,             /* "113.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_IFL_RESERVED_SUFFIX,    /* "114.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_ICF_SUFFIX,             /* "115.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_ICF_RESERVED_SUFFIX,    /* "116.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_IIP_SUFFIX,             /* "117.0"            */
		HWMCA_ACT_PROFILE_NUM_SHARED_IIP_RESERVED_SUFFIX,    /* "118.0"            */
		HWMCA_CAPACITY_RECORD_LIST_SUFFIX,                   /* "119.0"            */
		HWMCA_PERM_SOFTWARE_MODEL_SUFFIX,                    /* "120.0"            */
		HWMCA_PERMBILL_SOFTWARE_MODEL_SUFFIX,                /* "121.0"            */
		HWMCA_PERMALL_SOFTWARE_MODEL_SUFFIX,                 /* "122.0"            */
		HWMCA_PERM_MSU_SUFFIX,                               /* "123.0"            */
		HWMCA_PERMBILL_MSU_SUFFIX,                           /* "124.0"            */
		HWMCA_PERMALL_MSU_SUFFIX,                            /* "125.0"            */
		HWMCA_GEN_PROCESSOR_NUM_SUFFIX,                      /* "126.0"            */
		HWMCA_SAP_PROCESSOR_NUM_SUFFIX,                      /* "127.0"            */
		HWMCA_IFA_PROCESSOR_NUM_SUFFIX,                      /* "128.0"            */
		HWMCA_IFL_PROCESSOR_NUM_SUFFIX,                      /* "129.0"            */
		HWMCA_ICF_PROCESSOR_NUM_SUFFIX,                      /* "130.0"            */
		HWMCA_IIP_PROCESSOR_NUM_SUFFIX,                      /* "131.0"            */
		HWMCA_DEFECTIVE_PROCESSOR_NUM_SUFFIX,                /* "132.0"            */
		HWMCA_SPARE_PROCESSOR_NUM_SUFFIX,                    /* "133.0"            */
		HWMCA_PENDING_PROCESSOR_NUM_SUFFIX,                  /* "134.0"            */
		HWMCA_RECORD_ID_SUFFIX,                              /* "135.0"            */
		HWMCA_RECORD_TYPE_SUFFIX,                            /* "136.0"            */
		HWMCA_RECORD_ACTIVATION_STATUS_SUFFIX,               /* "137.0"            */
		HWMCA_RECORD_ACTIVATION_DATE_SUFFIX,                 /* "138.0"            */
		HWMCA_RECORD_EXPIRE_DATE_SUFFIX,                     /* "139.0"            */
		HWMCA_RECORD_ACT_EXPIRE_DATE_SUFFIX,                 /* "140.0"            */
		HWMCA_RECORD_MAX_REAL_ACT_DAYS_SUFFIX,               /* "141.0"            */
		HWMCA_RECORD_MAX_TEST_ACT_DAYS_SUFFIX,               /* "142.0"            */
		HWMCA_RECORD_REM_REAL_ACT_DAYS_SUFFIX,               /* "143.0"            */
		HWMCA_RECORD_REM_TEST_ACT_DAYS_SUFFIX,               /* "144.0"            */
		HWMCA_CAPACITY_CHANGE_TYPE_SUFFIX,                   /* "145.0"            */
		HWMCA_RECORD_CHANGE_TYPE_SUFFIX,                     /* "146.0"            */
		HWMCA_RECORD_REM_REAL_COUNT_SUFFIX,                  /* "147.0"            */
		HWMCA_RECORD_REM_TEST_COUNT_SUFFIX,                  /* "148.0"            */
		HWMCA_CAPACITY_CHANGE_ALLOWED_SUFFIX,                /* "149.0"            */
		HWMCA_PSW_SUFFIX,                                    /* "150.0"            */
		HWMCA_PROCESSOR_SUFFIX,                              /* "150.1"            */
		HWMCA_VERSION_SUFFIX,                                /* "151.0"            */
		HWMCA_POWER_VERSION_INFO_SUFFIX,                     /* "152.0"            */
		HWMCA_POWER_BUFFER_TAG_SUFFIX,                       /* "153.0"            */
		HWMCA_POWER_STATUS_REGISTER_SUFFIX,                  /* "154.0"            */
		HWMCA_POWER_EVENT_REGISTER_SUFFIX,                   /* "155.0"            */
		HWMCA_POWER_ERROR_REGISTER_SUFFIX,                   /* "156.0"            */
		HWMCA_POWER_EXHAUST_HEAT_INDEX_SUFFIX,               /* "157.0"            */
		HWMCA_POWER_INLET_TEMP_SUFFIX,                       /* "158.0"            */
		HWMCA_POWER_AVG_POWER_SAMPLES_SUFFIX,                /* "159.0"            */
		HWMCA_POWER_PEAK_POWER_SAMPLES_SUFFIX,               /* "160.0"            */
		HWMCA_ALL_IP_ADDRESSES_SUFFIX,                       /* "161.0"            */
		HWMCA_EC_MCL_INFO_SUFFIX,                            /* "162.0"            */
		HWMCA_AUTO_SWITCH_ENABLED_SUFFIX,                    /* "163.0"            */
,	/******************************************************************************/
,	/* Defines for the Hardware Management Console Command Object IDs.            */
,	/******************************************************************************/
		HWMCA_ACTIVATE_COMMAND,                /*  "1.3.6.1.4.1.2.6.42.4.1"        */
		HWMCA_DEACTIVATE_COMMAND,              /*  "1.3.6.1.4.1.2.6.42.4.2"        */
		HWMCA_SEND_OPSYS_COMMAND,              /*  "1.3.6.1.4.1.2.6.42.4.3"        */
		HWMCA_RESETNORMAL_COMMAND,             /*  "1.3.6.1.4.1.2.6.42.4.4"        */
		HWMCA_START_COMMAND,                   /*  "1.3.6.1.4.1.2.6.42.4.5"        */
		HWMCA_STOP_COMMAND,                    /*  "1.3.6.1.4.1.2.6.42.4.6"        */
		HWMCA_PSWRESTART_COMMAND,              /*  "1.3.6.1.4.1.2.6.42.4.7"        */
		HWMCA_INITIALIZE_API,                  /*  "1.3.6.1.4.1.2.6.42.4.8"        */
		HWMCA_TERMINATE_API,                   /*  "1.3.6.1.4.1.2.6.42.4.9"        */
		HWMCA_LOAD_COMMAND,                    /*  "1.3.6.1.4.1.2.6.42.4.10"       */
		HWMCA_HW_MESSAGE_REFRESH_COMMAND,      /*  "1.3.6.1.4.1.2.6.42.4.11"       */
		HWMCA_RESETCLEAR_COMMAND,              /*  "1.3.6.1.4.1.2.6.42.4.12"       */
		HWMCA_HW_MESSAGE_DELETE_COMMAND,       /*  "1.3.6.1.4.1.2.6.42.4.13"       */
		HWMCA_ACTIVATE_CBU_COMMAND,            /*  "1.3.6.1.4.1.2.6.42.4.14"       */
		HWMCA_UNDO_CBU_COMMAND,                /*  "1.3.6.1.4.1.2.6.42.4.15"       */
		HWMCA_IMPORT_PROFILE_COMMAND,          /*  "1.3.6.1.4.1.2.6.42.4.16"       */
		HWMCA_EXPORT_PROFILE_COMMAND,          /*  "1.3.6.1.4.1.2.6.42.4.17"       */
		HWMCA_RESERVE_COMMAND,                 /*  "1.3.6.1.4.1.2.6.42.4.18"       */
		HWMCA_EXTERNAL_INTERRUPT_COMMAND,      /*  "1.3.6.1.4.1.2.6.42.4.19"       */
		HWMCA_SCSI_LOAD_COMMAND,               /*  "1.3.6.1.4.1.2.6.42.4.20"       */
		HWMCA_SCSI_DUMP_COMMAND,               /*  "1.3.6.1.4.1.2.6.42.4.21"       */
		HWMCA_SHUTDOWN_RESTART_COMMAND,        /*  "1.3.6.1.4.1.2.6.42.4.22"       */
		HWMCA_ACTIVATE_OOCOD_COMMAND,          /*  "1.3.6.1.4.1.2.6.42.4.23"       */
		HWMCA_UNDO_OOCOD_COMMAND,              /*  "1.3.6.1.4.1.2.6.42.4.24"       */
		HWMCA_ADD_CAPACITY_COMMAND,            /*  "1.3.6.1.4.1.2.6.42.4.25"       */
		HWMCA_REMOVE_CAPACITY_COMMAND,         /*  "1.3.6.1.4.1.2.6.42.4.26"       */
		HWMCA_LOAD_FROM_CDROM_COMMAND,         /*  "1.3.6.1.4.1.2.6.42.4.99"       */
		HWMCA_ACTIVATE_COMMAND_SUFFIX,           /*  "1"                           */
		HWMCA_DEACTIVATE_COMMAND_SUFFIX,         /*  "2"                           */
		HWMCA_SEND_OPSYS_COMMAND_SUFFIX,         /*  "3"                           */
		HWMCA_RESETNORMAL_COMMAND_SUFFIX,        /*  "4"                           */
		HWMCA_START_COMMAND_SUFFIX,              /*  "5"                           */
		HWMCA_STOP_COMMAND_SUFFIX,               /*  "6"                           */
		HWMCA_PSWRESTART_COMMAND_SUFFIX,         /*  "7"                           */
		HWMCA_INITIALIZE_API_SUFFIX,             /*  "8"                           */
		HWMCA_TERMINATE_API_SUFFIX,              /*  "9"                           */
		HWMCA_LOAD_COMMAND_SUFFIX,               /*  "10"                          */
		HWMCA_HW_MESSAGE_REFRESH_COMMAND_SUFFIX, /*  "11"                          */
		HWMCA_RESETCLEAR_COMMAND_SUFFIX,         /*  "12"                          */
		HWMCA_HW_MESSAGE_DELETE_COMMAND_SUFFIX,  /*  "13"                          */
		HWMCA_ACTIVATE_CBU_COMMAND_SUFFIX,       /*  "14"                          */
		HWMCA_UNDO_CBU_COMMAND_SUFFIX,           /*  "15"                          */
		HWMCA_IMPORT_PROFILE_COMMAND_SUFFIX,     /*  "16"                          */
		HWMCA_EXPORT_PROFILE_COMMAND_SUFFIX,     /*  "17"                          */
		HWMCA_RESERVE_COMMAND_SUFFIX,            /*  "18"                          */
		HWMCA_EXTERNAL_INTERRUPT_COMMAND_SUFFIX, /*  "19"                          */
		HWMCA_SCSI_LOAD_COMMAND_SUFFIX,          /*  "20"                          */
		HWMCA_SCSI_DUMP_COMMAND_SUFFIX,          /*  "21"                          */
		HWMCA_SHUTDOWN_RESTART_COMMAND_SUFFIX,   /*  "22"                          */
		HWMCA_ACTIVATE_OOCOD_COMMAND_SUFFIX,     /*  "23"                          */
		HWMCA_UNDO_OOCOD_COMMAND_SUFFIX,         /*  "24"                          */
		HWMCA_ADD_CAPACITY_COMMAND_SUFFIX,       /*  "25"                          */
		HWMCA_REMOVE_CAPACITY_COMMAND_SUFFIX,    /*  "26"                          */
		HWMCA_LOAD_FROM_CDROM_COMMAND_SUFFIX     /*  "99"                          */

	RC = trace(GLB.TraceOpt)

	use arg argMIBName, argMIBValue

   if arg() \= 2 then raise syntax 93.901 array ( '2' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'MIB Name' )
   if arg(2,'Omitted') then raise syntax 93.903 array ( 'MIB Value' )

	if pos(HWMCA_OBJECT_PREFIX, argMIBName) \= 1 then return ''

	MIB.Name = argMIBName
	MIB.Value = argMIBValue
	MIB.Desc = ''

	do 1
   	if self~TranslateMIB(MIB., HWMCA_CONSOLE_ID, 'CONSOLE_ID') then leave
   	if self~TranslateMIB(MIB., HWMCA_CFG_CPC_ID, 'CFG_CPC_ID') then leave
   	if self~TranslateMIB(MIB., HWMCA_CPC_IMAGE_ID, 'CPC_IMAGE_ID') then leave
   	if self~TranslateMIB(MIB., HWMCA_GROUPS_OBJECT_ID, 'GROUPS_OBJECT_ID') then leave
   	if self~TranslateMIB(MIB., HWMCA_COMMAND_PREFIX, 'COMMAND_PREFIX') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACT_RESET_OBJECT_ID, 'ACT_RESET_OBJECT_ID') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACT_IMAGE_OBJECT_ID, 'ACT_IMAGE_OBJECT_ID') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACT_LOAD_OBJECT_ID, 'ACT_LOAD_OBJECT_ID') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACT_GROUP_OBJECT_ID, 'ACT_GROUP_OBJECT_ID') then leave
   	if self~TranslateMIB(MIB., HWMCA_CAPACITY_RECORD_OBJECT_ID, 'CAPACITY_RECORD_OBJECT_ID') then leave
   	if self~TranslateMIB(MIB., HWMCA_VM_OBJECT_ID, 'VM_OBJECT_ID') then leave

   	if self~TranslateMIB(MIB., HWMCA_CFG_CPC_GROUP_ID, 'CFG_CPC_GROUP_ID') then leave
   	if self~TranslateMIB(MIB., HWMCA_CPC_IMAGE_GROUP_ID, 'CPC_IMAGE_GROUP_ID') then leave
   	if self~TranslateMIB(MIB., HWMCA_GROUPS_GROUP_ID, 'GROUPS_GROUP_ID') then leave
   	if self~TranslateMIB(MIB., HWMCA_CFG_VM_GROUP_ID, 'CFG_VM_GROUP_ID') then leave

   	if self~TranslateMIB(MIB., HWMCA_COMMAND_PREFIX, 'COMMAND_PREFIX') then leave
   	if self~TranslateMIB(MIB., HWMCA_OBJECT_PREFIX, 'OBJECT_PREFIX') then leave
   	end

   do 1
   	if self~TranslateMIB(MIB., HWMCA_ACTIVATE_COMMAND, 'ACTIVATE_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_DEACTIVATE_COMMAND, 'DEACTIVATE_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_SEND_OPSYS_COMMAND, 'SEND_OPSYS_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_RESETNORMAL_COMMAND, 'RESETNORMAL_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_START_COMMAND, 'START_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_STOP_COMMAND, 'STOP_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_PSWRESTART_COMMAND, 'PSWRESTART_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_INITIALIZE_API, 'INITIALIZE_API') then leave
   	if self~TranslateMIB(MIB., HWMCA_TERMINATE_API, 'TERMINATE_API') then leave
   	if self~TranslateMIB(MIB., HWMCA_LOAD_COMMAND, 'LOAD_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_HW_MESSAGE_REFRESH_COMMAND, 'HW_MESSAGE_REFRESH_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_RESETCLEAR_COMMAND, 'RESETCLEAR_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_HW_MESSAGE_DELETE_COMMAND, 'HW_MESSAGE_DELETE_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACTIVATE_CBU_COMMAND, 'ACTIVATE_CBU_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_UNDO_CBU_COMMAND, 'UNDO_CBU_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_IMPORT_PROFILE_COMMAND, 'IMPORT_PROFILE_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_EXPORT_PROFILE_COMMAND, 'EXPORT_PROFILE_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_RESERVE_COMMAND, 'RESERVE_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_EXTERNAL_INTERRUPT_COMMAND, 'EXTERNAL_INTERRUPT_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_SCSI_LOAD_COMMAND, 'SCSI_LOAD_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_SCSI_DUMP_COMMAND, 'SCSI_DUMP_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_SHUTDOWN_RESTART_COMMAND, 'SHUTDOWN_RESTART_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACTIVATE_OOCOD_COMMAND, 'ACTIVATE_OOCOD_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_UNDO_OOCOD_COMMAND, 'UNDO_OOCOD_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_ADD_CAPACITY_COMMAND, 'ADD_CAPACITY_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_REMOVE_CAPACITY_COMMAND, 'REMOVE_CAPACITY_COMMAND') then leave
   	if self~TranslateMIB(MIB., HWMCA_LOAD_FROM_CDROM_COMMAND, 'LOAD_FROM_CDROM_COMMAND') then leave
		end

   do 1
   	if self~TranslateMIB(MIB., HWMCA_COMMAND_OBJECT_ID_SUFFIX, 'COMMAND_OBJECT_ID') then leave
   	if self~TranslateMIB(MIB., HWMCA_COMMAND_CONDITION_CODE_SUFFIX, 'COMMAND_CONDITION_CODE') then leave
   	if self~TranslateMIB(MIB., HWMCA_COMMAND_LAST_INDICATOR_SUFFIX, 'COMMAND_LAST_INDICATOR') then leave
   	if self~TranslateMIB(MIB., HWMCA_ENDED_REASON_SUFFIX, 'ENDED REASON') then leave
   	if self~TranslateMIB(MIB., HWMCA_ENDED_COMPONENT_SUFFIX, 'ENDED COMPONENT') then leave
   	if self~TranslateMIB(MIB., HWMCA_ENDED_TYPE_SUFFIX, 'ENDED TYPE') then leave
   	if self~TranslateMIB(MIB., HWMCA_NAME_SUFFIX, 'NAME') then leave
   	if self~TranslateMIB(MIB., HWMCA_PARENT_NAME_SUFFIX, 'PARENT_NAME') then leave
   	if self~TranslateMIB(MIB., HWMCA_OPSYS_NAME_SUFFIX, 'OPSYS_NAME') then leave
   	if self~TranslateMIB(MIB., HWMCA_OPSYS_TYPE_SUFFIX, 'OPSYS_TYPE') then leave
   	if self~TranslateMIB(MIB., HWMCA_OPSYS_LEVEL_SUFFIX, 'OPSYS_LEVEL') then leave
   	if self~TranslateMIB(MIB., HWMCA_SYSPLEX_NAME_SUFFIX, 'SYSPLEX_NAME') then leave
   	if self~TranslateMIB(MIB., HWMCA_STATUS_ERROR_SUFFIX, 'STATUS_ERROR') then leave
   	if self~TranslateMIB(MIB., HWMCA_BUSY_SUFFIX, 'BUSY') then leave
   	if self~TranslateMIB(MIB., HWMCA_MESSAGE_SUFFIX, 'MESSAGE') then leave
   	if self~TranslateMIB(MIB., HWMCA_MESSAGE_TYPE_SUFFIX, 'MESSAGE_TYPE') then leave
   	if self~TranslateMIB(MIB., HWMCA_MESSAGE_TEXT_SUFFIX, 'MESSAGE_TEXT') then leave
   	if self~TranslateMIB(MIB., HWMCA_MESSAGE_MSG_ID_SUFFIX, 'MESSAGE_MSG_ID') then leave
   	if self~TranslateMIB(MIB., HWMCA_MESSAGE_DATE_SUFFIX, 'MESSAGE_DATE') then leave
   	if self~TranslateMIB(MIB., HWMCA_MESSAGE_TIME_SUFFIX, 'MESSAGE_TIME') then leave
   	if self~TranslateMIB(MIB., HWMCA_MESSAGE_ALARM_SUFFIX, 'MESSAGE_ALARM') then leave
   	if self~TranslateMIB(MIB., HWMCA_MESSAGE_PRIORITY_SUFFIX, 'MESSAGE_PRIORITY') then leave
   	if self~TranslateMIB(MIB., HWMCA_MESSAGE_HELD_SUFFIX, 'MESSAGE_HELD') then leave
   	if self~TranslateMIB(MIB., HWMCA_MESSAGE_PROMPT_TEXT_SUFFIX, 'MESSAGE_PROMPT_TEXT') then leave
   	if self~TranslateMIB(MIB., HWMCA_MESSAGE_OSNAME_TEXT_SUFFIX, 'MESSAGE_OSNAME_TEXT') then leave
   	if self~TranslateMIB(MIB., HWMCA_MESSAGE_REFRESH_SUFFIX, 'MESSAGE_REFRESH') then leave
   	if self~TranslateMIB(MIB., HWMCA_MESSAGE_TIMESTAMP, 'MESSAGE_TIMESTAMP') then leave
   	if self~TranslateMIB(MIB., HWMCA_MESSAGE_IMAGE_LIST, 'MESSAGE_IMAGE_LIST') then leave
   	if self~TranslateMIB(MIB., HWMCA_STATUS_SUFFIX, 'STATUS') then leave
   	if self~TranslateMIB(MIB., HWMCA_EXPECTED_STATUS_SUFFIX, 'EXPECTED_STATUS') then leave
   	if self~TranslateMIB(MIB., HWMCA_IMLMODE_SUFFIX, 'IMLMODE') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACTIVATION_PROFILE_SUFFIX, 'ACTIVATION_PROFILE') then leave
   	if self~TranslateMIB(MIB., HWMCA_LAST_ACT_PROFILE_SUFFIX, 'LAST_ACT_PROFILE') then leave
   	if self~TranslateMIB(MIB., HWMCA_IP_ADDRESS_SUFFIX, 'IP_ADDRESS') then leave
   	if self~TranslateMIB(MIB., HWMCA_SNA_ADDRESS_SUFFIX, 'SNA_ADDRESS') then leave
   	if self~TranslateMIB(MIB., HWMCA_MODEL_SUFFIX, 'MODEL') then leave
   	if self~TranslateMIB(MIB., HWMCA_TYPE_SUFFIX, 'TYPE') then leave
   	if self~TranslateMIB(MIB., HWMCA_MACHINE_SERIAL_SUFFIX, 'MACHINE_SERIAL') then leave
   	if self~TranslateMIB(MIB., HWMCA_CPC_SERIAL_SUFFIX, 'CPC_SERIAL') then leave
   	if self~TranslateMIB(MIB., HWMCA_CPC_ID_SUFFIX, 'CPC_ID') then leave
   	if self~TranslateMIB(MIB., HWMCA_OBJECT_TYPE_SUFFIX, 'OBJECT_TYPE') then leave
   	if self~TranslateMIB(MIB., HWMCA_GROUP_CONTENTS_SUFFIX, 'GROUP_CONTENTS') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACT_RESET_LIST_SUFFIX, 'ACT_RESET_LIST') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACT_IMAGE_LIST_SUFFIX, 'ACT_IMAGE_LIST') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACT_LOAD_LIST_SUFFIX, 'ACT_LOAD_LIST') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_IOCDS_SUFFIX, 'ACT_PROFILE_IOCDS') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_IPLADDR_SUFFIX, 'ACT_PROFILE_IPLADDR') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_IPLPARM_SUFFIX, 'ACT_PROFILE_IPLPARM') then leave
   	if self~TranslateMIB(MIB., HWMCA_WEIGHT_SUFFIX, 'WEIGHT') then leave
   	if self~TranslateMIB(MIB., HWMCA_CAPPED_SUFFIX, 'CAPPED') then leave
   	if self~TranslateMIB(MIB., HWMCA_CBU_INSTALLED_SUFFIX, 'CBU_INSTALLED') then leave
   	if self~TranslateMIB(MIB., HWMCA_CBU_ACTIVATED_SUFFIX, 'CBU_ACTIVATED') then leave
   	if self~TranslateMIB(MIB., HWMCA_CBU_ACTIVATION_DATE_SUFFIX, 'CBU_ACTIVATION_DATE') then leave
   	if self~TranslateMIB(MIB., HWMCA_CBU_EXPIRATION_DATE_SUFFIX, 'CBU_EXPIRATION_DATE') then leave
   	if self~TranslateMIB(MIB., HWMCA_NUMBER_CBU_TEST_LEFT_SUFFIX, 'NUMBER_CBU_TEST_LEFT') then leave
   	if self~TranslateMIB(MIB., HWMCA_REAL_CBU_ACTIVATION_AVAILABLE_SUFFIX, 'REAL_CBU_ACTIVATION_AVAILABLE') then leave
   	if self~TranslateMIB(MIB., HWMCA_MINIMUM_WEIGHT_SUFFIX, 'MINIMUM_WEIGHT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_MAXIMUM_WEIGHT_SUFFIX, 'MAXIMUM_WEIGHT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_WLM_MANAGED_SUFFIX, 'WLM_MANAGED_') then leave
   	if self~TranslateMIB(MIB., HWMCA_CURRENT_WEIGHT_SUFFIX, 'CURRENT_WEIGHT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_CURRENT_CAPPED_SUFFIX, 'CURRENT_CAPPED_') then leave
   	if self~TranslateMIB(MIB., HWMCA_DEFINED_CAPACITY_SUFFIX, 'DEFINED_CAPACITY_') then leave
   	if self~TranslateMIB(MIB., HWMCA_RESERVE_ID_SUFFIX, 'RESERVE_ID_') then leave
   	if self~TranslateMIB(MIB., HWMCA_ALERT_SUFFIX, 'ALERT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_SERVICE_REQUIRED_SUFFIX, 'SERVICE_REQUIRED_') then leave
   	if self~TranslateMIB(MIB., HWMCA_DEGRADED_SUFFIX, 'DEGRADED_') then leave
   	if self~TranslateMIB(MIB., HWMCA_CBU_ENABLED_SUFFIX, 'CBU_ENABLED_') then leave
   	if self~TranslateMIB(MIB., HWMCA_CLUSTER_NAME_SUFFIX, 'CLUSTER_NAME_') then leave
   	if self~TranslateMIB(MIB., HWMCA_CLUSTER_LIST_SUFFIX, 'CLUSTER_LIST_') then leave
   	if self~TranslateMIB(MIB., HWMCA_PARTITION_ID_SUFFIX, 'PARTITION_ID_') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_IPLTYPE_SUFFIX, 'ACT_PROFILE_IPLTYPE_') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_WWPN_SUFFIX, 'ACT_PROFILE_WWPN_') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_BPS_SUFFIX, 'ACT_PROFILE_BPS_') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_LUN_SUFFIX, 'ACT_PROFILE_LUN_') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_BRLBA_SUFFIX, 'ACT_PROFILE_BRLBA_') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_OSLOADPARM_SUFFIX, 'ACT_PROFILE_OSLOADPARM_') then leave
   	if self~TranslateMIB(MIB., HWMCA_EVENT_TEXT_SUFFIX, 'EVENT_TEXT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_EVENT_TIMESTAMP_SUFFIX, 'EVENT_TIMESTAMP_') then leave
   	if self~TranslateMIB(MIB., HWMCA_IFA_WEIGHT_SUFFIX, 'IFA_WEIGHT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_IFA_CAPPED_SUFFIX, 'IFA_CAPPED_') then leave
   	if self~TranslateMIB(MIB., HWMCA_IFA_MINIMUM_WEIGHT_SUFFIX, 'IFA_MINIMUM_WEIGHT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_IFA_MAXIMUM_WEIGHT_SUFFIX, 'IFA_MAXIMUM_WEIGHT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_IFA_CURRENT_WEIGHT_SUFFIX, 'IFA_CURRENT_WEIGHT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_IFA_CURRENT_CAPPED_SUFFIX, 'IFA_CURRENT_CAPPED_') then leave
   	if self~TranslateMIB(MIB., HWMCA_IFL_WEIGHT_SUFFIX, 'IFL_WEIGHT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_IFL_CAPPED_SUFFIX, 'IFL_CAPPED_') then leave
   	if self~TranslateMIB(MIB., HWMCA_IFL_MINIMUM_WEIGHT_SUFFIX, 'IFL_MINIMUM_WEIGHT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_IFL_MAXIMUM_WEIGHT_SUFFIX, 'IFL_MAXIMUM_WEIGHT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_IFL_CURRENT_WEIGHT_SUFFIX, 'IFL_CURRENT_WEIGHT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_IFL_CURRENT_CAPPED_SUFFIX, 'IFL_CURRENT_CAPPED_') then leave
   	if self~TranslateMIB(MIB., HWMCA_ICF_WEIGHT_SUFFIX, 'ICF_WEIGHT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_ICF_CAPPED_SUFFIX, 'ICF_CAPPED_') then leave
   	if self~TranslateMIB(MIB., HWMCA_ICF_MINIMUM_WEIGHT_SUFFIX, 'ICF_MINIMUM_WEIGHT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_ICF_MAXIMUM_WEIGHT_SUFFIX, 'ICF_MAXIMUM_WEIGHT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_ICF_CURRENT_WEIGHT_SUFFIX, 'ICF_CURRENT_WEIGHT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_ICF_CURRENT_CAPPED_SUFFIX, 'ICF_CURRENT_CAPPED_') then leave
   	if self~TranslateMIB(MIB., HWMCA_PROCESSOR_RUNNING_TIME_TYPE, 'PROCESSOR_RUNNING_TIME_TYPE') then leave
   	if self~TranslateMIB(MIB., HWMCA_PROCESSOR_RUNNING_TIME, 'PROCESSOR_RUNNING_TIME') then leave
   	if self~TranslateMIB(MIB., HWMCA_END_TIMESLICE_IF_WAITSTATE, 'END_TIMESLICE_IF_WAITSTATE') then leave
   	if self~TranslateMIB(MIB., HWMCA_IIP_WEIGHT_SUFFIX, 'IIP_WEIGHT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_IIP_CAPPED_SUFFIX, 'IIP_CAPPED_') then leave
   	if self~TranslateMIB(MIB., HWMCA_IIP_MINIMUM_WEIGHT_SUFFIX, 'IIP_MINIMUM_WEIGHT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_IIP_MAXIMUM_WEIGHT_SUFFIX, 'IIP_MAXIMUM_WEIGHT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_IIP_CURRENT_WEIGHT_SUFFIX, 'IIP_CURRENT_WEIGHT_') then leave
   	if self~TranslateMIB(MIB., HWMCA_IIP_CURRENT_CAPPED_SUFFIX, 'IIP_CURRENT_CAPPED_') then leave
   	if self~TranslateMIB(MIB., HWMCA_OOCOD_INSTALLED_SUFFIX, 'OOCOD_INSTALLED_') then leave
   	if self~TranslateMIB(MIB., HWMCA_OOCOD_ACTIVATED_SUFFIX, 'OOCOD_ACTIVATED_') then leave
   	if self~TranslateMIB(MIB., HWMCA_OOCOD_ENABLED_SUFFIX, 'OOCOD_ENABLED_') then leave
   	if self~TranslateMIB(MIB., HWMCA_OOCOD_ACTIVATION_DATE_SUFFIX, 'OOCOD_ACTIVATION_DATE_') then leave
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_CAPACITY_SUFFIX, 'ACT_PROFILE_CAPACITY_') then leave        
   	if self~TranslateMIB(MIB., HWMCA_GROUP_PROFILE_NAME_SUFFIX, 'GROUP_PROFILE_NAME_') then leave            
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_LOAD_AT_ACTIVATION_SUFFIX, 'ACT_PROFILE_LOAD_AT_ACTIVATION_') then leave         
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_CENTRAL_STORAGE_SUFFIX, 'ACT_PROFILE_CENTRAL_STORAGE_') then leave            
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_CENTRAL_STORAGE_RESERVED_SUFFIX, 'ACT_PROFILE_CENTRAL_STORAGE_RESERVED_') then leave   
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_EXPANDED_STORAGE_SUFFIX, 'ACT_PROFILE_EXPANDED_STORAGE_') then leave           
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_EXPANDED_STORAGE_RESERVED_SUFFIX, 'ACT_PROFILE_EXPANDED_STORAGE_RESERVED_') then leave  
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_DEDICATED_CP_SUFFIX, 'ACT_PROFILE_NUM_DEDICATED_CP_') then leave           
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_DEDICATED_CP_RESERVED_SUFFIX, 'ACT_PROFILE_NUM_DEDICATED_CP_RESERVED_') then leave  
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_DEDICATED_IFA_SUFFIX, 'ACT_PROFILE_NUM_DEDICATED_IFA_') then leave          
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_DEDICATED_IFA_RESERVED_SUFFIX, 'ACT_PROFILE_NUM_DEDICATED_IFA_RESERVED_') then leave 
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_DEDICATED_IFL_SUFFIX, 'ACT_PROFILE_NUM_DEDICATED_IFL_') then leave          
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_DEDICATED_IFL_RESERVED_SUFFIX, 'ACT_PROFILE_NUM_DEDICATED_IFL_RESERVED_') then leave 
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_DEDICATED_ICF_SUFFIX, 'ACT_PROFILE_NUM_DEDICATED_ICF_') then leave          
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_DEDICATED_ICF_RESERVED_SUFFIX, 'ACT_PROFILE_NUM_DEDICATED_ICF_RESERVED_') then leave 
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_DEDICATED_IIP_SUFFIX, 'ACT_PROFILE_NUM_DEDICATED_IIP_') then leave          
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_DEDICATED_IIP_RESERVED_SUFFIX, 'ACT_PROFILE_NUM_DEDICATED_IIP_RESERVED_') then leave 
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_SHARED_CP_SUFFIX, 'ACT_PROFILE_NUM_SHARED_CP_') then leave              
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_SHARED_CP_RESERVED_SUFFIX, 'ACT_PROFILE_NUM_SHARED_CP_RESERVED_') then leave     
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_SHARED_IFA_SUFFIX, 'ACT_PROFILE_NUM_SHARED_IFA_') then leave             
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_SHARED_IFA_RESERVED_SUFFIX, 'ACT_PROFILE_NUM_SHARED_IFA_RESERVED_') then leave    
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_SHARED_IFL_SUFFIX, 'ACT_PROFILE_NUM_SHARED_IFL_') then leave             
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_SHARED_IFL_RESERVED_SUFFIX, 'ACT_PROFILE_NUM_SHARED_IFL_RESERVED_') then leave    
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_SHARED_ICF_SUFFIX, 'ACT_PROFILE_NUM_SHARED_ICF_') then leave             
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_SHARED_ICF_RESERVED_SUFFIX, 'ACT_PROFILE_NUM_SHARED_ICF_RESERVED_') then leave    
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_SHARED_IIP_SUFFIX, 'ACT_PROFILE_NUM_SHARED_ICF_RESERVED_') then leave             
   	if self~TranslateMIB(MIB., HWMCA_ACT_PROFILE_NUM_SHARED_IIP_RESERVED_SUFFIX, 'ACT_PROFILE_NUM_SHARED_IIP_RESERVED_') then leave    
   	if self~TranslateMIB(MIB., HWMCA_CAPACITY_RECORD_LIST_SUFFIX, 'CAPACITY_RECORD_LIST_') then leave                   
   	if self~TranslateMIB(MIB., HWMCA_PERM_SOFTWARE_MODEL_SUFFIX, 'PERM_SOFTWARE_MODEL_') then leave                    
   	if self~TranslateMIB(MIB., HWMCA_PERMBILL_SOFTWARE_MODEL_SUFFIX, 'PERMBILL_SOFTWARE_MODEL_') then leave                
   	if self~TranslateMIB(MIB., HWMCA_PERMALL_SOFTWARE_MODEL_SUFFIX, 'PERMALL_SOFTWARE_MODEL_') then leave                 
   	if self~TranslateMIB(MIB., HWMCA_PERM_MSU_SUFFIX, 'PERM_MSU_') then leave                               
   	if self~TranslateMIB(MIB., HWMCA_PERMBILL_MSU_SUFFIX, 'PERMBILL_MSU_') then leave                           
   	if self~TranslateMIB(MIB., HWMCA_PERMALL_MSU_SUFFIX, 'PERMALL_MSU_') then leave                            
   	if self~TranslateMIB(MIB., HWMCA_GEN_PROCESSOR_NUM_SUFFIX, 'GEN_PROCESSOR_NUM_') then leave                      
   	if self~TranslateMIB(MIB., HWMCA_SAP_PROCESSOR_NUM_SUFFIX, 'SAP_PROCESSOR_NUM_') then leave                      
   	if self~TranslateMIB(MIB., HWMCA_IFA_PROCESSOR_NUM_SUFFIX, 'IFA_PROCESSOR_NUM_') then leave                      
   	if self~TranslateMIB(MIB., HWMCA_IFL_PROCESSOR_NUM_SUFFIX, 'IFL_PROCESSOR_NUM_') then leave                      
   	if self~TranslateMIB(MIB., HWMCA_ICF_PROCESSOR_NUM_SUFFIX, 'ICF_PROCESSOR_NUM_') then leave                      
   	if self~TranslateMIB(MIB., HWMCA_IIP_PROCESSOR_NUM_SUFFIX, 'IIP_PROCESSOR_NUM_') then leave                      
   	if self~TranslateMIB(MIB., HWMCA_DEFECTIVE_PROCESSOR_NUM_SUFFIX, 'DEFECTIVE_PROCESSOR_NUM_') then leave                
   	if self~TranslateMIB(MIB., HWMCA_SPARE_PROCESSOR_NUM_SUFFIX, 'SPARE_PROCESSOR_NUM_') then leave                    
   	if self~TranslateMIB(MIB., HWMCA_PENDING_PROCESSOR_NUM_SUFFIX, 'PENDING_PROCESSOR_NUM_') then leave                  
   	if self~TranslateMIB(MIB., HWMCA_RECORD_ID_SUFFIX, 'RECORD_ID_') then leave                              
   	if self~TranslateMIB(MIB., HWMCA_RECORD_TYPE_SUFFIX, 'RECORD_TYPE_') then leave                            
   	if self~TranslateMIB(MIB., HWMCA_RECORD_ACTIVATION_STATUS_SUFFIX, 'RECORD_ACTIVATION_STATUS_') then leave               
   	if self~TranslateMIB(MIB., HWMCA_RECORD_ACTIVATION_DATE_SUFFIX, 'RECORD_ACTIVATION_DATE_') then leave                 
   	if self~TranslateMIB(MIB., HWMCA_RECORD_EXPIRE_DATE_SUFFIX, 'RECORD_EXPIRE_DATE_') then leave                     
   	if self~TranslateMIB(MIB., HWMCA_RECORD_ACT_EXPIRE_DATE_SUFFIX, 'RECORD_ACT_EXPIRE_DATE_') then leave                 
   	if self~TranslateMIB(MIB., HWMCA_RECORD_MAX_REAL_ACT_DAYS_SUFFIX, 'RECORD_MAX_REAL_ACT_DAYS_') then leave               
   	if self~TranslateMIB(MIB., HWMCA_RECORD_MAX_TEST_ACT_DAYS_SUFFIX, 'RECORD_MAX_TEST_ACT_DAYS_') then leave               
   	if self~TranslateMIB(MIB., HWMCA_RECORD_REM_REAL_ACT_DAYS_SUFFIX, 'RECORD_REM_REAL_ACT_DAYS_') then leave               
   	if self~TranslateMIB(MIB., HWMCA_RECORD_REM_TEST_ACT_DAYS_SUFFIX, 'RECORD_REM_TEST_ACT_DAYS_') then leave               
   	if self~TranslateMIB(MIB., HWMCA_CAPACITY_CHANGE_TYPE_SUFFIX, 'CAPACITY_CHANGE_TYPE_') then leave                   
   	if self~TranslateMIB(MIB., HWMCA_RECORD_CHANGE_TYPE_SUFFIX, 'RECORD_CHANGE_TYPE_') then leave                     
   	if self~TranslateMIB(MIB., HWMCA_RECORD_REM_REAL_COUNT_SUFFIX, 'RECORD_REM_REAL_COUNT_') then leave                  
   	if self~TranslateMIB(MIB., HWMCA_RECORD_REM_TEST_COUNT_SUFFIX, 'RECORD_REM_TEST_COUNT_') then leave                  
   	if self~TranslateMIB(MIB., HWMCA_CAPACITY_CHANGE_ALLOWED_SUFFIX, 'CAPACITY_CHANGE_ALLOWED_') then leave                
   	if self~TranslateMIB(MIB., HWMCA_PSW_SUFFIX, 'PSW_') then leave                                    
   	if self~TranslateMIB(MIB., HWMCA_PROCESSOR_SUFFIX, 'PROCESSOR_') then leave                              
   	if self~TranslateMIB(MIB., HWMCA_VERSION_SUFFIX, 'VERSION_') then leave                                
   	if self~TranslateMIB(MIB., HWMCA_POWER_VERSION_INFO_SUFFIX, 'POWER_VERSION_INFO_') then leave                     
   	if self~TranslateMIB(MIB., HWMCA_POWER_BUFFER_TAG_SUFFIX, 'POWER_BUFFER_TAG_') then leave                       
   	if self~TranslateMIB(MIB., HWMCA_POWER_STATUS_REGISTER_SUFFIX, 'POWER_STATUS_REGISTER_') then leave                  
   	if self~TranslateMIB(MIB., HWMCA_POWER_EVENT_REGISTER_SUFFIX, 'POWER_EVENT_REGISTER_') then leave                   
   	if self~TranslateMIB(MIB., HWMCA_POWER_ERROR_REGISTER_SUFFIX, 'POWER_ERROR_REGISTER_') then leave                   
   	if self~TranslateMIB(MIB., HWMCA_POWER_EXHAUST_HEAT_INDEX_SUFFIX, 'POWER_EXHAUST_HEAT_INDEX_SUFFIX') then leave               
   	if self~TranslateMIB(MIB., HWMCA_POWER_INLET_TEMP_SUFFIX, 'POWER_INLET_TEMP_') then leave                       
   	if self~TranslateMIB(MIB., HWMCA_POWER_AVG_POWER_SAMPLES_SUFFIX, 'POWER_AVG_POWER_SAMPLES_') then leave                
   	if self~TranslateMIB(MIB., HWMCA_POWER_PEAK_POWER_SAMPLES_SUFFIX, 'POWER_PEAK_POWER_SAMPLES_') then leave               
   	if self~TranslateMIB(MIB., HWMCA_ALL_IP_ADDRESSES_SUFFIX, 'ALL_IP_ADDRESSES_') then leave                       
   	if self~TranslateMIB(MIB., HWMCA_EC_MCL_INFO_SUFFIX, 'EC_MCL_INFO_') then leave                            
   	if self~TranslateMIB(MIB., HWMCA_AUTO_SWITCH_ENABLED_SUFFIX, 'AUTO_SWITCH_ENABLED_') then leave                    
		end

	do i over MIB.
		if i = Name | i = Desc then iterate
   	if substr(MIB.Name,1,length(i)) = i then do
   		MIB.Desc = MIB.Desc'.'MIB.i
   		end
		end

	return space(MIB.Desc,1,'.')

--
::METHOD TranslateIMLMode

	expose GLB. ,
		HWMCA_IML_ESA390_MODE,
		HWMCA_IML_S370_MODE,
		HWMCA_IML_FM_MODE,
		HWMCA_IML_FMAE_MODE,
		HWMCA_IML_HM_MODE,
		HWMCA_IML_HMEA_MODE,
		HWMCA_IML_HMEX_MODE,
		HWMCA_IML_LPAR_MODE,
		HWMCA_IML_ESA390TPF_MODE,
		HWMCA_IML_CF_PROD_MODE,
		HWMCA_IML_FMEX_MODE,
		HWMCA_IML_HMAS_MODE,
		HWMCA_IML_LINUXO_MODE,
		HWMCA_IML_ZVM_MODE

	RC = trace(GLB.TraceOpt)

	use arg argValue

   if arg() \= 1 then raise syntax 93.901 array ( '1' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'IML Mode Value' )

	select
		when (argValue = 0)									then return 'n/a'		-- for some reason IML_MODE = 0
		when (argValue = HWMCA_IML_ESA390_MODE)		then return 'ESA390'
		when (argValue = HWMCA_IML_S370_MODE)			then return 'S370'
		when (argValue = HWMCA_IML_FM_MODE)				then return 'FM'
		when (argValue = HWMCA_IML_FMAE_MODE)			then return 'FMAE'
		when (argValue = HWMCA_IML_HM_MODE)				then return 'HM'
		when (argValue = HWMCA_IML_HMEA_MODE)			then return 'HMEA'
		when (argValue = HWMCA_IML_HMEX_MODE)			then return 'HMEX'
		when (argValue = HWMCA_IML_LPAR_MODE)			then return 'LPAR'
		when (argValue = HWMCA_IML_ESA390TPF_MODE)	then return 'ESA390TPF'
		when (argValue = HWMCA_IML_CF_PROD_MODE)		then return 'CF_PROD'
		when (argValue = HWMCA_IML_FMEX_MODE)			then return 'FMEX'
		when (argValue = HWMCA_IML_HMAS_MODE)			then return 'HMAS'
		when (argValue = HWMCA_IML_LINUXO_MODE)		then return 'LINUX'
		when (argValue = HWMCA_IML_ZVM_MODE)			then return 'z/VM'
		otherwise
		raise syntax 93.914 array ( 'IML Mode', HWMCA_IML_ESA390_MODE', ',
		                                     	 HWMCA_IML_S370_MODE', ',
		                                     	 HWMCA_IML_FM_MODE', ',
		                                     	 HWMCA_IML_FMAE_MODE', ',
		                                     	 HWMCA_IML_HM_MODE', ',
		                                     	 HWMCA_IML_HMEA_MODE', ',
		                                     	 HWMCA_IML_HMEX_MODE', ',
		                                     	 HWMCA_IML_LPAR_MODE', ',
		                                     	 HWMCA_IML_ESA390TPF_MODE', ',
		                                     	 HWMCA_IML_CF_PROD_MODE', ',
		                                     	 HWMCA_IML_FMEX_MODE', ',
		                                     	 HWMCA_IML_HMAS_MODE', ',
		                                     	 HWMCA_IML_LINUXO_MODE', ',
		                                     	 HWMCA_IML_ZVM_MODE, argValue)
		end


--
::METHOD TranslateStatus

	expose GLB. ,
		HWMCA_STATUS_OPERATING,
		HWMCA_STATUS_NOT_OPERATING,
		HWMCA_STATUS_NO_POWER,
		HWMCA_STATUS_NOT_ACTIVATED,
		HWMCA_STATUS_EXCEPTIONS,
		HWMCA_STATUS_STATUS_CHECK,
		HWMCA_STATUS_SERVICE,
		HWMCA_STATUS_LINKNOTACTIVE,
		HWMCA_STATUS_POWERSAVE,
		HWMCA_STATUS_SERIOUSALERT,
		HWMCA_STATUS_ALERT,
		HWMCA_STATUS_ENVALERT,
		HWMCA_STATUS_SERVICE_REQ,
		HWMCA_STATUS_DEGRADED,
		HWMCA_STATUS_STORAGE_EXCEEDED,         
		HWMCA_STATUS_LOGOFF_TIMEOUT,           
		HWMCA_STATUS_FORCED_SLEEP,             
		HWMCA_STATUS_IMAGE_NOT_OPERATING,      
		HWMCA_STATUS_IMAGE_NOT_ACTIVATED,      
		HWMCA_STATUS_IMAGE_NOT_CAPABLE,        
		HWMCA_STATUS_UNKNOWN

	RC = trace(GLB.TraceOpt)

	use arg argValue

   if arg() \= 1 then raise syntax 93.901 array ( '1' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'Status Value' )
   if arg(1)~translate = 'N/A' then return arg(1)

	numeric digits 10
   Status = argValue~d2c(2)
   Text = ''

	if (Status~bitand(HWMCA_STATUS_OPERATING~d2c(2))~c2d > 0)				then Text = Text 'OPERATING'
	if (Status~bitand(HWMCA_STATUS_NOT_OPERATING~d2c(2))~c2d > 0)			then Text = Text 'NOT OPERATING'
	if (Status~bitand(HWMCA_STATUS_NO_POWER~d2c(2))~c2d > 0)					then Text = Text 'NO POWER'
	if (Status~bitand(HWMCA_STATUS_NOT_ACTIVATED~d2c(2))~c2d > 0)			then Text = Text 'NOT ACTIVATED'
	if (Status~bitand(HWMCA_STATUS_EXCEPTIONS~d2c(2))~c2d > 0)				then Text = Text 'EXCEPTIONS'
	if (Status~bitand(HWMCA_STATUS_STATUS_CHECK~d2c(2))~c2d > 0)			then Text = Text 'STATUS CHECK'
	if (Status~bitand(HWMCA_STATUS_SERVICE~d2c(2))~c2d > 0)					then Text = Text 'SERVICE'
	if (Status~bitand(HWMCA_STATUS_LINKNOTACTIVE~d2c(2))~c2d > 0)			then Text = Text 'LINKNOTACTIVE'
	if (Status~bitand(HWMCA_STATUS_POWERSAVE~d2c(2))~c2d > 0)				then Text = Text 'POWERSAVE'
	if (Status~bitand(HWMCA_STATUS_SERIOUSALERT~d2c(2))~c2d > 0)			then Text = Text 'SERIOUSALERT'
	if (Status~bitand(HWMCA_STATUS_ALERT~d2c(2))~c2d > 0)						then Text = Text 'ALERT'
	if (Status~bitand(HWMCA_STATUS_ENVALERT~d2c(2))~c2d > 0)					then Text = Text 'ENVALERT'
	if (Status~bitand(HWMCA_STATUS_SERVICE_REQ~d2c(2))~c2d > 0)				then Text = Text 'SERVICE REQUEST'
	if (Status~bitand(HWMCA_STATUS_DEGRADED~d2c(2))~c2d > 0)					then Text = Text 'DEGRADED'
	if (Status~bitand(HWMCA_STATUS_STORAGE_EXCEEDED~d2c(2))~c2d > 0)		then Text = Text 'STORAGE EXCEEDED'
	if (Status~bitand(HWMCA_STATUS_LOGOFF_TIMEOUT~d2c(2))~c2d > 0)			then Text = Text 'LOGOFF TIMEOUT'
	if (Status~bitand(HWMCA_STATUS_FORCED_SLEEP~d2c(2))~c2d > 0)			then Text = Text 'FORCED SLEEP'
	if (Status~bitand(HWMCA_STATUS_IMAGE_NOT_OPERATING~d2c(2))~c2d > 0)	then Text = Text 'IMAGE NOT OPERATING'
	if (Status~bitand(HWMCA_STATUS_IMAGE_NOT_ACTIVATED~d2c(2))~c2d > 0)	then Text = Text 'IMAGE NOT ACTIVATED'
	if (Status~bitand(HWMCA_STATUS_IMAGE_NOT_CAPABLE~d2c(2))~c2d > 0)		then Text = Text 'IMAGE NOT CAPABLE'
	if (Status~bitand(HWMCA_STATUS_UNKNOWN~d2c(2))~c2d > 0)					then Text = Text 'UNKNOWN'

	if Text = '' then	raise syntax 93.914 array ( 'Status', HWMCA_STATUS_OPERATING', ',
		                                            		     HWMCA_STATUS_NOT_OPERATING', ',
		                                                  	  HWMCA_STATUS_NO_POWER', ',
		                                                  	  HWMCA_STATUS_NOT_ACTIVATED', ',
		                                                  	  HWMCA_STATUS_EXCEPTIONS', ',
		                                                  	  HWMCA_STATUS_STATUS_CHECK', ',
		                                                  	  HWMCA_STATUS_SERVICE', ',
		                                                  	  HWMCA_STATUS_LINKNOTACTIVE', ',
		                                                  	  HWMCA_STATUS_POWERSAVE', ',
		                                                  	  HWMCA_STATUS_SERIOUSALERT', ',
		                                                  	  HWMCA_STATUS_ALERT', ',
		                                                  	  HWMCA_STATUS_ENVALERT', ',
		                                                  	  HWMCA_STATUS_SERVICE_REQ', ',
		                                                  	  HWMCA_STATUS_DEGRADED', ',
		                                                  	  HWMCA_STATUS_STORAGE_EXCEEDED', ',
		                                                  	  HWMCA_STATUS_LOGOFF_TIMEOUT', ',
		                                                  	  HWMCA_STATUS_FORCED_SLEEP', ',
		                                                  	  HWMCA_STATUS_IMAGE_NOT_OPERATING', ',
		                                                  	  HWMCA_STATUS_IMAGE_NOT_ACTIVATED', ',
		                                                  	  HWMCA_STATUS_IMAGE_NOT_CAPABLE', ',
		                                                  	  HWMCA_STATUS_UNKNOWN, argValue)
	return Text~space(1,',')~translate(' ','_')


--
::METHOD TranslateDegradedIndicator

	expose GLB. ,
		HWMCA_NOT_DEGRADED,    
		HWMCA_DEGRADED_MEM,    
		HWMCA_DEGRADED_MBA,    
   	HWMCA_DEGRADED_NODE,   
   	HWMCA_DEGRADED_RING,   
   	HWMCA_DEGRADED_CBU,    
   	HWMCA_DEGRADED_MRU,    
   	HWMCA_DEGRADED_AMBIENT,
   	HWMCA_DEGRADED_MRU_IML

	RC = trace(GLB.TraceOpt)

	use arg argValue

   if arg() \= 1 then raise syntax 93.901 array ( '1' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'Object Type Value' )

	select
		when (argValue = HWMCA_NOT_DEGRADED)		then return 'NOT_DEGRADED'
		when (argValue = HWMCA_DEGRADED_MEM)		then return 'DEGRADED_MEM'
		when (argValue = HWMCA_DEGRADED_MBA)		then return 'DEGRADED_MBA'
		when (argValue = HWMCA_DEGRADED_NODE)		then return 'DEGRADED_NODE'
		when (argValue = HWMCA_DEGRADED_RING)		then return 'DEGRADED_RING'
		when (argValue = HWMCA_DEGRADED_CBU)		then return 'DEGRADED_CBU'
		when (argValue = HWMCA_DEGRADED_MRU)		then return 'DEGRADED_MRU'
		when (argValue = HWMCA_DEGRADED_AMBIENT)	then return 'DEGRADED_AMBIENT'
		when (argValue = HWMCA_DEGRADED_MRU_IML)	then return 'DEGRADED_MRU_IML'
		otherwise
		raise syntax 93.914 array ( 'Object Type', HWMCA_NOT_DEGRADED', ',
  		                                        	 HWMCA_DEGRADED_MEM', ',
		                                        	 HWMCA_DEGRADED_MBA', ',
		                                        	 HWMCA_DEGRADED_NODE', ',
		                                        	 HWMCA_DEGRADED_RING', ',
		                                        	 HWMCA_DEGRADED_CBU', ',
		                                        	 HWMCA_DEGRADED_MRU', ',
		                                        	 HWMCA_DEGRADED_AMBIENT', ',
		                                        	 HWMCA_DEGRADED_MRU_IML, argValue)
		end
--
::METHOD TranslateObjectType

	expose GLB. ,
		HWMCA_CPC_GROUP,
		HWMCA_CPC_IMAGE_GROUP,
		HWMCA_CPC_USER_GROUP,
		HWMCA_CPC_IMAGE_USER_GROUP,
		HWMCA_CPC_OBJECT,
		HWMCA_CPC_IMAGE_OBJECT,
		HWMCA_CF_OBJECT,
		HWMCA_ACT_PROFILE_RESET,
		HWMCA_ACT_PROFILE_IMAGE,
		HWMCA_ACT_PROFILE_LOAD,
		HWMCA_CAPACITY_RECORD,
		HWMCA_VM_GROUP,
		HWMCA_VM_OBJECT

	RC = trace(GLB.TraceOpt)

	use arg argValue

   if arg() \= 1 then raise syntax 93.901 array ( '1' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'Object Type Value' )

	select
		when (argValue = HWMCA_CPC_GROUP)				then return 'CPC GROUP'
		when (argValue = HWMCA_CPC_IMAGE_GROUP)		then return 'CPC IMAGE GROUP'
		when (argValue = HWMCA_CPC_USER_GROUP)			then return 'CPC USER GROUP'
		when (argValue = HWMCA_CPC_IMAGE_USER_GROUP)	then return 'CPC IMAGE USER GROUP'
		when (argValue = HWMCA_CPC_OBJECT)				then return 'CPC'
		when (argValue = HWMCA_CPC_IMAGE_OBJECT)		then return 'CPC IMAGE'
		when (argValue = HWMCA_CF_OBJECT)				then return 'CF'
		when (argValue = HWMCA_ACT_PROFILE_RESET)		then return 'RESET PROFILE'
		when (argValue = HWMCA_ACT_PROFILE_IMAGE)		then return 'IMAGE PROFILE'
		when (argValue = HWMCA_ACT_PROFILE_LOAD)		then return 'LOAD PROFILE'
		when (argValue = HWMCA_CAPACITY_RECORD)		then return 'CAPACITY RECORD'
		when (argValue = HWMCA_VM_GROUP)					then return 'VM GROUP'
		when (argValue = HWMCA_VM_OBJECT)				then return 'VM OBJECT'
		otherwise
		raise syntax 93.914 array ( 'Object Type', HWMCA_CPC_GROUP', ',
  		                                        	 HWMCA_CPC_IMAGE_GROUP', ',
		                                        	 HWMCA_CPC_USER_GROUP', ',
		                                        	 HWMCA_CPC_IMAGE_USER_GROUP', ',
		                                        	 HWMCA_CPC_OBJECT', ',
		                                        	 HWMCA_CPC_IMAGE_OBJECT', ',
		                                        	 HWMCA_CF_OBJECT', ',
		                                        	 HWMCA_ACT_PROFILE_RESET', ',
		                                        	 HWMCA_ACT_PROFILE_IMAGE', ',
		                                        	 HWMCA_ACT_PROFILE_LOAD', ',
		                                        	 HWMCA_CAPACITY_RECORD', ',
		                                        	 HWMCA_VM_GROUP', ',
		                                        	 HWMCA_VM_OBJECT, argValue)
		end
--
::METHOD TranslateDataType

	expose GLB. ,
		HWMCA_TYPE_SEQUENCE,
		HWMCA_TYPE_INTEGER,
		HWMCA_TYPE_OCTETSTRING,
		HWMCA_TYPE_NULL,
		HWMCA_TYPE_OBJECTID,
		HWMCA_TYPE_IPADDRESS,
		HWMCA_TYPE_COUNTER,
		HWMCA_TYPE_GAUGE,
		HWMCA_TYPE_TIMETICKS

	RC = trace(GLB.TraceOpt)

	use arg argValue

   if arg() \= 1 then raise syntax 93.901 array ( '1' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'Data Type Value' )

	select
		when (argValue = HWMCA_TYPE_SEQUENCE)		then return 'SEQUENCE'
		when (argValue = HWMCA_TYPE_INTEGER)		then return 'INTEGER'
		when (argValue = HWMCA_TYPE_OCTETSTRING)	then return 'OCTETSTRING'
		when (argValue = HWMCA_TYPE_NULL)			then return 'NULL'
		when (argValue = HWMCA_TYPE_OBJECTID)		then return 'OBJECTID'
		when (argValue = HWMCA_TYPE_IPADDRESS)		then return 'IPADDRESS'
		when (argValue = HWMCA_TYPE_COUNTER)		then return 'COUNTER'
		when (argValue = HWMCA_TYPE_GAUGE)			then return 'GAUGE'
		when (argValue = HWMCA_TYPE_TIMETICKS)		then return 'TIMETICKS'
		otherwise
		raise syntax 93.914 array ( 'Object Type', HWMCA_TYPE_SEQUENCE', ',
		                                        	 HWMCA_TYPE_INTEGER', ',
		                                        	 HWMCA_TYPE_OCTETSTRING', ',
		                                        	 HWMCA_TYPE_NULL', ',
		                                        	 HWMCA_TYPE_OBJECTID', ',
		                                        	 HWMCA_TYPE_IPADDRESS', ',
		                                        	 HWMCA_TYPE_COUNTER', ',
		                                        	 HWMCA_TYPE_GAUGE', ',
		                                        	 HWMCA_TYPE_TIMETICKS, argValue)
		end
--
::METHOD TranslateCommand

	expose GLB. ,
		HWMCA_ACTIVATE_COMMAND,
		HWMCA_DEACTIVATE_COMMAND,
		HWMCA_SEND_OPSYS_COMMAND,
		HWMCA_RESETNORMAL_COMMAND,
		HWMCA_START_COMMAND,
		HWMCA_STOP_COMMAND,
		HWMCA_PSWRESTART_COMMAND,
		HWMCA_INITIALIZE_API,
		HWMCA_TERMINATE_API,
		HWMCA_LOAD_COMMAND,
		HWMCA_HW_MESSAGE_REFRESH_COMMAND,
		HWMCA_RESETCLEAR_COMMAND,
		HWMCA_HW_MESSAGE_DELETE_COMMAND,
		HWMCA_ACTIVATE_CBU_COMMAND,
		HWMCA_UNDO_CBU_COMMAND,
		HWMCA_IMPORT_PROFILE_COMMAND,
		HWMCA_EXPORT_PROFILE_COMMAND,
		HWMCA_RESERVE_COMMAND,
		HWMCA_EXTERNAL_INTERRUPT_COMMAND,
   	HWMCA_SCSI_LOAD_COMMAND,
   	HWMCA_SCSI_DUMP_COMMAND,
   	HWMCA_SHUTDOWN_RESTART_COMMAND,
   	HWMCA_ACTIVATE_OOCOD_COMMAND,
   	HWMCA_UNDO_OOCOD_COMMAND,
   	HWMCA_ADD_CAPACITY_COMMAND,
   	HWMCA_REMOVE_CAPACITY_COMMAND,
		HWMCA_LOAD_FROM_CDROM_COMMAND

	RC = trace(GLB.TraceOpt)

	use arg argValue

   if arg() \= 1 then raise syntax 93.901 array ( '1' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'Object Type Value' )

	select
		when (argValue = HWMCA_ACTIVATE_COMMAND)				then return 'ACTIVATE'
		when (argValue = HWMCA_DEACTIVATE_COMMAND)			then return 'DEACTIVATE'
		when (argValue = HWMCA_SEND_OPSYS_COMMAND)			then return 'SEND OPSYS'
		when (argValue = HWMCA_RESETNORMAL_COMMAND)			then return 'RESET NORMAL'
		when (argValue = HWMCA_START_COMMAND)					then return 'START'
		when (argValue = HWMCA_STOP_COMMAND)					then return 'STOP'
		when (argValue = HWMCA_PSWRESTART_COMMAND)			then return 'PSW RESTART'
		when (argValue = HWMCA_INITIALIZE_API)					then return 'INITIALIZE API'
		when (argValue = HWMCA_TERMINATE_API)					then return 'TERMINATE API'
		when (argValue = HWMCA_LOAD_COMMAND)					then return 'LOAD'
		when (argValue = HWMCA_HW_MESSAGE_REFRESH_COMMAND)	then return 'HW MESSAGE REFRESH'
		when (argValue = HWMCA_RESETCLEAR_COMMAND)			then return 'RESET CLEAR'
		when (argValue = HWMCA_HW_MESSAGE_DELETE_COMMAND)	then return 'HW MESSAGE DELETE'
		when (argValue = HWMCA_ACTIVATE_CBU_COMMAND)			then return 'ACTIVATE CBU'
		when (argValue = HWMCA_UNDO_CBU_COMMAND)				then return 'UNDO CBU'
		when (argValue = HWMCA_IMPORT_PROFILE_COMMAND)		then return 'IMPORT PROFILE'
		when (argValue = HWMCA_RESERVE_COMMAND)				then return 'RESERVE'
		when (argValue = HWMCA_EXTERNAL_INTERRUPT_COMMAND)	then return 'EXTERNAL INTERRUPT'
		when (argValue = HWMCA_SCSI_LOAD_COMMAND)				then return 'SCSI LOAD'
		when (argValue = HWMCA_SCSI_DUMP_COMMAND)				then return 'SCSI DUMP'
		when (argValue = HWMCA_SHUTDOWN_RESTART_COMMAND)	then return 'SHUTDFOWN RESTART'
		when (argValue = HWMCA_ACTIVATE_OOCOD_COMMAND)		then return 'ACTIVATE OOCOD'
		when (argValue = HWMCA_UNDO_OOCOD_COMMAND)			then return 'UNDO OOCOD'
		when (argValue = HWMCA_ADD_CAPACITY_COMMAND)			then return 'ADD CAPACITY'
		when (argValue = HWMCA_REMOVE_CAPACITY_COMMAND)		then return 'REMOVE CAPACITY'
		when (argValue = HWMCA_LOAD_FROM_CDROM_COMMAND)		then return 'LOAD FROM CDROM'
		otherwise
		raise syntax 93.914 array ( 'Object Type', HWMCA_ACTIVATE_COMMAND', ',
																 HWMCA_DEACTIVATE_COMMAND', ',
																 HWMCA_SEND_OPSYS_COMMAND', ',
																 HWMCA_RESETNORMAL_COMMAND', ',
																 HWMCA_START_COMMAND', ',
																 HWMCA_STOP_COMMAND', ',
																 HWMCA_PSWRESTART_COMMAND', ',
																 HWMCA_INITIALIZE_API', ',
																 HWMCA_TERMINATE_API', ',
																 HWMCA_LOAD_COMMAND', ',
																 HWMCA_HW_MESSAGE_REFRESH_COMMAND', ',
																 HWMCA_RESETCLEAR_COMMAND', ',
																 HWMCA_HW_MESSAGE_DELETE_COMMAND', ',
																 HWMCA_ACTIVATE_CBU_COMMAND', ',
																 HWMCA_UNDO_CBU_COMMAND', ',
																 HWMCA_IMPORT_PROFILE_COMMAND,
																 HWMCA_RESERVE_COMMAND', ',
																 HWMCA_EXTERNAL_INTERRUPT_COMMAND', ',
																 HWMCA_SCSI_LOAD_COMMAND', ',
																 HWMCA_SCSI_DUMP_COMMAND', ',
																 HWMCA_SHUTDOWN_RESTART_COMMAND', ',
																 HWMCA_ACTIVATE_OOCOD_COMMAND', ',
																 HWMCA_UNDO_OOCOD_COMMAND', ',
																 HWMCA_ADD_CAPACITY_COMMAND', ',
																 HWMCA_REMOVE_CAPACITY_COMMAND', ',
																 HWMCA_LOAD_FROM_CDROM_COMMAND', ',,
		                                           argValue)
		end
