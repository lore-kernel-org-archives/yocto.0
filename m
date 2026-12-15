Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5769.1797369147077800292
 for <yocto@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 13:12:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=QYDviH7T;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6809161cbf=priyadarshini.babu@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH0wjo482251
	for <yocto@lists.yoctoproject.org>; Tue, 15 Dec 2026 13:12:26 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=PPS06212021;
	 bh=JVdQl2zFjPzolUfdlN/8ppwvVmxbxFnz/EoLid537Pw=; b=QYDviH7TY5FN
	fqB+F4Z9PTp+csQvqwKUmVoGFLBQyVVaEKTZ54QqkPSwXhJ1AvajTwRb4NoKmBt7
	sjotVr7+jdQRWCoWhkffX2ArnCOd2p8ifaqkUTczFchgdCi2hjlAUZp+tWLsRvfY
	N2lFwuLwWwp1q+3GZ6Hm7HrTOOGxzcJQrOO/P58dVttuCSJpU3qBVmqIsPTvojri
	bYUcstHNT+S9W5/kyhYgLzjfnR3ZPLI0WXn07ALGu4d0r42IciYnADuFl1EGszIC
	tUJYwWjzD+QtRN0a4kWjlWrns+BryR7Jlop906IoG15XFm5Fydz/WCiDyJCs37mh
	XPsAbH3aSg==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11020084.outbound.protection.outlook.com [52.101.46.84])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jh2e3vfhs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <yocto@lists.yoctoproject.org>; Tue, 15 Dec 2026 13:12:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Twc9KpXzz/U+yVWTXjfa7VqCKmSx0lBtUxe7DSEmZiFbXUNjEFZ4OM1SVS1B59FOqgHukTJAZPijhekPo6SQqoAouPDBDOiksyWy50y6x2ye2ontYHzV40/1WVSsAAcKvG4NQv7N+Qp6SwlbuIvxaXXh0BhPbpujOXWwylIfZ+XGNPLXB/RyXIBaUFOM5sTXbZDeSYmf7DqIE0cdR02WH1aL2m0uvFJp/K+o/NvYieylFFWNpAniuV4+SfrXeEewID3GU0EQDvQdtaBf7GhMYTZZ4ZV1PzIa0fKg4sbRGMq50YV/INLH/+FPzvayzrt6kSoBMF2TiDgrJV4FhCQ7AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JVdQl2zFjPzolUfdlN/8ppwvVmxbxFnz/EoLid537Pw=;
 b=AATll0bM8n51WkxiXspCMvgZppJRito3xNPPaLXhOd3qOJCOYOCkSQcLOJTUeUmYPKFKbUhVhmK8biQoNexZIKaKzdNA3dFDe9IWZ+GU/clZBDbPDKlVtUZs3cTV7J9okNQjudLlTEw3vqiekF4n5cySIrLSG55YNRFZcB96Iz0Rlt2Q7SUpmVnR4T6q5mY6cKAH1qpw9LiFhTSIlUM8kxcSVPYHpYqa9p8yQ13QJ4xeZVgik5+G4u4tAQ5ROxguf8kjw1Zh1EpJ6RHjJUxSNUmaJ5hbjrFQWXRaQBv6Mvd941QtlVz0DgT1oLw/03kD2gJyHyFg26wqE2tkDy+RWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from IA1PR11MB6100.namprd11.prod.outlook.com (2603:10b6:208:3d4::16)
 by IA3PPF4F834DF7A.namprd11.prod.outlook.com (2603:10b6:20f:fc04::c6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Tue, 15 Dec
 2026 21:12:24 +0000
Received: from IA1PR11MB6100.namprd11.prod.outlook.com
 ([fe80::eade:425a:c227:5988]) by IA1PR11MB6100.namprd11.prod.outlook.com
 ([fe80::eade:425a:c227:5988%2]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 21:12:24 +0000
From: Priyadarshini Babu <priyadarshini.babu@windriver.com>
To: yocto@lists.yoctoproject.org
Subject: [meta-anaconda][PATCH 1/6] layer.conf: migrate to the new layer model
Date: Tue, 15 Dec 2026 16:12:07 -0500
Message-ID: <20261215211212.585733-2-priyadarshini.babu@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: 2e488a62-0ab4-4c05-73a7-08df5af01d33
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|52116014|366016|23010399003|18002099003|22082099003|38350700014|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261021123027099003|261022075727099003|261009223027099003|261021121427099003|261022115727099003|261022105027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: IAQ12KJQKHXe+Swg+ipBeTwcgW2Ot1KOes9kSsm9aTNWpgoUL13OSwiNqXuXrWBDDDWEmY1JgxFCp07cU0WM6FRXrt7P/i7aL8EGTdL9zL5+JXzU/Qi7cYrjodbA+U4zClFwBH+vCmNL1NPd56W3HqLngNoRuNS83OgM6h8ssC3r2yboljxgL069bhC2yre3xRu81+xdFtZW1ixI5cC25efOhr9qeAtc8wMMKAylBOCPjy1cMuk623nVoLtYj7M0uFvv4O29WfWWv90OibpgYiY/uGNDfIg4V7BrDv02IjWHwvoXZNF0vsisTnxNmmE7m7fZvblGyw0fsX5JFKEAdCeXbTJN61HvipD6P42UDBCkF3ZPgPkJPzJMO9dzY/0K8haZ8Zm2HMm00MZiuUNmxWoHVoHhQVd7UTd+UZlSInb/LAyr9A1fFWL/1bqatbldcEK9U8PHgtZU1BBzM9GbX8qSwmtaUWemNLFhTWTKIxlr2qxbQi1bD/Quht7b+ydcI8qtZss3AqKUhCBOIoYQRam8ZckRYXmyMmiefmgnzIeBvtHQEP9QlIEMjrkROZSxiy5BzQT8Vqdky+3RVYlpzaSwcxuErJ8O2YzanLaisg1WnO9DrhXnW04plDhIGdSI64j4guG6l5DkGvAOCEvZpzaJPrZjh4TP6iBiRC8mbFlmf+Rq2JWDUvLN342JAi8fjaOV1S9pIutYpy4oeKXg86srxT+62MiGxyhAREVcqlY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB6100.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(52116014)(366016)(23010399003)(18002099003)(22082099003)(38350700014)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261022115727099003)(261022105027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Eak9XqocO+9g2fRC6AGjO4smdxAglSlc9uC4cs1Gqsctr6pKnOPoUlGB5Jns?=
 =?us-ascii?Q?uJGeFB+qS8V4WC3KqFqt2HqpGcxlGmg9tuSOmpAe99I5hEtjx0TF1L6IlBA7?=
 =?us-ascii?Q?KIMV6VF3vcPpSwpDd8LPW6GaRStWgHY4HY55Qv0bujqMnvgBrk87JDSAkJ6v?=
 =?us-ascii?Q?E8WerAq6jsq7LUChtrpWIz1mpK3+88L0BlOHoiSsi100xdXjRRrZDqnpK12W?=
 =?us-ascii?Q?TQykSa/yr0bUNFiIvDyxuRi8ZqXTHWQbyMR6o5R8uwWpErEiz3G6vW7y1jOX?=
 =?us-ascii?Q?pZLVatQivYFmqDjmPkIwizh2xmxQD5j3lomLd8QxNGQFNugiSbZ2BeFkB+PW?=
 =?us-ascii?Q?FRZyxmeY1Tt8BZNtHz0RxKyGrWjUxMk6lOUBtmOux0jRAM6+17S9kAOm21sf?=
 =?us-ascii?Q?HcPkRG/svlHM1gjuyzNejCBGKC2x1zqVTb707MTRDFev20n7lQ0nyJWXeiEK?=
 =?us-ascii?Q?hCF3hgmS+u4o6yQNuoiyBQAgu8LCfXwN5EKMXR9heOhpBs5l04jz7Cfkgifu?=
 =?us-ascii?Q?gH5dNA2Pwv+XVe9AJnUx5y3HIRa1Zolpdzz2mS2LLnGkm1dEKl6qZVWd5K90?=
 =?us-ascii?Q?ovVJPWsO0Y9Ke1AXb7Y6bsklehoNo+gUKF5T7rT3aI4G+vT8lW4vt9Q1SeZ9?=
 =?us-ascii?Q?BbVxZ37l5bWe3LfOhkIzrwTsofmayERpPMMEkWDgZdQjgp7ID3B1r+YBUhCX?=
 =?us-ascii?Q?OTFg1YAfIgQA4wlaeTs18cLnkvOmO5OLpQl6fYtH9mBKDgpLc+aQ6p9F8Yd/?=
 =?us-ascii?Q?0KV8qIBsW9DmOoSVuNmkZdXPpdAObH6sXiJjUX+G+j25MFobkf5iTh/w/NjY?=
 =?us-ascii?Q?ddtNGFpDaWEmqFys0jf2kfhY3P4BFTaZV/1UkxzVEqRRDXxBYT/0IVsr7RA0?=
 =?us-ascii?Q?7s0d5OTZgJ5fsKPSSVclXemVyO6uJdR5XIVZVDgsgnA1pEjjFnq62Hh5cciA?=
 =?us-ascii?Q?uddu9A9Q+lzoCqMy0zwqRvdmMdGqJOz/yNIBLEdwQmIWw/Wx1uIVf/vi7W9p?=
 =?us-ascii?Q?ADj++NYd00h4s1+e1WCxfpaf05OoMU5Z9NinDI4EG6qktkvC4rDrfskGR2KC?=
 =?us-ascii?Q?UkRc/WLzn3hKJAqoG0Ply+LstTxZlP1IhH4Jv8sPNyvukbmv09yu4ZCAJ9V9?=
 =?us-ascii?Q?sBIM/w+5skOlIoOMHR4qUvRSDV+9+5HqV3l6WnX+4GLKoRsd+/8nokKIJxgH?=
 =?us-ascii?Q?rFJWc+OMo1gS7K/xz+xWh4xY2HCFYb8c/N3xeiQw9fx0lVPqdxm3/X61b/Ps?=
 =?us-ascii?Q?2YStCgXNK2dtpM5qD82DFnw2mrHQI2XHDgj6eu1fR6tA2R0oyK3YMSC4zqLI?=
 =?us-ascii?Q?tKK6gqqHRcOyJPLV8QJJ/NZQnrVx3otkQ7FeUp30odUU392YvKcmcV05jxU+?=
 =?us-ascii?Q?D9g6nWZmcycL9iwo/pWDOCxkX9hFu4wRY0QYo1N+1FZXc9iAFI+b0jWhDWqK?=
 =?us-ascii?Q?vqRdUQsfbJFnGLSuqmQkomGNfmHHEa1vvem9KkWU6tHosC1Pey4GV5zg0HWb?=
 =?us-ascii?Q?Xmw7FutL8spdKDIS/mBZ97CQgP07WwLQB+aGVlvOnOMn6ak3s8AXVowxZDVc?=
 =?us-ascii?Q?HrfxroFsiZWD8/o+BariOlHWaHXIDZ9ckQ5hSld6hy+MoFzeNtIms4ylnkZP?=
 =?us-ascii?Q?WtwpG1CFAuhTVpccQQ549ZgYt9HuiXLSaJYE/Ayp4zamIaIUrhpPy/7sb+RC?=
 =?us-ascii?Q?+mbLC7vpP8Gm9tJpCnRlpTqpo2TI3ekRgEuauU4fSfaoKj/4wnkpUHxwHxmi?=
 =?us-ascii?Q?v3skZK2AcY68DKtdMEVX4a80EBmUURhoMWNrPikKIjedNQ340QfA?=
X-Exchange-RoutingPolicyChecked: IWLKzcNBy8swwhosfO6aE5kT+dci7tLSQ7zHNZA1IwIq6ftawqp16zivR0gLfI1djGX3dr04q2mH+FsYwYKTbuMT8v04F+sJmAd7O4rGLaTOe9QC744RH6SpjTJm8nUPtgtjkd+MrDrRn3IhPSEzMJsoyGmcaeR0s3FawpxnX1C2aHPPU0H3l3r+kT/pA1ZYcAEtGPq8SNv30O8tZZvAPB7Sn9Pv/iYcqR4UTbjd8PdZVGBSHvoRZpFzUhxfz7rovitpyZBcpVUJ/EQm2Ko/gobE42VezKI+jfwtPJeCfMWCs1GeY083gh4vpspibBjR4YYbKUHv5bqHX3EcqhcHnQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e488a62-0ab4-4c05-73a7-08df5af01d33
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB6100.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:12:24.0588
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bZalN1w+cgCniqQPRX8F7pg7xrpBhwZEX52okY2Jtx2Td1sk3iYP6/n1gPUpJnlqLXzo8Y99caW7bNjdqvf4ikbV2/U/7dNWUUQZtUaBbsYDOxG4eH1KEg6RwPOYVOVm
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PPF4F834DF7A
X-Authority-Analysis: v=2.4 cv=SvAFe/O0 c=1 sm=1 tr=0 ts=6b21ad3a cx=c_pps
 a=5Kc8oJJEAov4kh6pc/+VPg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=t7CeM3EgAAAA:8
 a=2epo_Om-w4QAYyNzh9AA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NCBTYWx0ZWRfX6RNow3XLzTiv
 8SIoFau/M0duFfW2JvvogtwTsb7USgxXidEFptViWuycZZBws4+LAzSxGKqqo54fL2owFV/MJvK
 FwtBFCarz22KaATX8qVv4Q5QXiiX2nqV0NEhGNmD7aqFGCl4HxHGy2047+6Gcufs0+EdwPfBOsj
 WLiLynVzjxthLQxpuNfBJIK7xUN69/w+Scf4VKAN7aLdZ7SfhuPzvC15poO6UnqM22ar+VNiUmH
 xtJG6oFieDVtAJgWaVaqT4PxlLhhDllTW6HQF+KydNhrXQbeKZLS46g7Hpgr1qWPQ+Uu/BQIwbO
 D243pWL+YQgjlG/LFh8xxpqyt1w79hPxPf5KXZdo2/NQAevX8PiDfQwqJYqcqKyxEVTvr0fe5GK
 bqyBqS6RELeihbMlPT9S8ZjeXi8fLQ1eKBcGRaz7Atqcd005VUIYW162TfRBAshI3YNwEhFy9V4
 Z9SwUW7CLvVqrVW0O+g==
X-Proofpoint-ORIG-GUID: tJlcNupTP7Led1S7Cgf4r7fRlJqbu1Eb
X-Proofpoint-GUID: tJlcNupTP7Led1S7Cgf4r7fRlJqbu1Eb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NCBTYWx0ZWRfX4Ya48x6rlBcr
 ri/NKiGhqa+tUVPs+11Su7nEqRf5wv6DIqnTVaIMHLfQh1JsfcReR5QSp55929+UmqVDnBGK+Pr
 C3tOfM2M8kh3fkc/RfLrqtr8IZELkHD3EYqo9b+sWXSEpPpsqRs/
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
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66847
Content-Type: text/plain; charset="utf-8"

bitbake no longer reads BBFILE_COLLECTIONS, BBFILE_PATTERN,
BBFILE_PRIORITY, BBPATH or BBFILES from layer.conf. Layers set
LAYERNAME and bitbake derives BBPATH and BBFILES from LAYERDEPENDS, and
only a short list of variable prefixes from LAYER_PASSTHROUGH_VARS_PREFIXES
passes from layer.conf to the global configuration (bitbake commit
9e93f530b, "cooker: Change layer.conf handling to new approach").

Set LAYERNAME, drop the collection, pattern and priority settings and the
per-layer suffixes, and move to the new layer names of oe-core and
meta-openembedded (core -> oe-core, openembedded-layer -> meta-oe,
networking-layer -> meta-oe-networking, meta-python -> meta-oe-python,
and so on). LAYERSERIES_COMPAT is now garburn. The previous layer
format stays available on the wrynose branch.

LAYER_PATH_meta-anaconda is also ignored now. bitbake sets
LAYERDIR_<layername> globally, so use LAYERDIR_meta-anaconda in the two
kernel classes and drop the variable.

PACKAGE_CLASSES:anaconda and INIT_MANAGER:anaconda only applied for
DISTRO = "anaconda" and overrides are not evaluated in layer.conf any
more. Set PACKAGE_CLASSES in conf/distro/anaconda.conf (INIT_MANAGER is
already set there).

The anaconda-support settings in layer.conf are still ignored by bitbake
after this change and are handled in the next commit.

Signed-off-by: Priyadarshini Babu <priyadarshini.babu@windriver.com>
---
 classes/anaconda_kernel.bbclass         |  2 +-
 classes/anaconda_support_kernel.bbclass |  2 +-
 conf/distro/anaconda.conf               |  2 ++
 conf/layer.conf                         | 45 +++++++++----------------
 4 files changed, 20 insertions(+), 31 deletions(-)

diff --git a/classes/anaconda_kernel.bbclass b/classes/anaconda_kernel.bbclass
index dbcc801..41e9a8e 100644
--- a/classes/anaconda_kernel.bbclass
+++ b/classes/anaconda_kernel.bbclass
@@ -1,4 +1,4 @@
-FILESEXTRAPATHS:prepend := "${LAYER_PATH_meta-anaconda}/recipes-kernel/linux/files/:"
+FILESEXTRAPATHS:prepend := "${LAYERDIR_meta-anaconda}/recipes-kernel/linux/files/:"
 SRC_URI:append = " \
     file://dmthin.scc \
     file://crypt.scc \
diff --git a/classes/anaconda_support_kernel.bbclass b/classes/anaconda_support_kernel.bbclass
index 5058552..5f6fa66 100644
--- a/classes/anaconda_support_kernel.bbclass
+++ b/classes/anaconda_support_kernel.bbclass
@@ -1,4 +1,4 @@
-FILESEXTRAPATHS:prepend := "${LAYER_PATH_meta-anaconda}/recipes-kernel/linux/files/:"
+FILESEXTRAPATHS:prepend := "${LAYERDIR_meta-anaconda}/recipes-kernel/linux/files/:"
 SRC_URI:append = " \
     file://dmthin.scc \
     file://multipath.scc \
diff --git a/conf/distro/anaconda.conf b/conf/distro/anaconda.conf
index d52d5ef..ccaa1ba 100644
--- a/conf/distro/anaconda.conf
+++ b/conf/distro/anaconda.conf
@@ -1,5 +1,7 @@
 # use systemd as the default init manager
 INIT_MANAGER = "systemd"
+# the installer needs rpm packages (was PACKAGE_CLASSES:anaconda in layer.conf)
+PACKAGE_CLASSES = "package_rpm"
 
 DISTRO_FEATURES:append = " opengl pam wayland"
 
diff --git a/conf/layer.conf b/conf/layer.conf
index eb37b98..77fe343 100644
--- a/conf/layer.conf
+++ b/conf/layer.conf
@@ -1,37 +1,24 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH =. "${LAYERDIR}:"
-
-# We have a packages directory, add to BBFILES
-BBFILES += "${LAYERDIR}/recipes-*/*/*.bb \
-            ${LAYERDIR}/recipes-*/*/*.bbappend"
-
-BBFILE_COLLECTIONS += "meta-anaconda"
-BBFILE_PATTERN_meta-anaconda = "^${LAYERDIR}/"
-BBFILE_PRIORITY_meta-anaconda = "10"
-
-LAYERVERSION_meta-anaconda = "2"
-
-LAYERSERIES_COMPAT_meta-anaconda = "wrynose"
-
-LAYERDEPENDS_meta-anaconda = " \
-    core \
-    openembedded-layer \
-    filesystems-layer \
-    gnome-layer \
-    meta-python \
-    networking-layer \
-    meta-initramfs \
+LAYERNAME = "meta-anaconda"
+
+# This should only be incremented on significant changes that will
+# cause compatibility issues with other layers
+LAYERVERSION = "2"
+
+LAYERSERIES_COMPAT = "garburn"
+
+LAYERDEPENDS = " \
+    oe-core \
+    meta-oe \
+    meta-oe-filesystems \
+    meta-oe-gnome \
+    meta-oe-python \
+    meta-oe-networking \
+    meta-oe-initramfs \
 "
 
-LAYER_PATH_meta-anaconda = "${LAYERDIR}"
 
 DISTROOVERRIDES:append = "${@bb.utils.contains('DISTRO_FEATURES', 'anaconda-support', ':anaconda-support', '', d)}"
-
 KERNEL_CLASSES:append = " ${@bb.utils.contains('DISTRO_FEATURES', 'anaconda-support', 'anaconda_support_kernel', '', d)}"
 IMAGE_CLASSES:append = " ${@bb.utils.contains('DISTRO_FEATURES', 'anaconda-support', 'anaconda_support_image', '', d)}"
-
-PACKAGE_CLASSES:anaconda = "package_rpm"
 PACKAGE_CLASSES:anaconda-support = "package_rpm"
-
-INIT_MANAGER:anaconda = "systemd"
 INIT_MANAGER:anaconda-support = "systemd"
-- 
2.53.0

