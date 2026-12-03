Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6004.1796267662652939267
 for <yocto@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 19:14:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@intel.com header.s=Intel header.b=R1Pp1n3C;
 spf=pass (domain: intel.com, ip: 198.175.65.15, mailfrom: chee.yang.lee@intel.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796267663; x=1827803663;
  h=from:to:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=1O6GtMgqSE7fd9NPUNmyI/FqRcKrXmK9cKpL7NDorIE=;
  b=R1Pp1n3CkkSd7KKBJRwGoP9foy0ItLftdj7iDJpWkQ1KwFQCgnPoJ2SR
   1RRI1xIWUBAU2l93TPIYTPYUH7iLiJtitzWnaydKV3odBT6GV5yGTagcS
   3IKAs7nd+DwsMW6rOMXZy3OiQK1aTypPPqW8Ssik2uglKw1LfllsaLgVU
   OT+nzedD2d+rvKnfYP7O13bnPoY1S9Ox6hdswFSpUKsSg5i0ND+iZ8hGT
   x+vIdHT1DwdD4XnFes73eFOSZaRJ+HygVXG1Vx6KspLdsWVVe2WT+IXyy
   TD0BwJtNwVNv7XU1ufiWEbGzXGkAlrf7cu6vRVwRLYdVBoc9sLGAQKyj1
   A==;
X-CSE-ConnectionGUID: pMr+wQtLR8isxBok9Zb6sQ==
X-CSE-MsgGUID: qBFrCaFeTVaSmTJFFDhzow==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5208759"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5208759"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 19:14:23 -0800
X-CSE-ConnectionGUID: m4fMOxJZQWG1u7FnQiqorA==
X-CSE-MsgGUID: UIVZY+SvTOS0xeZUCdnqAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="14005866"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 19:14:22 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:14:21 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 19:14:21 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.27) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:14:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DuzaBcaCgn4exYxfgvv5JzI1viPSm05eBHoyNPh4BM/leRfGB9LHly8hiqeXu8QQeLTN4Hf1FoavEbVVcG/jdgxJJTDVzhXQVTUYcwP7ZjIwSuTj0eIJo3Ia/tD01/W+i+6TtqoFZvrvcdNqiMm3C7rqyir3iA2gkwTRqvaPrzk6iSKe/0ry8NHbhCer/y6Sp+9UOY/frGT532bkxB57p4IUbWrNe6KRcMkFTmQfiE4jTK5gERfY9RWCSvzXqpeLlbjLRuv8iyS2KT5u8LWSyqYTUGFYo2qsAziLeP4L5i6ZxKeYSXn3w61j6iWo58UPkP8Da0LDPJ6m8u/ipHFOtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1O6GtMgqSE7fd9NPUNmyI/FqRcKrXmK9cKpL7NDorIE=;
 b=eLcCQJkUk9P5IZtJ3pebv4z0LLm8kNGA0wcGcIZNrB2jUf15rNkOmg/cgs9jAcs007bK45K0KDk1H3LHS7kgEW1e44vVlyBnrS13J4KVbIfshiGDCB58Gslihyj4TuMaffzZDnN3/2CNDHvq+WCMWP2wTwpbwPHOyuse6aTcZ1tKg237Z+TPLmncIEWeZ5eySNGmmg04kuIDO6VRs/4e0558vg00QRONjM0vumQ0pkQ9Bvx0QqEcMhxV65WCt2BCY1ZyQc8WL6SbLg6970pPXyyub7NgTJczcxGRlg7I4Hhby9XcslFSTlaPomHe7HbmVMeiI0sKkHHyz/8Uo6W3kA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CY5PR11MB6511.namprd11.prod.outlook.com (2603:10b6:930:41::7)
 by DM3PPF027BB0053.namprd11.prod.outlook.com (2603:10b6:f:fc00::f05) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Thu, 3 Dec
 2026 03:14:17 +0000
Received: from CY5PR11MB6511.namprd11.prod.outlook.com
 ([fe80::912d:f62b:ba81:9ec8]) by CY5PR11MB6511.namprd11.prod.outlook.com
 ([fe80::912d:f62b:ba81:9ec8%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:14:17 +0000
From: "Lee, Chee Yang" <chee.yang.lee@intel.com>
To: "yocto-announce@lists.yoctoproject.org"
	<yocto-announce@lists.yoctoproject.org>, Yocto-mailing-list
	<yocto@lists.yoctoproject.org>
Subject: [ANNOUNCEMENT] Yocto Project 6.0.5 (wrynose-6.0.5) is Released
Thread-Topic: [ANNOUNCEMENT] Yocto Project 6.0.5 (wrynose-6.0.5) is Released
Thread-Index: AQHdgs8xdPGHU0A68U6Cl9PhBPhLBg==
Date: Thu, 3 Dec 2026 03:14:16 +0000
Message-ID: <DS0PR11MB6518406C855800890B72E4D2B94B2@DS0PR11MB6518.namprd11.prod.outlook.com>
Accept-Language: en-SG, en-US
Content-Language: en-SG
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY5PR11MB6511:EE_|DM3PPF027BB0053:EE_
x-ms-office365-filtering-correlation-id: 2141af4e-2216-4e7d-af31-08df50eb83e7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|1800799024|10070799003|23010399003|56012099006|38070700021|10067099003|261102123227099003|260925021311599003|260925022911599003|260925021911599003|11063799006|261021123027099003|261021130227099003|261009223027099003|261022115727099003|261022075727099003|261022113327099003|261022105027099003|261009221227099003|261026135527099003|261021121427099003|261021135927099003|261021133027099003|261028144727099003|261026140227099003|261026130827099003|261026121527099003|6133799003|18002099003|3023799007;
x-microsoft-antispam-message-info: IPiZgU+5AeC15qZDudKGmtIukcCznhhCAGdpIAo/y8bElUkZtArEKqTNLtcINMYX2Wvh9OAIUrTMROaBMzWDI0Yt7MpTWrz22vKyDj7IvpMG3vZ95pRnqgBnpVvOBE9lMUw3UgzPeUKG1/N1ur+FSwoK1/DdZ3hJLFEsIbjbOOVEFG+7fMAxnM+mH0yfX2/qZ7fzKSrZZmi2hWU6DDh/bNMVxYacWD0fP4Wzto+mw/f17l7R0Pv1cYKt+LMjgbtzK15l4Q+pHGBD9YwGNto4C8PZlIuWksa7KPHfUQCQGvc27eHoAoRjA4Yj1zGWqSYvs5VCifSLh8wQifjUX0RzklcC/WDZIAVFZd8bh/I8XsSC5AE+92hlHUnRiOb3Wb93LaDo+PWaRtXI6t4FRdHgcA8+I1mRCfdBZd7rT/TB3JCZOlwLeHDMTIX72Obds4ns/mwGiZRquxcDLRVn+rdNTqSSYfAXu2KUx0CWTY/Dxeito/RPDKCbZzeaIIywoQtmBKnppHu5vkkZGEaygtG+bAu6pnSc5RTl6+bRUhgJDjALgkEmQM1wgjkDXBq4pZGyC9uKySMEb4v42DJ3A0tsT+5ypEeLurluwmD7noOjh7YdFqAJ0qN+WDb++Or3ZfumTh4EHIvuWylPEIN88mU/9P4EDHwODeeAE2M2WQTEpcM=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR11MB6511.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(10070799003)(23010399003)(56012099006)(38070700021)(10067099003)(261102123227099003)(260925021311599003)(260925022911599003)(260925021911599003)(11063799006)(261021123027099003)(261021130227099003)(261009223027099003)(261022115727099003)(261022075727099003)(261022113327099003)(261022105027099003)(261009221227099003)(261026135527099003)(261021121427099003)(261021135927099003)(261021133027099003)(261028144727099003)(261026140227099003)(261026130827099003)(261026121527099003)(6133799003)(18002099003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?Y29UTis1SnZrcEd3VGF3NHQ4MXJFRndSb1FyYmFvODNKRTczT2VQczZ2?=
 =?iso-2022-jp?B?dHZMcWdxQjg4b1hkNXhFTStkb0VUTTVTYVcxbDkwYUMvQi94YmVOdGpp?=
 =?iso-2022-jp?B?UFM0eTE4Y0RLdFdpeWl6cEp0N3FhQ2FuTUVocTk2VWJ1NzNFNVJXdFVH?=
 =?iso-2022-jp?B?dkJ2N0F6bjhid2NMRUxkWGp3bTFNQnNWcG1rTGI2WlRKZ2ZqanppbFJw?=
 =?iso-2022-jp?B?bTJGcXFibWNpN1k0RHZXK1lLRzRPZUJza3FnN0xLZmdsL1ZNZHRiNVBC?=
 =?iso-2022-jp?B?SE9QbE9TWUtUQTVYMVRFSDc4b2UxMHlNank3QWhMeGNrUmhFN2ZBYmgw?=
 =?iso-2022-jp?B?TjcyWWNqWWhnWHZnOHJzS2NCRlJST3FVRUErdTdINkxLeXliQkZsd1dI?=
 =?iso-2022-jp?B?QnR1cjNjNWg0eG9VUDYwd0xNZUFHNUs3VnRtWHM2Q0V3RHVKYzR4T0Nj?=
 =?iso-2022-jp?B?Tm9LS0hrWitDMk5HM1FnVk8rWnpiOS9YOTdMMXJNUmIxRVpubkdJY3RN?=
 =?iso-2022-jp?B?YWlvL2dtNDIrQ21iUlBVcmtlRHVGUUFKVzMvQXRvaGY1cW0xWEFwVE8x?=
 =?iso-2022-jp?B?Z3BlZzdIdHJ2VWxFc3NYc04yM3FHME1GRWdPTFJhTkxXV2dxU0dzNS9P?=
 =?iso-2022-jp?B?M1V4NnpKNTNEMi9hNTlDK2lqMW94Z0t2bEZVdFIyRTFqVTRJQlFFTTZ5?=
 =?iso-2022-jp?B?Tm1GM1RmQWU3eGY0WFRabGFOU1VGSjVOSjV0VHdsQVoyYkl5NnVjWThY?=
 =?iso-2022-jp?B?ZjRDRjBORGZWTzRPOW9SRTU0MVh1SXo4cUFNM1A2TzkwS2FkZ0ZIRmVs?=
 =?iso-2022-jp?B?M0k0SDh4QmZ4U2NaTm1iL2J6RTFpclphdDhRRWV2OTI2eVlRVVh2Qzd6?=
 =?iso-2022-jp?B?YnBobGQ4WXBsc2hVR25jMXgyeDByYmZPUFVUUjhTRGM1SWZHU1NEVVlp?=
 =?iso-2022-jp?B?Ris4R3JJSVdOcGtiMFpGTnlNdnZZcE9vWU8xOEpXc0hxSFQ3UWtkNkdm?=
 =?iso-2022-jp?B?R2FEOWJwSUJyUko2OG9sajFGR0M2cG02bWxwc3plckFGekFKRWgyNWpC?=
 =?iso-2022-jp?B?N0xLWUFDcy8xd29zUTlkOXBJU3BKUmF5c3VOZjZpK0J6OFdLZ1hQLzRt?=
 =?iso-2022-jp?B?TmRhNC9hMHhhaXFDS2dGLzdBM0RBZzNPbzlNSEYwK0o1Kzgrc3BSUCtW?=
 =?iso-2022-jp?B?VUJmRnJ1R3VjT1d0c1lzUkxkT2wzem5ZcTlNUi9RYjcwZTI5OGY1L2Zw?=
 =?iso-2022-jp?B?SlFDZGRtZFVNbmFvVEthSElKZUsxaWlBb3VBaUI0TDdPSDRVbzU3UXJZ?=
 =?iso-2022-jp?B?MnNpdzgwNmw2Z0FPTWhPVXlXR3JpZDNqd0tJdlk5alFjWVhZZll3WHVo?=
 =?iso-2022-jp?B?cEg2SXRIaHNISGtnY0tDcVMrejdhamdzUTRhcTlEYU51dkJrbW1DOC9l?=
 =?iso-2022-jp?B?alNXVTR1b3FiNTdZRTA3MElLNXZ5WUcyRmJPbk1BZWlkcWJKOFowTThl?=
 =?iso-2022-jp?B?Vnlob1ZoUkJuQ1hmMFVGRjhOcVg0VE41MzNoWWVPQWVOK2FRNG5sSExo?=
 =?iso-2022-jp?B?TXFjL0JLSVRlNWRYR211a29CTmRSMWcwb3pkMWwwNXRXTXpsQTlEbjRM?=
 =?iso-2022-jp?B?bStZMkdsd08xdjE2UkNHMjJiK0lxaS9EUGt2LytQdHRDaU4wMFoxbi82?=
 =?iso-2022-jp?B?Q3ZWMVBRL0F1MVRKalIxUjdSdnp6NVEzU1U5cGZGcXpCNHhEYmQvUm9s?=
 =?iso-2022-jp?B?RWhQa09mdEl6TksxaEUzVko4L2QxSzhtZWJ5YkF2aFc4em9XcXllK2VQ?=
 =?iso-2022-jp?B?MmYvT0dQa1BJSElSMHptZzZybzcyYVNKNERBcXd2OWR1cVJja2hrdUhJ?=
 =?iso-2022-jp?B?ZXBWWld0N0YyTE0wRVFXc1plbDY3dXBBeGtNREpVK29SamVucWs5S1BF?=
 =?iso-2022-jp?B?WmFyTjVEMXcrdUJob3JFWWNOdk13S3RUTWZpRzZlTWRzWk5BK1VFb0dv?=
 =?iso-2022-jp?B?ODRuaERNUWpFVzRIcEZmVmNxWElXSkV5NmhKUEduNnV3SVhaTm5ncVZ5?=
 =?iso-2022-jp?B?NEVvcUJnZldJU1pGdEQ1M2JYd1Ewbi9qd0p3bm51RHhrcHEwQ1UxeGJt?=
 =?iso-2022-jp?B?MkpyUmM3WjU0NGVJaTlxQWExRWJ6N1BGYlBlck8yRlpQcm9IcC9ESTNU?=
 =?iso-2022-jp?B?Rk5kZWpWQ1RtVEJ1azlDdGFjR1hXeVY3cS9xM3RwZWkyYkpUQVgxMHFq?=
 =?iso-2022-jp?B?bmpUUXRvN25vakQwYVBSbmpFdEhpemcvVGhpK090V3l1NnRlb3poc1Ji?=
 =?iso-2022-jp?B?QUdpRTgzYjkwbnovRzV6ZXJQdkp5YUMwZXZkcXZISHpMY0NTZzdUaDhQ?=
 =?iso-2022-jp?B?TUorK2ZUczZWMzNqOGJ1MFhoV3FJdUxqWVhWc3E3YUNMU2FzQ0YwdE1y?=
 =?iso-2022-jp?B?ajNsYzhyNXJ4UU1WMDNadEdqb0RDL2VmWm1JMzVzQlU2dEZ4UnFsVE80?=
 =?iso-2022-jp?B?VnN1eXVSRWpyQ1ROTGdFcTFDSGlFRGxjMzdiQTl6bzhNcmdMRk1TeGMx?=
 =?iso-2022-jp?B?Vi9pRHUvOEQ3am5PSzZ4SzhUMlFnOFRnaWJ1NA==?=
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Db1ee8FGkH6st0tKMoTYsqvUzWmQfAVKkoIukEjGsy5j+s1oe00l989M8F2FJHquMJPyN6ZPnQP1rnRq6WipUwKF/hCyNIPLU2C7OErkbFRUAGcxs7wHjd4MCfX242jCR/Lp7vjmvp5/fD53UuUJW9kk5F2aQ2zT/E67z+2BhVVx0XS2jFiPPNgEEg4EHk0Zws8i4ODxDJ96yNKLaNO3BIBvkKj3NTJH2XaP9oEj+iF8chnwQTjua/xg/oPwj06HNnfq1PZR4xziTSTFeb+N9c7OZadMQg8+u5dcUhSB6ihHzBF+ZJPSB+TwE17rgnKXCJqKnH8EyB5NVK3B+UY/dg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6511.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2141af4e-2216-4e7d-af31-08df50eb83e7
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 03:14:17.0328
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: h4o7WaKXEnfTpze849AsMPqgkHlWomg+fg01T9FV8Oul7XKtVmDz+SxToqUixMhjMrzCB9Q4/tmTl82IhVUeCw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF027BB0053
Return-Path: chee.yang.lee@intel.com
X-OriginatorOrg: intel.com
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Thu, 03 Dec 2026 03:14:40 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66818

Hi=0A=
=0A=
We are pleased to announce the Yocto Project 6.0.5 Release is now available=
 for download.=0A=
=0A=
https://downloads.yoctoproject.org/releases/yocto/yocto-6.0.5/=0A=
https://mirrors.edge.kernel.org/yocto/yocto/yocto-6.0.5/=0A=
=0A=
A gpg signed version of these release notes is available at:=0A=
=0A=
https://downloads.yoctoproject.org/releases/yocto/yocto-6.0.5/RELEASENOTES=
=0A=
=0A=
Full Test Report:=0A=
=0A=
https://downloads.yoctoproject.org/releases/yocto/yocto-6.0.5/testreport.tx=
t=0A=
=0A=
Thank you for everyone's contributions to this release.=0A=
=0A=
Chee Yang=0A=
chee.yang.lee@intel.com=0A=
Yocto Project Build and Release=0A=
=0A=
=0A=
--------------------------=0A=
yocto-6.0.5 Release Notes=0A=
--------------------------=0A=
=0A=
dropbear added follow-up patches for CVE-2019-6111 now change `scp -r host:=
dir <existing dir>` to errors instead of doing something that could be expl=
oited.=0A=
=0A=
python3-urllib3 patches for CVE-2026-97687 may throw a new warning in a con=
figuration that will be unsupported in futur release. User code will keep w=
orking but change might be needed to avoid the warning.=0A=
=0A=
rsync has been updated to 3.5.1 to fix CVEs for which were too difficult to=
 patch.=0A=
=0A=
--------------------------=0A=
 Repositories/Downloads=0A=
--------------------------=0A=
=0A=
Repository Name: yocto-docs=0A=
Repository Location: https://git.yoctoproject.org/yocto-docs=0A=
Branch: wrynose=0A=
Tag: yocto-6.0.5=0A=
Git Revision: a361ccfc75eb853805e5acd4ab32b439f6d0af06=0A=
Release Artefact: yocto-docs-a361ccfc75eb853805e5acd4ab32b439f6d0af06=0A=
sha: b2eba6096fc161a3d3c949c83c5401770a9917ccc440504dea6cfe3428c45562=0A=
Download Locations:=0A=
https://downloads.yoctoproject.org/releases/yocto/yocto-6.0.5/yocto-docs-a3=
61ccfc75eb853805e5acd4ab32b439f6d0af06.tar.bz2=0A=
https://mirrors.edge.kernel.org/yocto/yocto/yocto-6.0.5/yocto-docs-a361ccfc=
75eb853805e5acd4ab32b439f6d0af06.tar.bz2=0A=
=0A=
Repository Name: openembedded-core=0A=
Repository Location: https://git.openembedded.org/openembedded-core=0A=
Branch: wrynose=0A=
Tag: yocto-6.0.5=0A=
Git Revision: 16a03ed6c2db2fa1d7edac4f288a74958a00eb9f=0A=
Release Artefact: oecore-16a03ed6c2db2fa1d7edac4f288a74958a00eb9f=0A=
sha: da6ec2519f24a9569542e53683d8ef8ea322d397b307828fd95d6cbff395b738=0A=
Download Locations:=0A=
https://downloads.yoctoproject.org/releases/yocto/yocto-6.0.5/oecore-16a03e=
d6c2db2fa1d7edac4f288a74958a00eb9f.tar.bz2=0A=
https://mirrors.edge.kernel.org/yocto/yocto/yocto-6.0.5/oecore-16a03ed6c2db=
2fa1d7edac4f288a74958a00eb9f.tar.bz2=0A=
=0A=
Repository Name: meta-yocto=0A=
Repository Location: https://git.yoctoproject.org/meta-yocto=0A=
Branch: wrynose=0A=
Tag: yocto-6.0.5=0A=
Git Revision: e941c69844c28fc40c4f149251f7281207525abe=0A=
Release Artefact: meta-yocto-e941c69844c28fc40c4f149251f7281207525abe=0A=
sha: 25d91edab30fbb62adf4d12fc53fdd5752821cebd0d59495f29c3080463bf29b=0A=
Download Locations:=0A=
https://downloads.yoctoproject.org/releases/yocto/yocto-6.0.5/meta-yocto-e9=
41c69844c28fc40c4f149251f7281207525abe.tar.bz2=0A=
https://mirrors.edge.kernel.org/yocto/yocto/yocto-6.0.5/meta-yocto-e941c698=
44c28fc40c4f149251f7281207525abe.tar.bz2=0A=
=0A=
Repository Name: bitbake=0A=
Repository Location: https://git.openembedded.org/bitbake=0A=
Branch: 2.18=0A=
Tag: yocto-6.0.5=0A=
Git Revision: 6e260eb6ab1631607ea414d9ff8ede1155faa5d9=0A=
Release Artefact: bitbake-6e260eb6ab1631607ea414d9ff8ede1155faa5d9=0A=
sha: 68487a19ca53f4ddca6d84380301ebce19ffc14d2d1cdb63873329f42893f81a=0A=
Download Locations:=0A=
https://downloads.yoctoproject.org/releases/yocto/yocto-6.0.5/bitbake-6e260=
eb6ab1631607ea414d9ff8ede1155faa5d9.tar.bz2=0A=
https://mirrors.edge.kernel.org/yocto/yocto/yocto-6.0.5/bitbake-6e260eb6ab1=
631607ea414d9ff8ede1155faa5d9.tar.bz2=0A=
=0A=
=0A=
---------------=0A=
 Contributors=0A=
---------------=0A=
=0A=
Thanks to the following people who contributed to this release:=0A=
=0A=
Adarsh Jagadish Kamini=0A=
Adrian Freihofer=0A=
Alexander Kanavin=0A=
Ankur Tyagi=0A=
Antonin Godard=0A=
Ashishkumar Parmar=0A=
Babanpreet Singh=0A=
Benjamin Robin=0A=
Bhavesh R Maheshwari=0A=
Bruce Ashfield=0A=
Daniel Turull=0A=
Darsh Kelaiya=0A=
Deepak Rathore=0A=
Deepesh Varatharajan=0A=
Frieder Schrempf=0A=
Ghanshyam Banait=0A=
Harish Sadineni=0A=
Hemanth Kumar M D=0A=
Hetvi Thakar=0A=
Jaipaul Cheernam=0A=
Jakub Szczudlo (Nokia)=0A=
Jeroen Hofstee=0A=
Jinwang Li=0A=
KAZUYOSHI AKIYAMA (=1B$B=3D);3=1B(B =1B$BOB7D=1B(B)=0A=
Kris Gavvala=0A=
Lee Chee Yang=0A=
Lucas Stach=0A=
Paul Barker=0A=
Peter Kjellerstedt=0A=
Peter Marko=0A=
Peter Tatrai=0A=
Richard Purdie=0A=
Robert P. J. Day=0A=
Roopa Kalmath=0A=
Ross Burton=0A=
Sergio Prado=0A=
Shantanu Majumdar=0A=
Shuai Zhang=0A=
Theo Gaige (Schneider Electric)=0A=
Tim Orling=0A=
Trevor Woerner=0A=
Vijay Anusuri=0A=
Yoann Congal=0A=
Yogita Urade=0A=
=0A=
---------------=0A=
 Known Issues=0A=
---------------=0A=
N/A=0A=
=0A=
=0A=
---------------=0A=
Security Fixes=0A=
---------------=0A=
=0A=
alsa-lib: Fix CVE-2026-90781=0A=
bind: Fix CVE-2026-19033 CVE-2026-19630 CVE-2026-19662 CVE-2026-19666 CVE-2=
026-19667 CVE-2026-19668 CVE-2026-19941 CVE-2026-75029 CVE-2026-76163 CVE-2=
026-77119 CVE-2026-77692 CVE-2026-78301 CVE-2026-80274 CVE-2026-81563 CVE-2=
026-81736 CVE-2026-94300 CVE-2026-96888 CVE-2026-97313=0A=
bluez5: fix CVE-2026-19774=0A=
boost: patch CVE-2023-34399=0A=
curl: Fix CVE-2026-18924 CVE-2026-80230 CVE-2026-82208 CVE-2026-86409 CVE-2=
026-87864 CVE-2026-92388 CVE-2026-92389=0A=
curl: Ignore CVE-2026-19931 if krb5 negotiate-auth not enabled=0A=
dropbear: Fix CVE-2019-6111 (follow-up fixes)=0A=
dropbear: Fix CVE-2026-35385=0A=
expat: Fix CVE-2026-66046 CVE-2026-76641 CVE-2026-76956 CVE-2026-76957 CVE-=
2026-77214 CVE-2026-93990 CVE-2026-102633=0A=
ffmpeg: Fix CVE-2026-66036 CVE-2026-66041=0A=
gcc: Fix CVE-2026-102010=0A=
glib-2.0: Fix CVE-2026-16118=0A=
glibc: Ignore CVE-2011-0536 CVE-2025-0577=0A=
glibc: Fix CVE-2026-86805 CVE-2026-95818=0A=
gnupg: Fix CVE-2026-105712=0A=
gnutls: Fix CVE-2026-5260 CVE-2026-42012 CVE-2026-42013 CVE-2026-42014 CVE-=
2026-42015=0A=
gnutls: Ignore CVE-2023-0361=0A=
go: Fix CVE-2026-56857 CVE-2026-56866 CVE-2026-78659 CVE-2026-78660 CVE-202=
6-78663 CVE-2026-78667 CVE-2026-78669 CVE-2026-94439 CVE-2026-94440 CVE-202=
6-94444 CVE-2026-94447 CVE-2026-94448 CVE-2026-97030 CVE-2026-97031 CVE-202=
6-97032 CVE-2026-111943=0A=
graphene: Ignore CVE-2026-81281=0A=
libarchive: Fix CVE-2026-15028=0A=
libarchive: Ignore CVE-2026-4424=0A=
libgcrypt: Fix CVE-2026-41989 CVE-2026-41990=0A=
libpcre2: Fix CVE-2026-86145 CVE-2026-89156 CVE-2026-89157 CVE-2026-89158 C=
VE-2026-89160 CVE-2026-89161 CVE-2026-89162 CVE-2026-103111=0A=
libpng: Fix CVE-2026-33416 CVE-2026-34757 CVE-2026-46675=0A=
libsolv: Fix CVE-2026-48863=0A=
nasm: Fix CVE-2026-6067 CVE-2026-6068=0A=
nfs-utils: Ignore CVE-2025-12801=0A=
openssh: Fix CVE-2026-73281 CVE-2026-73282 CVE-2026-73283 CVE-2026-123158 =
=0A=
openssh: Ignore CVE-2026-55654 CVE-2026-55655=0A=
openssl: Ignore CVE-2015-3216=0A=
openssl: Fix CVE-2026-35189 CVE-2026-35191 CVE-2026-42772 CVE-2026-54872 CV=
E-2026-54873 CVE-2026-54875 CVE-2026-72897 CVE-2026-75804 CVE-2026-75805 CV=
E-2026-75806 CVE-2026-77696 CVE-2026-84782 CVE-2026-84784=0A=
ovmf: Ignore CVE-2017-5731 CVE-2019-14584=0A=
perl: Fix CVE-2026-8376 CVE-2026-13221 CVE-2026-42496 CVE-2026-57432 CVE-20=
26-57433=0A=
popt: Fix CVE-2026-18739 CVE-2026-18743=0A=
ppp: Ignore CVE-2020-15704=0A=
pulseaudio: Ignore CVE-2020-15710 CVE-2020-16123=0A=
python3-cryptography: fix CVE-2026-69247=0A=
python3-urllib3: Fix CVE-2026-44432 CVE-2026-97687 CVE-2026-97688 CVE-2026-=
97689=0A=
python3: Fix CVE-2026-114583 CVE-2026-115557=0A=
rsync: Fix CVE-2026-53783 CVE-2026-53784 CVE-2026-53785 CVE-2026-53786 CVE-=
2026-53788 CVE-2026-53789 CVE-2026-53790 CVE-2026-53791 CVE-2026-53792 CVE-=
2026-53793 CVE-2026-53794 CVE-2026-53795 CVE-2026-53796 CVE-2026-53797 CVE-=
2026-53798 CVE-2026-53799 CVE-2026-53800 CVE-2026-53801 CVE-2026-53802 CVE-=
2026-53803 CVE-2026-70452 CVE-2026-70453 CVE-2026-70454 CVE-2026-70455 CVE-=
2026-70456 CVE-2026-70457 CVE-2026-70458 CVE-2026-70459 CVE-2026-70460 CVE-=
2026-70461 CVE-2026-70462 CVE-2026-70463 CVE-2026-70464=0A=
u-boot: fix CVE-2026-29009=0A=
util-linux(-uuid): Fix CVE-2026-76642 CVE-2026-78408 CVE-2026-78410=0A=
vim: Fix CVE-2026-51400 CVE-2026-51401=0A=
wget: Fix CVE-2026-15146=0A=
xserver-xorg: Ignore CVE-2026-55999 CVE-2026-56000=0A=
xz: Fix CVE-2026-34743=0A=
=0A=
---------------=0A=
Fixes=0A=
---------------=0A=
=0A=
bitbake=0A=
-----------=0A=
ast: Make PyLibNode support submodules in BBIMPORTS=0A=
=0A=
oecore=0A=
-----------=0A=
barebox: inherit upstream-stable-release-point=0A=
barebox: upgrade to 2026.04.2=0A=
bind: upgrade to 9.20.30=0A=
bluez5: Abort continuing response on fragmented CT replies=0A=
bluez5: Fix ABORT response being discarded=0A=
bluez5: Fix error handling for AVDTP_OPEN cmd=0A=
bluez5: Fix GET_CONFIGURATION cmd=0A=
bluez5: Fix u128_to_string skipping data[4]=0A=
bluez5: Return correct error when SEP is inuse=0A=
build-appliance-image: Update to wrynose head revisions=0A=
ca-certificates: Disable compromised CA certificates=0A=
devtool: standard: fix update-recipe/finish --initial-rev override=0A=
glib-2.0: upgrade to 2.88.4=0A=
glibc: stable 2.43 branch updates to 562cd7badd=0A=
go: upgrade to 1.26.10=0A=
groff: build less in groff-native=0A=
gstreamer1.0-plugins-bad: use gtk+3 dependency name=0A=
gstreamer: skip test_queue:test_leaky_downstream test as it's flakey=0A=
kernel-fit-image: add FIT_LOADABLE_* variables to do_compile vardeps=0A=
kernel-fit-image: reference the boot script as "script"=0A=
libaio: update SRC_URI=0A=
libgcrypt: upgrade to 1.12.4=0A=
libpcre2: update to release branch hash c084f99ae0=0A=
libpng: upgrade to 1.6.59=0A=
linux-yocto/6.18: aufs: refresh to upstream aufs6.18=0A=
linux-yocto/6.18: update to v6.18.59=0A=
lttng-modules: upgrade to 2.14.7=0A=
lttng-tools: upgrade to 2.14.3=0A=
lttng-ust: upgrade to 2.14.3=0A=
oeqa/selftest/devtool: cover update-recipe --initial-rev=0A=
openssl: upgrade to 3.5.9=0A=
package: no longer modify paths in save_debugsources_info()=0A=
perl-cross: add patches for perl-5.42.3=0A=
perl: upgrade to 5.42.3=0A=
piglit: fix build with Python 3.14.9=0A=
populate_sdk_ext: Fix locale error handling in SDK=0A=
pseudo: upgrade to 1.9.12+git=0A=
python3-certifi: upgrade to 2026.10.19=0A=
python3-click: depend on python3-shell for shlex=0A=
python3-pip: patch the vendored python3-certifi=0A=
python3-pyelftools: add missing runtime dependencies=0A=
python3: skip test.test_readline.TestHistoryManipulation on musl=0A=
python3: upgrade to 3.14.10=0A=
qemuriscv.inc: default to fw_dynamic.elf as QEMU BIOS=0A=
recipe_sanity: Drop rename overwrite detection=0A=
rsync: upgrade to 3.5.1=0A=
scripts/install-buildtools: Update to 6.0.4=0A=
spdx30_tasks: Fix duplicated revision in Git PURLs=0A=
spdx_common: In get_patched_src() ensure kernel dir name to be ${BP}=0A=
spdx_common: modify UNPACKDIR instead of WORKDIR in get_patched_src()=0A=
spdx_common: simplify get_patched_src() implementation=0A=
systemd: add iproute2-devlink runtime dependency to udev=0A=
systemd: fix mDNS hostname changes=0A=
tzcode/tzdata: fix upstream version check=0A=
tzdata/tzcode-native: upgrade to 2026e=0A=
util-linux(-uuid): upgrade to 2.41.6=0A=
weston: fix VNC backend build with aml 1.0=0A=
xz: upgrade to 5.8.4=0A=
=0A=
meta-yocto=0A=
-----------=0A=
Fix LICENSE file and licensing=0A=
poky.conf: Bump version for 6.0.5 release=0A=
yocto-bsps: update to v6.18.59=0A=
=0A=
yocto-docs=0A=
-----------=0A=
AGENTS.md: add file=0A=
AGENTS.md: tell the agent about conventions and standards=0A=
contributor-guide: Adopt new AI-Assisted Contribution Policy=0A=
dev-manual/devtool: fix non-patch local file handling docs=0A=
dev-manual: correct directory name for oe-core wic files=0A=
docs-wide: convert diagrams that use Nimbus Roman to use Nimbus Sans=0A=
migration-guide: add release notes for 5.0.21 6.0.4=0A=
ref-manual/release-process.rst: add textual legend=0A=
ref-manual/svg/releases.svg: update diagram=0A=
ref-manual: drop "partition" as a wic kickstart command=0A=
standards.md: recommend Nimbus Sans instead of Nimbus Roman=0A=
standards.md: update our admonitions encouraged usage=0A=
theme_overrides.css: rework admonition colors=0A=
=0A=
