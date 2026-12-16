Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3215.1797392179009969924
 for <yocto@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 19:36:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=p3hKn3/0;
 spf=pass (domain: gmail.com, ip: 74.125.224.47, mailfrom: colinmca242@gmail.com)
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-680956596cbso1318442d50.0
        for <yocto@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:36:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797392178; cv=none;
        d=google.com; s=arc-20260327;
        b=iXP/g4cL0rovO+WNYCF499FerWGnMo8CvPRtgjW1qJatJbJELN773lemFWU+Ytr9xq
         qcsW/Y0ZZ5cE5QXKWdv7XgKBODW/flWZFBtQ6vZWw7dnPJEL/ZVhjbKBowlPb3r3dL2H
         ecGrgyO/8GG0YztZEHtH95wkVlcbzCNFAvgN430ky5siDYAG68wOAYabvSXGgMeWbSgp
         y7FQKnJZ/FhBw4P4TCjDEFes7WcVuxNLINQIju/JQ1BHrrp2o59J025s57gI9hc1TyRM
         J2u6bKspwkPHhgzlRff0OImpJOsxDOJmvrh94YyAa3OF3LIqL2tYdefDsRvvrLiUQjAY
         2m4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=BQ8EvQ3FqCTSTm5dx3AB40DRhie7lz1ejZTR2D/UX2Q=;
        fh=gaHWFzVtu3p+JfCKPQnio9n4RIZglU7QiF7v1QFcvSI=;
        b=go3d8hqLMImMDzd9/srBYTc39yhvjeOIH8firVYLrAveZ7o+CMJrRayv3irzIv/Mtj
         Y/euj5Z2ZfOT4Hl8srrOKisnsorW0yt0hAS0PZfGe2uLYFIBodhBdVbqnjtO5q/LYXck
         dakosvkpeuIdKc/NPjP0Q495/w2nAuRVLwFJAoN0oAz4Ea1bccBBdYaLEwLzjxB7Sr/3
         lEuz0q07BcFt+8mKdZWPzsrBVRMgc6OzerfmGfE7lUFNgwnj3pMXnT/tHXOS5n0wKgmM
         Rdte75fKJn6wpKJCO3BMDngXyH9VVsWIpBe04eXDuZtNcTxnejoGfKPWVjDMDEKEWSmm
         dsvg==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392178; x=1797996978; darn=lists.yoctoproject.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BQ8EvQ3FqCTSTm5dx3AB40DRhie7lz1ejZTR2D/UX2Q=;
        b=p3hKn3/0u0S2oTB4bdtPDhOetNK8gY3znQT3wtzcaem0skOcPhpdD+LtV2c/Onbazs
         ohTdTqNg8Gl1xdRsGE+S2J/EIQDYFWaSWKQEDs/hRBzUGx4DU5Oh2oOM1wsZSLiChdIe
         W9FNwREAuCDehj86UWPPKpB6B7aka+/rByLuUaUUttb9rycPtLRFZuGgCcHEG97Pl9Ej
         caxxvaeaaEqjdUh2Ink1fXNPov6BMUFe0O0tNiF6W6ymBpHmwtBpNKlaGIZR1wT9u17E
         4xv5cAqoT9MDZSJNzpTimvHSnAtu0G3RMOGwXuFq/Wg9h0ku5dfiCFq5Bnt0RBcyF9iN
         0t6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392178; x=1797996978;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BQ8EvQ3FqCTSTm5dx3AB40DRhie7lz1ejZTR2D/UX2Q=;
        b=v7gIZ2cjkFwJzZzfKPhMSAk3ZtwuGIab2Bk6sT6y6M53B/7oeZBZvXSKW0ry+X8mKp
         fyFPwk2k1K0XjIB4kBJakzogM6c3FoHu6U2DCYJzr5LaKozh0dlrx+gEAxKD4CDcXj3W
         hHt4RrFfkCKw29iZ9IftruGjXPo4NHjvzzOR6qust468oTr75FN14jOaie8C4Pes3yVb
         CEyu+8IWblqhJKtMn6Wk0Mf9KQPCUOwBZPizq+AALmv0KltHh/BBdUeS3hiM+1TCDY9m
         1cBneBPOb1xTl5sik71UPkAjI0VD3CAMnJREFh3BhVN6xw0x9HrEeoyGARQNksO1DeD+
         0EsQ==
X-Gm-Message-State: AB4q+uGerNVHPs/WWeypkqg2bhdx4kimqzvIjE/5lLM8ZHpmXRwN2W8y
	RNvJyvxbJ3FVRnksw+I6aGDUlxpvo3gaxbP04VWliYppQCQYZYkQgq8/EHkFPapNMrGQ3EakyAr
	Rp+48JP+WMgnCt73Dzm/2bA8VG9MI7UaMa5AYLAg=
X-Gm-Gg: AZFdTZfi7L0b5EhW6Y4xNsB2H0NNPUxWEUbokKb2SIkiCBB1xEHB+NIhGwJlC5QDjXx
	AsfwyTC16UQzdsfc7uGVl2qAtc626gtoTsd9OnusrxsLmqb+XEgaZzKbZvHaLfLGcZIMpeoBNNA
	m6Cj0FGVhHP043VUjTpUXb0tdoREDKMpvdp6Y3/Dj+kV/znvvEh2eJ78K0swftCnxDgEESlqz5h
	SkWhvxGZW2xJ347lZPR4uGlOXngt6l6pRVsXEHDLWsodAaO+FEkJL31YSjwhm2jHGIp1MEb0fKw
	3gDDvuMlqW5daEGFYO42GCJgDerGxO70VkdSdXgqVmNJnSE5UzXeLXZovu+lr1bTfduGuH/uHxe
	nK/BdcH+ZkOnLtI/5BHtwD+septYngtuF+ib8JrrD38TByWbMzY6bydlLSTsLTsNdd/arT7NXga
	Z0WF1QpI1I2rHmYtfxavMm2uX9Gi5Xd+hZ
X-Received: by 2002:a05:690e:118a:b0:67d:b023:9643 with SMTP id
 956f58d0204a3-680a445608fmr489807d50.42.1797392177975; Tue, 15 Dec 2026
 19:36:17 -0800 (PST)
MIME-Version: 1.0
From: Colin <colinmca242@gmail.com>
Date: Tue, 15 Dec 2026 21:36:06 -0600
X-Gm-Features: Aa3M54qM5vklMhnajZ6pPxkaLRC29_ipio4IEH-jUz5nmDj-C4-HpybmanzQ6Ww
Message-ID: <CAAyLwgQWiEn9BgucC8BTLhvZcvQjAGW7POGMPwQzSyTXD9kv2A@mail.gmail.com>
Subject: Don't be on Santa's naughty list: OpenEmbedded Workshop 2027
To: yocto@lists.yoctoproject.org
Content-Type: text/plain; charset="UTF-8"
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Wed, 16 Dec 2026 03:36:25 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66854

Season's Greetings,

Santa's checking his list, and he's not fond of people who procrastinate
on their CFP submissions. Don't end up on the naughty list: the
OpenEmbedded Workshop CFP deadline is December 20th.

Treat yourselves for the holidays and buy a ticket to the workshop on
February 1, 2027, at Silversquare Bailli (Avenue Louise 231), Brussels,
the day after FOSDEM.

YOUR TO-DO LIST BEFORE THE HOLIDAYS

* Submit a talk before the deadline on December 20th:
  https://pretalx.com/openembedded-workshop-2027/cfp

* Grab an early-bird ticket. 75 EUR until December 31 (or until the
  first ten are gone), after that it's 100 EUR. Business tickets
  are available too if your employer is footing the bill:
  https://pretix.eu/OpenEmbedded/OEW27/

* Tell your boss about sponsorship. We're still looking for sponsors
  for the after-event social hour. Nothing says "we love embedded
  Linux" more than providing other developers free beer and pizza.
  There's also a supporter tier that includes a ticket and public
  recognition. Reach out to board@openembedded.org or me directly.

Happy holidays, and see you in Brussels!
Colin
