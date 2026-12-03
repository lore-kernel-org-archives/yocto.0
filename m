Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.497.1796338955052929890
 for <yocto@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 15:02:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=pENU7Enp;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=syRvrwnl;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a23e252fde-4bcf839b-d439-4c45-94ef-7311cca44578-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796338954; h=To:Cc:Subject:Message-Id:Date:From;
	bh=SssjbfoAeU4RCp57aAWjBdkmr1g1X1hv2J42MtcUZyA=;
	b=pENU7Enpshxe+yvuyPxnu1VT+8oaVysTM6ziDuXWWpCHhy/RgMUH1nittbQoqCj9
	7dpa0S4i9SworWUcyUS/1ObABDBjzj5j5MD/SCwEDTvAFedINZZu20hl5odmSL6mwoC
	pin4QQLlNT8s7ei2PuKlGMWueEVUC0SKsL9K2DlM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796338954;
	h=To:Cc:Subject:Message-Id:Date:From:Feedback-ID;
	bh=SssjbfoAeU4RCp57aAWjBdkmr1g1X1hv2J42MtcUZyA=;
	b=syRvrwnlYySlcUUGnXM7FRQ8nBmh4eFnaFokjtdbfiaISLFVkO/LqnnOr/5MyRCG
	77j32ujomzolorzC32cLs/ub77iI8QEs96RRY5b6QNJVx/xAkIG9YnDVKwuYXQMLS7q
	KrBaN+9k1uG5l2ISrxn17OqMshrgrVhYE346Yh3c=
To: yocto@lists.yoctoproject.org
Cc: qa-build-notification@lists.yoctoproject.org
Subject: QA notification for completed autobuilder build (20261203-97)
Message-ID: <010101a23e252fde-4bcf839b-d439-4c45-94ef-7311cca44578-000000@us-west-2.amazonses.com>
Date: Thu, 3 Dec 2026 23:02:34 +0000
From: Pokybuild User <pokybuild@yoctoproject.org>
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.03-54.240.27.31
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Thu, 03 Dec 2026 23:02:41 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66819
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit


    A build flagged for QA (20261203-97) was completed on the autobuilder and is available at:


        https://valkyrie.yocto.io/pub/non-release/20261203-97


    Build URL: https://autobuilder.yoctoproject.org/valkyrie/#/builders/29/builds/5253

    Build hash information: 

    bitbake: 6b443060ee96a62efb94723c97f22b51c9b20507
meta-agl: d0f97441e3fb909155e0547a5cbf8ae913db6175
meta-arm: 0a4b911d9fd63ab29c4532a907fae3282dbdcfe4
meta-aws: 75db4b489c21fe48dd6f0ff3d0f7f52ad67033fb
meta-clang: cc29beb210ab94eacc53bbd67e287e4e33ede342
meta-intel: 5d153e35b4e752505efeae368f188fac5e31cf33
meta-mingw: a2065f321a3dbca1e69f070502917c76653d9105
meta-openembedded: 96c2c78e13ff1b954715ff3c6d26bddd50a02509
meta-qcom: ec80a36bce11d8182b4bb2a6fa0359adfeccde0a
meta-virtualization: aba8c0f4e1a7251e80aabeac261cc5825de9a760
meta-yocto: 89753e62f7c954e8887c16c003ac916e7d34087b
mixin-wrynose-linux-firmware: fcfc28dc7b71da5de548d1069a422a682afd2c1e
oecore: f8a0c99b3a8130d2ce60ecdec01f0b6c4b79b305
poky: 0096c7084e2bcfb9f136e827a7fe94920744ac6a
yocto-docs: fbefb1b1018cec911ebd026c5e3c16134e4e5335


    
This is an automated message from the Yocto Project Autobuilder
Git: git://git.yoctoproject.org/yocto-autobuilder2
Email: richard.purdie@linuxfoundation.org


     
