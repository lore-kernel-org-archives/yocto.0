Received: from cpanel10.indieserve.net (cpanel10.indieserve.net [199.212.143.9])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5107.1796379923590354023
 for <yocto@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 02:25:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@crashcourse.ca header.s=default header.b=0t469SSN;
 spf=pass (domain: crashcourse.ca, ip: 199.212.143.9, mailfrom: rpjday@crashcourse.ca)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=crashcourse.ca; s=default; h=Content-Type:MIME-Version:Message-ID:Subject:
	To:From:Date:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=F5BIvQ9e/UOAsUfa/rGlDzeKrHhNxI6dbWiCw585B7A=; b=0t469SSNK5J2xdJLXvSoeBeTNh
	7T9jKIdmmsdtH8bfop7BRHGmGpbret2qopwN5gmGwCxWUDPYsZbNO6UtBH5MD3MMEF1cD6+5KPz78
	Lh7uR98POl5RZ83+JGS0OkSaQ/5ByxeUGxKAuUFurXRVcJ0SBuUY2zungST5B2ZKL3s+l4dFwyKfa
	U9dFJXvO9+OnXmKqR4YtJXxvwxZ0s2P83ajhkgorQaMJETMZCo3QDQXEDcXul3sKJZiykVzjlT0VX
	UHSPVV/ypoxzUjzw8MOkIGnR/lAwJvmyV7XXqfRRKJgosfqUSFo4Rk1U1WvEtcddELSV6QtWUq6RM
	H9jbru9g==;
Received: from bras-base-otwaon0916w-grc-68-67-71-8-216.dsl.bell.ca ([67.71.8.216]:59134 helo=sheena)
	by cpanel10.indieserve.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <rpjday@crashcourse.ca>)
	id 1xZQTg-0000000EoXL-2wNR
	for yocto@lists.yoctoproject.org;
	Fri, 04 Dec 2026 05:25:22 -0500
Date: Fri, 4 Dec 2026 05:23:51 -0500 (EST)
From: "Robert P. J. Day" <rpjday@crashcourse.ca>
To: Yocto discussion list <yocto@lists.yoctoproject.org>
Subject: genericarm64: core-image-initramfs-boot-1.0-r0 do_image_cpio: The
 initramfs size 370958(K) exceeds INITRAMFS_MAXSIZE: 350000(K)
Message-ID: <df631858-03d4-9e73-fbdb-bd3a20c387fd@crashcourse.ca>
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
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Fri, 04 Dec 2026 10:25:28 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66823


  on my debian 13 system, building from scratch a genericarm64
core-image-minimal and got that error message. sure enough, in
genericarm64.conf, there is the line:

  INITRAMFS_MAXSIZE = "350000"

it seem awkward that that machine configuration sets that variable not
large enough to even handle building for a core-image-minimal. should
that value be increased in the machine configuration file?

rday

