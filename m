Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.66])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98129.1797335081498705612
 for <yocto@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 03:44:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@axis.com header.s=selector1 header.b=o+Bd0ZNr;
 spf=pass (domain: axis.com, ip: 52.101.65.66, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o6+lkS8+ACsNq4TayNJXZ//NcKEdEt94V8YIbTXQO5fJuSKtOc0wcC2rTqUvzR+GaFY+bPVewEcjcJnh2Pprm59mI71rPTTxOC8nPY2Fg88cc9ITyul5mh4zhLoWACI5n2suIGcJyZV4s2BurHPhgxYbvwWB4sP5Be4g2CGqPAGYOL4T6pi9nHrWljO46KgD6U4EKpEpUxOygbn+gmSBvPPYhwd5ap+VigDeyVn2Zg6aROgie3GC0mf8DQBRbVR2ZtF9mlslUQR0gbMeX0mY/Dnb2YRjtOs4Im7QUecfKAe3Kkgqf3v9syqkdc0WnFl9Qm4q365oNapnYE9RzVjdMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=79LXB3eIIflMrH5jFhDPOy9iDxPmDhG/ziQne8BBe10=;
 b=yqpPioAz8LyKNrrkqGup5fku48vp6JU3quCRcP9SJNROm/HD2Eq3FfSv46w/uk+kYDAvH6RtDm2FgHj/f0lkGtudYBF7Vt1QbLu2elijK6NNFICDkJMb4y5wvOvJBZ/yCNjmMULGlL5/K3IT3NrW3ESXjd152kxNWWpYnpomw3D3G+XimnCrGrySxqPgK3jHhyWViBtY9ThGpqnTuKoG2SGnMWAads+EhgwphVaXpzV4+smznl3ADJEAbHXweHNnZ6jM/C1D63dAKCmIMFccq/yv95qdKFkdz+SFtLkkdOXHIaTRcDNnkDwJsh/uylQDXeXP5rCV2Smfjw7Gpq09aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=79LXB3eIIflMrH5jFhDPOy9iDxPmDhG/ziQne8BBe10=;
 b=o+Bd0ZNr7yGHZ1JcuhwapyOS9yBz79cgrEiRmU7VItA0e6+YyvxF1ObJQCUCXUhKR4w0t0oMasqS9hpdabJZtA9l3mOan4Ma9eVnnmyAi3Ykwd7tvx4yEyKPkFe8FpTFOFwJI/Jbe1/GDW35itjW2zbHt/PEuLEaFahjMopz+pY=
Received: from DB5PR02MB10213.eurprd02.prod.outlook.com (2603:10a6:10:4a8::17)
 by AM9PR02MB6770.eurprd02.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 11:44:38 +0000
Received: from DB5PR02MB10213.eurprd02.prod.outlook.com
 ([fe80::e5b6:b9a8:2a5d:e0cd]) by DB5PR02MB10213.eurprd02.prod.outlook.com
 ([fe80::e5b6:b9a8:2a5d:e0cd%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 11:44:38 +0000
From: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
To: "yocto@lists.yoctoproject.org" <yocto@lists.yoctoproject.org>,
	"Priyadarshini.Babu@windriver.com" <Priyadarshini.Babu@windriver.com>
Subject: RE: [yocto] [PATCH] dnf: drop bbappend and verify package revert
 patch
Thread-Topic: [yocto] [PATCH] dnf: drop bbappend and verify package revert
 patch
Thread-Index: AQHdiQlgJAD8Lj5kH0Wu0ohuru+ZmrdeAOLA
Date: Tue, 15 Dec 2026 11:44:38 +0000
Message-ID: <DB5PR02MB1021369D5415EFC8F5E81791FEF5F2@DB5PR02MB10213.eurprd02.prod.outlook.com>
References: <20261211004808.1650337-1-priyadarshini.babu@windriver.com>
In-Reply-To: <20261211004808.1650337-1-priyadarshini.babu@windriver.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
x-ms-traffictypediagnostic: DB5PR02MB10213:EE_|AM9PR02MB6770:EE_
x-ms-publictraffictype: Email
client-request-id: d1701360-5cc3-4fcd-a8e2-a6d5f361f1c3
request-id: f7f3486a-c13d-4dbb-4e20-08df5aa0ccb3
x-ms-office365-filtering-correlation-id: f7f3486a-c13d-4dbb-4e20-08df5aa0ccb3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261102123227099003|261028144727099003|261009223027099003|6133799003|56012099006|5023799004|11063799006;
x-microsoft-antispam-message-info: Rs2IdJtZNmSgld77BRzKA7ooDT/9mzLOdS7Bajsv0mbc8O03ccy81qWqEiGR+mEOkedDVEbgwunFug4VYKMPSQLlVjYTU/OJtvqRbm4JXKMd5OSP8DWbuZPnhnHFu8Y89CJwDxTphEnSkkoPG5MqApbrIHrT962y5w5vUMw2b5qPWcbg9COfvf/u6Fe/Gf5f1/q1Cy9izr4Nxoom5rHHgRMYVAMsDlDnqMvrhNaahkFNSF42+fu2ZhPD6+0aH0UjL+Hp8OLwZYdfvYHZiMyHcWpTcpSWzx5k5KWTA6sFE6evsKXjbHIZ/M4e3BYdGNr4LhrAUXLHhs1sSnigtrsOjmFMb2HVGjcKnkrOFpc8G0wv63+iPHW9vDKub6+k3NkV5OjcMQu8r2OvL66nCpm7IGMotq2iJJ6DzalX0G9yM+8CpgTgaq5vbfwuRDo2xMLT7YcuzWE9Fhut1m61iw3P6QTV9CbaSDidiDWkisXv+Uv3nweJ6ih7VXdJhU8xfGvWJqE16gJ/u5nnqjrYak5bw73PALCoX8dOVkrdUOHE9T/GXJAv5tma6hs62fPblLCZJPnX0ym07Whd6RzVIfNSVBhWiGEsfeC46Ions0ZkFXKDWSbjPh037lI3WNrHpRG2c8C7ls4E3VCFtq8c/isxOFNLJtEsFhw1YibT5fglmrlQIR9ngvfsoqWwikgJqWHzcEzsAFzth3zsdI/5I3rj6tq5PV95vEUx/+i0bnptsDw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261102123227099003)(261028144727099003)(261009223027099003)(6133799003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?nYqWWYoGjo+SJUsjmCYiul6SBos/JzF+Yx7nDU8FRZv2AQxF+Lmt1beNHkTR?=
 =?us-ascii?Q?JL2Vfx+/IfhFirDOUbrC3lWj0kZYcGDeXkq+UWqX6vlMccVCvp2zraJrlp9F?=
 =?us-ascii?Q?06wLdqqRqiWpqzmWQ1+IG7mjzppcJQcbyJgXTk8a6JR7uVK+0RLUOEeHxV4m?=
 =?us-ascii?Q?wmI8RQSFGj9IYZIpXhKTUnG8K1lSMvcBfNUncV1alY2VArcO12lEyvBVUMiU?=
 =?us-ascii?Q?I1MvkNGynzeXbmRue5CUn2zFZF+UBPSEVuGrS6Lv5MkQ6DhBVZz4PH83i3qn?=
 =?us-ascii?Q?SDzq6WvO7mJCu+tS9S0ayz+gAFKzuPzDL0tIGxqP0hv6QR3LgvbLQT7cvKeY?=
 =?us-ascii?Q?C1o/O8Mg9cIpJcYFU77+8+21Lz/aiqJA4V4+9vdieBBpXTuu36fkkXjVBInP?=
 =?us-ascii?Q?LjhxKe4jGbQ7lbY7fQasgM6ZrA/v7jug09QC/Rvntsy+dYQMBDMMUlxNrxyG?=
 =?us-ascii?Q?B7ElHfNXnsmVzMDpND0pBo5i6zFsgjmwVrOdaynjsjAVlMq9F6Ks7I6QjPJ1?=
 =?us-ascii?Q?7JNEzb0KQNln8UTa9I+uDEx7OWAKwPY4BmKCAs9ALZjUzPkkGbSPyOCr+uR1?=
 =?us-ascii?Q?9lXiKcfCQvVfz74CPsBgbDEPbyycWWwk/Ej/OeFZzKJybzA7egBXtmzNeGwx?=
 =?us-ascii?Q?ypXmR/28TR3VEvYwUkjraMREQdHSKS3nTD+1TE9UH33pKYgpiXrHPJyPoqXp?=
 =?us-ascii?Q?mPfy1LWQMjlFNrW4q40VHsrHyXM7eYRJHewlxs50eCRsaSVXkWR8/MO9EBdS?=
 =?us-ascii?Q?lrVfZZQ1nM4I1WXS4dwXqFeFsQxDcscUHm4WYRLXvqJOMH58S34RMb5ckZiR?=
 =?us-ascii?Q?JF8FAkR+8g4s+0+juSDhoQmmxdmB4qF9hbrDH7gVeaniE5hA7RLQPqrb6oJl?=
 =?us-ascii?Q?csRr0ZyNzXrTbGT+MrDJJ5ekJrhthgCuhVU6AEijIkIniI2jyYCJNqlFlg9O?=
 =?us-ascii?Q?qW4b4DLUgraxhYTg636boKRrrgk7pQT7mUzhQvCA50E5gTyZbY+ESXX2AdsH?=
 =?us-ascii?Q?T3TswsMxIdEvSjrR1nJHkpKOyTM5DBWAyvDwGieFJ7OLYbVWZgsNs5tRZ4/H?=
 =?us-ascii?Q?sZwBJsKD0LoB2HbQyIbQ4RwrEZyl4v4B8ZnEhUUuVbALNB5lxUyIRqD+RzuU?=
 =?us-ascii?Q?OtF2d5WCwTAIjTGgqA8qgCvFRkHpPnDh5cs1haX/msuQTFLvEVE7c9ajdWFw?=
 =?us-ascii?Q?OgFO8jvT4gx5c2/36GtpbaD1JJASZUtVxwVjBFJpKIVoHyILjytkGDqlj/df?=
 =?us-ascii?Q?4QLsjhkdmQ59420d5OLRyL+HS7Kax1wTTKXIrri63anvenOyH/oATnX4Lo2T?=
 =?us-ascii?Q?UVlDCRN/L6Q81EuuBLtzgbdbMdeN2h/iJ7tRyu0MYXm3TuVF+auBeBwjetsb?=
 =?us-ascii?Q?LO9OZ/5XSsq7E/JyuGTg22oDUpKI/4E0jsXowm/NSf31DRmkFZDkJEfD7zWO?=
 =?us-ascii?Q?gpPC3Qx1OvxXAm194oWSoCqzdPAwZXF4gQ3hFalrfBe18IbeO1Fsr7nHFwhL?=
 =?us-ascii?Q?3U0xxJQmksFuHitzA02GvKU9ZnsND5U3+fRMsCLAxudyPQuCYq2VXiaMkgTW?=
 =?us-ascii?Q?D0jfcxDTkigVD/lK7xNEPmUofn/cG0Rqy8G77RKUodaObyA1F7SKlTfbwOKA?=
 =?us-ascii?Q?0s9eY5i64SdCjFuq73YgRpaiWOMGX7c7n/lb7hMVA2tB9DDOJB4X2oaimmHz?=
 =?us-ascii?Q?KbZqEbkMadxJVKngjdRqT1F7FEc=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB5PR02MB10213.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f7f3486a-c13d-4dbb-4e20-08df5aa0ccb3
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 11:44:38.5379
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: cBzjgmJ+x09bx3Fqdty7qitF76uZcXIXhLtlaOA1vLZ4J2cF/5TeRQUV4icys5AK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR02MB6770
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Tue, 15 Dec 2026 11:44:46 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66844

> -----Original Message-----
> From: Babu, Priyadarshini via yocto <Priyadarshini.Babu=3Dwindriver.com@l=
ists.yoctoproject.org>
> Sent: den 11 december 2026 01:48
> To: yocto@lists.yoctoproject.org
> Cc: Priyadarshini Babu <priyadarshini.babu@windriver.com>
> Subject: [yocto] [PATCH] dnf: drop bbappend and verify package revert pat=
ch
>=20
> oe-core now ships dnf5, which has no dnf/base.py, so the dnf4
> revert patch fails in do_patch and breaks all anaconda builds.
> The revert targets dnf4's Base._verify_transaction and has no dnf5
> equivalent, so remove the bbappend and the patch.
>=20
> Upstream-Status: Inappropriate [oe specific]
>=20
> Signed-off-by: Priyadarshini Babu <priyadarshini.babu@windriver.com>
> ---
>  ...t-print-Verify-package-RhBug-1908253.patch | 29 -------------------
>  recipes-devtools/dnf/dnf_%.bbappend           |  3 --
>  2 files changed, 32 deletions(-)
>  delete mode 100644 recipes-devtools/dnf/dnf/0001-Revert-Does-not-print-V=
erify-package-RhBug-1908253.patch
>  delete mode 100644 recipes-devtools/dnf/dnf_%.bbappend
>=20
> diff --git a/recipes-devtools/dnf/dnf/0001-Revert-Does-not-print-Verify-p=
ackage-RhBug-1908253.patch b/recipes-devtools/dnf/dnf/0001-Revert-Does-not-=
print-Verify-package-RhBug-1908253.patch
> deleted file mode 100644
> index 7e6093c..0000000
> --- a/recipes-devtools/dnf/dnf/0001-Revert-Does-not-print-Verify-package-=
RhBug-1908253.patch
> +++ /dev/null
> @@ -1,29 +0,0 @@
> -Revert "Does not print Verify: package (RhBug:1908253)"
> -
> -This reverts commit b2acddd4f6fda369a7f2f1656a7cd646c3423f60.
> -
> -Invoke verify function is still required by anaconda, so add it back.
> -
> -Upstream-Status: Inappropriate [oe specific]
> -
> -Signed-off-by: Kai Kang <kai.kang@windriver.com>
> ----
> - dnf/base.py | 2 +-
> - 1 file changed, 1 insertion(+), 1 deletion(-)
> -
> -diff --git a/dnf/base.py b/dnf/base.py
> -index a6b35746..7ab81240 100644
> ---- a/dnf/base.py
> -+++ b/dnf/base.py
> -@@ -1179,7 +1179,7 @@ class Base(object):
> -
> -         # sync up what just happened versus what is in the rpmdb
> -         if not self._ts.isTsFlagSet(rpm.RPMTRANS_FLAG_TEST):
> --            self._verify_transaction()
> -+            self._verify_transaction(cb.verify_tsi_package)
> -
> -         return tid
> -
> ---
> -2.34.1
> -
> diff --git a/recipes-devtools/dnf/dnf_%.bbappend b/recipes-
> devtools/dnf/dnf_%.bbappend
> deleted file mode 100644
> index 42e817d..0000000
> --- a/recipes-devtools/dnf/dnf_%.bbappend
> +++ /dev/null
> @@ -1,3 +0,0 @@
> -FILESEXTRAPATHS:prepend :=3D "${THISDIR}/${PN}:"
> -
> -SRC_URI:append:anaconda =3D " file://0001-Revert-Does-not-print-Verify-p=
ackage-RhBug-1908253.patch"
> --
> 2.53.0

Which repository is this for?

//Peter

