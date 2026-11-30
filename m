Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.35952.1796055455876336823
 for <yocto@lists.yoctoproject.org>;
 Mon, 30 Nov 2026 08:17:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=GosalVF2;
 spf=pass (domain: smile.fr, ip: 209.85.208.42, mailfrom: yoann.congal@smile.fr)
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso9382743a12.3
        for <yocto@lists.yoctoproject.org>; Mon, 30 Nov 2026 08:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796055454; x=1796660254; darn=lists.yoctoproject.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f2uDR3Kcv39n04GuauSGR0poDph0sW8QMKII/XLQRgA=;
        b=GosalVF2PDOwxHhRC9EQrZm4DAm5CXwlkJIbj+FnpdlVdsYsu7FB1lTQdGv8EQB9mL
         7swU60FzM3wZiHp5Wy0QveAnbFHZyTdURSzwoQHGFT9IJawBtupSx8x8rl2UOEx6adO9
         0QvNNDENkLzLl4o7Rw6ynBe9zVPLndiEFFnSW62MrzBr5VuyaEv4K2OB+/8yt0hgn+/o
         /XvO50MREm4DHFdqLWN14GGgZdAmwtllnu7KAcfCBT83LilegKvjGVjZM85BAr3vlCsB
         CPV1d65vcaxUaSu9iXFQF4EjdrPPTaeTLHIoPWlDNpWWN7Sqe0CJ0Xv44cibXXJNpEhj
         ErOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055454; x=1796660254;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f2uDR3Kcv39n04GuauSGR0poDph0sW8QMKII/XLQRgA=;
        b=hPvqnx7GDf/3DO/DM/wlK/Q+knwSrSNjsQOVEM4qaoedkmybjRr+mZQlL4POPw4KGc
         S2oqP593CxdeVZKgQN2BW+UdKfadPz28PIvcIvQs7EtXxpq4r/2mH9qGtxYxVbWOT9E4
         AL5dNUYWwvzDke8bkh11oi+1jwLqz2szqaY7ot+4/eteD2WI/HjNYqpVYktYOSJAcjXs
         QGcoMxzPJ8WXL6LP1QZ7ZGGWFo1yx1rzzV+3t1hh/q8r4hfpY+M1iHJjUXJwXJ/qTVNo
         W7mYK+F6gwP/VOAYlUKb5TAEkz/R7LXBzJrhAVr9JgxjSwzYQueJaZxLpPpPgJXNuREw
         Cv6w==
X-Forwarded-Encrypted: i=1; AL+hErEOLOqmwuSTaMhmqHtPTtYzYo1ucXgvqvNv2TcUyb6Q3hcGoUULgw0CbPJ5e4qw6EyazhLF0w==@lists.yoctoproject.org
X-Gm-Message-State: APuU4Z9z7Akp+WTtCePASu97isYuRD7cf9G9kG3hGbIIzhuPeAAqpywx
	Jegr1fMvgxXfEIV9yRM72pe19iYF25ihildrm8O6esh8/2je2fayz52j4OIjx0gReqA=
X-Gm-Gg: AZFdTZfgMheqeJ/jOdZ9ZUZu7UJqieUVFzQLPhNWSb/SsPI4glUUAaMuCErmj9yAnD9
	4l9eTZ/R4sjUTyUtcBIFkE/EUsewQ9/k/6cGtPnguaEMCYDciOLr28KtniezE4VzMSCuWlq/Y1o
	QCtO3YMtEbEUJCZ+R6XfhnTABZZQsElptodGxPCGh/rXiikZWpRsEvRvSYm48AY0aSZIsZLcXHE
	j/chnNadlqqseKM4B6CmbmPPaCO2cQoeRvueEGtC3D15BOxfVTEuv5igucYOJqyKial13+WkYhm
	Rsn1W9gQbiSfvb2EeYQ5S0fpqszlDWB6/aDJm/7ppQf7L2Mw/6sRdtTroOzWQcX31KYKBuq/FFq
	FoYFHjslN45s8JNUmvFMth/zknHCdLrJRHSekRYQeg7jmLT7NSKKr00oTUQl7EBmKZd6Tx2dLPV
	2YTN3cDrfn93P3dcu6ovdKS2T9FaV0JbSE/WPlcN1O/vlKFca7IBWJzqvTnB0Hc4R+9FprS93zP
	lLrluPIbIPUsWiT/RNo1V7S4oQzmiPr2exRkPmTVoSmJZoO7d9+9a4op14cD99E0xLpbPuakn8I
	taiDC62osCf2OsPD34sl80drrMMF4tifU4AgwZRKZIdVFjshmQRPv1Vr8DerMj6rOfWD+5n82cF
	adtWNS56QoFDTqlY=
X-Received: by 2002:aa7:d841:0:b0:6b4:2aa6:2bf7 with SMTP id 4fb4d7f45d1cf-6ba37e69ccamr17309682a12.17.1796055453829;
        Mon, 30 Nov 2026 08:17:33 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab5ffcad11sm63690403f8f.0.2026.11.30.08.17.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 08:17:32 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 17:17:32 +0100
Message-Id: <DN8OIS8RCU9X.1XWVUD981O2OP@smile.fr>
To: <qa-build-notification@lists.yoctoproject.org>, "Yocto-mailing-list"
 <yocto@lists.yoctoproject.org>, "OE-Core ML"
 <openembedded-core@lists.openembedded.org>, "Pokybuild User"
 <pokybuild@yoctoproject.org>
Subject: Re: [qa-build-notification] QA notification for completed
 autobuilder build (yocto-6.0.5.rc1)
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <010101a1f96f774d-78432ac4-7ac8-4131-a918-627d037a8112-000000@us-west-2.amazonses.com> <DS4PR11MB3523032CAEB6877482D11BD525F4432@DS4PR11MB352303.namprd11.prod.outlook.com> <SA3PR11MB9174907BC981F85BEBE4106570F44E2@SA3PR11MB917490.namprd11.prod.outlook.com>
In-Reply-To: <SA3PR11MB9174907BC981F85BEBE4106570F44E2@SA3PR11MB917490.namprd11.prod.outlook.com>
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Mon, 30 Nov 2026 16:17:38 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66815

On Mon Nov 30, 2026 at 12:29 PM CET, Debal via qa-build-notification Ghosh =
wrote:
> Hi All,
>
> QA for yocto-6.0.5.rc1 is completed. This is the full report for this rel=
ease:=20
> https://git.yoctoproject.org/yocto-testresults-contrib/tree/?h=3Dintel-yo=
cto-testresults
>
> =3D=3D=3D=3D=3D=3D=3D Summary =3D=3D=3D=3D=3D=3D=3D=3D
> No high milestone defects.
>
> No new issue found.

Highlighted commits for this release:
* dropbear: add follow-up patches for CVE-2019-6111:
  `scp -r host:dir <existing dir>` now errors instead of doing something
  that could be exploited.
* python3-urllib3: Fix CVE-2026-97687: May throw a new warning in a configu=
ration that will be unsupported in futur release.=20
  User code will keep working but change might be needed to avoid the
  warning.
* rsync upgrade 3.4.1 -> 3.5.1: This is an exception to the stable rules
  to handle the otherwise very difficult to patch CVEs.

Regards,


> Thanks,
> Debal Ghosh
>
> -----Original Message-----
> From: Ghosh, Debal=20
> Sent: 25 November 2026 20:42
> To: qa-build-notification@lists.yoctoproject.org; Yocto-mailing-list <yoc=
to@lists.yoctoproject.org>; OE-Core ML <openembedded-core@lists.openembedde=
d.org>; Pokybuild User <pokybuild@yoctoproject.org>
> Subject: RE: [qa-build-notification] QA notification for completed autobu=
ilder build (yocto-6.0.5.rc1)
>
> Hi all,
>
> Intel YP QA is planning for QA execution for YP build yocto-6.0.5.rc1. We=
 are planning to execute the following tests for this cycle:
>
> OEQA-manual tests for following module:
>
> OE-Core
> BSP-hw
>
> Runtime auto test for following platforms:
>
> Alder Lake
> Amston Lake
> Arrow Lake
> Bartlett Lake-S
> Meteor Lake
> Raptor Lake
>
> ETA for completion: 27/11/2026.
>
> Best regards,
> Debal Ghosh
>
> -----Original Message-----
> From: Pokybuild User via qa-build-notification <pokybuild=3Dyoctoproject.=
org@lists.yoctoproject.org>=20
> Sent: 20 November 2026 20:20
> To: yocto@lists.yoctoproject.org
> Cc: qa-build-notification@lists.yoctoproject.org
> Subject: [qa-build-notification] QA notification for completed autobuilde=
r build (yocto-6.0.5.rc1)
>
>
>     A build flagged for QA (yocto-6.0.5.rc1) was completed on the autobui=
lder and is available at:
>
>
>         https://valkyrie.yocto.io/pub/releases/yocto-6.0.5.rc1
>
>
>     Build URL: https://autobuilder.yoctoproject.org/valkyrie/#/builders/2=
9/builds/5161
>
>     Build hash information:=20
>
>     bitbake: 6e260eb6ab1631607ea414d9ff8ede1155faa5d9
> meta-agl: f5bae8295caf377908099079d810321d3acc2463
> meta-arm: 673e8d7c5dcd14de58092eb73e6ecc5eee5c1735
> meta-aws: a498da240af9a9c80a8a3d4bd494c2e12165c74e
> meta-clang: ef0d22f21910a0c30c967eeb17d8f209806e2d81
> meta-intel: fcd2544222aa8e2f6caf100b854971cf1618a8fe
> meta-mingw: 5876c193da3ad86b5e23012374b5350e49b0c755
> meta-openembedded: c0fcd7cca3760ef24e087ac4a31b8f357cb204da
> meta-qcom: baecdeaf8f7fed25f553d4cc8f6ee554f548c6b6
> meta-virtualization: f27e2594ab43f4e596eb8e287e7e446ef4064810
> meta-yocto: e941c69844c28fc40c4f149251f7281207525abe
> mixin-wrynose-linux-firmware: d0fd372d1da9cacca04585f7a1b088fdfb32b77e
> oecore: 16a03ed6c2db2fa1d7edac4f288a74958a00eb9f
> yocto-docs: a361ccfc75eb853805e5acd4ab32b439f6d0af06
>
>
>    =20
> This is an automated message from the Yocto Project Autobuilder
> Git: git://git.yoctoproject.org/yocto-autobuilder2
> Email: richard.purdie@linuxfoundation.org
>
>
>     =20
>
>
>
>
>
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#772): https://lists.yoctoproject.org/g/qa-build-notif=
ication/message/772
> Mute This Topic: https://lists.yoctoproject.org/mt/122367495/4316185
> Group Owner: qa-build-notification+owner@lists.yoctoproject.org
> Unsubscribe: https://lists.yoctoproject.org/g/qa-build-notification/leave=
/14721440/4316185/830777862/xyzzy [yoann.congal@smile.fr]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-


--=20
Yoann Congal
Smile ECS

