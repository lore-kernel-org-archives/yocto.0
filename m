Received: from cpanel10.indieserve.net (cpanel10.indieserve.net [199.212.143.9])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6114.1796384021484805910
 for <yocto@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 03:33:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@crashcourse.ca header.s=default header.b=J6nTTPr6;
 spf=pass (domain: crashcourse.ca, ip: 199.212.143.9, mailfrom: rpjday@crashcourse.ca)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=crashcourse.ca; s=default; h=Content-Type:MIME-Version:References:
	Message-ID:In-Reply-To:Subject:To:From:Date:Sender:Reply-To:Cc:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
	List-Owner:List-Archive; bh=VZGUkamYO1B3wUlTyy2jSX3sD+Iw+BVbWWy9fH8RxMc=; b=J
	6nTTPr6/GhRLyfdeFTMAiij8YKw/+H4cbUTMogS72QrKhejyqXy5CNBbXhQgndHoeEujJx4W2eKrY
	A5m/3VF+YZynRY58tK/aJzomJwv6bCnJKcR/sOWzMPp+EE32dxld1n2vUywTMcEQhUE3u7mGCNEoq
	+NvIwFig6Q7wOr97gFIw7hOifk3wCXgrg8aiG2qjy308mPH0DTGDhK+Iubw+nMVlbpqqb5NxBy8dP
	H0cHIUBFNj11eSKOb/Nc0uDWmLLE69YBy5vO2IYfGLO6LMa3XlGstiKSFO45VGo6Wzh/nJK3IQXft
	CiPlHKQky4INvTAIxfWLfDKPMCGo8jnlQ==;
Received: from bras-base-otwaon0916w-grc-68-67-71-8-216.dsl.bell.ca ([67.71.8.216]:42778 helo=sheena)
	by cpanel10.indieserve.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <rpjday@crashcourse.ca>)
	id 1xZRXn-0000000EvBl-1gUw;
	Fri, 04 Dec 2026 06:33:40 -0500
Date: Fri, 4 Dec 2026 06:32:08 -0500 (EST)
From: "Robert P. J. Day" <rpjday@crashcourse.ca>
To: yocto@lists.yoctoproject.org, mikko.rapeli@linaro.org
Subject: Re: [yocto] genericarm64: core-image-initramfs-boot-1.0-r0 do_image_cpio:
 The initramfs size 370958(K) exceeds INITRAMFS_MAXSIZE: 350000(K)
In-Reply-To: <axKjSumMO5WG7lYe@nuoska>
Message-ID: <4633ab73-6f30-2f04-cc05-6a5d6fed26d8@crashcourse.ca>
References: <df631858-03d4-9e73-fbdb-bd3a20c387fd@crashcourse.ca> <axKjSumMO5WG7lYe@nuoska>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cpanel10.indieserve.net
X-AntiAbuse: Original Domain - lists.yoctoproject.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - crashcourse.ca
X-Get-Message-Sender-Via: cpanel10.indieserve.net: authenticated_id: rpjday+crashcourse.ca/only user confirmed/virtual account not confirmed
X-Authenticated-Sender: cpanel10.indieserve.net: rpjday@crashcourse.ca
X-Source: 
X-Source-Args: 
X-Source-Dir: 
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Fri, 04 Dec 2026 11:33:48 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66825

On Fri, 4 Dec 2026, Mikko Rapeli via yocto wrote:

> Hi,
>
> On Fri, Dec 04, 2026 at 05:23:51AM -0500, Robert P. J. Day via yocto wrote:
> >
> >   on my debian 13 system, building from scratch a genericarm64
> > core-image-minimal and got that error message. sure enough, in
> > genericarm64.conf, there is the line:
> >
> >   INITRAMFS_MAXSIZE = "350000"
> >
> > it seem awkward that that machine configuration sets that variable not
> > large enough to even handle building for a core-image-minimal. should
> > that value be increased in the machine configuration file?
>
> This is actually not the core-image-minimal but the
> cire-image-initramfs-boot initrd restriction. We have automation
> building genericarm64 from master branch and also testing it on
> target HW but we have not seen this issue.
>
> What could be different in your environment? Something drastic in
> kernel config or additional dependencies which get pulled into
> initramfs rootfs too?

  i'm looking into that now. AFAICT, i'm trying to build a stock
core-image-minimal with genericarm64, i don't think i'm selecting
anything out of the ordinary. i certainly haven't added (to my
knowledge) anything related to the initramfs-boot. i did select:

  INIT_MANAGER = "systemd"

but that should not have made a difference, correct? i will keep
looking. i am open to suggestions.

rday
