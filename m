Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5785.1797369148445185784
 for <yocto@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 13:12:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=ZrGuF/S2;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6809161cbf=priyadarshini.babu@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH0wjr482251
	for <yocto@lists.yoctoproject.org>; Tue, 15 Dec 2026 13:12:28 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PPS06212021; bh=GP5wVBzG77pzSUDRHo0I
	Mts8lPSl6p1PA/RSsLL8Fnc=; b=ZrGuF/S2A6bEw9xG92Sjuoj/AlJuM4e2WG2A
	yJuaxHzLfr2TfgJ2I2z8TXp8OR4HaOvhRIigqzAOsQga9h2flYMs8c9FEOoKu+93
	kL2WyNw17UlVTLiSZJZR8bMXckXOduMZh5cOKfUvtR72z500+S6MKjEAP8vWikBh
	FHB1xYLgaTGvvET77ES4te3orP6RYoiZHwR+Uc6QBxPKzUJjnOLcbFVuNcVvs6F/
	SqbizdhTrTPVXgoHJO6u+6S+y7DBHpYikmct5qbR0LDY5E9i2ynj5ZbgjlvN9vjd
	MkszKbfRHQcXzW6Nr/fm5z9fSV99Ci6qG3T7LLwkcXyXDfftlw==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11020084.outbound.protection.outlook.com [52.101.46.84])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jh2e3vfhs-4
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <yocto@lists.yoctoproject.org>; Tue, 15 Dec 2026 13:12:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JZhmfpQTugyq0USVgGLBWumoai51lquxEFf9gmGxsfmHFWS6ko/J/bSP0iaTE8lXqkXXxJFxni5BvJYvXgaIlMwIi7fiTykYv7nYQiaoDbuKku3u4FIqidy8FL83/3sptRawXBcZz8m8J/T0D9lZEnINOYSw5/k0FpP07czIQoDsdFbTu86/YidOgqjQMbyy0w20gyVQqCuBCt6tu8IRuvp7ezvIl6A8dOWQWs2khM+8pDYLxqxSWQ2yAXz+sX5gnvTPjxQtxdIeKA6uLU2xsLtERyircv8XrA4nbfIxPWxZW1KHomjaVPNWQShE3XrfMXDIncbCRhIwp6vYbXAK5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GP5wVBzG77pzSUDRHo0IMts8lPSl6p1PA/RSsLL8Fnc=;
 b=P8jyCWKhtFqgrIzCuP3H0XzzctmE5E1q64kzmCyxWIrx7hytduw/4Dt3dM7sBD/Q3XFQdSIg64krFgkiunhhsqwbk101q0gf9zc3xkwcpeh6nHiF9AZRJbjFsrrv2fZk6k/5qrEMT99EEpNbEgRWcPHiykrJN3cLlnoapjpRTECLNOVfp+kiT3RXA1nSJbsm6FkQx27qTc3mX73OPU47s6PZv9OR3o/+x21rScPr9FTsSb4d57BdGa77Q/RCp7JyBX+xWFOVQww83ueuuZjugUqaDOCsx55a3mhzQYECYUWtQ53w2dg4vdcPG+YlrVgLRgZYlcqyObrTvlfKb17/uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from IA1PR11MB6100.namprd11.prod.outlook.com (2603:10b6:208:3d4::16)
 by IA3PPF4F834DF7A.namprd11.prod.outlook.com (2603:10b6:20f:fc04::c6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Tue, 15 Dec
 2026 21:12:23 +0000
Received: from IA1PR11MB6100.namprd11.prod.outlook.com
 ([fe80::eade:425a:c227:5988]) by IA1PR11MB6100.namprd11.prod.outlook.com
 ([fe80::eade:425a:c227:5988%2]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 21:12:23 +0000
From: Priyadarshini Babu <priyadarshini.babu@windriver.com>
To: yocto@lists.yoctoproject.org
Subject: [meta-anaconda][PATCH 0/6] migrate to the new layer model (oe-core / bitbake master)
Date: Tue, 15 Dec 2026 16:12:06 -0500
Message-ID: <20261215211212.585733-1-priyadarshini.babu@windriver.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT3PR01CA0080.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:84::23) To IA1PR11MB6100.namprd11.prod.outlook.com
 (2603:10b6:208:3d4::16)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB6100:EE_|IA3PPF4F834DF7A:EE_
X-MS-Office365-Filtering-Correlation-Id: 7981f27d-f79d-4a67-6b38-08df5af01ccb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|52116014|366016|23010399003|18002099003|38350700014|261026121527099003|10067099003|56012099006|261028144727099003|261102123227099003|261102130727099003|261026140227099003|261021123027099003|261022075727099003|261009223027099003|261021121427099003|261022115727099003|261022105027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: ZSSil4MV9ApMFHXf65zgjE7dTKVdBFhbZ3RrSCHmeDM39SoAKEsqQmxaFYAs9Q3OMXrIB0YpWifmZWgcCXCcEvvCr3r4ObrJ83nrWO2RyFLIoObY0PWwwuCRpoXvRLLc0S5RDSiJ4nASEi5UmAdFDxgQfh1XHxuS6vTPnhP0FmuNk4yqYxLFB2yy0Sptk3uMX23BDPo+fDTnpr9AEnWUl5QRPg0WwG1oFnve3um/7jA3wWaXucqgJuZxG3dFCnz7nimXNKREEICE7eN3d2E4QIZoCtp6KhKwUkZ4pO/A6qoZThxYvKTnjCKukpQ8F6B62XBHZBOKKBUPQWeH3lX+5c8LqA0NHHT0azwg9xPG78QGn6ucGw9rshx/bHHF0X0YzMr6bPnbhEbv5dr0sywT+xrNB4NUv10cr+Jt5tXkWzK96J+kl5y83LuQhry0Y2fXUukk9ie90mvzg6higKPfTu8rudlF+BQCdaq2MMWR/npc2SGP91heC8m8u+qzdb8j5GrbWiIi4/G+31goOqzszNzQAE+JisQmg5qPpi4vP1M6+raYhTh+C8lVTPKvcZ7lwnLq9s0JMPkOpfKSOhrclUVA5+x9wYxm+/ZnPtFFrSSl05B8w9KMUOC82wy81RYtxlrmoayeS87NqD8lbANpxnxAuxRtl7DVWXbphmqb+B56bOfVklTXJg/K52rL3jWbGHwNzVp8+SyLsIqqTtPKAOICHIpAxgipJjFuakqbBiU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB6100.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(52116014)(366016)(23010399003)(18002099003)(38350700014)(261026121527099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261102130727099003)(261026140227099003)(261021123027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261022115727099003)(261022105027099003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3FOmLZldyO5jkNMhDyuJVzoQgmodNYU3UngTs57s7+PqA0jtDRQto9NUxzF3?=
 =?us-ascii?Q?TnRgR6fI9T/Q+/cF1B/EUG50NWg+361yREIyfxtQ8ZTDt812VU62DoqjdHi2?=
 =?us-ascii?Q?MUbJCdq4ItQjro0g4EgDaaL6HXM0cYMqIi+/8toiaICZ5/n4RkyWGURtXnLS?=
 =?us-ascii?Q?0vkVhEItD2yyymYFrF182+PVbA8wSu3kP/magu9BVGb5ZETYQbEhA8JWJssT?=
 =?us-ascii?Q?RkYtR99hpVdrNNuSc4vQJAWhAQ0FAjGy79gDUIrqdu1vPebFtGu9eZICDzIc?=
 =?us-ascii?Q?xzIfzSi948958ATEhi2G++d3jNqeC+ARbGYzNgN1vc0BnfIqFsTS2bfK8bN6?=
 =?us-ascii?Q?2hkcz7qBv2vpUCivrX5nBQf1L0s5TEUDhpVQ2ob9lSL5+2romiInheIKhHJG?=
 =?us-ascii?Q?ECBVDZGjGg/SShVfwVVTgm3gbri27lrQ1GEIHH/nKQVEIT2Gd4OnGQsVdHDH?=
 =?us-ascii?Q?FDyZAEU+xc8fZAMS8KKi4ACsQax5QHLVCa7xp5+ICECqIgG3rs94G3001Npc?=
 =?us-ascii?Q?Svp/FEJoJr9LfqapEN1Ncu7quVcxHtwRbN+m1AEZ8NDAlkO2eGwhvYvFwa9p?=
 =?us-ascii?Q?Q2/RrU/HrQ/9d2PHwX5diEFRVTqBqjJGs3tAwrl0AFUGjnJW5opv9oRPpsBK?=
 =?us-ascii?Q?Cu/lEx8c/FlBlzK9nf+np7cxs66emZ3c6OUCE/DhfHtRFA0s1oCXCoQbtMJB?=
 =?us-ascii?Q?nMh6gnTvnviad7iBrWVMXTVWGjNI+IJEQmnYBC56DFsdZoNS6FMca+gkoXE/?=
 =?us-ascii?Q?nMZrjOnnBCk/wSBjWQpNFBiwfzdAMK0ohkpaPNY83VY81qLlicse8pRmdaOm?=
 =?us-ascii?Q?o3BS3waT3Gt2VLZjLmRtTXYPYgQ6KbWCvf5ZWE64m+iz5y3/cEbI4A9sxco2?=
 =?us-ascii?Q?kFst21kHgtUAdcWkQ7BoEAEQw8GYEbTwt7FgUCKWHkKntPd9akp6lOPjZxCw?=
 =?us-ascii?Q?whHoPKtmdwsW5hc4H++vHD890vAs8w/5Rcar7tkF2DK2MQfDniyK/D8+uRxb?=
 =?us-ascii?Q?Q5ABc+dP3wUqebcyy63ccBCJzxslcDKVKMIOk7VOMEX/oce157cB2xVzgfb0?=
 =?us-ascii?Q?M3tPaxmAE7iHFK8lfEy/lOwPOR6mVzVkq7ImiOZ7voTPV0lqQNCwMsQMZXpO?=
 =?us-ascii?Q?Fb3pAUYmAOAAszCa6way+s3KthKv+M3ViInFjumlzdEZ3xc6/SJZxy/wvbYg?=
 =?us-ascii?Q?ruN0rqrQIVWpdjTjDxsxpJLwUR4QwdhgU8wx30Ph03Ya9ArJOVKYxBapYeCe?=
 =?us-ascii?Q?Slzep2srHpZD4j8cjcIiHbsci3eZzkBAf7D2YqV7dny4jNi2niOqPicOxn4R?=
 =?us-ascii?Q?/S8ctigtk/zSIDAMKofwoJNeVb3JInEdh4Y7lRsfpYyfEWJwQ/Hl778NRgIw?=
 =?us-ascii?Q?v3/S6aF/cUJHiQZp9c54C7b7PLC6nEZIshu9C1Gf60msDa89tccRQtr/wdvn?=
 =?us-ascii?Q?+tADge7IZ3BmpwwZmI/RzfVGKzU+4/SXfOH2XqL19E20+NpFM56/YMf50zHD?=
 =?us-ascii?Q?ojLGxvWRszUk6Zt6VSUNDw1NU2Y0FXRcB7wL+Eg392At9ZeDChM8PjFGM3H2?=
 =?us-ascii?Q?pFgCdbIIj3CqiwVFofbFFRk+zsDsiqAyM8OGEcBHQOCIRoskH9WVJjKjKzta?=
 =?us-ascii?Q?nccg87+yzxsuNrhtL26Can9wkDZQZjtYIBC8I5C+O/EgLWwRv/12Kj+j57Tt?=
 =?us-ascii?Q?lRBlJJom6EOAyU/XYgsQztZVGRCkEHksG5yvesxTqHA0xNb+OVEa3Pdxa5mf?=
 =?us-ascii?Q?IxAsRUrHZftUq7p+MhiH86rkMUOoqDt36oSwe5e9y0EmctqCotAa?=
X-Exchange-RoutingPolicyChecked: AESK8Dcpn9QImqhH6/L8JInIVlae+idX1Zx8Ue33CqwEkdcZQr1Md12O/HQuUcx330QMB04e7VP1wbmV8Wv3IDK+fIFbOQn/LG0yPJEoTc+nwROhcanVFRBqYXhF1Syr8VrMhJmlpSKSaDY3u9EQgaqBJUFoYeg6cmPM0bwlBQ4grIjpK6vl3i1yXD4lT0nlLa0swQrvJAaYNDvjm5N5M+ShfIBpAZQ6TgtwYNT7kxymqe3Nx5GI4ruv4zjeoeiJ/K2qUks/MXQ8Ww6yic5WPLVAOYZOKvFL1oVKrvFTF2YZa1mCUDEE4e73dX7rKs8rnS+f7wmsM7IjGSjL84ewqw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7981f27d-f79d-4a67-6b38-08df5af01ccb
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB6100.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:12:23.3181
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 43XY3t3GH05FdQcVmE+zgtuXYEeZNgtrkn9pp2tvEHNZXb6WZC3jeAeCDAc29TLvWEGB3ddY4fdYOhPuAgJHJBmKtEOPZ4Qltdcg79/wFDYHULKD36gFZ69s4bUBAvNr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PPF4F834DF7A
X-Authority-Analysis: v=2.4 cv=SvAFe/O0 c=1 sm=1 tr=0 ts=6b21ad3c cx=c_pps
 a=5Kc8oJJEAov4kh6pc/+VPg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=6lU-VD_rPFLg36k5zvUA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NCBTYWx0ZWRfXxKEorpqZQi+j
 fXXZOPU06i9eOpLVY8erfOUhw2bXY3aqGRQHPKPA6xBgtU4kFXzQM6ON8zhrtgJMC9mVKfw5Pfd
 LD3n108QThqvW2CZ7EDCz46epmfS30wpL+9LkgXcnHddaYdppEPAPXSAHfk0wOvJUkoQqr3CXHR
 AZ12z63J/eiHuWnk8wuaMgS1we7J0+1m9X9K5YwumsTBOEfVVFpRAsWS4otTpimGKvClrs/iR0x
 lxc8tqMk8MF0IrAsAuVhzEtJB4hLCFtsTf7lVQjlGbQL+Yn0jTjFg5CH97Qy4cK7dBkI5W72eDI
 /vDZbMxy/tmaYsMLBc+RghvIVSeP/Xg9SqLJsGJVQssy2N0XX38ij4rSBPDtLFDamwfAwcvsXQ2
 WlYtnIzJHXVkscXQ9sMYNzGYZvl04dZ5lqAKzmsw4y3WFJrxdnVQA6F8/a5aNeO9D0cWh0AuUCC
 5cyvsBuai6Tlv7EEpvQ==
X-Proofpoint-ORIG-GUID: FVbgAUjWSrj2NGbFbmkLiLtH-ZTTkmIC
X-Proofpoint-GUID: FVbgAUjWSrj2NGbFbmkLiLtH-ZTTkmIC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NCBTYWx0ZWRfXxClUSai06+ib
 nUZoaVajjfgVYEVl4MKKgaxgyUyDGDFlG/bqM23g6T3CSPpdN1QPTAo9IdDG3CNLlVq5e3lvTwW
 blvgwLma9ei10cQv4uACPtnjOhxXVhHKvGtzNE64eZJYaXa2XRpW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150084
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Tue, 15 Dec 2026 21:12:36 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66850
Content-Type: text/plain; charset="utf-8"

Migrate meta-anaconda to the new layer.conf model: LAYERNAME, new layer names,
LAYERSERIES_COMPAT = garburn, and move the settings bitbake now ignores in layer.conf
(the anaconda-support ones go into a configuration fragment).
Patches 3-6 are independent fixes for current oe-core/bitbake master: post-process
command lists, python3-pam, the systemd tty2 patch, and DISTRO[unexport] as a boolean
(needed since bitbake now uses getBoolFlag()).

The old layer format stays on the wrynose branch.

Tested: layer parse, bitbake-config-build fragment.
Not tested: a completed installer run: anaconda 42.27.11 needs the dnf4 python API
and oe-core master now ships dnf5 only (a port is planned separately).

Priyadarshini Babu (6):
  layer.conf: migrate to the new layer model
  anaconda-support: replace ignored layer.conf settings with a fragment
  classes: remove ';' from the post-process command lists
  python3-pam: fix build with the current pypi and setuptools classes
  systemd: refresh the tty2 patch for systemd 262
  anaconda_support_image: use a boolean for the DISTRO unexport flag

 README                                        | 16 +++---
 classes/anaconda_image.bbclass                |  2 +-
 classes/anaconda_kernel.bbclass               |  2 +-
 classes/anaconda_support_image.bbclass        |  6 +--
 classes/anaconda_support_kernel.bbclass       |  2 +-
 conf/distro/anaconda.conf                     |  2 +
 conf/fragments/anaconda-support.conf          | 10 ++++
 conf/layer.conf                               | 49 ++++++-------------
 lib/oeqa/selftest/cases/anaconda_oe.py        |  2 +-
 .../0001-set-tty2-as-default-instance.patch   | 10 ++--
 recipes-support/python/python3-pam_2.0.2.bb   |  3 +-
 11 files changed, 53 insertions(+), 51 deletions(-)
 create mode 100644 conf/fragments/anaconda-support.conf

-- 
2.53.0

