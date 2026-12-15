Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5770.1797369150249320953
 for <yocto@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 13:12:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=IdEu5tRQ;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6809161cbf=priyadarshini.babu@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH0wjv482251
	for <yocto@lists.yoctoproject.org>; Tue, 15 Dec 2026 13:12:30 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=PPS06212021;
	 bh=BZwrpd2e6FuiO5Ntta1zKnrTiz/iM1nDFLOYqpfFy9c=; b=IdEu5tRQB1bk
	qm2AHMw1yoCsGi/u5taRgUx1PmorGwmQTpTF309OPBmdeDfvUH25JL88bwcRbMR9
	ETj0R13G6FlBIHP8rhlDXMiDVD2/nagJ9Ub1IWU9oWxUFzA7OARouQqRhNK8FJsP
	SDj9pyk1PmavToIMT7n2gfIKFYif5EWtnfcBhGbOh5tEgdK07t90irwTI38vGCtd
	cVLcY6Hxem6WGTLanWzEslfLgROkEVZ3ta/vwjXz5J7aUGvnUSqDMiaJTYLx8Uqt
	dJswqLEqxtOSTUYOBDyYHc1KNMZTl7iqVeL/SRBqhfxEz8bXgKAE/G+3WTN9FG3b
	EDhRExkB/w==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11020084.outbound.protection.outlook.com [52.101.46.84])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jh2e3vfhs-7
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <yocto@lists.yoctoproject.org>; Tue, 15 Dec 2026 13:12:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cHu1LIgcxWYCpQaMdxq8WtkmFgzNtmb77e7oYXgZy6zulm+FIge2WDTzm3k360U46ugj0VYOJZvkkTrtai36L08hIDTAM+ZJSZtN6tK78sFHWEKcPu3gm4uLRLZluJOdufHoR/VHD37nrH4Y5tnORx3e0CaSg/NFGkasn58WdQVPQfh+dBu+tMozedX5XThLCPCTycE58EE9cayPPeASWBx4QfRF7GIlm1mHIKr8yiXOyg43WJ70xR++i3wlusp1Mp7G4cgLgpy6rp6hXf6I8bRa0exOlhvxhtbGS5ufC0Z/hujpjV5CnfFNY5LlzkHCKk3vKcQ7/y/LnyQNFJJboA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BZwrpd2e6FuiO5Ntta1zKnrTiz/iM1nDFLOYqpfFy9c=;
 b=hsnkLeeDJeA3JyDyGUqyDI/1tyn0r7Sx3poPUDgFDYIa+N6ITA9Rm6qOeFCrUdiu3USER1FWGJi1ipmlfFqfp38tlyoq9wjaULZs538YuoHlko0+2g/Sdz+wApDeVsMqvCCp2MqA/n4se8Qzf9AoDU0b/SMCu52btN5ZjVaXDZD2vOGCx88Z8dZavgQe4LK5IypMEZ4uFP8eYSI1R2yvqrzdKFE/gXH0VTemc2GwHPZiiSjGIiPmJMWBAbxbET0ioVXQWPvGhzBr9n5eUYfPZK+waZaMQO5cW5g+Mxzovz2VOdJOPqPSrbIlYmNh/w9bg8v9IJV3ryaVFjlnz0qe2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from IA1PR11MB6100.namprd11.prod.outlook.com (2603:10b6:208:3d4::16)
 by IA3PPF4F834DF7A.namprd11.prod.outlook.com (2603:10b6:20f:fc04::c6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Tue, 15 Dec
 2026 21:12:27 +0000
Received: from IA1PR11MB6100.namprd11.prod.outlook.com
 ([fe80::eade:425a:c227:5988]) by IA1PR11MB6100.namprd11.prod.outlook.com
 ([fe80::eade:425a:c227:5988%2]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 21:12:27 +0000
From: Priyadarshini Babu <priyadarshini.babu@windriver.com>
To: yocto@lists.yoctoproject.org
Subject: [meta-anaconda][PATCH 6/6] anaconda_support_image: use a boolean for the DISTRO unexport flag
Date: Tue, 15 Dec 2026 16:12:12 -0500
Message-ID: <20261215211212.585733-7-priyadarshini.babu@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: f5732e63-7359-4c69-2a62-08df5af01f4d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|52116014|366016|23010399003|18002099003|22082099003|38350700014|261026121527099003|10067099003|56012099006|261028144727099003|261102123227099003|261102130727099003|261026140227099003|261021123027099003|261022075727099003|261009223027099003|261021121427099003|261022115727099003|261022105027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: VuoEo0xSHJDFpEYOk5dprLWlEaGhI1tDEFMaej4FkUEjwKDYAI5NGa7oHwOJoj7UWXS944UybjNsN0C8YtuIxcwn+uSVh3uLYgEfDw84L7cDfSgK0D6OumwuZlNrXIffd+ureSFbQ+vjx8tRg799nDgkRbMc/X5KSFqRPVnQRXPLQuaxvmLpVBrbbMLnwZ5RD4F+WSuBuvH2mqdhh3oUj3zmcOdp7Zwu6un3fWcsynApiH+vVHfJc6zZN2C8IVorw9I+GM4aIi5fK5umyp4hh+K7GINJE7Ywc/N2cn7dwXA5uPRlUVwSpK0rXTiq+XwywcxW7vd7TxThvpJnkJC07nGSqvECSdr2f3Q74C2tnYGwZ9pP0A1feWMBwPxzPsIC1L3Pat3jhhWXYLbk2nIVjC5lBbyUKloBDte9jxSCf6vTnxWv86KLUWb/atA8VIdjV+JuBUk8EQINQJLv2wXWAuPwlDWSARidDKEeHpqTvjheAmuroj+Un+D+SJT1npJyR1Nj7ShuBmOPs4afck9L9GtdwIVXSoW2spzfUMWxTTWWXzpw8EAKDQvilJsfWdw1+dpNxCExmZ0HDa06qG066fSS6dcqHCjFDsmC5I/ds44isvtRrITCBUMh4RUU5sP9kKPEW9UZrswWK6eYnkkZqM/xg0wcGQdd3OHP0BR6XXr3i6a4iFI8VQ0TsHYpOcHsHxQmuK5x/uCOREv7e9pmY5bEl//O8lA2PVsBRec6Fkk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB6100.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(52116014)(366016)(23010399003)(18002099003)(22082099003)(38350700014)(261026121527099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261102130727099003)(261026140227099003)(261021123027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261022115727099003)(261022105027099003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nmI+nA+Bmtp0+f0xvpFovuhllO0v7M/BVeB4KMePu9EvP00dD4I8SQeGBKYo?=
 =?us-ascii?Q?pO2c01ywrOdrLFJ42kqPbdsYCNDOPhKPAeOaTBGeGUS7vHZ7WFD+rsljT0jl?=
 =?us-ascii?Q?z+a7uykD8G3Yo38wJcmYi4rcRRvnVSyiE0L/KTXloKipLsUcQxjR6C5Ri8Il?=
 =?us-ascii?Q?j6IH1129U/Ixw5f7eazsaLm7j5BEF1ooWQiJOH34Ey0Vooq7Se0SNbzDg73T?=
 =?us-ascii?Q?YcFUKpQMzxI8WM5Cf6uN50xhC8P40lgOnTCUuVwVby8l3fJJA5vqvSfHayOO?=
 =?us-ascii?Q?X/iVK9uU+IPtrc0ehko1KbF/qxp7jm33ePGGW0JbFh1Bq8LwiNuB3swpxgr+?=
 =?us-ascii?Q?8wh6brX9DClBUHxUnf5Tai/lD4m7NYr1IxvGHf05sByLYzvzIIJCU3VxO+hc?=
 =?us-ascii?Q?VALu0gFsVzt3QeXgLx38k7jf9fJaP5s+oVVuMCvXhyDa1ulri5CW37sqRTkX?=
 =?us-ascii?Q?TnBn4+ZC4CcBYz8Ud7k+fQl8o5knWX1sZ4yirbBSZbr49lNQ7lH9Hv66WnVl?=
 =?us-ascii?Q?w7J+JUP10FtGl/z+xA0pfZjupEbDJAojcGagayfYy5qss3lX3/JCex/yAygY?=
 =?us-ascii?Q?FK4mqzbLX4i8LuckLaVlUtqz2qseYCYpkJ9Xi/V+70MhYzakZHtvsbg1UpbB?=
 =?us-ascii?Q?D0XN1IoFhWyGfOJYDIx6972FUcWN6pjv9NcBtzG84ldoGh2sabP19XAqaaph?=
 =?us-ascii?Q?VpNlVAAzSDhHVAUTUnyqTlPM8pxSiuVpbz6xHKJM3dzMT98XgeoXDc+EBpAe?=
 =?us-ascii?Q?d6OoMcqwA4KOuD2C/ePkeOM2RcSgdDEm8MIqnbPGCEU7goPDe0JGVjZKRQLU?=
 =?us-ascii?Q?l6eRGFGEuq6ERHXpiANL0uxTVoKu07MvNfUAyQpnc7q/n+34abLmro6W8m7t?=
 =?us-ascii?Q?LiVjws8gyAk535SvX/XbPDosgR6HaXuQc4LaDHW5KXv9YnL8n3d5UThFqz2C?=
 =?us-ascii?Q?Vi7zwbRKKnGGoe8ziMtx9uQ3UcG6oBjOLny8g2pkXU05j5jTCFypmqomqxFc?=
 =?us-ascii?Q?svqqMTGogz1O9Xw4koAm8rpa4qI4rPRcTl6wfnRjelGQ4C6IVHymH5hKetiY?=
 =?us-ascii?Q?N+3YZ2/4Y0GbL1ZCGF8stqaJVSE+G1yjR+6wt9vfMU48kQjXOAj+5T2kIigO?=
 =?us-ascii?Q?fiGAAs94r03d04VmWIPCrTuTOuThBVKgi5zkgVOyg4YbtVsE4B9PODqrACBQ?=
 =?us-ascii?Q?h1iKfPhuv8safI2z2KxSQb/yMeAwumV2kl1BteS+4EWLQsMhLDgxRz2Nh/8l?=
 =?us-ascii?Q?iViYvOWIfDfibHt6KKSMMeV2BOdBYfHIGPTMLOHe9hhT76ljx2PfSJRYIrgI?=
 =?us-ascii?Q?RdR5MAr2g0BgScWgDln9Ncki2UlHCoG2tO5NFeRxRh9xOToCNWQLuQzGXsI7?=
 =?us-ascii?Q?wmaQDvtvBNRuLbBqyFMvyUAbxDIg0tRSpS+3bcjH5D1ECC5Uo9CMLruCE7Ly?=
 =?us-ascii?Q?nuJ/WqTcAfJky08as23WSc/HsZZQRxdfO6hjnPd67xBr2BUAy5f/RWZ8j9MW?=
 =?us-ascii?Q?oxzOkxSLwBU4iLzcX5IiSNX4dZ1YHtjAxbVsyRCHi48P4VXa6PV7TM9N/1U5?=
 =?us-ascii?Q?9XtMWaRvobZu44C00SOAwMMCU1RGC+dIi8ZwikRiwivpWaOfr+YWLoHXuGU9?=
 =?us-ascii?Q?/xZHmjdF9p6E8tPP1pp7aOR9J0cdzm1tWjPAzBBdwqKTuro0LwqwFc29ydyu?=
 =?us-ascii?Q?kRGGOm8GALLOZn6hQQOQMEL+Rx1fVc1OvIl/sBUVd2PUiOPmXuuqRkQ2rpwP?=
 =?us-ascii?Q?I/G4Q8vnnUXypL95oHjIG5scLMS95jHRyl3rM+tgL/asdazu6aDr?=
X-Exchange-RoutingPolicyChecked: GBCekTVaeBgz2fL8hiCI1umPmsLFreQsVnwobpoRxpDfH+GgKb6GJ4Xd0RnBnPy09aZ/s6gUrqQnm8AecsBn7Iz+Z9qV1CVlioylajlSMc/aiRn9K7QMbaBr7NQSNDiprGkvvbB4C1ilQqY+UtQVCgmZdjm+AUXhyXsHL/wsiTdqOIa5Ksu7VDU6F6/240XvJ+HQaeLTQt4l9RKFWN1G+XGksbrq1VCem9tIn1DrnD5yUSl7Sioqqs11T4500MHKl4sK79RIWIpC0YRkr+/966IrF7VafGp/PId+pPtdNdpnWFA/QWA2HdNJuxNVeRfM0lVT+CeKtq/rFdVpeTMSNQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f5732e63-7359-4c69-2a62-08df5af01f4d
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB6100.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:12:27.5914
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YPUnMeMURo4akMQ01u1qw42ibN6EGPGsxTOF/+Tm523/4qZWBKMCRTQ4sMGD7As4t6roTfyAYIo0aP55w5j63DShrYkU+gzk1QYc4SzKD1Uqr+Gsas5jAFq9sbZNwnNh
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PPF4F834DF7A
X-Authority-Analysis: v=2.4 cv=SvAFe/O0 c=1 sm=1 tr=0 ts=6b21ad3d cx=c_pps
 a=5Kc8oJJEAov4kh6pc/+VPg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=t7CeM3EgAAAA:8
 a=edWTfGaQFw_JvZTF0X0A:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NCBTYWx0ZWRfXxP1Akn6cWKSQ
 JVkzSWO40gs+YgQg6n1lh6ziVZNSKOaAXwatj8W6q43ZhYxSTIjE/nJPTYekXh1Vzvml93VKxwJ
 sJNJIAluOExcEJf3ob0hyh0qfGQH1YsIQ5Tn4MvTZ5M5oad4Bq7j96UFbWHQlLbzJBZrk0tswC/
 Mc2/MlTgK6GIQd0qR36NUPGIvmzzTTnPi/9yWFMQ7yIJQFlS4+fEx9Um7p6Dt4k3Jw/reaYK9Gg
 YpZ13ahC6zR7jHZED3SxilsftbcNJL0C08Sai3uauY8gf9eBfgVEWmtfibUenKZsiwVfthh/XHG
 KcwuhuQf3ehDxV1ebEAsdvzICExuGbLwiQWqRBgYuRve5sDCY1eNlnB2Yyx8d92Z7nnizha4jea
 30F4fmxY7CE1vxsVcZZkPlLliq7Dd3Fc8vx9xGLo5Z0E7v3tzY9b+kRfK88C1EBKB1C68ZB/T2p
 N3xsSC+ekC/uVFmTgnw==
X-Proofpoint-ORIG-GUID: 64RDQTmeonpETKzuDkqBpkOv44fO-VOg
X-Proofpoint-GUID: 64RDQTmeonpETKzuDkqBpkOv44fO-VOg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NCBTYWx0ZWRfX8DwhAJSztERb
 MtXLRFVz2IsYOw0VlRfJBeto0+/job0/NSpSBXDZKmBdyGW3ZNloP7mrdoZv/u9RVCikvHjrhea
 0D6482tzInxw1KejlszAQOCGXKLPig8JIUqJX/SdFGADvzlQvq0H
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
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66853
Content-Type: text/plain; charset="utf-8"

bitbake now has native boolean values and reads the export and unexport
flags with getBoolFlag(), which raises a BoolValueError for any value that
is not True or False. emit_image_env set DISTRO[unexport] to an empty
string before calling bb.data.emit_env(), which would now fail the do_rootfs
postprocess of a target image with anaconda-support.

The empty string was already treated as false by to_boolean(), so the
flag never had an effect. Set it to False, which keeps the behavior
(DISTRO is written to the installersupport file) and works with the new
bitbake.

Signed-off-by: Priyadarshini Babu <priyadarshini.babu@windriver.com>
---
 classes/anaconda_support_image.bbclass | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/classes/anaconda_support_image.bbclass b/classes/anaconda_support_image.bbclass
index 42a2f72..f04c97a 100644
--- a/classes/anaconda_support_image.bbclass
+++ b/classes/anaconda_support_image.bbclass
@@ -25,7 +25,7 @@ python emit_image_env () {
     localdata = bb.data.createCopy(d)
 
     # Export DISTRO for installer build
-    localdata.setVarFlag("DISTRO", "unexport", "")
+    localdata.setVarFlag("DISTRO", "unexport", False)
 
     dumpfile = d.expand("${TOPDIR}/installersupport_${PN}")
     with open(dumpfile , "w") as f:
-- 
2.53.0

