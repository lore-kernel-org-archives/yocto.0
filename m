Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7885.1796566261570847553
 for <yocto@lists.yoctoproject.org>;
 Sun, 06 Dec 2026 06:11:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=Fj6owKMc;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=T8P67WDI;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.158, mailfrom: paul@pbarker.dev)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id E200F7A0200
	for <yocto@lists.yoctoproject.org>; Sun,  6 Dec 2026 09:11:00 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Sun, 06 Dec 2026 09:11:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796566260;
	 x=1796652660; bh=VqJt5Y8KH2RouGnfefQ14/xAaaOVSpvvocc0x5ztIZ8=; b=
	Fj6owKMcqPESMmdqeQoh+Vk1eufoesceWFluLfp5RNm1fB2t8qwxhtbHoCM0eXFh
	JBjOXt8csJJDbAdcUY0SmJJuF9YKljp59LBoUyxYJsqxs2s1lgPCcL0xm59GOguX
	y0T4JdaWAqyt7af023qcG89SQoMHCe+5w5r0Hwi7CVOm7SqJZXXorsuskTWh5QpD
	FL5lsc8jycX/CSyCNk9IINPJdOVKmX9Dl1NJUbTF9+K2jKJZ3dYTEI8WXyQHlrwh
	JuN11DVYAAlY6+AaqUtsMF38lCJkfwz+LYhwcbVIapyyX3gVYqTsFz+nK01ym9sv
	cBQsAUa7Mk6Os8Yo93wLFQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796566260; x=
	1796652660; bh=VqJt5Y8KH2RouGnfefQ14/xAaaOVSpvvocc0x5ztIZ8=; b=T
	8P67WDI7F5yTYlUhPhAdlIbnOegoEaFt3TPY4QS9hpnorvlGVMW9sWd5/SgI19Of
	1GetL3UYleqUZwBalSyJtT0BGEwbqx6C6+nSq0/hfJanaLXLIjXyc0BBsLydEoHn
	kUGOEJdeuyd+R2TWqMoaSibW50eiI2GOwGuqiyY25mopOa71orsgjNTUYN6r80lz
	8sb+/tN2ie0HhSlCE8fzyd35qP3ICQtaV9HGbQlxJ6f30gwEwe9qN3AxjiIoM3pU
	SfjhWSTVH3eajyVs+K3ubAi58QQSxC+hF5NV8gXdQ5X6ea8vkGHdpHcwt+1n/Rk6
	pg1/nzSjhpIBJGRs4OStA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796566260; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PHlvY3RvQGxpc3RzLnlvY3RvcHJvamVjdC5vcmc+;
	s=fm2:rsa-sha256:eUM5/WDhOCbAH3SiZstoxawVkgdCTBYWDQojV8WKhPnebqm
	vUWtAg9BIvPLOydi8do0T4JiAN05+qgAp3S7m5w2os8mQp0KlFbXR9U4qyeyu4NX
	rU4iENWyQo9DsMH/Fj7RIRABboGbxuHnoRFbTGy9fvHbvDMrpDt9MtFyyEy/xKPE
	3Niltz9gh5PdxrObOMP7CLRe4OoqdBJeTJ0sHCyTo0eaxNmij1LAyeITY3f0AiLQ
	xjGtceWUccTCcd4yTYfYkBDakHT41ZXEmIGH4slCVRW/lbL5oGSEm8VrNbb1vJLO
	DpME/nfONRBkHLjbWNQ5skSemg8yqs20e3K8/Zg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:hvnJFUfMqS8WOx+DcshQbX9nw8ISjjEtq0cTU/c6taE=:QdtlDRa3Zag69N1woCKzDuPPBMlLcb1LdLU8zSbreMc=;
X-ME-Sender: <xms:9GwVa_YbU9vfck2W9vN4a4SfrkWg5762p2GJELLaSrLU_LDBYKuAWg>
    <xme:9GwVa1aseIugYFKhq8h97WviI-DCxtZJjEyJ7Nezwml7zZu5xXG_5jAH2fvtvwOHG
    S-4ya_gZOC3PMEnCYgx3hpEsKZbAMBIFwWMc2-697OqPDHEB5rTalAX>
X-ME-Received: <xmr:9GwVa2-yaK67A4kBYbR7fpD6QYd8HRN_UbG6ajTSL89SYUdjuJ99saps-Sm43R5lnt-VL45U2JYzfevHhj6ZXAYlm2rS>
X-ME-Proxy-Cause: dmFkZTFMObOidRGaYDTomxu/q/Pxu8r3rF4lmwXlt8taeavot5o6Q5HKdLKq58EswWaATM
    9nQIP5ZoyPYPU8ZLwYc5UmrDT84MOUlNeYNWFuz+YxZMo9JbKxGqXiKDzQrw5F8YKQbeJu
    e7QjpDFIEDvkN1PBsi2KWnThsvsoi+K1mMVyTUiebKunQbhhy5d0mSgy0jX8O1DQbHgv5q
    lDr9JoIVPFuEwBEoimIIzwZfwfSSZV+b0EjoTg+NcAGvOwKklUVs2VH+4Kd0T1rDIw1c9V
    GjE4j65vf37eI6USfAo7ZvvQgImgzVrnh2IuTFEDsuXjU7aNEy1JslRMVv1XeYaTpai/DK
    +9X/vSRWgWEIo80xPUb0hKE7glpMx/iDiiC8mDJ+SA8mZrDsct5jIfU6fDp6n1FW6q90N7
    bMyBKqcWTAFGBM/yg0NUUgQIgUD9UXy+yWt+FAGih7QDTezhVivrmMex2GHTP8K/daRAu0
    i02L79CgJmD/d72emcy3rzPqkQhoNH7HlhU1R66aajPkEalIgyFKOz8ETLCSyMs6uvs+MA
    haqKl8+gHcioGr+ihUbcCxoorZL9vqEpRsIlMuCaBWftO6v4F1jxDgND/rjH/76tSlS53o
    Tqw1Cp9ma6kbZd1dVqHerYRXzxavO+RnwI7fQL1+lCfjMxS4Mhw+uRyYDTTA
X-ME-Proxy: <xmx:9GwVa0jBV-xBrIrx4ZgcpKWW-W9zx1GuwEefmNvdZujGbSw40CnOBQ>
    <xmx:9GwVa2cxpcTzqJvadBIWFpJX-KtAN_r0GzW3eRjL6RtBQzPLqjm_ew>
    <xmx:9GwVa7rgQlC-J0nljBu_6Ee8knGc4wk2CRogDzv1iKaDduXJzrJ4qg>
    <xmx:9GwVa7Dew0Ef31kl39eA0W_nX8YvLqo4sjNde1fQffL1dy9480_8Ug>
    <xmx:9GwVaxfDhKA8oshVlNT9Auaj_hmEtFqhxwdQB6e6qUXCISq4Q2qNq0RH>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 09:10:59 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 06 Dec 2026 14:10:58 +0000
Message-Id: <DNDPL545PPE2.1R6LS1I86CB42@pbarker.dev>
Subject: Re: [yocto] genericarm64: core-image-initramfs-boot-1.0-r0
 do_image_cpio: The initramfs size 370958(K) exceeds INITRAMFS_MAXSIZE:
 350000(K)
From: "Paul Barker" <paul@pbarker.dev>
To: "Alex Kiernan" <alex.kiernan@gmail.com>, <yocto@lists.yoctoproject.org>,
 <rpjday@crashcourse.ca>
Cc: <mikko.rapeli@linaro.org>
X-Mailer: aerc 0.22.0
References: <df631858-03d4-9e73-fbdb-bd3a20c387fd@crashcourse.ca>
 <axKjSumMO5WG7lYe@nuoska>
 <4633ab73-6f30-2f04-cc05-6a5d6fed26d8@crashcourse.ca>
 <axKno2fIYxPkGh4a@nuoska>
 <961b95d4-92ed-d1e5-67e1-38ac092e0dde@crashcourse.ca>
 <CAO5Uq5RdrsajYNk7sCykGRv7NDWbxctjDBTupehsRAmBHWykAQ@mail.gmail.com>
In-Reply-To: <CAO5Uq5RdrsajYNk7sCykGRv7NDWbxctjDBTupehsRAmBHWykAQ@mail.gmail.com>
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Sun, 06 Dec 2026 14:11:05 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66833

On Fri Dec 4, 2026 at 8:42 PM GMT, Alex Kiernan wrote:
> On Fri, Dec 4, 2026 at 7:28=E2=80=AFPM Robert P. J. Day via yocto
> <rpjday=3Dcrashcourse.ca@lists.yoctoproject.org> wrote:
>>
>> On Fri, 4 Dec 2026, Mikko Rapeli via yocto wrote:
>>
>> > Hi,
>> >
>> > On Fri, Dec 04, 2026 at 06:32:08AM -0500, Robert P. J. Day wrote:
>> > > On Fri, 4 Dec 2026, Mikko Rapeli via yocto wrote:
>> > > > On Fri, Dec 04, 2026 at 05:23:51AM -0500, Robert P. J. Day via yoc=
to wrote:
>> > > > >
>> > > > >   on my debian 13 system, building from scratch a genericarm64
>> > > > > core-image-minimal and got that error message. sure enough, in
>> > > > > genericarm64.conf, there is the line:
>> > > > >
>> > > > >   INITRAMFS_MAXSIZE =3D "350000"
>> > > > >
>> > > > > it seem awkward that that machine configuration sets that variab=
le not
>> > > > > large enough to even handle building for a core-image-minimal. s=
hould
>> > > > > that value be increased in the machine configuration file?
>> > > >
>> > > > This is actually not the core-image-minimal but the
>> > > > cire-image-initramfs-boot initrd restriction. We have automation
>> > > > building genericarm64 from master branch and also testing it on
>> > > > target HW but we have not seen this issue.
>> > > >
>> > > > What could be different in your environment? Something drastic in
>> > > > kernel config or additional dependencies which get pulled into
>> > > > initramfs rootfs too?
>> > >
>> > >   i'm looking into that now. AFAICT, i'm trying to build a stock
>> > > core-image-minimal with genericarm64, i don't think i'm selecting
>> > > anything out of the ordinary. i certainly haven't added (to my
>> > > knowledge) anything related to the initramfs-boot. i did select:
>> > >
>> > >   INIT_MANAGER =3D "systemd"
>> > >
>> > > but that should not have made a difference, correct? i will keep
>> > > looking. i am open to suggestions.
>> >
>> > That should not have such huge impact. poky-altcfg is using this
>> > and builds fine upstream.
>> >
>> > Something else in your build config is maybe changing
>> > MACHINE_EXTRA_RRECOMMENDS or runtime dependencies of other
>> > SW components to bring in more stuff.
>> >
>> > You can also check via buildhistory what gets pulled in
>> > and why.
>>
>>   OK, this is just weird. For a general site.conf for my builds, I
>> frequently use:
>>
>> /// start
>>
>> SCONF_VERSION =3D "1"
>> SOURCE_MIRROR_URL ?=3D "file:///home/rpjday/oe/tarballs/"
>> INHERIT +=3D "own-mirrors"
>> BB_GENERATE_MIRROR_TARBALLS =3D "1"
>> # BB_NO_NETWORK =3D "1"
>> # INIT_MANAGER =3D "sysvinit"
>> INIT_MANAGER =3D "systemd"
>>
>> IMAGE_FEATURES:append =3D " \
>>         package-management \
>>         allow-empty-password \
>>         allow-root-login \
>>         empty-root-password \
>> "
>>
>> /// end
>>
>>   Just for fun, I got rid of that "IMAGE_FEATURES:append" stuff and
>> tried again. And it worked. So I tried it a couple more times, and
>> it's entirely reproducible.
>>
>>   This does not seem intuitive.
>>
>
> When you include package-management the package database isn't
> stripped out of the image - I'd bet that's what blows your image out
> of its size budget.

Generally speaking, if you're using the package-management image
feature, that should be scoped to your main image not to any image you
build. You probably don't need package management in your initramfs!

Best regards,

--=20
Paul Barker

