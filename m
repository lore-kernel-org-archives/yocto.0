Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5783.1797369147387572071
 for <yocto@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 13:12:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=F6YdzHS8;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6809161cbf=priyadarshini.babu@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH0wjp482251
	for <yocto@lists.yoctoproject.org>; Tue, 15 Dec 2026 13:12:27 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=PPS06212021;
	 bh=uJjaX7F9dysYXqTJjnFYSXpSFN1bRQL5xwNT7CfNMHY=; b=F6YdzHS8D53u
	4JExuGd2c2KdROv2vQWF5IxSnO564w/r4XxGm7UV82EFiZUPH9AsP3WbVUe8zYmF
	0RjeV4iLZfBPcP/WzgpprsEc9JvRWeAZA5ziyTXoS1/F4SvlUt5g3NN7Y0MwTS1I
	aHl77bpkGHhZQxXMe83h9qHlU26ZUL3Hzk0rUSzpqqFocHN4vLpgJi2qhRYtRJJV
	XfgV3zro416N9awoyFd9qKJ8qMFcCXCoAYf0tuw+Te6nZn7NOOFALmMtwHFr1HhW
	zazY0je4A3RTHaJDNt+Zg7v9Top99HGEjz6svPYmi4UQDj1oKJttVW1WkHBgyUcz
	AXxcAVkX+Q==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11020084.outbound.protection.outlook.com [52.101.46.84])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jh2e3vfhs-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <yocto@lists.yoctoproject.org>; Tue, 15 Dec 2026 13:12:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sYNDb3SDVVHJjKC2Dy8j8De+TLuO03hdLDCSGvYlNEXlj5FaWlqEAGqlrXxbwLn1kld/V/Tx4HLDjeuwM5wOPoUPUNkJBmRCSjAIZQ/iA9R4K5M2kJZVjt+Xei/3Pza6LHMgoCU7VgZd9eOuBxcxm4ZweQwaSMp5hVkxx4fl7Cf+l3k/zEvcpvWkbCkmWLl3vsQC03z0N2M6IiOZcCBl5cFHmxmvN3ViHFQtNFspMlK86k4dc2y4sgK3Oy7bpGGDZmjgHF6wlNCKN/DJlXMsmQQh6QF6/HOawldXjbpx6DsyeJ394shljvwQWn2bzcSN6bPgpqtAVn3xYJDK81ERvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uJjaX7F9dysYXqTJjnFYSXpSFN1bRQL5xwNT7CfNMHY=;
 b=vA7wJAYuztUtMbOcTeEkDui1XjQbX5rKTUDaKkuuWOo4clSH1GQDCLuKHNmRVPU3YP6TEk+nb5Tx9gUBgPdysdwRByosM5xeJ5sU2uUYO3faxwlFw8wQY/Glfm8lTv+y4ULC6asruSzLWavXhCKMrD9D4N/mPDjH8euaisPqLtqxGjS9+ZYzxt6s4GR59tShSrf3nIlprGV5ZkCjcq0aaC6NP6bgRTXXTQArEFf9zyFdPFDwix8Nn6kwaKfCL7HhAcOTTTmfnu28HJRffS5sVs+d/YqH8HCTnzGB7J84aXS+5jFxMKBGseNtbEEp6b5ZNg33klOEtBFORGJsy4dLSw==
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
 21:12:25 +0000
From: Priyadarshini Babu <priyadarshini.babu@windriver.com>
To: yocto@lists.yoctoproject.org
Subject: [meta-anaconda][PATCH 3/6] classes: remove ';' from the post-process command lists
Date: Tue, 15 Dec 2026 16:12:09 -0500
Message-ID: <20261215211212.585733-4-priyadarshini.babu@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: 3f18d051-a360-4fb3-fcbc-08df5af01e16
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|52116014|366016|23010399003|18002099003|22082099003|38350700014|261026121527099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261021123027099003|261022075727099003|261009223027099003|261021121427099003|261022115727099003|261022105027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: gb1PQTqMZ3zhGY+YAkFXOb1mnHLrcQubcPVhLGsMxoqv6TnTW1AfM11QBrWT7vxn5ZG0yUMIc/M11ILdIEW0lCGAuMyqltcqTWiiBs2PCXjitl1eV8UcyVySWT45EzpALj4aonqIZEKxCyxkEZNp3cOUGzKKuGTLFYsnqtXn8OjPrwZLF35g+DiivjUVyEA9uMkjJUm/T7ysDB0Df2h+mUMqC92h0Rxezg5WNqpAVekxh1l0ud2yAqX/Kuqt6+/8hdRpC/bxLfP/qphkK/6ZLNEpwi+voOLr1Qh2t/xV9QJvZRmYcK/PHz/247bgMb3StUuU3YJuqE4pICxlOmXpdeFriY/2ryI+/k6qQKfk6sr8fx5KL9fugrjpqDT/pgW3GisVUesD/rs9olpMpvwzrUhl8Vll47wkKa2I3wfmB/7RwaaKU1ky0JTatvQx4ggnxr8K9JgnDA8ItT0KJP4LKBOxUY0cOaMv+g/4MRmydK6OjsY3bDZ9BJMqfH7GrnA3sZhJj2qOscmE6JlWPfGuu+lQRMaHJwfMIFBErkoX0GYpm65PWnDpFqSFE5GTKu+4sdn4+3Pjj5SnF24Tx333qELg+WQkumABbouUCgVIFvr4OhSg4wWCB1kaRK7NY8oUUa58hRGYe4YziXUcJlUHlSct4gK2JaT07GCgWZOePRqRMj9LnyAlYEJkER3Z0neSgyUzQiPNo48yPGUM0gzrrg2cXO66w1haAYQZjPKHa2U=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB6100.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(52116014)(366016)(23010399003)(18002099003)(22082099003)(38350700014)(261026121527099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261022115727099003)(261022105027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?a2y/Xd7pTv6WG2OgxRA7XzLtyO+Qk/jri1Ul/r9O4sFXFU6FgSb7jDSw78YC?=
 =?us-ascii?Q?FRfLpj+R6jFQNkDrBnH4uTaPNScNr8xKtEVQmP4TPU5ZMUl5woO+Kj+6pO9X?=
 =?us-ascii?Q?bDaogWYnhykGcQhu9p5ijWhStUWiR3TvxYpK+pJhluwQQNvL9D0tIo2ntpjF?=
 =?us-ascii?Q?a91beoJ70dR/38M+SsmSklJJrgECRdxjbMBMvGkyEqQHUC/uIO/1ArCFmjFj?=
 =?us-ascii?Q?r2UW0ipzUYf+xjHg2VV8TV06UNBXSMcvy4PGtkxSaXvPIweKp2CvqLhQWS/l?=
 =?us-ascii?Q?4S6Hmazo72DFe6HVLl82Ie0YNckrV/WJkWtQ8uhJ6uNRMsZNyoulTtYK2FdI?=
 =?us-ascii?Q?IOxwl7ViLThbJ7OFN2w9nve25KCPklF61anSEPFU2kIALeg0iGXwHYKVYu0z?=
 =?us-ascii?Q?DQGIdQv7irJ1C+XXtNSIVEDfODJifWIZbIJIjwCn7e47xK67hPh5dzEedX5P?=
 =?us-ascii?Q?VcdBoh2EtgqfwyXpI9RkT/7OOBVSoSygbUKwWK1QUPxXogLZQcVBxeI+xqFw?=
 =?us-ascii?Q?hEukcgwOnsrf2ECtNDVEwyJiySiPsHrg1+vW3E8yEaByA/d8hwcTmz5Ue/Yk?=
 =?us-ascii?Q?1Mt1auoh4o2cloSz15/ofXbhRm/wvbae3oo5REK4yx3gZX19Yd+YZRIax7va?=
 =?us-ascii?Q?ERhDKuk4R7ExOdclYeLRCEinASZXMIqdWletoEFeXRO38YA9dOgsdDYYpwNB?=
 =?us-ascii?Q?mJNgL59iKH57bvopsqMZyuJnLSe++G69XKgKteNNDtrwNlUUl2iLPneJDXXh?=
 =?us-ascii?Q?Pa/MA4K6Sz6jSYeXIcu3SteOjaBYZUURH77Wdi+kf9alHPckBLV3x6BpvNJV?=
 =?us-ascii?Q?j6XIqlCmNd5YmNMUC2tjePiF+J65GHYcQ2Vux3IjQ7j50uHLZmLiRpuC5uvV?=
 =?us-ascii?Q?V5eHgf2ziDlpazC5212ZzRLtke7cZehW5AWskGqk9OifMh/WTPOsoS9n7+3g?=
 =?us-ascii?Q?Gh4lPcjdUzN/yKaNfK0xrBCb4EHZrm+Xgs5anRJqjUpm+6bWLF1Zx8o2BJx+?=
 =?us-ascii?Q?U64Tg+4scp4aOZ9zMRlzl/ZknYAwKJJk+Et9aqoNGI6QQPSspaqfBnXNXjBO?=
 =?us-ascii?Q?hgYeIrMcJUKWESJMB6nT9vtRNBBAu2pSiQGSTFNBzBhBRTqXhlIjN39SIGyl?=
 =?us-ascii?Q?wRvUkZJU+j3Y5W9f6ZUB6xalKMj9kOxNEEMhRDClGNBdwZPCJhYCYaQ+5QGt?=
 =?us-ascii?Q?4veDMooV9CjSQANt1DWQhc80R4NghdNHueMxzI7YOR1sGQc0CWzc0hzHRDKI?=
 =?us-ascii?Q?5lbYcn/GqhQXUehcCMUz2KdA1t5k1C9rwialfiABaKH472RkpdCKdm2rbLDR?=
 =?us-ascii?Q?fWa6WZiCnXKedqmsrXaUYlXBPThH95T2BA1ZIVw8zk67czq6pE50/2jf2lc6?=
 =?us-ascii?Q?tioCoy8u0+HLZadCx0z1fxJc5UDNCPHdyCPTWddTYG2uaYAOhAORDQfLdBFA?=
 =?us-ascii?Q?auhRRh9C2e6atkfr7Zd0XHUK+u9R4Q22g9LxvDwojos0jJojptqPwgs3fI3B?=
 =?us-ascii?Q?ZlueIhIBXTQSKk8B3JUnVnS1ML7DABlGH83NPsGY2JdZwmYRhFVZQfKnd5vp?=
 =?us-ascii?Q?60oQE0Q3QAdt865kMLQJ2rYEXzCxlYeGcNe0qDYVrWstOgojD3IoqIMdEjOH?=
 =?us-ascii?Q?32mWCJInosLrsmYJo+mCebPjvmz457ATcgy2GePC3CRTvtzPPa0MI5OQ++rF?=
 =?us-ascii?Q?6ciM+hfcVf/W1dzjTTLViNhM5jX7E9S2ZYsVBfCcX765uk592XgfxuX454pO?=
 =?us-ascii?Q?kJswupi5b75ooSsb3DAkT/yggb/t1wveQ4+lum7CiuCdDs3i05Jb?=
X-Exchange-RoutingPolicyChecked: kV1/AH2TYdpUbhKb6alJutH01mS3nte81+3BQIYdr6nyQdOVvGWWqlYAxrZHg7LW0xu9HO+z991b2YROyvdPY4a4Gc/16Mh5xN1iLScl0A/t2oMNGAQ6QO7tW75iNv7E8U8tsW1cFn6ZEN85INdcPBofWAwPU9+OVWkCGwUlH4xt3FMGgDv/eZWxQjYRS0FX+ustyVQtBwfnI38EOtAc9OYQEtGxVSfs+NuMcnmDFRFDlo62zlOxfqXdzsaKheuCRoNPR60EJgzQ0L/tBAAr5+6KuRS0Imyc3WEGtkH0kzshHBGQN83IY8D4E0C/6an9IbKy7YcwEWPeufFwzR/+vw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f18d051-a360-4fb3-fcbc-08df5af01e16
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB6100.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:12:25.5070
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XCmN3oRqqIv/xYaIJ8tG8OVpaZi8YpOn91JYpbzIKbPys6qHCwkWIfT3uiyht+V9U56eFUS1g9ESUE4VODrxjQj8ucYPm5AB0pfxdFeBAkrKRry946QLnThH2z/k/r3l
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PPF4F834DF7A
X-Authority-Analysis: v=2.4 cv=SvAFe/O0 c=1 sm=1 tr=0 ts=6b21ad3a cx=c_pps
 a=5Kc8oJJEAov4kh6pc/+VPg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=t7CeM3EgAAAA:8
 a=w-2tSXvD5aqBjx0qhQcA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NCBTYWx0ZWRfX/11XNLnI95DP
 S/sun9zqhRrOrhf4E+S/Wlw+Xk+rne+Mhrfc6WPzwVZa6j9j5R+d0eZkSzGoSxLMBDS1FKPumDz
 V+RJZdNrJ+jzy9McdP9dKJpMBLS1D1k92RMxW4hB7EESL6Vpz+1k8gqq8Mliu6GjBlS3c8cntzb
 nI1hG6mZEnYowxyX5ihPfPYQo8+Dsbw+vaX2xE2gtM94TEwBZ6Kdug5EP6yQLqT387IdfJG7mrt
 hHVG+WV2j6Cmda9vfsK3lEFfR2fFThn3YaFkninwuITc4N0scCbb6V6RbgAGbIG2G5j2Rm0uGWt
 RBC9ShuZXS3orNx8DnA0XubbuHVvPBSfZXreiRgBMBcClgk+yPPEA9szsIL7aDPDgMiJsMGK/1g
 /zNW42wUQg6hqBUKRZIKGjrem7FjdxVrzIyKBDGn4F3zt+QmhkqZqJBrO0nlbaBNOoVhT4nh7To
 hgsLjLG3DZ36s2n6q/Q==
X-Proofpoint-ORIG-GUID: umlFyMrY_QM-uAGebsbK6WRUrOJt2xY_
X-Proofpoint-GUID: umlFyMrY_QM-uAGebsbK6WRUrOJt2xY_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NCBTYWx0ZWRfXxzmWveGTT/B6
 ZtUja4y6HXj4WVMvx0ZOhLvmxz1o2uxgxpPC9lRUMnXgtlpDSG+DBh/1y7gIWwVcEJZ+JvEjQcQ
 AsAdm5F2NU8rAy0Ki9xsZ21ydI3+okzFrJJGUSKmRNa1AFbHbSuQ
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
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66848
Content-Type: text/plain; charset="utf-8"

oe-core now warns that RPM_POSTPROCESS_COMMANDS and
ROOTFS_POSTPROCESS_COMMAND contain ';' but are space separated lists of
functions. With the ';' the functions are not part of the task signature,
so changes to them do not trigger a rebuild.

Remove the ';' from wrl_installer, copy_grub_lib and emit_image_env, and
add the missing leading space to the RPM_POSTPROCESS_COMMANDS append.

Signed-off-by: Priyadarshini Babu <priyadarshini.babu@windriver.com>
---
 classes/anaconda_image.bbclass         | 2 +-
 classes/anaconda_support_image.bbclass | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/classes/anaconda_image.bbclass b/classes/anaconda_image.bbclass
index 7422786..dbd041a 100644
--- a/classes/anaconda_image.bbclass
+++ b/classes/anaconda_image.bbclass
@@ -1,4 +1,4 @@
-RPM_POSTPROCESS_COMMANDS:append = "wrl_installer;"
+RPM_POSTPROCESS_COMMANDS:append = " wrl_installer"
 do_rootfs[vardeps] += "INSTALLER_CONF \
                        INSTALLER_TARGET_BUILD \
                        INSTALLER_TARGET_IMAGE \
diff --git a/classes/anaconda_support_image.bbclass b/classes/anaconda_support_image.bbclass
index c2560ef..42a2f72 100644
--- a/classes/anaconda_support_image.bbclass
+++ b/classes/anaconda_support_image.bbclass
@@ -5,8 +5,8 @@ IMAGE_FEATURES:append = " anaconda-support package-management"
 IMAGE_FSTYPES += "ext4"
 IMAGE_FSTYPES:remove = "live"
 
-ROOTFS_POSTPROCESS_COMMAND:append = " copy_grub_lib;"
-IMAGE_POSTPROCESS_COMMAND:append = " emit_image_env;"
+ROOTFS_POSTPROCESS_COMMAND:append = " copy_grub_lib"
+IMAGE_POSTPROCESS_COMMAND:append = " emit_image_env"
 
 inherit features_check
 REQUIRED_DISTRO_FEATURES = "systemd ldconfig pam"
-- 
2.53.0

