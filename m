Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.810.1796339967909248196
 for <yocto@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 15:19:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=K3dgIool;
 spf=pass (domain: smile.fr, ip: 209.85.221.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so309462f8f.1
        for <yocto@lists.yoctoproject.org>; Thu, 03 Dec 2026 15:19:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796339966; x=1796944766; darn=lists.yoctoproject.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sX/1HbuNieP4V2AcnTfwtW0OqjpwOTHxzUpJvwURPH0=;
        b=K3dgIoologNls8gFrBBM6nQZRRbRsdMG1ATJdIOovqwc5U2Wt1Drpckv2XizsAeQgJ
         bnq5zcHyChEVDgYPrV6KbNU/yRAWC1PUWF6xVEoA/3g3F6jGj/mFYKZuVX/s2QNOPCoc
         Pb93/ignPKJZD+OVi17qT9rrsuzlbvU2OdskjTnrRAivkrQ9LMRi1hBfJ9ySpPr3jXsz
         13ALCMdnIUyDJdJQgziy27VRmb8UijGfMrWFLAdCMgghn5nN9ziwSSt5txDOuRYmIcAn
         FkTNpR3EMX2lSLERF2Va0NmXYsytmTCqoe0gtx2MxjhsTjR4NPbS+Ltd9QZhteLFR4Kk
         M3fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796339966; x=1796944766;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sX/1HbuNieP4V2AcnTfwtW0OqjpwOTHxzUpJvwURPH0=;
        b=qqx/QqELyqMAQfPfu42L1dLcN31i7kIeGG9sJNuh0z7m617HHjbKZJueuihrAFPIQz
         IYwezXdf9ySNQfLXE7BmcFcl4Ql/yDN1bmvWmL7BScMS5UMZvWcR+fRg0I40pbm+8r1q
         fcjhl8SYztgpqOLEU/k7aLNp4ieuB5vxoM1uR6tHgBfzJYtiVfQdMcLacvjRSYd6IURh
         uHcJYPOHwnWX9hsHAKp7XZAufbBbaVnQWF97/JVgBHzWONBuWyMybtZ9m7IihiDsCLOl
         K16GUoUFI+rdMr0pm+Ws3RAwHfade1ulKFaxEsCStM1Dv/9I1R4dcnlXrlxCbpvzdZM9
         aDIQ==
X-Forwarded-Encrypted: i=1; AL+hErFimzp8UE5D2hIgVoNoo67ss2VOpb9/FAOdV8E/e39bAiFrRci0JL3g0KkdNGR/5W4EH4zj6A==@lists.yoctoproject.org
X-Gm-Message-State: APuU4Z/qAusSNIDG8/rhQO//xNGMTwXZTbhssbqQuFDv3LTRvvmI4tB9
	9TbEVz6dy4oPQZOsM1WDTnuxlA0f9QzMPhO6C8c9sP8qS80TFeBIS3+bJwaz0oO4Cug=
X-Gm-Gg: AZFdTZcQBD1JnHMLLX0QolD1txemGD8uFyV9H39XovEfSLMVfOKCSOZCuGf8wYGOgq6
	L9bPSiPuxYpM1bOa1XnNur/XF454BIdonvpMCXvpZhX6GL0xXOoq/nVwPwwy+Zz4WlarVnIGRoy
	0Jl2yKSXrFkX4QptimHfoKl5XdLnz/k03Cm5FOdUgtUzCeLcPe9KZxs+/BsQqMCWx5z60QgflL1
	TKMBTPsBiCA4QGRxDI76J+LfCwo5dQxZnCVJylFLAUgxb9ExLGTLHJsoGw2BsrNtwDT6D7Tn0YK
	r1gYO7ZJnGX+Ue/H6KBzQ02DJFhOXP4ZKoR7L5a6KGJWlTtFb+QLcIDEPQvvkhy6+su8GUxI/dr
	Ckgx+0ln30Zum8gR2IsMhkEU5Rydkp/wBk6pWQtBDk//L13FA+F4VPcFoy6CSV6TVwI87L81aNX
	YA4tpxQodyRmlXijyz89I4BRmBOjURR7H/OtSfOCGLjVz8xUmwYxIlRjeK7lNqF2+wDMy3ZLuDs
	ljrnNHdK7vz2v+gG8JrNU46aPMQQ9nfld4+L2mdoubA54C7OuQeMg3cq2TbjLGIh9sMMGMafcef
	/qMHt95ZlFlJcxi0Rc3fkDH9i24LD6EX5HI5nySmY29AaRP++CCm7tZfsVOOR15wEIyDr+O5JvI
	WtPhj1/uV9aFWO/We
X-Received: by 2002:a05:6000:4804:b0:4a6:b87:d799 with SMTP id ffacd0b85a97d-4d1e8bcf30cmr553384f8f.17.1796339966170;
        Thu, 03 Dec 2026 15:19:26 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426825csm1804405f8f.46.2026.12.03.15.19.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 15:19:25 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 00:19:25 +0100
Message-Id: <DNBHDFPRYD84.2ESF2WFB5H23E@smile.fr>
Subject: Re: [qa-build-notification] QA notification for completed
 autobuilder build (20261203-97)
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <qa-build-notification@lists.yoctoproject.org>,
 <yocto@lists.yoctoproject.org>
X-Mailer: aerc 0.20.0
References: <010101a23e252fde-4bcf839b-d439-4c45-94ef-7311cca44578-000000@us-west-2.amazonses.com>
In-Reply-To: <010101a23e252fde-4bcf839b-d439-4c45-94ef-7311cca44578-000000@us-west-2.amazonses.com>
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Thu, 03 Dec 2026 23:19:32 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66820

On Fri Dec 4, 2026 at 12:02 AM CET, Pokybuild User via qa-build-notificatio=
n wrote:
>
>     A build flagged for QA (20261203-97) was completed on the autobuilder=
 and is available at:
>
>
>         https://valkyrie.yocto.io/pub/non-release/20261203-97
>
>
>     Build URL: https://autobuilder.yoctoproject.org/valkyrie/#/builders/2=
9/builds/5253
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

That should have been the 5.0.22rc1 release build but configuration is
not correct, I'll restart it. You can ignore/delete this build.

Regards,
--=20
Yoann Congal
Smile ECS

