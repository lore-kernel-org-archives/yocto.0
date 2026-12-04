Received: from cpanel10.indieserve.net (cpanel10.indieserve.net [199.212.143.9])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.268.1796400354177038918
 for <yocto@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 08:05:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@crashcourse.ca header.s=default header.b=ZiaCn6ix;
 spf=pass (domain: crashcourse.ca, ip: 199.212.143.9, mailfrom: rpjday@crashcourse.ca)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=crashcourse.ca; s=default; h=Content-Type:MIME-Version:References:
	Message-ID:In-Reply-To:Subject:To:From:Date:Sender:Reply-To:Cc:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
	List-Owner:List-Archive; bh=eeVU06CLrVULCkDv54YWIoPAs3/D7L5Lps5LFbof278=; b=Z
	iaCn6ixCOp1guXlpjbbIu7W6mIs0kcU61MydhTx835fkaJu6Irz2ML0SwbRsZgYJoRRPJyc643em0
	gi3soisK5uw/AinLPhNFUyb/HYV1GOpF3J7q7wKhF0FSCszQP4Ibs6nBFbNqEAPbEvt1KYM1IDZYY
	0VIFiMPgKOt5pL/slmTop3oioCZDMadIpq8AL6cgEoi8znkCCiP6UiNY9Y1HB3cKbSS3US1LNSEWD
	VofWcnmBhzrlZxEVzgZnq6ozWSuxwrdneZ3JAP/mKXkZXJ31KMZekAZm/5cOW2udNkoDUy564yohQ
	QwvGeYrmM+DVLxfx1/v6z11Bu2HxW9DHQ==;
Received: from pool-174-115-148-172.cpe.net.cable.rogers.com ([174.115.148.172]:53136 helo=sheena)
	by cpanel10.indieserve.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <rpjday@crashcourse.ca>)
	id 1xZVnE-0000000FQ3P-0ZAX;
	Fri, 04 Dec 2026 11:05:52 -0500
Date: Fri, 4 Dec 2026 11:04:19 -0500 (EST)
From: "Robert P. J. Day" <rpjday@crashcourse.ca>
To: yocto@lists.yoctoproject.org, mikko.rapeli@linaro.org
Subject: Re: [yocto] genericarm64: core-image-initramfs-boot-1.0-r0 do_image_cpio:
 The initramfs size 370958(K) exceeds INITRAMFS_MAXSIZE: 350000(K)
In-Reply-To: <axKno2fIYxPkGh4a@nuoska>
Message-ID: <1d525fa5-a22f-a90b-34e4-4438d9b2e2f7@crashcourse.ca>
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
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Fri, 04 Dec 2026 16:06:02 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66827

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

 while i prep to do some detective work this afternoon on this, can
anyone verify that this builds with the same setup i'm using, which is
as simple as i can make it:

  MACHINE = "genericarm64"

$ bitbake core-image-minimal

my bblayers.conf refers to only two master branches:

BBLAYERS ?= " \
  /home/rpjday/oe/layers/openembedded-core/meta \
  /home/rpjday/oe/layers/meta-yocto/meta-yocto-bsp \
  "

i originally had INIT_MANAGER = "systemd", but i'm going to try it
with "sysvinit" to see if that makes a difference. if this builds fine
for others, then i will be truly baffled.

rday
