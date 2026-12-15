Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5787.1797369149135926512
 for <yocto@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 13:12:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=G0BZ6EI4;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6809161cbf=priyadarshini.babu@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH0wjt482251
	for <yocto@lists.yoctoproject.org>; Tue, 15 Dec 2026 13:12:28 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=PPS06212021;
	 bh=HsyRhETqtZvyXx9YQFMdjNsXr6aC88hcSkxp8WsN4qE=; b=G0BZ6EI4/m9G
	tSwYqKAzPf9WPPiyslGnpaDtSbA89P3lHWcLXQlb6mD5K8viMfC+ndQh5o0Mi9NH
	VcT3vrYuc2wWGDAFqDfh7D04L207C6amKpsPYWK3QXzPtCbJx/suzK38DxfeI348
	oFW9zkqz0nLiVM9M7ysJTnKX2Wl62OMSKIyvyBA+Ef3piCDLRSHPLwLD1131GQA1
	07ohVuPpFUJtK068SClCYHrq4sdR4yF/1Keyd8sBdT94Zuccv8el9iF7FSfCBjjJ
	mr9k4vxxZvrp6RTHeKoA3p+FN9/I8OoWJgOJcoWdqYB2pxOIoumKNSGA4cVtiWJh
	GrXGxtKUaA==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11020084.outbound.protection.outlook.com [52.101.46.84])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jh2e3vfhs-5
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <yocto@lists.yoctoproject.org>; Tue, 15 Dec 2026 13:12:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eVwE39l8h/gfcf8Mkg8HnHiPLrkMPAIJaBMgOGQORqFS6xyLbJjxQPqwn+XM2OOshWG3tvA+Nmr8qbAIRSK5u5C7v5z98pmyOKVIh25eCb9ynTE0T6O5ebmnEHssj3Cmpj/K0IUxR2Rv4cP8PSP5jeLVUN1AtT+3Ye4ytOmcjc3P08tObvdH/1olF2Ijf8htiNGv2uVgC9k0Qlxyg5CNcBemIXReJD6yqDTQ2Gxd+9CvzILmoyomV1HXrKsgFo5cRA+AH29DlToBEk02ph4jy1pZeIL3wRfrqzTGQhZbUP2ktdKkNcv0qveibiUSSczTWFnksaZtyBlUYwcOE0So2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HsyRhETqtZvyXx9YQFMdjNsXr6aC88hcSkxp8WsN4qE=;
 b=QFyQnYlWtQx1dQ7H80mD4m2fm2733CdkXYRGwaGId0RmVcsTL+aUcmk+tUZqpX5HPJc15SlL9Tg5T4jUBqG9FaLBFTyJnzCCoUfR007TtzPOSmwZN/ke0UuqzbdfxDrs+fVd6Ks5grKY3Hu41WnwfQl6HsAtt+AIX3nMTAVSfxD9/U0pW5jnnMaRu0m6AtuDUtqYkDM8t8chr7AefUEIRlf84SvIlkaaccFSnQYsUTfNc7Z9JLlvvA5hKU5mT9kuqWTIARpX6Rc8m31R7GlELdm6oIp0yvezVnHICCF2+XDDocxU8zJMg9CQJ0Azdz0xJ7J+zhIcdETO0S0V/UMA7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from IA1PR11MB6100.namprd11.prod.outlook.com (2603:10b6:208:3d4::16)
 by IA3PPF4F834DF7A.namprd11.prod.outlook.com (2603:10b6:20f:fc04::c6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Tue, 15 Dec
 2026 21:12:26 +0000
Received: from IA1PR11MB6100.namprd11.prod.outlook.com
 ([fe80::eade:425a:c227:5988]) by IA1PR11MB6100.namprd11.prod.outlook.com
 ([fe80::eade:425a:c227:5988%2]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 21:12:26 +0000
From: Priyadarshini Babu <priyadarshini.babu@windriver.com>
To: yocto@lists.yoctoproject.org
Subject: [meta-anaconda][PATCH 4/6] python3-pam: fix build with the current pypi and setuptools classes
Date: Tue, 15 Dec 2026 16:12:10 -0500
Message-ID: <20261215211212.585733-5-priyadarshini.babu@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: e300b653-cf65-4eb5-73be-08df5af01e81
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|52116014|366016|23010399003|18002099003|22082099003|38350700014|261026121527099003|10067099003|56012099006|261028144727099003|261026135527099003|261102123227099003|261026130827099003|261026140227099003|261021123027099003|261021135927099003|261022075727099003|261009223027099003|261022113327099003|261021121427099003|261022115727099003|261022105027099003|11063799006|261021133027099003|6133799003|261021130227099003;
X-Microsoft-Antispam-Message-Info: Uoh/aBQrse3ae55osfprXuaFKlu1L2ZMISnh39tkAxDM+yPXDZjzd1eLff/j7l7LWPiYlFyqzFNGx0g1yrXbhX4TIc+NpTQ1xW3WEsxhBKGjv5dr1KggSeftNM4AUk3na0pkZkXIekyKBFNMic5ntg9ayrI36v/D4rljpV1Y8z7vSihNepKEyNAuo1uTmJFjHpmmpHA6xiWntaxd+GlY4kM7Rh6VIkfEHFY0foLtWcuBn9SU8xFLSfFEugKzI4gujnX9SJPDyQt2+UHmCRjhUbeZ6YvLZd4y/qlks21o27Qt/TW/bXPD1nRgS+xBA7XHyO3ReWJcZCp9lOH45ib5IsED8mNP9XDMVq5eMxf8Vl8RnPrDJPmF28cttAuFhrPnKSlFYI9UoxlDXiKA2oU6BWy1Px0VISvYJdkpuLx5FNFVV1jwY0cpk7bLNYoCtBLU/3XzzBlZ4JH5RW8rXDRhZY2h2+z0JAgZHj934Czuhtty8DT6bbvkMysMOSJ9SH84tb47mniONfO61GS+aI6Lq1AhIntYypDEBX0udhIgrdrwMyNFpcD8YXBkMamWk9wZOg2ElvmbB1z9zg6tqw4tQ52Qm3HlMD+nQAgrJwvlBE7Ohzc369hdArtHr8ku+/8wil4vME8IkTNFgmuZ9vUeDX6iT4wy1W3ej5g1GknH8/egziv2/4U4ahoS/0uxOg/uk/hI3hLWN9p5HaEfDcF5KY+u4cPfEK9liBM55KyaitE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB6100.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(52116014)(366016)(23010399003)(18002099003)(22082099003)(38350700014)(261026121527099003)(10067099003)(56012099006)(261028144727099003)(261026135527099003)(261102123227099003)(261026130827099003)(261026140227099003)(261021123027099003)(261021135927099003)(261022075727099003)(261009223027099003)(261022113327099003)(261021121427099003)(261022115727099003)(261022105027099003)(11063799006)(261021133027099003)(6133799003)(261021130227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2qEr9B4Flw48qVmzmgXyCDsUksiVgzqRTfatmte8XWvTCPukcJMI/7uVoD/B?=
 =?us-ascii?Q?rdTekZDUqthT7d80lD7hYE21NMytpX+mKJbpG1AqrJLXQQFTMU9YBuslHvEY?=
 =?us-ascii?Q?8DI2VpiIMPBRXW71CGH0Pz3chUS1ZS/vI3ibGYGBLC2ImKQtJmNX26wZNEG6?=
 =?us-ascii?Q?VOvzY93An4XzMWudWIqwdZJUHAY/Tznadd5fFdH0XNa4Ap6scnUg7thKO4Vw?=
 =?us-ascii?Q?m3mR2qF4CD1dNezcDWHp90LPuB3C9fdb0qbYzS3dvdSyecS0Ds0Eoq4sZreM?=
 =?us-ascii?Q?MeL/cnHyJuGfS8yBKFiIN0xU5eDzTnUdjUomGhfKuPR8w+IBI3KMnM2xasuT?=
 =?us-ascii?Q?DbbZDDYlueKQ6bESALjmwV+uiJzwPZiqMveSHk4/62nAYC3cn+0jQOpnjTk2?=
 =?us-ascii?Q?AkoXf/L8WghX9jNdIJIOg1cvtW9yXR/N0q0u7cMk+7p9FL1cn6kn3XYsXg88?=
 =?us-ascii?Q?j2xcqY737vSIvr/euIaVa+JX1kJtYH3/2z712wqp7WQe1KDkl48kvM+FmRep?=
 =?us-ascii?Q?BUOQi3uAymT6nOvw/HEaoEM5xaiDQn0NzeD1WGttmq2sSza2yohZjUma1TVv?=
 =?us-ascii?Q?JKgPsMphm7hJ+nI898XIcjVhQTEVo0Cyr6JjqbvKXMinGLSD/6/oNsz5LO0J?=
 =?us-ascii?Q?7eXliS7nR4O7fuibE6k2EhD0sASLleUxS2ar6MnwAds0lOkpRpq5OZ6Y7VAR?=
 =?us-ascii?Q?1AWIFgvn3D4Qui7uZ5U98Iavfm6APFTwlmKdemN3im2ZqnTtHO3rah0UHQmM?=
 =?us-ascii?Q?YXEC5Imt18CjZT9kSKcS+HwevQN5Vem4LPu0rIiERgQEfFL78OLuwEUSb3zr?=
 =?us-ascii?Q?+lsziY+ZlyFQ3H1/CM6Q/snDjstO1L6ux2omIXbTEVsujwI/zCH1rIiVcwGD?=
 =?us-ascii?Q?TSlU5HfszMxKz4qv6TjIwCogj4ZyGIIMJ8HteQx8PdpHIdcYClDrUqbEs0K+?=
 =?us-ascii?Q?dMzOxhprwGd5qJw0Z3y7f9w7Gted5xzy02tLvFUiXXy9bt7/MN4W2UdQr93q?=
 =?us-ascii?Q?qLg7C/BzD34XymSP5AaMm1xCK2pmLsFbdnf1KcNKC36vlRQVdARxOdMOw5H4?=
 =?us-ascii?Q?NehrlWLeaFzYjlyo7x/GPqi9S3FY/5Bzi+bFqS5UYj7VjQmV1Uy/8k9KDwIY?=
 =?us-ascii?Q?jwJ871Faf7mOFCxXVBxZ+5wOEQNUOH/ObY2rvPSq9CeWHXS8Ba1cHEgHLPlg?=
 =?us-ascii?Q?BlUHvV3tT3u+mqAjf8WTBRuvIQmdg9Oi4KD3+xCxVphutY9zfYq/91p71KlF?=
 =?us-ascii?Q?Oj6ZNy4FFeSEry5FRYt1dGW7Zv0txegaJ3eArZWjXMtbsZcS6WrhWnkfI2fw?=
 =?us-ascii?Q?iGH+AbjGh7Jf7RElbopzi24z5jPpKrWf4INbSMXj/D0Go3knOVOy0Mjbr7g6?=
 =?us-ascii?Q?HR4ure2z9h6q2Ziw6viaUWCJdcTnAyj91PxErVVUbewpMfNW0CMzjWDPmULP?=
 =?us-ascii?Q?YWmWY0Dig8VLuuvrgpxvFIMAn1oHxb7pT5ck4eXXQtQHqeSvgXXkzJDYVBZi?=
 =?us-ascii?Q?1Nhqloh5tGww0pOivXZmsuN6yXRohgGs942Uk+ou9ltujBx6+vATfjN1jzpm?=
 =?us-ascii?Q?tpuLNHhUPyBo8RwXu6dXRwWWHgmz/+XosX02ZFTxqAQIvcz8/BbU7Rmvaa9c?=
 =?us-ascii?Q?TGXV39rhVCD+3g92OZAEDSJ9KutX+eY63lq6oajXy6tj7DOfqshEWzSOXBUi?=
 =?us-ascii?Q?qSASXA3OMRxY5wCJdJspUfQ+2IhosNGboTJm++1Zaaz3/j4uoxrfJeJSdZSL?=
 =?us-ascii?Q?LoMV0I+oKcufILXLUkHm9Zzc8LceMixJlhurjZmfck2XyvgKkNYu?=
X-Exchange-RoutingPolicyChecked: HFgnPCtsPY1p55etNyxKN1qS9euAoCZnNlGAUruoXSny0XcOwJ0dgpMBhs6fdpNuOf8w0IVdswPmBRrJ+UaATLuXNzU44JTMYRoZxgupGN1NyfyimK22cPg/Akb99Ahpg5B8szXaVj6QAdQxpcQc8KuYxnd+uiE7vHuL+zZVQlgYsxqmxLFtFzAvx9qokdy6HWxlBw862ngT18FRMw2ib3NW77GpDuSVjlu1xMKKvvwTO8KKnSQnUtVjFZodn5CkROFEeMGDuLSKs6ehOQn2YY9ORR/50uSm2VHzu66h+GH/zajprdEg/LsEGXm5sRZXk8NJeD4Tp8z69n6yWLUzGg==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e300b653-cf65-4eb5-73be-08df5af01e81
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB6100.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:12:26.2039
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TQjO6uMiBgWftcbE+wXVFaBvMyAlxFklTS3GAIOBQzjpjZfjCr6Ck8qX10nURbMCxxyHE24I+7b6MqgJCwvDPxMbZklcon3Nhhz1P1vEyJoh2y9eLg9Iev4CiBBGNxzQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PPF4F834DF7A
X-Authority-Analysis: v=2.4 cv=SvAFe/O0 c=1 sm=1 tr=0 ts=6b21ad3c cx=c_pps
 a=5Kc8oJJEAov4kh6pc/+VPg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=t7CeM3EgAAAA:8
 a=kZ-5hrOkWgzkv7WtdnAA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NCBTYWx0ZWRfXyBPKq9lca1q7
 DhZwWTsz5rEbwzhtKlujiGERmPdNhjZXBELtusfmj5wAUxhk0QuKqo145nKc/+qiKmrcCU/qYGr
 yKyqT9VYgqfGNGQJZQK/Wcdpu2nxT4ZBSg61lL32k4j66SZfSwpL4E3ZVz6WpI5FKPLek1J2j3O
 1+MK19mcgP7dWWc9sLwBa1SXKgiJfatGcSslnvpeTahROCGsPOp+hXMcCRCWhrq7SqtpffsLl73
 J9sCh8WgoRwnq5+riPsOs8sPdCGMWoaxsP/Um/cw9GTZbhJEEkwi00TjlGpCVVyTzFnYma9/J4G
 KdYZX2qT3WL+QTjg/sX1vrSlC+lJiZXsXaKOGxvUETnpPIzfmOAiBDNv6I5v84W3bs3zTySWJUH
 9eQLMMSvrTigEyXjjV2ggaLbsMmQrwOxRlms1H6jmOWjesbRVrPWcgIJ6Es2PTUp+RnTSGpxxxk
 VaWIa1qAHXCF+If15jA==
X-Proofpoint-ORIG-GUID: BX9-YJBzjRtIXKdp_2f05s_UmFh4Ha92
X-Proofpoint-GUID: BX9-YJBzjRtIXKdp_2f05s_UmFh4Ha92
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NCBTYWx0ZWRfX/O4/12i9t4g0
 Tu9A7w/MApInrOrbaZjIb0fDBXvUBV/EeJDqMVCydRBUaz2ZbsAUG8LeFgGNmXWgN/u81dykLku
 UPzRxOXFSRNPJ6eeNfsJ6pSDZ3qhzM4wdxwCRwwB2RLqzsVi5qsi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150084
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Tue, 15 Dec 2026 21:12:35 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66851
Content-Type: text/plain; charset="utf-8"

Two oe-core changes break this recipe.

pypi.bbclass now builds the sdist name from PYPI_PACKAGE_SDIST, which
defaults to PYPI_PACKAGE with '-' replaced by '_'. The python-pam 2.0.2
sdist is still named python-pam-2.0.2.tar.gz, so the default URL
(.../python_pam/python_pam-2.0.2.tar.gz) returns 404. Set
PYPI_PACKAGE_SDIST = "python-pam".

python_setuptools_build_meta.bbclass no longer depends on
python3-wheel-native. python-pam lists wheel>=0.30.0 in the
build-system requires of its pyproject.toml, and pyproject-build
--no-isolation fails with "Unmet dependencies: wheel>=0.30.0". Add
python3-wheel-native to DEPENDS.

Signed-off-by: Priyadarshini Babu <priyadarshini.babu@windriver.com>
---
 recipes-support/python/python3-pam_2.0.2.bb | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/recipes-support/python/python3-pam_2.0.2.bb b/recipes-support/python/python3-pam_2.0.2.bb
index 35d0da9..0584d70 100644
--- a/recipes-support/python/python3-pam_2.0.2.bb
+++ b/recipes-support/python/python3-pam_2.0.2.bb
@@ -6,10 +6,11 @@ SECTION = "devel/python"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=b65882aaede54437e617c55cc8b4fa17"
 
-DEPENDS = "python3-six-native"
+DEPENDS = "python3-six-native python3-wheel-native"
 
 SRC_URI[sha256sum] = "97235235ba9b82dbae8068d1099508455949b275f77273ca22fdbd8b1fb5d950"
 
 PYPI_PACKAGE = "python-pam"
+PYPI_PACKAGE_SDIST = "python-pam"
 
 inherit pypi python_setuptools_build_meta
-- 
2.53.0

