Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1797.1796416973342578149
 for <yocto@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 12:42:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=blCV+8tf;
 spf=pass (domain: gmail.com, ip: 74.125.224.46, mailfrom: alex.kiernan@gmail.com)
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-679aeeddc6bso1346489d50.2
        for <yocto@lists.yoctoproject.org>; Fri, 04 Dec 2026 12:42:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796416972; cv=none;
        d=google.com; s=arc-20260327;
        b=aE9+q82TZZ4cBAlqRDrDd1fn2aHMC7T1w2QgdZUC+qcQdyuy2LCOx+rL2DqOIaVrKA
         /t91j3ZaxwkTfTBKeLljac5dJ9i86qbKIsqLp3UTN/Fnp54VS2U/PfFGBAoy0uRA0rNf
         ZPeSHUFTy0jhgD+iwMlsFmlconqCt664ytupopT68SVhK6W9zA8rDXjDJm0L9SBqyr0d
         LHdEUpjTXULzZuZJapPwm5oDwCN4HjfwpWYMGlSIucYy+fwH2MTczEuPlyfTtoEfSCYp
         /BPyFN7/YyudvOFfDkL/b5a0gKWfGeQVu5MOvRCqNmjNkGItrEdM6TQHCfEBQycaAN6Y
         7hxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=00s6J/cWXTYWiq6K4v4Y1RLpociYsvmmORcuxW0yaUQ=;
        fh=becsXWfGkynz/7Gdbh0tHhcZk2VCUaVRvWDs0cs1Gyg=;
        b=pQS4KgRdgKiD6iCSX1kcGDi25O93g0ufQEHy8jkg8UmhoGh7/O+r/MV0BwxbkVcVPt
         3IseP/yMjVK6OLQjEGLpdhr6zkaxRDMzRhxy6iwwbAGVS749AMjRSC1/MiGKMd3280ei
         w3/0t4UI+B8BHU4+Th1q3/NQmyluETfI+7w/XUOi8qByeGxNWc6EoUn4cws8Edh2eA9j
         PIU6JiWJC1ahoTHbKqLqccX65F/Kyf2FFCJgPnH8K0NA+8GYhcnd0gjoEywDj98ba0kZ
         JUa+1rYa+o0/jV8R3qDMEOhb99vs2zEEUEBzpnt8xtNYLN1seeX80c4GSLTBn5127TTq
         PT4w==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796416972; x=1797021772; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=00s6J/cWXTYWiq6K4v4Y1RLpociYsvmmORcuxW0yaUQ=;
        b=blCV+8tfli/gRZGIU3KnUlxUmoWVyurvY4atXenOFZSWeAvzMlD3UWTkqGoOYSwxYW
         uZe0UMpfjjCzs7m8PstVy2jrLZCKsS2qDPba5S2aUAoJxhAwoRr6GiTLGBx2fQz8OHVd
         dLsWH/9sd39Rj9vPCksxmcl8/ncd8lFIbYw/80Oxc4HJRAI5VgPwrcnqIr9tyNJYi2C8
         fiTRNSzT7l/hX/9DQK78Re+7TgzPTre5xApvi9tscfCCoCwDScor2P7sWWXMWZXFvgHg
         vwyl2PuYOSXRyHlhH/f52M7lPWvHnD/M5Gvi5rZie90+R1X/XUtAWgCQ0Aj3OhMQf0pP
         JR3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416972; x=1797021772;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00s6J/cWXTYWiq6K4v4Y1RLpociYsvmmORcuxW0yaUQ=;
        b=jfb7tD4as67AAQMyyoDhCmsl4lW+vMMzgKqEHTNuHGC+zPhIj8B70PCfCKCanmsdQk
         0QNs05LX1V03j2iomRjcewr4Akk9n7g2/g7jxNd1mjiKF+mK0ZE2BPshTAm29ACxpU8t
         Ng53ksKQM3FmWYAby34l0BXtmAdJQrqRSUMSZWwpOOdFLsHuJMqkhxCG91EM4LfebTqe
         O2i85hRrmgnDvlk+gIIivLelOInAaLAGKRKlaWJ97qw6+1SrIjgRmWAifHca6DfilcUU
         DY+FjlKdeXgkBxdJhphZyxMHE9omw2eBa929Es5nZ4eZALWhrP+W83WCiano7Gq+ELvJ
         G/mA==
X-Gm-Message-State: AB4q+uEYMJAY/Z3CjeKI/B9G72kgzOQg1s70CnFKJuGwFddz1WUWL6kp
	QFXD/VzBlPc8YbwEnry68w/wYmTCbMpo61kKdVq34fLL68ylWEVFpvbx7hCY06zpwVJb5Bm5+t3
	k4KlQm2o6ufO3FSpGh7PDtp4vs4f5CqEFmQ==
X-Gm-Gg: AZFdTZe/P50jaMcGNV8w0zM4I8peeIDj0bybV0c1fIhM5w/y0nGGnnhu4PcTzFDgpe9
	QQMT7+Bv6IPNwbmXRpvOQNPjSp9Pc1IGuaZAyWUsckreG4hCYrxSDisUOHVUC5YRJvhkxSS3r6q
	Cs4CIbl/zGeAGYPOrfhIA4qisjpnDlxZH6MeU3nZ5rJRm66ygqSjQYTh7pITm0THMKZ0PMT18sA
	y6xtsTzsboZMiajmDf/rCGhHKYXwSiD4aKh5BLP8M+VSXGzpPI2urcHG0873LREwGMo9FJfxba/
	CxNQzCChyN2Yz+JaF637+WWZMgscRDdlfeoi/Gbooil+tz/XHV9ttWwHY6M8eO7hp0F8d6mlk+G
	DWD1YgMCPrF7g0ml1dSUFPNR2hvKCjQyYWAlMb4dKxuEkGnRpt25LVjbiHQQV0Uq7Fx/6Mh4EbW
	PkoYn2LJqZb8U=
X-Received: by 2002:a05:690e:438d:b0:67d:c61c:f422 with SMTP id
 956f58d0204a3-67f7242c399mr835574d50.64.1796416972547; Fri, 04 Dec 2026
 12:42:52 -0800 (PST)
MIME-Version: 1.0
References: <df631858-03d4-9e73-fbdb-bd3a20c387fd@crashcourse.ca>
 <axKjSumMO5WG7lYe@nuoska> <4633ab73-6f30-2f04-cc05-6a5d6fed26d8@crashcourse.ca>
 <axKno2fIYxPkGh4a@nuoska> <961b95d4-92ed-d1e5-67e1-38ac092e0dde@crashcourse.ca>
In-Reply-To: <961b95d4-92ed-d1e5-67e1-38ac092e0dde@crashcourse.ca>
From: Alex Kiernan <alex.kiernan@gmail.com>
Date: Fri, 4 Dec 2026 20:42:41 +0000
X-Gm-Features: Aa3M54oZvkXLxIHVGaQ5-T6F-nIktOJkCNGOCJETnzOHCGLRqUELzR9Oq0r0SQw
Message-ID: <CAO5Uq5RdrsajYNk7sCykGRv7NDWbxctjDBTupehsRAmBHWykAQ@mail.gmail.com>
Subject: Re: [yocto] genericarm64: core-image-initramfs-boot-1.0-r0
 do_image_cpio: The initramfs size 370958(K) exceeds INITRAMFS_MAXSIZE: 350000(K)
To: yocto@lists.yoctoproject.org, rpjday@crashcourse.ca
Cc: mikko.rapeli@linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Fri, 04 Dec 2026 20:42:57 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66829

On Fri, Dec 4, 2026 at 7:28=E2=80=AFPM Robert P. J. Day via yocto
<rpjday=3Dcrashcourse.ca@lists.yoctoproject.org> wrote:
>
> On Fri, 4 Dec 2026, Mikko Rapeli via yocto wrote:
>
> > Hi,
> >
> > On Fri, Dec 04, 2026 at 06:32:08AM -0500, Robert P. J. Day wrote:
> > > On Fri, 4 Dec 2026, Mikko Rapeli via yocto wrote:
> > > > On Fri, Dec 04, 2026 at 05:23:51AM -0500, Robert P. J. Day via yoct=
o wrote:
> > > > >
> > > > >   on my debian 13 system, building from scratch a genericarm64
> > > > > core-image-minimal and got that error message. sure enough, in
> > > > > genericarm64.conf, there is the line:
> > > > >
> > > > >   INITRAMFS_MAXSIZE =3D "350000"
> > > > >
> > > > > it seem awkward that that machine configuration sets that variabl=
e not
> > > > > large enough to even handle building for a core-image-minimal. sh=
ould
> > > > > that value be increased in the machine configuration file?
> > > >
> > > > This is actually not the core-image-minimal but the
> > > > cire-image-initramfs-boot initrd restriction. We have automation
> > > > building genericarm64 from master branch and also testing it on
> > > > target HW but we have not seen this issue.
> > > >
> > > > What could be different in your environment? Something drastic in
> > > > kernel config or additional dependencies which get pulled into
> > > > initramfs rootfs too?
> > >
> > >   i'm looking into that now. AFAICT, i'm trying to build a stock
> > > core-image-minimal with genericarm64, i don't think i'm selecting
> > > anything out of the ordinary. i certainly haven't added (to my
> > > knowledge) anything related to the initramfs-boot. i did select:
> > >
> > >   INIT_MANAGER =3D "systemd"
> > >
> > > but that should not have made a difference, correct? i will keep
> > > looking. i am open to suggestions.
> >
> > That should not have such huge impact. poky-altcfg is using this
> > and builds fine upstream.
> >
> > Something else in your build config is maybe changing
> > MACHINE_EXTRA_RRECOMMENDS or runtime dependencies of other
> > SW components to bring in more stuff.
> >
> > You can also check via buildhistory what gets pulled in
> > and why.
>
>   OK, this is just weird. For a general site.conf for my builds, I
> frequently use:
>
> /// start
>
> SCONF_VERSION =3D "1"
> SOURCE_MIRROR_URL ?=3D "file:///home/rpjday/oe/tarballs/"
> INHERIT +=3D "own-mirrors"
> BB_GENERATE_MIRROR_TARBALLS =3D "1"
> # BB_NO_NETWORK =3D "1"
> # INIT_MANAGER =3D "sysvinit"
> INIT_MANAGER =3D "systemd"
>
> IMAGE_FEATURES:append =3D " \
>         package-management \
>         allow-empty-password \
>         allow-root-login \
>         empty-root-password \
> "
>
> /// end
>
>   Just for fun, I got rid of that "IMAGE_FEATURES:append" stuff and
> tried again. And it worked. So I tried it a couple more times, and
> it's entirely reproducible.
>
>   This does not seem intuitive.
>

When you include package-management the package database isn't
stripped out of the image - I'd bet that's what blows your image out
of its size budget.

> rday
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#66828): https://lists.yoctoproject.org/g/yocto/messag=
e/66828
> Mute This Topic: https://lists.yoctoproject.org/mt/122588708/3618097
> Group Owner: yocto+owner@lists.yoctoproject.org
> Unsubscribe: https://lists.yoctoproject.org/g/yocto/unsub [alex.kiernan@g=
mail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>


--=20
Alex Kiernan
