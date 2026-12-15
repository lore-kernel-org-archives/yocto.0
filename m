Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5784.1797369147924154760
 for <yocto@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 13:12:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=S1jU1erV;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6809161cbf=priyadarshini.babu@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH0wjq482251
	for <yocto@lists.yoctoproject.org>; Tue, 15 Dec 2026 13:12:27 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=PPS06212021;
	 bh=MxgTdjZYx7E7lJT31Jm2NEXUtG6v9XHq9z90Fn3RVtU=; b=S1jU1erV7hf1
	Om+pWZhjD6B+rDLckvutilmM3ghIbEuoePIJzshaeel8bOx1FNqTVFdSjUdidotm
	Pp9PdJ6JCsnA8JbKC/+ORHW5KWLgG8MNOz5D+3aw7jzWD3U2kkoydCOr65UspvQt
	UJ06fSPhP8M+Fuk8zaPCsmOrKoWC7jaGHM22/2GyfJf4qrf4omvxpipWEhPyJNK6
	VRG7UjzuJqFck8UCQe4CHhA5bAq6ZH7qLRl5tj8QAgJiZR7Ygy1fJ/Zq1v9MGBit
	JnVjWJWX4QYUc/L0jcGYjAnkL5wCOT/3Yh52ZJ1Xt1aPrNAXQga06f9HsDQVrFQE
	/erUp3nclg==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11020084.outbound.protection.outlook.com [52.101.46.84])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jh2e3vfhs-3
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <yocto@lists.yoctoproject.org>; Tue, 15 Dec 2026 13:12:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G9aA+xriuzaeXbUF0UgvBRJMcSuc2TQ/scIKSazXVHVXyu648nbZYhZu6jFWtYzIanpiYt/kTRRs+ex+3ujINTqh3c+U6NbLs8q9ktgd4ztnjfBh4Z2gtMm2mfUjBVdwu/JWw+zGk9QmmJOZDxv6Lwg0G1WlriEPaCE9VrMndOuPlCdskxsBeQaPlhgaZgdTolanL+9ClC5+DiPFS55GcH7fslGWFYl6sQc9L2NiNz6yqtRJF44isfW1PYPN874wGBv8A2TYuKtZdia6AGQuvldwiw5mafFKxZ19kE2e+m1ffmeXaI2fQ3LuAuHCgRnaWZZUFZejQhJ5cupcHS3ewQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MxgTdjZYx7E7lJT31Jm2NEXUtG6v9XHq9z90Fn3RVtU=;
 b=knHJTT0+RJI+0uYx6A67AZMHje3dpX6/+SxRrpFRmXpaRkLCS1Y2biJMVaZD63oTHbaCMeYvZAlgAGziMoa/pcvt6c43vKkXOmsnYAdG8lrDzGWSrAgQNWWjp74sEmnQYLNqd9CUGTH4P0ITNk5XAoXKbTVZYIxyGdkrWwFyBjknuP9zGNhhYoUhJiuZmX9RVuqcRA8TGJwoguEOB8g69U/AcznEARbFEX2gM88Fe/dBXzNHjU4OvC5WEEqhNDSVDl3TD6BaUrogD9fgZQ6lnPVHhiqBqI485yuNkouT6azWDg6Xq5L3b/GCzyT2wK2bX6/Znu52KvM4vFCx/ZzB7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from IA1PR11MB6100.namprd11.prod.outlook.com (2603:10b6:208:3d4::16)
 by IA3PPF4F834DF7A.namprd11.prod.outlook.com (2603:10b6:20f:fc04::c6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Tue, 15 Dec
 2026 21:12:25 +0000
Received: from IA1PR11MB6100.namprd11.prod.outlook.com
 ([fe80::eade:425a:c227:5988]) by IA1PR11MB6100.namprd11.prod.outlook.com
 ([fe80::eade:425a:c227:5988%2]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 21:12:24 +0000
From: Priyadarshini Babu <priyadarshini.babu@windriver.com>
To: yocto@lists.yoctoproject.org
Subject: [meta-anaconda][PATCH 2/6] anaconda-support: replace ignored layer.conf settings with a fragment
Date: Tue, 15 Dec 2026 16:12:08 -0500
Message-ID: <20261215211212.585733-3-priyadarshini.babu@windriver.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215211212.585733-1-priyadarshini.babu@windriver.com>
References: <20261215211212.585733-1-priyadarshini.babu@windriver.com>
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT3PR01CA0080.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:84::23) To IA1PR11MB6100.namprd11.prod.outlook.com
 (2603:10b6:208:3d4::16)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB6100:EE_|IA3PPF4F834DF7A:EE_
X-MS-Office365-Filtering-Correlation-Id: 23f7d28a-4b12-4e48-b2e2-08df5af01da6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|52116014|366016|23010399003|18002099003|22082099003|38350700014|261026121527099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261021123027099003|261022075727099003|261009223027099003|261021121427099003|261022115727099003|261022105027099003|11063799006|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: as/RNYnSzOpgHvL+viD919Gb71nA+ODNZkH2Y2D0CUkP35T+VgwZLtw12sfLack/SPH95HH1vvB2VA0Q7K83bVYFJVYi/6ScUiaSskbeMFKykb7fKAtqZcoB8TdKeNSCxJcN5RYIG7pLw+yt6MhwAliRdYgCkUiKo4KDRFPS7riTqRtPXs+5YNVoS5ko602Qs/xMk+e67RQsl/LSW2DM6Kcel1YeaSOu5dyPLaCRKiNgigmMLIEEHAc+3kVwdLz0rAb6EBePruDouY0uQ7YcnBeMby2OWhmfm51qjJGdiBTVb6Re2Dezh/TImWJ3TX1RzMZZl3S8CoN4yVi5Bf/IUtBls8nwFRZBoAenvmppeW4Yi3+IVEqMkurf65Nggkup38xm4d8HDwmmhP9ie10wCqbzVP3n1pd9mdTyiqaTvsdBGDsCIwHvVrvHZW3I/3gC28xFjzDwqais3Fr1FRvT1kO51X3c9TAsjxETyVKGrl6M/RjZJWa4UDNpQ8pAYy4d2UHVHleUXNnA7a+0P6EnCOTjlMbPm1FeAqWClvpLnYIiGjuhD4n46PJeXX88tCjHvP02yaP3WhfqVTPLhfNj8gQ+VcJZXTWEjdd8JI4AcGvymfX00ZgFL5Nbo0ioyuuESRlO8UJy8Z9zmsHKDDYeKtMZ4U5DuF9cwR9h19iG7mWTusIYJ2dGX9/Jt+RQHPPNteFUCmmvhM8DZT2yK4klOg==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB6100.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(52116014)(366016)(23010399003)(18002099003)(22082099003)(38350700014)(261026121527099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261022115727099003)(261022105027099003)(11063799006)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?VlUIh1mlqaWG5mmR+Y85vmvpCjB9DCkOXQm5n5IvvRZaO+oaHOpm3VIuLVwe?=
 =?us-ascii?Q?TcWIgMT+jbZGteQIPaepjQDBiJy/wZOjAL3fnl06GJc3u+QYbvwGBRJkZpda?=
 =?us-ascii?Q?4NGV6/wnGacQKobkMwmIel0ay9HCywxCIHOeEEAnCAp0zo1Jue5/itKpkiW4?=
 =?us-ascii?Q?tizkrZVUhkdfWrmPeMdTfy1Ff225vIAnRqghs5DdwRbd//wiY9ziNQK9GzTU?=
 =?us-ascii?Q?GPTfkzPQCsyFgixWWcL2Wls/hrq5QvBLxFk3PjuwRxE68LsHoma+zHR6f4/x?=
 =?us-ascii?Q?/vE6beILgqrpI7fzDUao62rsD9F0nTo/mRmpUnddJIvsPJ13ZClyhqbNOmZ3?=
 =?us-ascii?Q?PylYyl+Kje+erTRUuAQq6zyZuNt83zu8afMz1GZKBOChxgUjrddHWyb+1lzO?=
 =?us-ascii?Q?ER7OLQ7TOkMI3faHwUqsWJ+f/SuAoO6Kbyv8Pq8Pu1j4Fp05D/nJ9XDlJ4Vj?=
 =?us-ascii?Q?gPDnwOnt5Z7jYIN2chOiNErTEJsuJEK8RygbMzjqR5RECh+i3eo4xFvsBy0e?=
 =?us-ascii?Q?8YDPbxbyILxDgFkMixCIqkuKxobb84AlRKYlnLuvJbqS6L23ERXNsaDFADs5?=
 =?us-ascii?Q?4fbXMX1jJkxPs9EvQmokM2qvgGwrZMd/btsjBbc1QQzHSOgHviIoK/EuWZJ1?=
 =?us-ascii?Q?I1E495TknGLJMlMTZb3p/S+zYZfM6NzoyaFP7+HrHn9f3mQ2XOgaubvjOhEY?=
 =?us-ascii?Q?90JlF+YJg5KIO5U+8xFliMedwv0TIoH0Kh+KmSGI8wOYT+sPReFZaNBFSScn?=
 =?us-ascii?Q?R9nSdA3sgwCVNWcWxBdRH3KMUXfFb9M7aB+ATIdcPCSub8pJ8RiAqP1cAKTn?=
 =?us-ascii?Q?1yq8vhRC5v9y5p1+tthwiJfWhnZKHUyq6gz8aTtJhvaUMrVz8n8WZGvwE56K?=
 =?us-ascii?Q?xeREOLfiFvCyhtJyL4JpajSQpmBqB35MHKbHqO3Oo8r4AmSkZqJnSyw5P6De?=
 =?us-ascii?Q?HC1H9YHjWeeeGl7v4osIqMRzm44i/j+xGPiU9qs6aXO4D74F1ytLwwuVEAUs?=
 =?us-ascii?Q?zW5n1mRMlGFjBr16K+41Qbc/cBoHus9efcegAy5d/QKZsurLzWOIVe9B7tRA?=
 =?us-ascii?Q?wL/FKeHYD8LvHgnXliDgC7DEKEiPzYKQS9cGz4Ih75UZ5p5CIFty8lj/Ch48?=
 =?us-ascii?Q?4fLCKhtkiMbW6i9opO2rHsJitTAW27BO5zYlby+N/d/yFTRMh1OnzBlRJNYc?=
 =?us-ascii?Q?QJ/mzthk7/QTuzyg9I/OhNMXCykluelvXVyZdLGKk5js720rAlsCJHVaMvw5?=
 =?us-ascii?Q?XIYLgySB++zCSUHs3ZzJ8Fj8xDpXwvGd/lUAV45MXUTKOCIgix9IjUvs37JV?=
 =?us-ascii?Q?n+hTU7ZhV7fgbl/MxF9Cw7P45RWs3fztdpW3aHKSHs0TjFweph/IuTL9jqyk?=
 =?us-ascii?Q?ea97/fLUnRBKaMSRxXtssOJPn5+d4eMU4Vv3z1T78TBcGlBtT0PYJou8XAtf?=
 =?us-ascii?Q?Kpq4Cw9kK90IyXrWapTRb8xJLIkGu7h0DQda2uwrpD3OdajSXw6UZulJhZrm?=
 =?us-ascii?Q?JxfR7boH8CT4kqJf7F5IZuf7TtS3v2XzqE8bwzdUBpjLO+HHZOXTct/1jxUN?=
 =?us-ascii?Q?m0OG7VuFzfCdcqMrLJxRlibx4vj8VNqmM085sgBlTop0h+Vg1zEPFbBeoUOD?=
 =?us-ascii?Q?RUMkSuEK1+/0vGdohBovGwYES/KVjt8PEKT5tHRVziI4E312Q8prm84Xy1Hx?=
 =?us-ascii?Q?hm+JzxaRWWEw37hcnOt2xpghLGNVEHcQWQlD5E4eFchhzES56rVbEnrUn+Ob?=
 =?us-ascii?Q?W95cDSc9VXmOZxIUGbY56HTmS37PWiisTLfHzRjQjF5LNcP4NXX2?=
X-Exchange-RoutingPolicyChecked: jdIJYYEE7+mKaKHnKE+v9dtFb6veucs82BAoVdUw3eEFk7HIyB9GPhlsLYKBGXoFwp36GZhEaJwEvtc1e+oS0N9L0v6+AlxzEGQpDJ77mOsUUAsTW++uJ8RS0eVTb8piwLYiUqG6BwMY6b6FIasMBmuQxDFpVd5w7C5Ddceokf9P3qQpSe/QRHo3dI/oU9xlFUaWaIO+FIpp3IWmiQbfFS1M/Oz+pzFukiKZf9+hYvjIoi9QxzqOcXxBHqreLfgX8sTt3nDIvldlvBVpaaXgwCute5InZOJza6C4buqZZ5gIzGgTClpa9Thwy20+PYd3FG56cfC+Hovf2moDTSOUAQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23f7d28a-4b12-4e48-b2e2-08df5af01da6
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB6100.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:12:24.8058
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 31rI3Gu26BxptQ4qnu85Xp4fcf6NVbtYOrwK/9E0xMN/bda19cJA3siKeMRWIOHTeq3pjYKJwDqiYUrRPQWpJVOPBRf4gB5l8vPxsZ48Lhd0SjhmPHXfExyvATX/KVQ/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PPF4F834DF7A
X-Authority-Analysis: v=2.4 cv=SvAFe/O0 c=1 sm=1 tr=0 ts=6b21ad3b cx=c_pps
 a=5Kc8oJJEAov4kh6pc/+VPg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=t7CeM3EgAAAA:8
 a=2V6DY6BgAAAA:8 a=VYAgAOwHGUV0fBzIsucA:9 a=FdTzh2GWekK77mhwV6Dw:22
 a=ldqKKs2zR4t-S6fqr-1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NCBTYWx0ZWRfX18H90EJrrM2c
 olWbsU9rjyjwxgVEtoznNx3o17twvf/njtt7tQ54KsZ3ZiAv2w9Wp8SQF5c5jexE0vG7JlYQRkD
 FJwnyZcxYtlGeYDwFngPfmUfpNoV456wVyoya4PAXXE/JwO/9DXQYz1M/c32PCYZRnT8a07vhd4
 cVl1HG/wW5hc16ww/UwHdJ2HiPzdAuIsVBeXpaIO66aaD5P68TdGR/uHmkVkaVcBs78QpVEywJh
 UNi9rVCdAoz5u0aaHXT2q/eQo23oxiSax2fvGO3XHy44I1m7alxW5ppFyMePtaTbkVGfLxUc/Td
 PDHkohoaDK7QIydKaeK/J37/lPNvwDuTCC4Tksz54+PDlxgsWhkPU+YxxsfBCR46p43DDbx02bw
 unL/S6Hx/lijgBATyVMJJ2iG89aOJmZffFNTGLiynGGyKxmwb7tgMQnnTuX/WY2GEp+cliTHWNg
 gkmg0nTyeJCb31Hw1Nw==
X-Proofpoint-ORIG-GUID: utMH2VxXihAz4wuZ5zN8oggSfr91l3R8
X-Proofpoint-GUID: utMH2VxXihAz4wuZ5zN8oggSfr91l3R8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NCBTYWx0ZWRfX4tjctf6hzyiq
 49zr4+tAkPoje4R3rFAC31QwLuGJ5l00ssFdZhWxBusdKDYlkCgXef13NQGftcIzRQEgUxXQJKe
 BLFitKF95waylBocd22E3ACWaRrEI0R8OKRoJdGzP0B10g6rn420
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
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66849
Content-Type: text/plain; charset="utf-8"

DISTROOVERRIDES, KERNEL_CLASSES, PACKAGE_CLASSES:anaconda-support and
INIT_MANAGER:anaconda-support in layer.conf are ignored by bitbake with
the new layer model: they are not in LAYER_PASSTHROUGH_VARS_PREFIXES and
overrides are not evaluated in layer.conf. IMAGE_CLASSES is on the
list, so its conditional append stays.

Add the conf/fragments/anaconda-support.conf configuration fragment that
sets DISTRO_FEATURES, KERNEL_CLASSES, PACKAGE_CLASSES and INIT_MANAGER for
a target build that is installed by the anaconda installer. Enable it
with:

  bitbake-config-build enable-fragment meta-anaconda/anaconda-support

DISTROOVERRIDES is dropped: nothing in the layer uses the
anaconda-support override apart from the two removed lines.

Behavior change: adding anaconda-support to DISTRO_FEATURES by hand no
longer selects the anaconda kernel class, package_rpm and systemd. Enable
the fragment instead. Update the README and the oeqa selftest, which
required it before.

Signed-off-by: Priyadarshini Babu <priyadarshini.babu@windriver.com>
---
 README                                 | 16 ++++++++++------
 conf/fragments/anaconda-support.conf   | 10 ++++++++++
 conf/layer.conf                        |  4 ----
 lib/oeqa/selftest/cases/anaconda_oe.py |  2 +-
 4 files changed, 21 insertions(+), 11 deletions(-)
 create mode 100644 conf/fragments/anaconda-support.conf

diff --git a/README b/README
index de8c3b1..2107b6d 100644
--- a/README
+++ b/README
@@ -74,11 +74,15 @@ Building the target installer
    image which to do the installation.
 
    A target image requires specific components to be compatible with
-   the installer. To install these components set
+   the installer. To install these components enable the
+   anaconda-support configuration fragment:
 
-   DISTRO_FEATURES:append = " anaconda-support"
+   $ bitbake-config-build enable-fragment meta-anaconda/anaconda-support
 
-   in local.conf.
+   (or add 'require conf/fragments/anaconda-support.conf' to local.conf).
+   It adds 'anaconda-support' to DISTRO_FEATURES, selects RPM packages
+   and the systemd init manager, and adds the kernel configuration
+   needed by the installer.
 
    For installer image, you are not supposed to change the 'DISTRO'
    setting in target build directory. It may work, but it's not
@@ -131,10 +135,10 @@ Building the target installer
 
            $ . <installer-project>/oe-core/oe-init-build-env <target_build>
 
-           The build requires 'anaconda-support' in DISTRO_FEATURES to
+           The build requires the 'anaconda-support' fragment to
            help installation. It also requires pam, RPM packages and systemd
-           init manager. Edit conf/local.conf to use:
-           $ echo 'DISTRO_FEATURES:append = " anaconda-support"' >> conf/local.conf
+           init manager. Enable the fragment and edit conf/local.conf to use:
+           $ bitbake-config-build enable-fragment meta-anaconda/anaconda-support
            $ echo 'DISTRO_FEATURES:append = " pam"' >> conf/local.conf
            $ echo 'PACKAGE_CLASSES = "package_rpm"' >> conf/local.conf
            $ echo 'VIRTUAL-RUNTIME_init_manager = "systemd"' >> conf/local.conf
diff --git a/conf/fragments/anaconda-support.conf b/conf/fragments/anaconda-support.conf
new file mode 100644
index 0000000..ac3c60d
--- /dev/null
+++ b/conf/fragments/anaconda-support.conf
@@ -0,0 +1,10 @@
+BB_CONF_FRAGMENT_SUMMARY = "Make a target build compatible with the meta-anaconda installer"
+BB_CONF_FRAGMENT_DESCRIPTION = "Enable the anaconda-support distro feature on a target \
+build so that its image can be installed by the anaconda installer image. This adds the \
+installer support packages and kernel configuration, and selects RPM packages and the \
+systemd init manager, which the installer requires."
+
+DISTRO_FEATURES:append = " anaconda-support"
+KERNEL_CLASSES:append = " anaconda_support_kernel"
+PACKAGE_CLASSES = "package_rpm"
+INIT_MANAGER = "systemd"
diff --git a/conf/layer.conf b/conf/layer.conf
index 77fe343..894422c 100644
--- a/conf/layer.conf
+++ b/conf/layer.conf
@@ -17,8 +17,4 @@ LAYERDEPENDS = " \
 "
 
 
-DISTROOVERRIDES:append = "${@bb.utils.contains('DISTRO_FEATURES', 'anaconda-support', ':anaconda-support', '', d)}"
-KERNEL_CLASSES:append = " ${@bb.utils.contains('DISTRO_FEATURES', 'anaconda-support', 'anaconda_support_kernel', '', d)}"
 IMAGE_CLASSES:append = " ${@bb.utils.contains('DISTRO_FEATURES', 'anaconda-support', 'anaconda_support_image', '', d)}"
-PACKAGE_CLASSES:anaconda-support = "package_rpm"
-INIT_MANAGER:anaconda-support = "systemd"
diff --git a/lib/oeqa/selftest/cases/anaconda_oe.py b/lib/oeqa/selftest/cases/anaconda_oe.py
index 20b8d5b..7357f61 100644
--- a/lib/oeqa/selftest/cases/anaconda_oe.py
+++ b/lib/oeqa/selftest/cases/anaconda_oe.py
@@ -94,7 +94,7 @@ class TestAnacondaOE(OESelftestTestCase):
 
     @OETestDepends(['anaconda_oe.TestAnacondaOE.test_testanaconda_create_target_disk'])
     def test_testanaconda_build_target_image(self):
-        features = 'DISTRO_FEATURES:append = " anaconda-support"\n'
+        features = 'require conf/fragments/anaconda-support.conf\n'
         self.logger.info('extra local.conf:\n%s' % features)
         self.append_config(features)
 
-- 
2.53.0

