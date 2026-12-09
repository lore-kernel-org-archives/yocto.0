Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13718.1796833254207236712
 for <yocto@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 08:20:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=bJrn68fC;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.44, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso10602965e9.3
        for <yocto@lists.yoctoproject.org>; Wed, 09 Dec 2026 08:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796833253; x=1797438053; darn=lists.yoctoproject.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qQHTE6JPhiFKmYo96gMtjU086uqohEr7N43hGTJkv9c=;
        b=bJrn68fCkwWN19Y7p+9fF76mlN0r0JbphQlxcVRMwa/fHPXIbMRaheu82JUZ+sHeWd
         sesZuqfycb8aB8hKNfun5JJZ6SLTm/3tad2WFhKSaKWA5X+plf6+g1vg4VY1XFyYa8vw
         7UpGD3Bg8PzjaYf7CtszeN873+fnPVMJaU67A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833253; x=1797438053;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qQHTE6JPhiFKmYo96gMtjU086uqohEr7N43hGTJkv9c=;
        b=z/C7IOwNjdPriqHOKECE963GTVjBaZ4l97BSnlk7iVseLZrfbMYlSVvA8KsZ6Z8yV6
         q2R9fqFj94ygctyF1IICLVmgQ3LO3E8+pjngKkOqQvhZyBAaGE//CGYz30+kBajD9gi+
         bO+5P699EzfDKYtAeNgcPwt2nuACepO8C3rj1YGFDMxGbDm3CWEBlqp0+NYhPXD0gKbO
         SdLr7jiVslnLh15WuV0ycjf0ym2mKXiDn+YBTf4u9KyICKE3bpmVbDvYyWzQjpg1bESr
         zqYBUUyRJki2uIrzC8EW4WMkafyZVCHDJiJYTMEvIoKCSQKoLl8HTkj2jmuEVsQ22Yzv
         KJ4Q==
X-Forwarded-Encrypted: i=1; AL+hErFmSt7V2nR1t3y4uGBklax8tfFYpPSCv5w5tvKIclWzUEWWIoYcoUzKmDotQqZc7j0JyV4cGw==@lists.yoctoproject.org
X-Gm-Message-State: APuU4Z+lhMNOhgPOieQYhZWde8dZC0y0veQIUFKY5sxxr+HDgZnPQBcV
	U65wcDeOaWGM+0/zg/htGqxmgeA1i17pTn6sLGYVna3VuSBOpueBG61BV/aWO3VPPARUIApRTfG
	Z00jqB3Q=
X-Gm-Gg: AZFdTZdU2CTiyXFKk2sxaj5cdK+M43N40VfEkYnBLaq8lMangXknyHgGc2Ny3dTimnx
	Q93BIUfnGCFfjKIp3JFlYCxodSgBdJeGj1Vha9QcGsBduJS9rzvr7fWNgNAy51KENWkblTEgb43
	28R+v7QYXK+p6XIjmmbT3mkcso4iD+AnP26g0DLDgIIhotvmU+tQ4GP9HzTrlZR4J3zK81rm3zH
	U7jsek1s7ZVplcM/tIr2LcsmGQYS3xl7GdfpKQZsaFiaGM9TO55nrsw4OzWZdunHn8KqUXwViuZ
	MGOhcdetNdfNR2JFNaMbaehqc/ii1nHLxA/+XAj0vlaEV1N9aRpsrB3jXzXTX4fzT38g90HIwpV
	zdIXXgvKG95mpxdwgstmMgpAGxy6Nah5rObCb50harNw1D8ZZSL8Zw32zRMIpjpGTTKBByyJ3g0
	+i0dZeCY6TphftsgoEKmTXkwjiEx/87FuKbBq1+kwKvX77+rmbhWmJuEiQsRyQ1iqPDBkuozIUG
	kHY7ELcVP5GHGLvPR+/hskfHdfYjEeAbq+w+q4SvNSaNOmDDsrngl6MFqhb87Oxd5tqxfvi49Mu
	x7Q57lxHLnYmS+roTrgu+6lnIxpsnGlQkGo3yjc67EhJp3dvKNvrKacCZirhfoxhaF2yHkPc/7p
	U19ZzQfgpE1O5j95nmLNEcWgxcrfIbUw=
X-Received: by 2002:a05:600c:524a:b0:4bb:8143:e182 with SMTP id 5b1f17b1804b1-4bc0ed14d77mr60511505e9.5.1796833252425;
        Wed, 09 Dec 2026 08:20:52 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:0:fb9e:1a0a:403d? ([2001:8b0:aba:5f3c:0:fb9e:1a0a:403d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm1768498f8f.15.2026.12.09.08.20.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:20:51 -0800 (PST)
Message-ID: <25155afb569da55ab1307fcaa25ed83a057e6788.camel@linuxfoundation.org>
Subject: Re: [qa-build-notification] QA notification for completed
 autobuilder build (yocto-6.2_M1.rc1)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: qa-build-notification@lists.yoctoproject.org, 
	yocto@lists.yoctoproject.org
Date: Wed, 09 Dec 2026 16:20:50 +0000
In-Reply-To: <010101a25764cf6b-47c6f805-4232-49c0-bad7-0cfe5e03c0c9-000000@us-west-2.amazonses.com>
References: <010101a25764cf6b-47c6f805-4232-49c0-bad7-0cfe5e03c0c9-000000@us-west-2.amazonses.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Wed, 09 Dec 2026 16:21:02 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66839

On Tue, 2026-12-08 at 20:42 +0000, Pokybuild User via qa-build-notification=
 wrote:
>=20
> =C2=A0=C2=A0=C2=A0 A build flagged for QA (yocto-6.2_M1.rc1) was complete=
d on the autobuilder and is available at:
>=20
>=20
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 https://valkyrie.yocto.io/pub/=
releases/yocto-6.2_M1.rc1
>=20
>=20
> =C2=A0=C2=A0=C2=A0 Build URL: https://autobuilder.yoctoproject.org/valkyr=
ie/#/builders/29/builds/5282
>=20
> =C2=A0=C2=A0=C2=A0 Build hash information:=20
>=20
> =C2=A0=C2=A0=C2=A0 bitbake: ee2e1cff02316d5b3a6af56cdf1c7ec15dff2d85
> meta-agl: c36f0e0bbed6000f28cfd10417c280c9fdca37cd
> meta-arm: 79040a256b5bfbcd8ddf3d6c6867f55204c9e70e
> meta-aws: 945fa75b8f716f1e9ffa7d1e19780d729c7e28b8
> meta-clang: 555882484074bbc97f3bd2e6ced7c34f1ad548f8
> meta-intel: 25dd9e467e0675430073801c8b931af0a4758b30
> meta-mingw: 651bfd3b3cfb9c51d3953ca9971834acc6f4ef14
> meta-openembedded: 5b384f451619c842d8028debc4e1fad432bfa746
> meta-qcom: b6df087bcbddee0a9c86612395147a0c293172cb
> meta-virtualization: 6ca1126047ac0da92bb86667ec93b0df0c05879a
> meta-yocto: b7d7bec28cbfd0de0ab3563480d2b625d21db65b
> oecore: da52530003a2467399bf7e15951692d2cf2c1206
> yocto-docs: 7a3d4cf57d2b1ee398f234df1fa0e73c1fa06bf0
>=20

meta-intel, meta-aws and meta-arm failed during the build but this is
expected after the recent layer changes. I think this build is good for
QA.

Cheers,

Richard
