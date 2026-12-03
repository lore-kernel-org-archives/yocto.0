Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4742.1796263125337553762
 for <yocto@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 17:58:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@intel.com header.s=Intel header.b=fGDSfdsb;
 spf=pass (domain: intel.com, ip: 198.175.65.19, mailfrom: chee.yang.lee@intel.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796263125; x=1827799125;
  h=from:to:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=x75ekfIv3B6YnjwQJW4TKfISjlwfH0WPVynNwO6MJ0o=;
  b=fGDSfdsbhNIfnU3uXZum3TMzFTj+lohYKbGaGf0Euw7atUcKbiO7V8uK
   fPA9JkMQuyKxtUAx0TPtKTi+92oEPCBV2aE+B9DZMvStjW8PojOe5AAAx
   lEv1szr6uhvbj0IRuIYUL8SW7t0AN4jfLL5okSbzhm4Wht+i/cySs89Mk
   i8oGrkuxBml49Gas4taxr4bIbRN02Gu5pNtE5vGMRQSbzRYc6vOi4j8a1
   vv4Esk6RMM9AR5Jwn+eKXSebR4IheGk+rbLUTtT0fQifb18dk7gXF1skX
   AG3f7c/B7dOSLdEohDzSeC3Qm6N9KeYE8NODZS7EYNZkJMUdYjah4Mscn
   A==;
X-CSE-ConnectionGUID: 6ozpe1ieQECpV71qk/GSRg==
X-CSE-MsgGUID: snVQPFjvT86vfOHR8GqBJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5284059"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5284059"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 17:58:45 -0800
X-CSE-ConnectionGUID: l5ivmXugQ5u0zpblCMoSeA==
X-CSE-MsgGUID: E0Sz1+YYSwOfwo43EGD57Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13885638"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 17:58:45 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 17:58:43 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 17:58:43 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.63) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 17:58:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vgHLYMeVGPspJA0GdslhThdz4BAbkpQdjnbkY5kNmMAOCDxxeZBl2ij881G/25ChqdpCyOgFvZ+81gYxBMTQyNxs56NdCJIPhz/W3Jz20/fksnDvxGDz9EU9JkGOifPYRTQb3UxfZ52oCWPfy8XE5zK821DCWOVELcd6Vk1J1R29sG3ZFeU3bbBwwg4MBP4XlNf6YyJgY7Xhz5I8SDPykLTIfjhKPypMmBAohD6y7AoGef7Ki93Ym3n5YSYXaDvhjv4vhWiqFg0yJgWaD7JP/2gRlayrapsOEQ6Onr66t/A9lmPNbQaMg2wz/jF7AWhhhQuKaCZ0jzyr6IQXYZ8ktw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x75ekfIv3B6YnjwQJW4TKfISjlwfH0WPVynNwO6MJ0o=;
 b=OzWFD3MCKIBWaKlEiGE+6D8yY1vCsGVCYQxEQA5LTFFAU8m2RsY0IrewryBXvMkog6N1AUjFqSgyY7IjRgsUExoDLceWMGb6lZ2NDiYyP0u8K3ahu5iJ88yAk45v8CCWMRnE1rnTZP92h+L9ftsMU69lUeuz5NhXMbl4xInd5q39j2BvssQ/wRPANK0dMsIAhrFXyghv4FGK3Tgl6A/l3sL4v4re76IZq4kdTOxjCX2Wy8jbHFw+XsdQI9bFfkLNPq4w9J7hC0owzx8DeQbxMQMIpr+KOHDJtE6ywwMSB7uxOitteSOxNGIw06/13bXoCXPEfKvQ9cJ/Twg2bDeOtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS0PR11MB6518.namprd11.prod.outlook.com (2603:10b6:8:d2::11) by
 CY8PR11MB7169.namprd11.prod.outlook.com (2603:10b6:930:90::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Thu, 3 Dec 2026 01:58:39 +0000
Received: from DS0PR11MB6518.namprd11.prod.outlook.com
 ([fe80::ea21:9eb2:1a65:afa8]) by DS0PR11MB6518.namprd11.prod.outlook.com
 ([fe80::ea21:9eb2:1a65:afa8%7]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 01:58:39 +0000
From: "Lee, Chee Yang" <chee.yang.lee@intel.com>
To: "yocto-announce@lists.yoctoproject.org"
	<yocto-announce@lists.yoctoproject.org>, Yocto-mailing-list
	<yocto@lists.yoctoproject.org>
Subject: [ANNOUNCEMENT] Yocto Project 6.1.1 (blacksail-6.1.1) is Released
Thread-Topic: [ANNOUNCEMENT] Yocto Project 6.1.1 (blacksail-6.1.1) is Released
Thread-Index: AQHdgsc+7+56Ezf8AUuw5bMm6Le5gw==
Date: Thu, 3 Dec 2026 01:58:39 +0000
Message-ID: <DS0PR11MB6518DECCC97584FBD0583C04B94B2@DS0PR11MB6518.namprd11.prod.outlook.com>
Accept-Language: en-SG, en-US
Content-Language: en-SG
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS0PR11MB6518:EE_|CY8PR11MB7169:EE_
x-ms-office365-filtering-correlation-id: d4a495e5-db0d-4c03-46d2-08df50e0f350
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|10070799003|376014|18002099003|38070700021|56012099006|10067099003|261022113327099003|261022105027099003|261021123027099003|261021135927099003|261022115727099003|261021121427099003|261022075727099003|261021133027099003|261021130227099003|261026130827099003|261026135527099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|261009221227099003|11063799006|6133799003|3023799007;
x-microsoft-antispam-message-info: N3MtZGJ/sHUMJgNAyMnn3NP+s85EGAAlA/S1wtS5eKGsnSeJp3J0n18vISV3QIBaFI+KUi18fxdYC2/8auJpOyayrs4x+KXSbfPPCvwezMCVirztZ5L7w8wvIXshsShJy3Sm5/I3IH7ydAYgt9CJFSiaefrby4Vp46YMeXBMa46I1r/gKFMKztDWycsKhcLsg4z3oANQRPm7ONyfzrYfO3u1JzvTx8eVb6TrYb5ORvr0MMN3F5dCvv1BqJVVm2H/PH9FkJQbu8VVE1WBMytxo07jKxtSlJbNHgd9VBPqu7iUNoX5EnezWAXvMlvp9gxVRewn5nRlfYwUAqTnUU0RY11uNGi2Tz7ghaS1OmTcqyfB35HrNE/VfL4sumKfNhcYwI1qmcmU8M8qR/lJw2EeAtOELngI7FsK6guipBJsX+GRJ0ufnc8mu+oO6hCqGi6/PZxgXI/AR24iNgqfe48ExXb68mbwLBcfR7mYOTx1opJ7yr+9bC0AykWxMqhwmty88o+DblHTQJ0xZlQMs/JS4icJU45bfg3+buVEx9xcwuamaVh67GMVhTTrgGx0ta6gBLUmUI62/Dc9l1WmoE0JjZwsVPu++frMFMHNQ6qXHBamQOnuskSaOOFjLYXiCbGccwDJN4ZxKvqIeYbWYeLsrhsE22ZPZK6pMZ6oOSpCt2k=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB6518.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(10070799003)(376014)(18002099003)(38070700021)(56012099006)(10067099003)(261022113327099003)(261022105027099003)(261021123027099003)(261021135927099003)(261022115727099003)(261021121427099003)(261022075727099003)(261021133027099003)(261021130227099003)(261026130827099003)(261026135527099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(261009221227099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?oreIulELwjZtJQ/XM/UoImtetVmZzr5OCrM9PbEhfXmcdDKM/32c/GsVqQ?=
 =?iso-8859-1?Q?duWi9o93X4yuTAOoXNIVwpvJm5TrWPGC4jwkx0LBKmmCwiNB7Iy1ZB25eN?=
 =?iso-8859-1?Q?/VHERd91rEzHNqD7qp8SWyAaNK4rfqR6ckaQdhq2nGn/ncum5M5+LUvpSh?=
 =?iso-8859-1?Q?NODuyDv6NOZBY9/A9rhNfccnECGCKSKzJzy+PB1bj0Gm7SbOZZdiCPVMnA?=
 =?iso-8859-1?Q?CzNgmht+A135sPdO8aY69rEtpHl0xzjoNOwCnQNfn/kGtSCiV/dR0N+zd6?=
 =?iso-8859-1?Q?py5ykGpJGv0Q7ct+rka1WZ6elWStZHHe38Vl/zBFUWu1Nr6Rtzzmkg9K/n?=
 =?iso-8859-1?Q?rSeDIbQ7OJKMl6ovyo5d068qr9TuTRzoxdtHMD1OqPP+CWRmXDOQFGXcwn?=
 =?iso-8859-1?Q?HXDmTt96lAeAe8O76kIWiaZ6kyY0yjRHoStJVTUiK2XdEyILaoUHDTRmLT?=
 =?iso-8859-1?Q?AyiSKcycUM6v+pPaICr0HSh8b6x/wm2o85EA/1HInXLJmf90gwpTbGdkpB?=
 =?iso-8859-1?Q?UYsXssMzpI2xl4RKWo1vLy+PRPwGoWSfl5ti82qXslmJ0QfKiciWHCD7jB?=
 =?iso-8859-1?Q?pMAE+arvhHGEylf1iqYaWnOStp3SBryI66lbVQ32b+iNGmM7+O3lss+YD7?=
 =?iso-8859-1?Q?Lz1y5uC/lfuhhJwXJg9QLVnzAAaqNCkvUsexspn/Oih+tKcVGb4B5fnLeX?=
 =?iso-8859-1?Q?Dp5sNP0NiTYkpNmY61ZPzWMKAGePoJem6LpIA5A83L5L+Q27gUeZe1xsT4?=
 =?iso-8859-1?Q?PF1g6UVIk4yJXFwh8ilvR0kG1e1VFC+XtzXhTwUJaESNhSRANBVB0tBgR+?=
 =?iso-8859-1?Q?/7cXW30uI1hOpvCVtyP/6TZ7YeuAUnXdtU8c+m+nVKb/6qkGKHgMaKa5Z5?=
 =?iso-8859-1?Q?utdYEkDKw2QORkKTsysUxQhg+ulmuMdoiX5Xh020TK1GhFlMmoGxevJSHn?=
 =?iso-8859-1?Q?22CRy1SJmIjWc7nkh9y0inkrS+2CY6Uvwf6rDHWJgz+5oPreeVBVDopE1M?=
 =?iso-8859-1?Q?vjYWL+B0FMIfkaFjkd6KB35rEiioEd/wYMAZYs1Q/RvknlPs3LE396h6XU?=
 =?iso-8859-1?Q?vFZiJtp3CU9LqTjd3dXCaNMDdCHVMacE5TJ218CK/tetQNDvq9UK2/UInr?=
 =?iso-8859-1?Q?cO7t0QPPgg3I1gk/bn1x6O8FIHozuFQp21U9yRtxWkzjkFhNhEfKO/yeX3?=
 =?iso-8859-1?Q?YnQiMuWb1cY6nEHhFQZWykk9tM+0IRouDSXHujUXD0AmFItcYDIwFRoOH5?=
 =?iso-8859-1?Q?0SMrDjNvReezNp3qPQON3EIEr+iTup8n+JNtcMqm0VnlOcC6XsqiokG0yg?=
 =?iso-8859-1?Q?UdwS5VjaGLYRORNX3vi6fN/7CCmm+JP21G+HBimQSYyuLubGQjgtdUr5Lb?=
 =?iso-8859-1?Q?X1L84rb8uXghUHdKf/flBTTnP3bEQALUn5JEQpE9Nps5TIHWzYoT3oywHC?=
 =?iso-8859-1?Q?GLBYz7oTdhiyxGSdYA/x+mVJGs3qbF3o8ZWAosTfLIfvnmh+ASQZ9rfimW?=
 =?iso-8859-1?Q?UEj9foFideI78CcQ85JSCTMqUyrfUNvEJ1vExxTRS2f0eOqUyXjnqP9MSW?=
 =?iso-8859-1?Q?Go3lI/wjr+jqRvafAzPTjIcJyAA/Pm9zARIdnNa5ZKEoeJX9KC/L16b4Be?=
 =?iso-8859-1?Q?Uhb33Z6XW52IfN7Abw/l5neDnt98revfw9UXlK9HRyDFBkfgn/axnaIJUC?=
 =?iso-8859-1?Q?BxGqWBEBeh8Di5BZr2D30tthodAdIbjs6B2ob2xxQFrRpws2N/xGurpmlZ?=
 =?iso-8859-1?Q?VkEzVRhHSmfngbxvxegQJcxrh08IQ/z7yN55WUyic4YqlVDZ/2QdfzPu9E?=
 =?iso-8859-1?Q?T8eeEo95fx2v9kNxrHodzaZ0FtENAYwUKmUTRrWfwljwmsHs2oUFRgnROy?=
 =?iso-8859-1?Q?Z8?=
x-ms-exchange-antispam-messagedata-1: 8R01q1VgDcAoLA==
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: HncRgdQnRUe7QFmlGyeesARuk6vdz84cYlZynCy9xSbj+ErI6HwwVYUpFlemzIR0V3+7KSBd3aY8wzhxyk2nVC4rAvzRE1eoJkx7ex8jbpShByTuSxauR6m6w8Xvt/pxeaKajYRmbS6/fLb21MJQIO5XC/w6FNAe17JzXqhQSoPdZtncQoVeHqXEb+FAHxuYUtqXRJV0xHteKCwciCQEvSsEJkoTRV/xpo9YdogASsdPWFmCOzlfw0h1ycnSVTZjEMc10p3BGuVgWvfcMceM8DYobfQbsfyszm6jl9gJd5YMf2RuM87XMGTWtbDnIaEASXPVwgBaFlTuKEyptd8f0Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB6518.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4a495e5-db0d-4c03-46d2-08df50e0f350
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 01:58:39.4403
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KEY8mCoO+sx19nLtXwI+GUP4m3Rgqf6E8+OOUnbeRVE6+THpeHk0hDil3xsNwdD6apUi1jDlZDEqeS4kOKq+RQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7169
Return-Path: chee.yang.lee@intel.com
X-OriginatorOrg: intel.com
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Thu, 03 Dec 2026 01:58:49 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66817

Hi=0A=
=0A=
We are pleased to announce the Yocto Project 6.1.1 Release is now available=
 for download.=0A=
=0A=
https://downloads.yoctoproject.org/releases/yocto/yocto-6.1.1/=0A=
https://mirrors.kernel.org/yocto/yocto/yocto-6.1.1/=0A=
=0A=
A gpg signed version of these release notes is available at:=0A=
=0A=
https://downloads.yoctoproject.org/releases/yocto/yocto-6.1.1/RELEASENOTES=
=0A=
=0A=
Full Test Report:=0A=
=0A=
https://downloads.yoctoproject.org/releases/yocto/yocto-6.1.1/testreport.tx=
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
yocto-6.1.1 Release Notes=0A=
--------------------------=0A=
=0A=
=0A=
--------------------------=0A=
 Repositories/Downloads=0A=
--------------------------=0A=
=0A=
Repository Name: yocto-docs=0A=
Repository Location: https://git.yoctoproject.org/yocto-docs=0A=
Branch: blacksail=0A=
Tag: yocto-6.1.1=0A=
Git Revision: 28a708ecb3c2ce1669094f9f4c1bdcbc28438bcc=0A=
Release Artefact: yocto-docs-28a708ecb3c2ce1669094f9f4c1bdcbc28438bcc=0A=
sha: 193cdf17390a86e2fa958a30ad7c22b76d7106a1c7c71d0896b0de4ff797903b=0A=
Download Locations:=0A=
https://downloads.yoctoproject.org/releases/yocto/yocto-6.1.1/yocto-docs-28=
a708ecb3c2ce1669094f9f4c1bdcbc28438bcc.tar.bz2=0A=
https://mirrors.edge.kernel.org/yocto/yocto/yocto-6.1.1/yocto-docs-28a708ec=
b3c2ce1669094f9f4c1bdcbc28438bcc.tar.bz2=0A=
=0A=
Repository Name: openembedded-core=0A=
Repository Location: https://git.openembedded.org/openembedded-core=0A=
Branch: blacksail=0A=
Tag: yocto-6.1.1=0A=
Git Revision: 5b458838c126051c884c8cb5225c7265d1483ea6=0A=
Release Artefact: oecore-5b458838c126051c884c8cb5225c7265d1483ea6=0A=
sha: 2a0337e5cf600797a13a0c65fdac60fba13f3ac4079b638505b7e7669033fb3a=0A=
Download Locations:=0A=
https://downloads.yoctoproject.org/releases/yocto/yocto-6.1.1/oecore-5b4588=
38c126051c884c8cb5225c7265d1483ea6.tar.bz2=0A=
https://mirrors.edge.kernel.org/yocto/yocto/yocto-6.1.1/oecore-5b458838c126=
051c884c8cb5225c7265d1483ea6.tar.bz2=0A=
=0A=
Repository Name: meta-yocto=0A=
Repository Location: https://git.yoctoproject.org/meta-yocto=0A=
Branch: blacksail=0A=
Tag: yocto-6.1.1=0A=
Git Revision: c5b4882e75c926e44e141efcdb7e3f75945389ab=0A=
Release Artefact: meta-yocto-c5b4882e75c926e44e141efcdb7e3f75945389ab=0A=
sha: dfdd94054c4163fcdffe1fd039c3a1209ce513321f3be947373d547b4266e591=0A=
Download Locations:=0A=
https://downloads.yoctoproject.org/releases/yocto/yocto-6.1.1/meta-yocto-c5=
b4882e75c926e44e141efcdb7e3f75945389ab.tar.bz2=0A=
https://mirrors.edge.kernel.org/yocto/yocto/yocto-6.1.1/meta-yocto-c5b4882e=
75c926e44e141efcdb7e3f75945389ab.tar.bz2=0A=
=0A=
Repository Name: bitbake=0A=
Repository Location: https://git.openembedded.org/bitbake=0A=
Branch: 2.20=0A=
Tag: yocto-6.1.1=0A=
Git Revision: 7f7ae8cd58993a389adbd130b07ea5de8415d2f9=0A=
Release Artefact: bitbake-7f7ae8cd58993a389adbd130b07ea5de8415d2f9=0A=
sha: d750c26845ced45de63226192302d18d97f27028cefbe1a59b0c62b8088cc531=0A=
Download Locations:=0A=
https://downloads.yoctoproject.org/releases/yocto/yocto-6.1.1/bitbake-7f7ae=
8cd58993a389adbd130b07ea5de8415d2f9.tar.bz2=0A=
https://mirrors.edge.kernel.org/yocto/yocto/yocto-6.1.1/bitbake-7f7ae8cd589=
93a389adbd130b07ea5de8415d2f9.tar.bz2=0A=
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
Ankur Tyagi=0A=
Antonin Godard=0A=
Bhavikkumar Girishbhai Ronvelia=0A=
Bruce Ashfield=0A=
Daniel Turull=0A=
Darsh Kelaiya=0A=
Francesco Valla=0A=
Frieder Schrempf=0A=
Hemanth Kumar M D=0A=
Jaipaul Cheernam=0A=
Jinwang Li=0A=
Jo=E3o Marcos Costa=0A=
Khem Raj=0A=
Kris Gavvala=0A=
Lee Chee Yang=0A=
Luca Boccassi=0A=
Lucas Stach=0A=
Martin Hundeb=F8ll=0A=
Mathieu Dubois-Briand=0A=
Maxin John=0A=
Owen O'Hehir=0A=
Paul Barker=0A=
Peter Kjellerstedt=0A=
Peter Marko=0A=
Pratik Farkase=0A=
Reda Maher=0A=
Ricardo Salveti=0A=
Richard Purdie=0A=
Robert P. J. Day=0A=
Ross Burton=0A=
Roy Cohen=0A=
Shantanu Majumdar=0A=
Sunil Dora=0A=
Theo Gaige (Schneider Electric)=0A=
Trevor Woerner=0A=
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
bind: Fix CVE-2026-19630 CVE-2026-94300 CVE-2026-96888 CVE-2026-97313 =0A=
bison: Fix CVE-2026-56390=0A=
boost: Fix CVE-2023-34399=0A=
cups: Fix CVE-2025-55480 CVE-2026-61702 CVE-2026-87875 CVE-2026-87876 CVE-2=
026-55453 CVE-2026-55467 CVE-2026-105326=0A=
curl: fix CVE-2026-92388 CVE-2026-92389 =0A=
expat: Fix CVE-2026-77214 CVE-2026-102633=0A=
gcc: Fix for CVE-2026-102010=0A=
glibc: Fix CVE-2026-8674 CVE-2026-18374 CVE-2026-86805 CVE-2026-89092 CVE-2=
026-95818 CVE-2026-97399=0A=
go: Fix CVE-2026-56857 CVE-2026-56866 CVE-2026-78659 CVE-2026-78660 CVE-202=
6-78663 CVE-2026-78667 CVE-2026-78669 CVE-2026-94439 CVE-2026-94440 CVE-202=
6-94444 CVE-2026-94447 CVE-2026-94448 CVE-2026-97030 CVE-2026-97031 CVE-202=
6-97032 CVE-2026-111943=0A=
libpng: Fix CVE-2026-46675 =0A=
nasm: Fix CVE-2026-6067=0A=
openssh: Fix CVE-2026-123158 =0A=
popt: Fix CVE-2026-18739 CVE-2026-18743=0A=
python3-mako: Fix CVE-2026-102991=0A=
python3: Fix CVE-2026-114583 CVE-2026-115557=0A=
=0A=
=0A=
---------------=0A=
Fixes=0A=
---------------=0A=
=0A=
bitbake=0A=
-----------=0A=
server/process: Fix lock owner prefix check during shutdown=0A=
=0A=
oecore=0A=
-----------=0A=
=0A=
README: Add blacksail subject-prefix to git-send-email suggestion=0A=
archiver.bbclass: fix format string argument mismatch in fatal message=0A=
b4-config: add send-prefixes for blacksail=0A=
barebox: inherit upstream-stable-release-point=0A=
bind: upgrade to 9.20.30=0A=
bluez5: fix obexd/pbap u128_to_string skipping data[4]=0A=
build-appliance-image: Update to blacksail head revisions=0A=
ca-certificates: Disable compromised CA certificates=0A=
cups: upgrade to 2.4.20=0A=
devtool: ide-sdk: honor XDG_DATA_HOME for the CMake kits=0A=
elfutils: fix handling of DWARF5 compilation units=0A=
erofs-utils: Make reproducible for different BUILD_ARCH=0A=
glibc: stable 2.44 branch updates to 34106fee69=0A=
go: skip internal/cgrouptest when cpu.max is not available=0A=
go: upgrade to 1.27.3=0A=
gstreamer1.0-plugins-bad: use gtk+3 dependency name=0A=
insane: fix unimplemented-ptest error handling=0A=
kea: Upgrade to 3.2.1=0A=
kernel-fit-image: add FIT_LOADABLE_* variables to do_compile vardeps=0A=
lib/oe/recipeutils: honor stable_upgrade for UPSTREAM_CHECK_COMMITS recipes=
=0A=
libfyaml: Detect the need for libatomic at configure time=0A=
libfyaml: Link with libatomic on targets lacking 64-bit atomics=0A=
libical: upgrade to 4.0.7=0A=
libpcre2: Remove testoutput3C file=0A=
libpcre2: upgrade to 10.49=0A=
libpcre2-ptest: add testoutput3C for locale variant=0A=
libpng: upgrade to 1.6.59=0A=
linux-yocto/6.18: aufs: refresh to upstream aufs6.18=0A=
linux-yocto/6.18: update to v6.18.59=0A=
linux-yocto/7.2: aufs: refresh to upstream aufs7.2=0A=
linux-yocto/7.2: update to v7.2.13=0A=
linux-yocto/7.2: yaffs2: backport upstream fixes and restore remount handli=
ng=0A=
lttng-tools: skip kernel cases when kernel tests are disabled=0A=
oe-selftest: devtool: do not add ide-sdk test kits to the user's CMake kits=
=0A=
oe-selftest: devtool: retry lldb batch on handshake timeout=0A=
oe.patch: fix Git note identity in commitIgnored=0A=
oe/reproducible: exclude __CACHED_SOURCE_DATE_EPOCH from task hash=0A=
opensbi: Fix build with clang 23=0A=
opkg: take the default architecture from the target CPU=0A=
opkg: update Upstream-Status for a merged patch=0A=
packagegroup-core-tools-testapps: Ignore gst-examples for rv32=0A=
perlcross: Upgrade 1.6.4 -> 1.6.5=0A=
perlcross: drop redundant LDFLAGS-when-linking-libperl patch=0A=
piglit: Fix build with glibc 2.43+ and clang=0A=
piglit: fix build with Python 3.14.9=0A=
populate_sdk_ext: Fix locale error handling in SDK=0A=
pseudo: Upgrade to 1.9.12+git (e627b0dcb6...)=0A=
python3: Fix build arch reproducibility issues=0A=
python3: ptest: skip flaky test_shutdown_no_wait_max_tasks_gh119592=0A=
python3: skip test.test_readline.TestHistoryManipulation on musl=0A=
python3: upgrade to 3.14.10=0A=
python3-babel: Add python3-zoneinfo to RDEPENDS=0A=
python3-certifi: upgrade to 2026.10.19=0A=
python3-click: depend on python3-shell for shlex=0A=
python3-hypothesis: upgrade to 6.168.3=0A=
python3-mako: upgrade to 1.4.3=0A=
python3-numpy: call libm for ceil/floor/trunc on riscv64=0A=
python3-pip: upgrade to 26.2.2=0A=
python3-pyelftools: add missing runtime dependencies=0A=
python3-pytz: upgrade to 2026.4=0A=
python3-sphinx: Add python3-compile to RDEPENDS=0A=
python3-sphinxcontrib-applehelp: Add missing runtime dependencies=0A=
python3targetconfig: Do not add the current directory to PYTHONPATH=0A=
recipes-support/gnutls: disable slow tests for RISCV64=0A=
rust-common: Use 64-bit time_t libc layouts for riscv32 musl=0A=
scripts/install-buildtools: Update default to 6.1=0A=
spdx_common: fix source inclusion with externalsrc=0A=
sqlite3: Fix host include path leaking in with readline/editline=0A=
sstatesig: write locked-sigs.inc atomically=0A=
strace: skip qual_fault-syscall.test on riscv64=0A=
stress-ng: Inherit pkgconfig=0A=
systemd: add iproute2-devlink runtime dependency to udev=0A=
systemd: create the clock group for udev=0A=
systemd: merge group members from /etc/group and nss-systemd=0A=
tcl, tcl8: set override-specific ptest skips in SKIPPED_TESTS=0A=
tcl, tcl8: skip binary-40.3 on RISC-V=0A=
tcl: skip timing-sensitive clock tests=0A=
tzdata/tzcode-native: upgrade to 2026e=0A=
util-linux: update flock test patch Upstream-Status to Backport=0A=
=0A=
meta-yocto=0A=
-----------=0A=
Fix LICENSE file and licensing=0A=
poky.conf: Bump version for 6.1.1 release=0A=
yocto-bsps: update to v6.18.59=0A=
yocto-bsps: update to v7.2.13=0A=
=0A=
yocto-docs=0A=
-----------=0A=
AGENTS.md: add file=0A=
AGENTS.md: tell the agent about conventions and standards=0A=
contributor-guide: Adopt new AI-Assisted Contribution Policy=0A=
dev-manual/devtool: add diagrams for the ide-sdk workflow and architecture=
=0A=
dev-manual/devtool: convert add/modify/upgrade flow diagrams to Mermaid=0A=
dev-manual/devtool: fix non-patch local file handling docs=0A=
dev-manual/devtool: update devtool ide-sdk section for recent features=0A=
dev-manual: correct directory name for oe-core wic files=0A=
dev-manual: indent a list continuation so the code block ends=0A=
dev-manual: update pre-release recipes section, drop ref to "irssi"=0A=
dev-manual: update recommendations for build system=0A=
docs-wide: convert diagrams that use Nimbus Roman to use Nimbus Sans=0A=
docs-wide: recommend a minimum of 16 CPU cores=0A=
governance: Add start of project history and leadership sections=0A=
migration-guide: add release notes for 5.0.21 6.0.4=0A=
migration-guides/release-notes-6.1.rst: add latest changes=0A=
migration-guides/release-notes-6.1.rst: add recipe upgrades=0A=
migration-guides/release-notes-6.1.rst: update contributors=0A=
migration-guides/release-notes-6.1.rst: add CVE fixes=0A=
ref-manual/faq: Add entry about emails on patch merging=0A=
ref-manual/faq: Add entry about github pull requests=0A=
ref-manual/release-process.rst: add textual legend=0A=
ref-manual/svg/releases.svg: update diagram=0A=
ref-manual: drop "partition" as a wic kickstart command=0A=
release-notes-6.1: update Downloads section=0A=
standards.md: recommend Nimbus Sans instead of Nimbus Roman=0A=
standards.md: update our admonitions encouraged usage=0A=
theme_overrides.css: rework admonition colors=0A=
