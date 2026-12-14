Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.80452.1797268548788285057
 for <yocto@lists.yoctoproject.org>;
 Mon, 14 Dec 2026 09:15:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mailbox.org header.s=mail20150812 header.b=cNiyefPY;
 spf=pass (domain: mailbox.org, ip: 80.241.56.151, mailfrom: patrick.vogelaar.dev@mailbox.org)
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jp6Jc5Q0tz8v4m;
	Mon, 14 Dec 2026 18:15:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797268544;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=XR2brbfggG3XXZol/R3klFcjPAUTQCUECWFjfKz71Mk=;
	b=cNiyefPYvHlKTL4IuMaTenms7omJ2Tj/CWqwOPqnY3yY6W+JtDj2fNZwiF41H/F1BGYmVR
	uMqCGsq0vl7gG/BN8MuiXR0IAGZKl7HWgxordH8x8EkXuZSOwGtwtHC45rLcSSs25/R6UA
	jBt2CKFYM918k3zBfzYBHu9TElDu+cMblKET9ZZwgmTk28SegKduimPE/TBN7Z6kD8rTCE
	SsQcgPO8elaEOebw9vyX7iiJoFl4TRQvZV4PRz88U843+znLA1HW6y5XrpqCCzaO/N36mm
	O41q6tqM4xzAmRhcpP3EQAKURpoexUtFPxd2cj5+USWccX/qC4p3W2csJVKTFA==
Date: Mon, 14 Dec 2026 18:15:44 +0100 (CET)
From: patrick.vogelaar.dev@mailbox.org
To: "yocto@lists.yoctoproject.org" <yocto@lists.yoctoproject.org>
Cc: "scott.murray@konsulko.com" <scott.murray@konsulko.com>,
	"rybczynska@gmail.com" <rybczynska@gmail.com>
Message-ID: <1477029506.935254.1797268544197@app.mailbox.org>
Subject: [meta-virtualization] TLS hardening
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.54.538
X-Originating-Client: open-xchange-appsuite
X-MBO-RS-ID: 46aa4f2786aef1f2df1
X-MBO-RS-META: 4k38jihoo7d4xnzefebd98ez8mfj9r4s
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Mon, 14 Dec 2026 17:15:55 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66843

Hi all,

I would like to improve the hardening for TLS to choose between the modern or intermediate cypher-suits as mentioned here https://docs.tlsref.org/cipher-suites.html. For this I have a few questions with regards to the implementation.

1. Is this something you are open for to take into meta-security?
2. Should this be realized on an application level so the application like nginx provides the corresponding hardening config or more generic on openssl, gnuTLS, ...? 

Thanks
Patrick
