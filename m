Received: from cpanel10.indieserve.net (cpanel10.indieserve.net [199.212.143.9])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.207.1796412509310035682
 for <yocto@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 11:28:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@crashcourse.ca header.s=default header.b=OmpIjR19;
 spf=pass (domain: crashcourse.ca, ip: 199.212.143.9, mailfrom: rpjday@crashcourse.ca)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=crashcourse.ca; s=default; h=Content-Type:MIME-Version:References:
	Message-ID:In-Reply-To:Subject:To:From:Date:Sender:Reply-To:Cc:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
	List-Owner:List-Archive; bh=uf/a9aKgpV1oWtcObpwzT145i4xOFxx7NdhHtGpe4TM=; b=O
	mpIjR19M5TEfYlLjuLim7IiDhWSBvqo3aRx5NkrD69/oHr6W4qgut+zVm9hpJ1axSH/vWdoe0/kia
	Xj6nFBBfzxQTA/MtmcL5L+7os7Lf+BUzT6cCRZ+Uw0nv+PYABzmfYSTNocIj3NO2oAF2eh0FMQYP0
	yWSXlYvLbvduACns0kZY/qcIPGq2rZW9uG3pI72Kn3C7W2YsVUBq8Ch10OGEArZaw/q1mcrozDv5g
	9sKMbpZ2QV724Riu3xRfYqZ7z7YdtP53btQPRuJMglYVGkl1dJ4q9qC5P/JLHy2cY4cko+JwxdAq/
	m6ICoVlZHEZ7b75xWsD6rsIrIiuDH+Fzw==;
Received: from pool-174-115-148-172.cpe.net.cable.rogers.com ([174.115.148.172]:36312 helo=sheena)
	by cpanel10.indieserve.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <rpjday@crashcourse.ca>)
	id 1xZYxG-0000000Fm5Z-44CJ;
	Fri, 04 Dec 2026 14:28:27 -0500
Date: Fri, 4 Dec 2026 14:26:54 -0500 (EST)
From: "Robert P. J. Day" <rpjday@crashcourse.ca>
To: yocto@lists.yoctoproject.org, mikko.rapeli@linaro.org
Subject: Re: [yocto] genericarm64: core-image-initramfs-boot-1.0-r0 do_image_cpio:
 The initramfs size 370958(K) exceeds INITRAMFS_MAXSIZE: 350000(K)
In-Reply-To: <axKno2fIYxPkGh4a@nuoska>
Message-ID: <961b95d4-92ed-d1e5-67e1-38ac092e0dde@crashcourse.ca>
References: <df631858-03d4-9e73-fbdb-bd3a20c387fd@crashcourse.ca> <axKjSumMO5WG7lYe@nuoska> <4633ab73-6f30-2f04-cc05-6a5d6fed26d8@crashcourse.ca> <axKno2fIYxPkGh4a@nuoska>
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
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Fri, 04 Dec 2026 19:28:36 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66828

On Fri, 4 Dec 2026, Mikko Rapeli via yocto wrote:

> Hi,
>
> On Fri, Dec 04, 2026 at 06:32:08AM -0500, Robert P. J. Day wrote:
> > On Fri, 4 Dec 2026, Mikko Rapeli via yocto wrote:
> > > On Fri, Dec 04, 2026 at 05:23:51AM -0500, Robert P. J. Day via yocto wrote:
> > > >
> > > >   on my debian 13 system, building from scratch a genericarm64
> > > > core-image-minimal and got that error message. sure enough, in
> > > > genericarm64.conf, there is the line:
> > > >
> > > >   INITRAMFS_MAXSIZE = "350000"
> > > >
> > > > it seem awkward that that machine configuration sets that variable not
> > > > large enough to even handle building for a core-image-minimal. should
> > > > that value be increased in the machine configuration file?
> > >
> > > This is actually not the core-image-minimal but the
> > > cire-image-initramfs-boot initrd restriction. We have automation
> > > building genericarm64 from master branch and also testing it on
> > > target HW but we have not seen this issue.
> > >
> > > What could be different in your environment? Something drastic in
> > > kernel config or additional dependencies which get pulled into
> > > initramfs rootfs too?
> >
> >   i'm looking into that now. AFAICT, i'm trying to build a stock
> > core-image-minimal with genericarm64, i don't think i'm selecting
> > anything out of the ordinary. i certainly haven't added (to my
> > knowledge) anything related to the initramfs-boot. i did select:
> >
> >   INIT_MANAGER = "systemd"
> >
> > but that should not have made a difference, correct? i will keep
> > looking. i am open to suggestions.
>
> That should not have such huge impact. poky-altcfg is using this
> and builds fine upstream.
>
> Something else in your build config is maybe changing
> MACHINE_EXTRA_RRECOMMENDS or runtime dependencies of other
> SW components to bring in more stuff.
>
> You can also check via buildhistory what gets pulled in
> and why.

  OK, this is just weird. For a general site.conf for my builds, I
frequently use:

/// start

SCONF_VERSION = "1"
SOURCE_MIRROR_URL ?= "file:///home/rpjday/oe/tarballs/"
INHERIT += "own-mirrors"
BB_GENERATE_MIRROR_TARBALLS = "1"
# BB_NO_NETWORK = "1"
# INIT_MANAGER = "sysvinit"
INIT_MANAGER = "systemd"

IMAGE_FEATURES:append = " \
        package-management \
        allow-empty-password \
        allow-root-login \
        empty-root-password \
"

/// end

  Just for fun, I got rid of that "IMAGE_FEATURES:append" stuff and
tried again. And it worked. So I tried it a couple more times, and
it's entirely reproducible.

  This does not seem intuitive.

rday
