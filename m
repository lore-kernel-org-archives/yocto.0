Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12287.1796632282900564404
 for <yocto@lists.yoctoproject.org>;
 Mon, 07 Dec 2026 00:31:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linaro.org header.s=google header.b=xgkV6VXO;
 spf=pass (domain: linaro.org, ip: 209.85.167.53, mailfrom: mikko.rapeli@linaro.org)
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c15ccd7fb5so1891495e87.2
        for <yocto@lists.yoctoproject.org>; Mon, 07 Dec 2026 00:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796632281; x=1797237081; darn=lists.yoctoproject.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oej12EBQ+o17y5HmHmhTv7ORM+YM14BUnwbWi0wNX/Y=;
        b=xgkV6VXOt6cXauoLUhNmlT1b+yanXj9bibPXN4DP93M6ZKbILJ5VWnStYjeCdfILpP
         EeEw2f0FSXSXT52BT1dd6N6kP1DS5/w3KGsbY9tnmj88DlO43Biu+mJGxiRtdmjMylB7
         nu/2MNaoSYGxUZ4Nei/yeO8ESCtVKj4q7AiHiPqnxi3xE27OLlO8XqDD22wMRhdvFnIA
         kcOH1tQtep69/YRUljUBIrkFCN6NAuVsKlm+lM1e8koxZBLWq4bN2MHm5xHmiQkAVIF7
         1pgDt5dFbhFVW2gQ+WOMc4qJdGxWJijP3H0WdojSOrOe6rZPAXCWIe2eRu4JrL+0uCFh
         iXxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632281; x=1797237081;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oej12EBQ+o17y5HmHmhTv7ORM+YM14BUnwbWi0wNX/Y=;
        b=A7tgUbKpcdVPDcWzZwWT8nHKP2p8McPboRhYATc4MMVhcKU+NXC/o77oPlu9TVEfux
         z/x08nkDbBbc2ibtfoOyPGSvCJtW4PajtQqLG28lsyKMHpcPlZlPBWHyEvF2uInTqIGC
         0UUk/kfmdq1Di49xbJp6nF4ztXPK8ypfL5fqGykGgNsfRi3oYJokFqNT0nFgM+Q6ub/K
         nwFoWxhGi09sRWjuemGcZxBzt+9WUUzB3VEl4kef9a6Qe4i0IfDiY129dWmkqBHkz1n9
         mNYtwcIZR589LvXt3CyNHd3m6oo+iOqgYrKmmb9Gc139ml32jpirn8eXChx1Wwedb5pj
         7HHQ==
X-Gm-Message-State: AB4q+uFKZzDMx3+63yVGCzcjpWncrp4Qta0C+Do63EbH9Z69oH8JDQOo
	5ht4zD4cT35cS2Fh8y5IB5sdLCMJqfdf34g2ehCwpPNIxD4o9aQp76JzXLtofMTF2cc=
X-Gm-Gg: AZFdTZeQUx2UxDH3b3mq2vmpgezIR9Xg4qqs3HFQ5jMA1LhY92H1HvAleRfxKCB7JB6
	vUClCAbUY68Xch44pYKir151mQM5IiUuFYoHMAO7Sr4vAWXMI0uKhBMwfo6A8c+TVQvtkfjQ3P/
	kaKhwU9pNftifjdiT+EpE2+zle+NfC9qFnhPduE1a4U3NbjQ9B8mZPNAA+BPRcQrX3v9v76Ragj
	S1LUsCT19ds2372MjLzm7rfwNONmFq1SiVcWW3U7XqeKbr1BZ0wJ0b1Fwz7xRmG+Z9TFwDCeh81
	LE/xz0KQe7l3b5czUF85x3OWs0DfwGmZAliQjZCktrk7yDQRNX+0HEvlnk/X3QFyNGcDeiVtVF2
	Vgb4HTSlXXKrxrqw41qPmFI1yWHdvScgOW3mtmhgUz1CrxA2Y6fH6Tz9nQjfJiqFzPv7P/ILlqb
	MUPFOeHU2wjwJZ7LJKs9SwnerONEYzBcuQxsZqSQpfERh+RktCWoX26pApTXp+GNL1mJ02fF6Q2
	WR/Ms5BldDcskB8VOE6cbITEl71rm/J7ZXJPKHHmxZM9tlwo4eCGOYoJF7QWfpwXgty2Y9WuFE9
	VlW4L3mtyI0znPC13FwxM4KiWqi7GoVHtKJt8SLVf4dOfv4wHZ++Vics/ME6AstM8TtxvEuXM/j
	B
X-Received: by 2002:a05:6512:318d:b0:5c1:4a5d:6ae1 with SMTP id 2adb3069b0e04-5c3861b9a18mr2310535e87.14.1796632280765;
        Mon, 07 Dec 2026 00:31:20 -0800 (PST)
Return-Path: <mikko.rapeli@linaro.org>
Received: from nuoska (78-27-71-225.bb.dnainternet.fi. [78.27.71.225])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a4e4bdsm2726557e87.18.2026.12.07.00.31.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:31:20 -0800 (PST)
Date: Mon, 7 Dec 2026 10:31:18 +0200
From: Mikko Rapeli <mikko.rapeli@linaro.org>
To: "Robert P. J. Day" <rpjday@crashcourse.ca>
Cc: yocto@lists.yoctoproject.org, paul@pbarker.dev,
	Alex Kiernan <alex.kiernan@gmail.com>
Subject: Re: [yocto] genericarm64: core-image-initramfs-boot-1.0-r0
 do_image_cpio: The initramfs size 370958(K) exceeds INITRAMFS_MAXSIZE:
 350000(K)
Message-ID: <axZu1rUr3X0ltWH2@nuoska>
References: <df631858-03d4-9e73-fbdb-bd3a20c387fd@crashcourse.ca>
 <axKjSumMO5WG7lYe@nuoska>
 <4633ab73-6f30-2f04-cc05-6a5d6fed26d8@crashcourse.ca>
 <axKno2fIYxPkGh4a@nuoska>
 <961b95d4-92ed-d1e5-67e1-38ac092e0dde@crashcourse.ca>
 <CAO5Uq5RdrsajYNk7sCykGRv7NDWbxctjDBTupehsRAmBHWykAQ@mail.gmail.com>
 <DNDPL545PPE2.1R6LS1I86CB42@pbarker.dev>
 <567c2260-0972-cea6-bfc6-e64d4cd9898c@crashcourse.ca>
MIME-Version: 1.0
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <567c2260-0972-cea6-bfc6-e64d4cd9898c@crashcourse.ca>
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Mon, 07 Dec 2026 08:31:23 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66835
Content-Type: text/plain; charset="utf-8"

Hi,

On Sun, Dec 06, 2026 at 10:16:02AM -0500, Robert P. J. Day wrote:
> On Sun, 6 Dec 2026, Paul Barker wrote:
> 
> > On Fri Dec 4, 2026 at 8:42 PM GMT, Alex Kiernan wrote:
> > > On Fri, Dec 4, 2026 at 7:28 PM Robert P. J. Day via yocto
> > > <rpjday=crashcourse.ca@lists.yoctoproject.org> wrote:
> > >>
> > >> On Fri, 4 Dec 2026, Mikko Rapeli via yocto wrote:
> > >>
> > >> > On Fri, Dec 04, 2026 at 06:32:08AM -0500, Robert P. J. Day wrote:
> > >> > > On Fri, 4 Dec 2026, Mikko Rapeli via yocto wrote:
> > >> > > > On Fri, Dec 04, 2026 at 05:23:51AM -0500, Robert P. J. Day via yocto wrote:
> > >> > > > >
> > >> > > > >   on my debian 13 system, building from scratch a genericarm64
> > >> > > > > core-image-minimal and got that error message. sure enough, in
> > >> > > > > genericarm64.conf, there is the line:
> > >> > > > >
> > >> > > > >   INITRAMFS_MAXSIZE = "350000"
> > >> > > > >
> > >> > > > > it seem awkward that that machine configuration sets that variable not
> > >> > > > > large enough to even handle building for a core-image-minimal. should
> > >> > > > > that value be increased in the machine configuration file?
> > >> > > >
> > >> > > > This is actually not the core-image-minimal but the
> > >> > > > cire-image-initramfs-boot initrd restriction. We have automation
> > >> > > > building genericarm64 from master branch and also testing it on
> > >> > > > target HW but we have not seen this issue.
> > >> > > >
> > >> > > > What could be different in your environment? Something drastic in
> > >> > > > kernel config or additional dependencies which get pulled into
> > >> > > > initramfs rootfs too?
> > >> > >
> > >> > >   i'm looking into that now. AFAICT, i'm trying to build a stock
> > >> > > core-image-minimal with genericarm64, i don't think i'm selecting
> > >> > > anything out of the ordinary. i certainly haven't added (to my
> > >> > > knowledge) anything related to the initramfs-boot. i did select:
> > >> > >
> > >> > >   INIT_MANAGER = "systemd"
> > >> > >
> > >> > > but that should not have made a difference, correct? i will keep
> > >> > > looking. i am open to suggestions.
> > >> >
> > >> > That should not have such huge impact. poky-altcfg is using this
> > >> > and builds fine upstream.
> > >> >
> > >> > Something else in your build config is maybe changing
> > >> > MACHINE_EXTRA_RRECOMMENDS or runtime dependencies of other
> > >> > SW components to bring in more stuff.
> > >> >
> > >> > You can also check via buildhistory what gets pulled in
> > >> > and why.
> > >>
> > >>   OK, this is just weird. For a general site.conf for my builds, I
> > >> frequently use:
> > >>
> > >> /// start
> > >>
> > >> SCONF_VERSION = "1"
> > >> SOURCE_MIRROR_URL ?= "file:///home/rpjday/oe/tarballs/"
> > >> INHERIT += "own-mirrors"
> > >> BB_GENERATE_MIRROR_TARBALLS = "1"
> > >> # BB_NO_NETWORK = "1"
> > >> # INIT_MANAGER = "sysvinit"
> > >> INIT_MANAGER = "systemd"
> > >>
> > >> IMAGE_FEATURES:append = " \
> > >>         package-management \
> > >>         allow-empty-password \
> > >>         allow-root-login \
> > >>         empty-root-password \
> > >> "
> > >>
> > >> /// end
> > >>
> > >>   Just for fun, I got rid of that "IMAGE_FEATURES:append" stuff and
> > >> tried again. And it worked. So I tried it a couple more times, and
> > >> it's entirely reproducible.
> > >>
> > >>   This does not seem intuitive.
> > >>
> > >
> > > When you include package-management the package database isn't
> > > stripped out of the image - I'd bet that's what blows your image out
> > > of its size budget.
> >
> > Generally speaking, if you're using the package-management image
> > feature, that should be scoped to your main image not to any image
> > you build. You probably don't need package management in your
> > initramfs!
> 
>   well, obviously. i just (ignorantly) never suspected that that
> setting would also be applied to my initramfs. live and learn.

I suspected something like this was causing the initramfs to grow
over limit.

Currently all the global image config options affect all images including
initramfs where many things are not actually needed/wanted.

I think it is best to apply IMAGE_FEATURES explicitly for each real rootfs image
explicitly:

IMAGE_FEATURES:append:pn-core-image-minimal = " \
        package-management \
        allow-empty-password \
        allow-root-login \
        empty-root-password \
"

Same for IMAGE_FSTYPES, IMAGE_CLASSES etc.

Many product configurations also build non-rootfs images where these global image
settings fail.

Cheers,

-Mikko
