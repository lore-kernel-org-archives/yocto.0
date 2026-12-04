Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10.1796353308196522250
 for <yocto@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 19:01:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=jjycTSHV;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=ah7LpSbb;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a23f003299-71aebd5a-802b-4a9e-bd78-05748d93ee92-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796353307; h=To:Cc:Subject:Message-Id:Date:From;
	bh=kFFH1uNwX1fngh3/dV1dPke0kTSqF4uzRDFGqDcY4KI=;
	b=jjycTSHVEiEkfPsiRRDfAmwaD0DS9TNgRbqaFiV6H2yMLdyGi5FVDCliQxdSoyVB
	15Mm8VybuD7yvrDd7K1h04pqt9oRS4MMdCm2VxvmxV8XsLSehUy7vTz3y6P/+u/Pcpp
	6xzk7+5S53pr16CLWPZBZ7dKXGa3zkrX5g5ge/UI=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796353307;
	h=To:Cc:Subject:Message-Id:Date:From:Feedback-ID;
	bh=kFFH1uNwX1fngh3/dV1dPke0kTSqF4uzRDFGqDcY4KI=;
	b=ah7LpSbbVRPnZA2TmSa3J2IPA+AeKie9DRXD9hcgfsgsg2TY4PRlvj+sEkcB9hJy
	IDj8Q8ojXm+yBQyfxuqYVGm4c9+okS4wweDWW0xmzxyS6u8UgsHdLwRR5duAP1lgWjp
	ccRK9ceN9kcdC70pSKsfK18fJFoA4DtJSvd32wok=
To: yocto@lists.yoctoproject.org
Cc: qa-build-notification@lists.yoctoproject.org
Subject: QA notification for completed autobuilder build (yocto-5.0.22.rc2)
Message-ID: <010101a23f003299-71aebd5a-802b-4a9e-bd78-05748d93ee92-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 03:01:47 +0000
From: Pokybuild User <pokybuild@yoctoproject.org>
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.191
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Fri, 04 Dec 2026 03:01:55 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66821
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit


    A build flagged for QA (yocto-5.0.22.rc2) was completed on the autobuilder and is available at:


        https://valkyrie.yocto.io/pub/releases/yocto-5.0.22.rc2


    Build URL: https://autobuilder.yoctoproject.org/valkyrie/#/builders/29/builds/5257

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


     
