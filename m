Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1898.1796364184662517879
 for <yocto@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 22:03:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=b6ysbMog;
 spf=pass (domain: smile.fr, ip: 209.85.221.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48dee593f18so549179f8f.3
        for <yocto@lists.yoctoproject.org>; Thu, 03 Dec 2026 22:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796364183; x=1796968983; darn=lists.yoctoproject.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NwkUAuub3gU3/SzjFXzMLBmwz8a8ehE5rikZVb0tC0o=;
        b=b6ysbMogruER5NFvXj1ka9pVC/Mhwcm0K4PH8yhqaQze4fgVeaGS5XKqU1+xaj9tsS
         lfhl4wpqKb50SxJO+f5o/8IlhrqFvFCfZaj5Pw0xDiS7WOX8rl9p7k8hM/7bE0yTSO2O
         q4WGYS/DJaRVR3p4JA7gZjyxFjQ4wUCQlsXPx0mYe+WIW4DIVQQ8/JH0FRg5leqB22eX
         r5hKZfnBbawOBHL6YlvNuVeA+0A5F2r50JJaWFYAC4cStYStmpQvvrufaIwA2gPSoxmR
         V6yjhFrkyrsZXUNPsvGkCRHXCQrQIJmwdIZ4+AWOnijHoLanAVkjpknvZjY5IwhNHm+4
         MdmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364183; x=1796968983;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NwkUAuub3gU3/SzjFXzMLBmwz8a8ehE5rikZVb0tC0o=;
        b=YZanxjQugp6bjeXOC9KMXYy+Axb56byFm3/FyBpaYL4Nw4PQn+Lbuva8k52VkV+AAd
         L9tjrUBfkL0pHqhEgkwx57S0gcCgBbu6HrW5LUKCNqlTy3xWV9V48U/hC/T8Z9alginI
         l8bGvFD0nYubQr5/XXvFi+nASUq6ybV+mcBlDYrmsasPe6cCZsgLQp+vFeF4ERMYNQLh
         SgHwEOA23w+c6uShppxwF1ppp65qa62TBr1W1Gxuu7c2oeMwfuCSTZUzBLQoKE+kVrLM
         o5f3PQK/wRlVatrhZ0geZDZGcSH9Fj6JxNcjxQkqn1htI9HEa9IxNJgof//KMt2uaskf
         MSaw==
X-Forwarded-Encrypted: i=1; AL+hErG1HYMUIRn2UYbzfikw43f/vn2hKwQzIDCSEugyZbyArPsh3rH/EkLIz825IhTkvxkBg//6CQ==@lists.yoctoproject.org
X-Gm-Message-State: APuU4Z814Jx6uVmSuUz2hOe1Fp+0np2LoqVq7X3aHytIk06cZ+ikwJjV
	n/U5QTk56hOU1N0ZtBflEe4QTxZ978mUn/APumNt1zHHZdXI1FgUXSmTP3CLbB/5nurhBRthy5m
	/SoeDdn0=
X-Gm-Gg: AZFdTZfwfxSUhWuNs1i50QWpfmb7/f+6/XtnjXJ3ZLzz/NURAf9Hn/VOC7oIOIWks81
	DmQLyTJzIwuc5FS3GtMWkhEORNtuFt5ZjUTnKYww0JRwG3x8Zo/NDOF8/jSELUc8FHbrz3L4kHC
	XPkDJTAbNsfX6wt23JWw7TJKcEXpsrCTFm4U1e5PKS4xx3hV0ZNI0MNEqkmFtPz1Z7PdjZgg6K9
	HbsLesWfG/o3QE6EYl8nyQ7jn8uPlpvWuCxYFuMrDlTmQbH0FDV+daRS0mE83CfPp0+fjCiY4vA
	ID41D51QciE/67Cflu5ZQMJJA1W2a9ws6tzJmEphkdWMNrRg4xwUmDg0XfwljIEh1Idyiq+CFsb
	3H23AMiWbVgj2oJh8LwZxj9kg97BuNLxdPWNyF4imMer4S7Q/lVf3YyatXw/KAgCXlZ3C5VHv+Q
	DAMJyeNrdM23RCrLgZyhymxK8lvZVaAxZINp6m6IjAKMgQklmRqZwQ4rRQ5nz2flifnMCDgj9QG
	RWfURLGRwIE0zAzxjDv+246Y+k/9wVyn3gSHQL/+k45tykE3ulPUf4vI34oJRcaSvasHFuZ8VD2
	DUTbvpHmZHxap8GuHegR9Dupu6+A1/X5jomWCegDjFeWl0E74criC4wIl/WPYoDM6qHhkuyrdh9
	NoJajgd2PkNDaAG4o
X-Received: by 2002:a05:6000:27ce:b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4d1ea4b3458mr958292f8f.30.1796364182808;
        Thu, 03 Dec 2026 22:03:02 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm3513353f8f.35.2026.12.03.22.03.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 22:03:02 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 07:03:01 +0100
Message-Id: <DNBPYGH415FX.3UNUN3RRVWOCF@smile.fr>
Subject: Re: [qa-build-notification] QA notification for completed
 autobuilder build (yocto-5.0.22.rc2)
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <qa-build-notification@lists.yoctoproject.org>,
 <yocto@lists.yoctoproject.org>
X-Mailer: aerc 0.20.0
References: <010101a23f003299-71aebd5a-802b-4a9e-bd78-05748d93ee92-000000@us-west-2.amazonses.com>
In-Reply-To: <010101a23f003299-71aebd5a-802b-4a9e-bd78-05748d93ee92-000000@us-west-2.amazonses.com>
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Fri, 04 Dec 2026 06:03:07 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66822

On Fri Dec 4, 2026 at 4:01 AM CET, Pokybuild User via qa-build-notification=
 wrote:
>
>     A build flagged for QA (yocto-5.0.22.rc2) was completed on the autobu=
ilder and is available at:
>
>
>         https://valkyrie.yocto.io/pub/releases/yocto-5.0.22.rc2
>
>
>     Build URL: https://autobuilder.yoctoproject.org/valkyrie/#/builders/2=
9/builds/5257
>
>     Build hash information:=20
>
>     bitbake: 6b443060ee96a62efb94723c97f22b51c9b20507
> meta-agl: d0f97441e3fb909155e0547a5cbf8ae913db6175
> meta-arm: 0a4b911d9fd63ab29c4532a907fae3282dbdcfe4
> meta-aws: 75db4b489c21fe48dd6f0ff3d0f7f52ad67033fb
> meta-clang: cc29beb210ab94eacc53bbd67e287e4e33ede342
> meta-intel: 5d153e35b4e752505efeae368f188fac5e31cf33
> meta-mingw: a2065f321a3dbca1e69f070502917c76653d9105
> meta-openembedded: 96c2c78e13ff1b954715ff3c6d26bddd50a02509
> meta-qcom: ec80a36bce11d8182b4bb2a6fa0359adfeccde0a
> meta-virtualization: aba8c0f4e1a7251e80aabeac261cc5825de9a760
> meta-yocto: 89753e62f7c954e8887c16c003ac916e7d34087b
> mixin-wrynose-linux-firmware: fcfc28dc7b71da5de548d1069a422a682afd2c1e
> oecore: f8a0c99b3a8130d2ce60ecdec01f0b6c4b79b305
> poky: 0096c7084e2bcfb9f136e827a7fe94920744ac6a
> yocto-docs: fbefb1b1018cec911ebd026c5e3c16134e4e5335

This was an "all green" build, so OK to proceed with QA.
--=20
Yoann Congal
Smile ECS

