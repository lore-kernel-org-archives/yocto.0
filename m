Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6173.1796383566588300810
 for <yocto@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 03:26:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linaro.org header.s=google header.b=p0/jYHis;
 spf=pass (domain: linaro.org, ip: 209.85.167.53, mailfrom: mikko.rapeli@linaro.org)
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c14f3dab0cso531166e87.1
        for <yocto@lists.yoctoproject.org>; Fri, 04 Dec 2026 03:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796383565; x=1796988365; darn=lists.yoctoproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOLbcaK+Wg1kmMtsBeO1eFnQpP3W979wANVn9JNi3F0=;
        b=p0/jYHisRoBB1w4EhzsWjMW0wIks/hlKWZ9BAKkaFXjPpYfONbPoPA6Vpx4xALh6el
         f+yFj6KMMxDztrvRHXug2Es7Sk7UBsSGx7tY7Epwz2dnTplrkNcfpQhCvxjXM8ymJqlz
         IhJ3rjKFYM1EFdY5WYhuw6lPz0lNdeiqWhsB9AcyewH4OlSElWgKL8CVZJCR69V5q08P
         VJNJxV0Xr9SzjDA4UoCLPZdG5WOb7Rdk11QkUPw4DNZ9elg2ShknbmVgdFW95ZS2Iqsf
         ydUfP5RwxvPZTX5+bbelAqvPYl2TF+azcFRKoHMhZZrJB0rDcQkjeyKbNhPe48XTAVJW
         6Waw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383565; x=1796988365;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EOLbcaK+Wg1kmMtsBeO1eFnQpP3W979wANVn9JNi3F0=;
        b=vYE/XzbgUO7prQ17rCYUMDXV4FFO3Dyo1u4VvZM7EudrmTl7KsG71VvoDSwF5hPl7p
         jV8OGikkl7xJ0FajXkN+9kKES/AppfNG/KovmCDU3iGKZa4xOFG6BaY2Rz2MO1IM1CdS
         RNhy9gBtl3ngY3ZyAhCVq6Aor14DsNTOle3vygHrfk3oKgjaRHcDB27hv/JFLsEp9kQn
         QQsURQlcymxb00eKNj3A62QmdTgXpOXJeccf2EmWSOnxzZQF0FemFYP4CzYm+HnjHhA0
         O10Hy0Ri0WGGY1IzGx7rlJXper9JCLVmZWwGIbq0YCplmAVibsuT+DXKK4ZngvzcrUMn
         JU3g==
X-Gm-Message-State: APuU4Z8eocvrBp+3DaMDZyL4tgveqffviiezcaSTkin+Rgn9yWUAwLDw
	TdjmiPP3hs4Wf00JGCKFQ4Ryr0WwUxx5eVjwpcxugqeRgBB++Giecas/S2KpKxvnrNPNDMGHndP
	fHjuFnlA=
X-Gm-Gg: AZFdTZdFMIPPCEeLUlogYqodVrm8M2Vnut9pOcL2pyheT4NUBnD1GyIzd+ZvkHdctKG
	YmmDlFVu5d1OG9M8CelISfaJQP3ldspwv8DlQSA3C5X2rJsyIkvslgVj+X7nirQZhgSZm/jv9JU
	dmXFbem1p7wG8UU5/wXaNjDzNbCL7LAMcRbM4ZNhvFhoq4uCmfguixc+noT2n6G7VFa4dkCQhw7
	3fh2tzJUX7Geo5YeDXo9Z9aY329UNQBiRxvbc4/7mj9Awp/NHCZ+Ow4zP7lCB06Y5Q4yK16qHEP
	v5fuWmMmq9VntWF5CvqFwDAmZ1jfDNc5GkbvmXKNzbVP2aTkukh9wIap+IHzbZ1/ACymMSa2BlG
	KN6PmqIf4UEZEJC0EKgdlAsC06WeQlO6nqw81i/BhNXyCM3icSzfn70826huvVF7dDtbWrXS+or
	1FzL5eAfh9axqx5O4hnBkDXPzAOlvYiqVNyzMhA9MkaJAObLilZ1i5o3CjVvP+a6cEcYlvCykJ3
	wqYUgrVIPIzXf6bZEHklqvA7P3+9qM2Yrh61JSYDFcyDtm+Nhc9etBI3zwgUKUcVCeCEmHVvL0K
	k6rbVh6VW7feWuCATxoAXzCd4L91ek6qtf/JjNfMxIqUCQ7yeg2WmAQ=
X-Received: by 2002:ac2:5696:0:b0:5c1:c886:76ec with SMTP id 2adb3069b0e04-5c3861651aamr427746e87.20.1796383564325;
        Fri, 04 Dec 2026 03:26:04 -0800 (PST)
Return-Path: <mikko.rapeli@linaro.org>
Received: from nuoska (78-27-71-225.bb.dnainternet.fi. [78.27.71.225])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a69fbsm560698e87.10.2026.12.04.03.26.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:26:04 -0800 (PST)
Date: Fri, 4 Dec 2026 13:26:02 +0200
From: Mikko Rapeli <mikko.rapeli@linaro.org>
To: yocto@lists.yoctoproject.org, rpjday@crashcourse.ca
Subject: Re: [yocto] genericarm64: core-image-initramfs-boot-1.0-r0
 do_image_cpio: The initramfs size 370958(K) exceeds INITRAMFS_MAXSIZE:
 350000(K)
Message-ID: <axKjSumMO5WG7lYe@nuoska>
References: <df631858-03d4-9e73-fbdb-bd3a20c387fd@crashcourse.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <df631858-03d4-9e73-fbdb-bd3a20c387fd@crashcourse.ca>
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Fri, 04 Dec 2026 11:26:08 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66824

Hi,

On Fri, Dec 04, 2026 at 05:23:51AM -0500, Robert P. J. Day via yocto wrote:
> 
>   on my debian 13 system, building from scratch a genericarm64
> core-image-minimal and got that error message. sure enough, in
> genericarm64.conf, there is the line:
> 
>   INITRAMFS_MAXSIZE = "350000"
> 
> it seem awkward that that machine configuration sets that variable not
> large enough to even handle building for a core-image-minimal. should
> that value be increased in the machine configuration file?

This is actually not the core-image-minimal but the cire-image-initramfs-boot initrd
restriction. We have automation building genericarm64 from master branch and also testing
it on target HW but we have not seen this issue.

What could be different in your environment? Something drastic in kernel config or
additional dependencies which get pulled into initramfs rootfs too?

Cheers,

-Mikko
