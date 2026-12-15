Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5788.1797369149664699847
 for <yocto@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 13:12:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=hwkhdDf0;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6809161cbf=priyadarshini.babu@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH0wju482251
	for <yocto@lists.yoctoproject.org>; Tue, 15 Dec 2026 13:12:29 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=PPS06212021;
	 bh=rZczgpztMrfezTTx5+e55v3Z8bVjs8yM8Ybw+IVatsk=; b=hwkhdDf0FFPR
	ZRS6kuqiEly8di9LqUKMzg3+XMu9HRgTdC9VXnOIZwEGBzf06QJUQvayxj2m1eMe
	j0pOqER9cCudS3j6MRBKQVrcA4AFP6Ed+Fxx9Vd2GsTFNymUl7Xdefulk+gaS4O1
	j54Rblk707qnpv/UD2WNo+Qt8kNDwnEL7UVORKteGv7l6hEmT3LmON+YNcAk41or
	xLPfW39m/dnPZuod2hmd3EuCDmwKPVLhS8hrOXNUbSD48e+nes2TWZAflQ0wkweM
	2cA3/uLSAHcw/O5S0OJejU5wUv5VXq2WkmW+VuCTUQlYYpwdEk6X+q12LM2NsUqa
	Oif4GPtghg==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11020084.outbound.protection.outlook.com [52.101.46.84])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jh2e3vfhs-6
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <yocto@lists.yoctoproject.org>; Tue, 15 Dec 2026 13:12:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TIc+ya3Pp3MxVfiOgQENuwyuvtdwTO+p/RO6eYoCvGmY6PT8YW1eqc4qrszDvhencYFgEE1sEROrqG8k5pwTjGdQ2NyzOwmPzGQSzNm0j3Fy7rCdWApsXMybJHoCUfUrBK5Y6ge3U50DRJK+yHv/uo/LTT3NW0+zLFc8QX5UBESik1zLZNWXyCgOpuetC0gxiGLMxW6SVIpIMhzpRHmYdA9rH/NcknV4Pq/FenkdBbmWnL/7caTiiyVk4W34agPW5Ivx6ctEZI505JnKAIkbNsRV3jtguTAEu2hjoSDa5PiLeRNnU+owTu+kByacvJqATwCOQB0PD5loUdYq1oCC3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rZczgpztMrfezTTx5+e55v3Z8bVjs8yM8Ybw+IVatsk=;
 b=eUmRjh5NnqoLZ2HCSilIiBKqWuxkdlnjAOkuiOQpPNp9DJmNi9+IqPx+w11fndez4FLwAzV512VB9cPSFRde91x2FhY72V8+PwaziMA22/sb+WtFKSwF+qEaZkdNtn1DsTh6gPgDef6n5jnB9zKv2IVQoLkDzB9JYbkfTS7+yDHsV8jaXhoOHh4BijgPYftRwVm7OqpGAM4VI3lrgbCZr4dnPuTsmItcBw41V/rE3b0uHQejlQ6F5TEwlphZ6PWUNcpKZp8qObX/rSbw5h3DqnzcagCUZUJvtNqVbkH9JRCFIFk6yiK+mM+A/Dj6eXCnw2vlWxbYyVU6pHhII9tolA==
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
Subject: [meta-anaconda][PATCH 5/6] systemd: refresh the tty2 patch for systemd 262
Date: Tue, 15 Dec 2026 16:12:11 -0500
Message-ID: <20261215211212.585733-6-priyadarshini.babu@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: a6fc5281-cd92-48c0-7461-08df5af01ee5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|52116014|366016|23010399003|18002099003|22082099003|38350700014|261026121527099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261021123027099003|261009223027099003|261021121427099003|261022105027099003|11063799006;
X-Microsoft-Antispam-Message-Info: PcY9qDP37SryWfKBqFtZ00YDvjT3WQv59hp5Px58ERaWpB3w1mk8Y/YlR/p0OLVxy3+JSZLWByZpqDwL6euyl6Ol2ADwOJo1xnLWHT7UZX4QK4rYR4Op9QQxWJ0u52CmatuCToYlHq862r8OCTpfM6a7veC8KHlvwZR4gbAZ0ujj5UXLwNzpBfTQdzY7wA03w0hAMPrYm8SbPuRNpwa6SjnXt+ozfOc7BVfl8k+4q1JJZrHdhs1AP7hYMT/jU7mRPtMe8EeHKFI3BXLjYRhuucU9A6l+pZtSzMqPJv+vUuPRKvcLus1tynFtqSuGl2rUCdDBugfHZACa4K1b5CxWRBgZK0QXXui78RHWTIym0kk0Tx+9dYHXWu3TWZon4vFdVOLNwKEm5fStiprnMResOFkNPqw+E4Rn7Pr3neiRvTN0Rg+Ew3nC2Iv+doZjCOmHerIjNB5zrIFMw1ojvHFkm4gfiojbGRj0f/aRe/4B5IMpj1IBeu1euMATHsa5saEeKQ/F/dFMUhS3hb2fuXnd/0FbNzAhfljfx5xMJ+cpoX9pXhxyoCONOg/8VdVtC9/qO2sIVujgZB2nEfudA49IeWPDoFNpwCnYNeFB9f9zu8fv+KaY3wcxmwgusscGcUExqHUmVer6DMWLTa9K2wCJ+Ku1u54YzGBDmpIgAi8xk+IsadZ+B7QYuOodXh5s3VUkquaVf91naGspycUdC9/zEPUNxk779NPl2EsngYo8rBg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB6100.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(52116014)(366016)(23010399003)(18002099003)(22082099003)(38350700014)(261026121527099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261009223027099003)(261021121427099003)(261022105027099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CJmrtJgpJDzIueNGHBWg/Nf6YomzGU/8UTDlL1ydKbbwj+Tq1zLs+dHvxV+0?=
 =?us-ascii?Q?6A3o2hZLW+D1gVAlKO+PhSk+hXkT4Iq6STM42/ICrOyfsNgh28RB9C5XZU0c?=
 =?us-ascii?Q?BPSbDcfKwAL2U89DerkZRmcCPY54m+0TUBDBHn+f+tt2SWoSUISu7aMv1JW1?=
 =?us-ascii?Q?4sDrvzHsdDP926eNAJR1DzzA1BTpT17xjYfNlxUoMuHfS65NQjq2y3Mrg3Po?=
 =?us-ascii?Q?3Qwswc3KTMmOpMpKME/QkeY6sNmPoqd4KOYzYYWGz02ozkLBksEdi3CWfrUh?=
 =?us-ascii?Q?l+2IPc9EgSyVcum7y6LS00wtoI3sCRTQjtHq3JHCuNe+AT6afKYDBTjdYri6?=
 =?us-ascii?Q?Ha/CNLgagsrZmApR7ARmCqXw6eqkKb2Z80kXdLOcgoR94kX0vOzQt787Aumh?=
 =?us-ascii?Q?ywYwcCyHccifC1JK0c0TTCyFepNdq74nG1eO2B2san9MFY1+A8e0qGA34sPi?=
 =?us-ascii?Q?UY8yzJKAakylLED8sb1ySIavpkrA6TYMUB57YRrLbWlBWxfkw4FBx64vZH5f?=
 =?us-ascii?Q?KYn5hY+EafoGqupWG9hfcD0U5JT80kzWyBTH9uxYs5qUqWJWFEEMnQcjRNqB?=
 =?us-ascii?Q?lXnFeIBICvEuoJHquHGUTookw1mFr3e23ux8xuCn/HGS+EiwFLy/eySdq5ly?=
 =?us-ascii?Q?ZVI6wI0kWyD1z6JfG1Xoxeo3zLgvMNiSROB/QQRawv/K0N3cfk3/rZTxTOBZ?=
 =?us-ascii?Q?hkeWKcF5g+S6zplzUINP8ZvntftASulEAXLmOOg315PWOVkfEjmioIcmwtr3?=
 =?us-ascii?Q?fajHFxD4t1Q71WIG96h96lX4OQMKJMmYS4rLkQDasUpRTrMidgHJFhN0sYGG?=
 =?us-ascii?Q?lIgjvUJ7Iv0V0b04oZVjBjxTkIKlR0fVWdT7w+11QR72hdfdSc5CALQiLYZp?=
 =?us-ascii?Q?UBIGU5SRQAknOa6ZEK2AhqTec7mZoKPV2kZOUey0sg9/A7Nnteu2Dq+ve/18?=
 =?us-ascii?Q?swLdM6C0cizmzWzxGY2DMJFMkO1ZUctpIInClhqjhiBqN6xLdw4SB2bDvW+x?=
 =?us-ascii?Q?7SP8m8nRcCxI4+k6AYXw2igVTh7myErhAgm5ZeP+mlO+5a7hcug0vs/w2fd5?=
 =?us-ascii?Q?jRxyE1zZpm+H4c4UI8kjPC/hR7vC/4wh1HaNoVLxDzcMN31Of+/iX1B4Gltt?=
 =?us-ascii?Q?ljAjNd+HabDcFQ0ev7pTHWFBMiau4xLc00rRr2sPe1aFo/i5v4zZ2+Ip0dbC?=
 =?us-ascii?Q?TrKAhHKZeeK9/LSh3tAeeAYgYMZWQ+ScZNh2xo03W95IB8Pxp2LWalzeTmAY?=
 =?us-ascii?Q?3qR+S0X6upUmJPjCD9mLYWr8tr9cg1ZHQlYBT9itoNbRsKl4HiPNyOqvgEOw?=
 =?us-ascii?Q?1tOgIFdnK/2r3oKpNYTh7Jdq9MnE+YiErDH9IETXOu732sztpBMnlU68u0uF?=
 =?us-ascii?Q?IdecncbJFvQ0WJkIV/X/MwsazuZdyKoR/8Z3zysHRvV6lOqas1l49ruxNZYQ?=
 =?us-ascii?Q?Qqjz+NBSV/bFnb0YKwux1OEdeYtYLkxc7dZLO/tPt8nUyp88Fn5rASfy5kRL?=
 =?us-ascii?Q?xOIKLVE9Fz45dRQm9v5LKZ9OEmDMKOvBQr9nRTh2rw7LyxWyejqGRztGQSOk?=
 =?us-ascii?Q?dx6RYTNfiGIS0ZBq7My7iRWqwIvIoxBmb5P16+MLUUyHyLUd4l4vxEb8x0Km?=
 =?us-ascii?Q?eYkIf+ugUXJQRY79r0fHEg+4LvPGpaW/Z+qgk4hMUxjV6So2oZtfjJd0KJDM?=
 =?us-ascii?Q?YXWl2+gnsrKd4/ozxmvGAxWA449GPlkpdJ/WoqYQqyTp5LGGE6OcWyM+YTUg?=
 =?us-ascii?Q?RflzKk4lrXE9mxOIzXXMWO+VMNkhoT5xr4UtttlFjc9a2tauFHIB?=
X-Exchange-RoutingPolicyChecked: Bbb44PmO860R16drKRbgoWfye84g7lxqf84FpsGG0PV/4pa88N8qRQDsWTZ54RdBi9/EgBGMWimlN3H3j3r4otDA3b1Ie+EE6bSc9RFvNFxv/q6kWOWNqN8MIfhbM5CG2w1esk1Qu12hJHFI2tTdwxpoAAld4y7tNA++ZQRfNdq3pNdiM40eKURK0iRcZdWTLylNH/oCYWQJBpaaMfN6RRYrW5au55FupVvCth606wCvbPT9RLMYFZ36O3PuqXiUL1E/JiAmEfSBxhsNKhLkKQXJaA1sYvEWJYj2tz2tUSTnj+9CsB8Jh4R/g8s1jEducrfVuBin4OB9lxw/HcESgw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a6fc5281-cd92-48c0-7461-08df5af01ee5
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB6100.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:12:26.8601
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8xuKv1JNLdIzGRy0aXQfpaeOamDSFIPZ3IRjbQXv3FrwYUlKIkpVOAzJDyLekvwYisuFt5pRGq7fJR+nMULIUibOr/lV0IiIIc0psqTNMXfsKfXu6GwL+6MUQwEaxuG4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PPF4F834DF7A
X-Authority-Analysis: v=2.4 cv=SvAFe/O0 c=1 sm=1 tr=0 ts=6b21ad3d cx=c_pps
 a=5Kc8oJJEAov4kh6pc/+VPg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=t7CeM3EgAAAA:8
 a=AZ89VlyJ2JMXaMFd7JgA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NCBTYWx0ZWRfX+Ny9bhFnnMog
 i5nYp8lVy6I86s2OlrEjtbi/zW/+YpcTQesbnd0rrsQ0Ght5y6qw50Q4fGPN4viDjT/0aaR8MTo
 FNNNJEHFGxCTuDbzo6sdg5pexekhs3mnSA7t0CIj+mxh6zTCWVA1N4NO88lMcvfmkJ9qVXpkIG5
 aYI4FKwo1t24WaYzT4RUYNxv65ByZMd9YvPTn8R0ASRphTjaJAAiaxqOAv120dT8T+i2OE9AgVq
 FHcoJ4yGBq/aIXVIIbdJoljvdrK/tTtnHGkmxoUfgN37ZuYCFpHi+XxmGiawPs/JO0KslD3zEmO
 YFaW1YTJdM9jswH+P1F504/bDk2tmohLpN/hdI5FIz0ONmcX4FvvrdtrgsSRtjVzH2kd6K1mdHi
 AXog2NXgYkC9vwS4QPYj6YSQa7OJzvsXhKDJoL7m30076aM64Qg7j33y4JZh9RP8RsV0wHmAYJq
 o5AubI24Uh+NQnF+0Hw==
X-Proofpoint-ORIG-GUID: VUovRKydsQgxR-RM8kcBghmDcSUbS18O
X-Proofpoint-GUID: VUovRKydsQgxR-RM8kcBghmDcSUbS18O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NCBTYWx0ZWRfXzJ79g+/9R0ve
 5yncssAxhs/TN2WaE3oevevMRXpWldxpNpQmpxDezC5RhGpftuTui0EnK+NC7lJ9+u+Sony6dj3
 Br0we1zCivgzRIsVoxo/LkryHmY7GTHadPHIY/nBmEmN9ewUjoo3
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
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66852
Content-Type: text/plain; charset="utf-8"

systemd 262.2 added an Alias=autovt@.service line to the [Install] section
of units/getty@.service.in, so the context of the DefaultInstance change
no longer matches and do_patch fails with a patch-fuzz QA error.

Regenerate the patch against v262.2. The change is the same,
DefaultInstance=tty1 to tty2.

Signed-off-by: Priyadarshini Babu <priyadarshini.babu@windriver.com>
---
 .../files/0001-set-tty2-as-default-instance.patch      | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/recipes-core/systemd/files/0001-set-tty2-as-default-instance.patch b/recipes-core/systemd/files/0001-set-tty2-as-default-instance.patch
index 936f95e..5658478 100644
--- a/recipes-core/systemd/files/0001-set-tty2-as-default-instance.patch
+++ b/recipes-core/systemd/files/0001-set-tty2-as-default-instance.patch
@@ -12,20 +12,22 @@ Signed-off-by: Hongxu Jia <hongxu.jia@windriver.com>
 Rebase for systemd 249.1.
 
 Signed-off-by: Kai Kang <kai.kang@windriver.com>
+
+Rebase for systemd 262.2.
+Signed-off-by: Priyadarshini Babu <priyadarshini.babu@windriver.com>
 ---
  units/getty@.service.in | 2 +-
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/units/getty@.service.in b/units/getty@.service.in
-index 78deb7cffe..de1f4f52c6 100644
+index 2a7ff07..f59fda5 100644
 --- a/units/getty@.service.in
 +++ b/units/getty@.service.in
-@@ -59,4 +59,4 @@ UnsetEnvironment=LANG LANGUAGE LC_CTYPE LC_NUMERIC LC_TIME LC_COLLATE LC_MONETAR
+@@ -62,4 +62,4 @@ UnsetEnvironment=LANG LANGUAGE LC_CTYPE LC_NUMERIC LC_TIME LC_COLLATE LC_MONETAR
+ Alias=autovt@.service
  
- [Install]
  WantedBy=getty.target
 -DefaultInstance=tty1
 +DefaultInstance=tty2
 -- 
 2.8.1
-
-- 
2.53.0

