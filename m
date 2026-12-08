Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.361.1796762554963993064
 for <yocto@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 12:42:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=BceTaLNJ;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=D0EHs9xs;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a25764cf6b-47c6f805-4232-49c0-bad7-0cfe5e03c0c9-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796762554; h=To:Cc:Subject:Message-Id:Date:From;
	bh=Qbf4AU7l7B+GzmUuH5Zz+YjCqWUM1tfXgMH+8xstVQs=;
	b=BceTaLNJGo8jf4qwaiZp1Vw8RVpyTts0Udj2TqTlH4ReM1tScn159Zp4j0gVHcuw
	ZT6/mCU6BxvLXe9UrMRsMlt5GijxkWvt5Pq+OoVks20iRmWKpwT9dUhQbzBdqBEvZ1r
	BaydEqAoPVuUDnMUV5ZiOrnxnhdiDQfea/pFexUU=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796762554;
	h=To:Cc:Subject:Message-Id:Date:From:Feedback-ID;
	bh=Qbf4AU7l7B+GzmUuH5Zz+YjCqWUM1tfXgMH+8xstVQs=;
	b=D0EHs9xs3DHzYIf1HMMizgjzRpfmHg3Yd8vkjOINgaw1HmEOOTbnhlhB/83LhmmI
	t0enjsybcbPg3Iuf6h7oGPf16U9/TwvRcIEo5h96tMQsC0sld2npnmhYJVlZCWfC88+
	6uhg13DqS8YE7z63gb+xUcEFjTiqmQOm4ROJdByg=
To: yocto@lists.yoctoproject.org
Cc: qa-build-notification@lists.yoctoproject.org
Subject: QA notification for completed autobuilder build (yocto-6.2_M1.rc1)
Message-ID: <010101a25764cf6b-47c6f805-4232-49c0-bad7-0cfe5e03c0c9-000000@us-west-2.amazonses.com>
Date: Tue, 8 Dec 2026 20:42:34 +0000
From: Pokybuild User <pokybuild@yoctoproject.org>
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.08-54.240.27.29
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Tue, 08 Dec 2026 20:42:42 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66837
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit


    A build flagged for QA (yocto-6.2_M1.rc1) was completed on the autobuilder and is available at:


        https://valkyrie.yocto.io/pub/releases/yocto-6.2_M1.rc1


    Build URL: https://autobuilder.yoctoproject.org/valkyrie/#/builders/29/builds/5282

    Build hash information: 

    bitbake: ee2e1cff02316d5b3a6af56cdf1c7ec15dff2d85
meta-agl: c36f0e0bbed6000f28cfd10417c280c9fdca37cd
meta-arm: 79040a256b5bfbcd8ddf3d6c6867f55204c9e70e
meta-aws: 945fa75b8f716f1e9ffa7d1e19780d729c7e28b8
meta-clang: 555882484074bbc97f3bd2e6ced7c34f1ad548f8
meta-intel: 25dd9e467e0675430073801c8b931af0a4758b30
meta-mingw: 651bfd3b3cfb9c51d3953ca9971834acc6f4ef14
meta-openembedded: 5b384f451619c842d8028debc4e1fad432bfa746
meta-qcom: b6df087bcbddee0a9c86612395147a0c293172cb
meta-virtualization: 6ca1126047ac0da92bb86667ec93b0df0c05879a
meta-yocto: b7d7bec28cbfd0de0ab3563480d2b625d21db65b
oecore: da52530003a2467399bf7e15951692d2cf2c1206
yocto-docs: 7a3d4cf57d2b1ee398f234df1fa0e73c1fa06bf0


    
This is an automated message from the Yocto Project Autobuilder
Git: git://git.yoctoproject.org/yocto-autobuilder2
Email: richard.purdie@linuxfoundation.org


     
