Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6255.1796384679695089159
 for <yocto@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 03:44:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linaro.org header.s=google header.b=b/5QsM5C;
 spf=pass (domain: linaro.org, ip: 209.85.167.54, mailfrom: mikko.rapeli@linaro.org)
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c1a3374400so485108e87.2
        for <yocto@lists.yoctoproject.org>; Fri, 04 Dec 2026 03:44:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796384678; x=1796989478; darn=lists.yoctoproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1c0BWq3skq3Wpa4S254l6YxddiPjCKBx1OD/AYQUwf0=;
        b=b/5QsM5C/l5j5TEw6ZobRSsxMUuwd350AvuNpcBrZ4tyDd0XN1uM54tL5A1f4CUB/R
         kj1N9mtEQXD0x2faKwCnpbRo0KgX0ESWLuY7CkNvIBoobUBdTQOj6xx9SIqdQm4Bd+HW
         YYWrcZkelyyx23Unv1VMz9WZouEoofoW0xbkoaulnuRq4ONRRmmEM8yKVzyis+sNurR6
         pF3/LiBeFbu3B1kGWYSREnYczz7aJdZC7gPlHiLRDbvOEF+NPQ+7wvsUeNkYUX1JYTUz
         3pK8OXRo+4OrTd8P6cM990qzra5WqU/qVmhexch5+KjLv1iDR7gZqejdTe7aynvkDQRT
         4GIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384678; x=1796989478;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1c0BWq3skq3Wpa4S254l6YxddiPjCKBx1OD/AYQUwf0=;
        b=CO4YwWh1axaqeIZ/swGU+9+P7mGWfze0GL5J+SPDgscO/k3SdIzqvowTGvGTKdcPFP
         byivpBIQfIdCuhLYgfZVnCkMwyh1JVwgTeV3uQT0AezakP2p0lRxiLItO8QT6ch7cZT9
         9XFYNLirkZ1OsbMCJ/MlueuTcTX9WA0n7l6aWzplkpysE0Wq9XeSVgk29QbIr7cfWxGQ
         zcSOlnymKwpsbhAQPT2FHo6ZovzalQrmCfvf7xwH8OQHzGJF20UWQvc70xK9QShQ9Rn4
         Iv32EFHbgV+kyoOO8+ujtvq94vK71cBZjRigsHKmDJ+0LAr8TsD5gjg8EwMDuQlijKng
         DfYw==
X-Gm-Message-State: APuU4Z9khboZnLJ2cacnDkhV2oL3w3cAcWJ0nw79Tb3M8oReH7GRSf4Q
	6UAIxO28x2O5IvMgixQoqf9R8ll/pdth7LgboxEw/XNtZ/DBxrmnntYw06Wupofxehw=
X-Gm-Gg: AZFdTZdRHQFw3SI3BxnNT8AubRJujvbVOoBKbP98koJJrKdcqsLPeGerDNKGEAoZ/m/
	KDpGGvUqVgPqdj4+Y91tW76f07hojcuPWZiW8ufn4U/OmuZrfWfhtvnqHAM/KvAjPol7CqPCYnB
	LOgOHV1+JFC8tVrbaKfr8/YzJ7cZonC34gFxFooi2K1bGQtUgG4ikDVjWG6LEq7IY8NKNchsWPS
	h7IR0txq1xskBY+wtg+m2mV9XG5eqjNBNbJNMBHaZ1IgK/q67bZJpTducguucn9kugZxtqxrkP2
	X5SYAeVAxhFlXZBWWIHluCdJQgdXdS926LMEQTuAiV8kK2Pb1j5vQdnEm8dCKWkndquPJBmB4WZ
	7uCAkw3+aCimX8KpDFhGgeF1MKfqUSpcgQxRNI2Z4e9jbYV6dHsQtxRRoApkZACCIHEIE+qJmLm
	utmA6yAVVL4evcjNptXN4E9Qz3zFrXfEzG7dw7UiPlvHaWVV6p0qW2w0sKsoVKx06pviqQ3HRb4
	4GVC4mv9JU0pjhgI67t/uxDssUe6VzDOQ3TU+SeRVTYBJKhuNZMvb9YT0lxcGsel6yujFUql4yu
	e49ubCrv6jE6mzhbUDzfubYkyhoP5bnmGsJKlNhL2O++AO/gI6174QM=
X-Received: by 2002:a05:6512:1282:b0:5c1:c192:8f2 with SMTP id 2adb3069b0e04-5c385f41eb0mr466630e87.3.1796384677736;
        Fri, 04 Dec 2026 03:44:37 -0800 (PST)
Return-Path: <mikko.rapeli@linaro.org>
Received: from nuoska (78-27-71-225.bb.dnainternet.fi. [78.27.71.225])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a8ac09sm551039e87.58.2026.12.04.03.44.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:44:37 -0800 (PST)
Date: Fri, 4 Dec 2026 13:44:35 +0200
From: Mikko Rapeli <mikko.rapeli@linaro.org>
To: "Robert P. J. Day" <rpjday@crashcourse.ca>
Cc: yocto@lists.yoctoproject.org
Subject: Re: [yocto] genericarm64: core-image-initramfs-boot-1.0-r0
 do_image_cpio: The initramfs size 370958(K) exceeds INITRAMFS_MAXSIZE:
 350000(K)
Message-ID: <axKno2fIYxPkGh4a@nuoska>
References: <df631858-03d4-9e73-fbdb-bd3a20c387fd@crashcourse.ca>
 <axKjSumMO5WG7lYe@nuoska>
 <4633ab73-6f30-2f04-cc05-6a5d6fed26d8@crashcourse.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4633ab73-6f30-2f04-cc05-6a5d6fed26d8@crashcourse.ca>
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Fri, 04 Dec 2026 11:44:49 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66826

Hi,

On Fri, Dec 04, 2026 at 06:32:08AM -0500, Robert P. J. Day wrote:
> On Fri, 4 Dec 2026, Mikko Rapeli via yocto wrote:
> > On Fri, Dec 04, 2026 at 05:23:51AM -0500, Robert P. J. Day via yocto wrote:
> > >
> > >   on my debian 13 system, building from scratch a genericarm64
> > > core-image-minimal and got that error message. sure enough, in
> > > genericarm64.conf, there is the line:
> > >
> > >   INITRAMFS_MAXSIZE = "350000"
> > >
> > > it seem awkward that that machine configuration sets that variable not
> > > large enough to even handle building for a core-image-minimal. should
> > > that value be increased in the machine configuration file?
> >
> > This is actually not the core-image-minimal but the
> > cire-image-initramfs-boot initrd restriction. We have automation
> > building genericarm64 from master branch and also testing it on
> > target HW but we have not seen this issue.
> >
> > What could be different in your environment? Something drastic in
> > kernel config or additional dependencies which get pulled into
> > initramfs rootfs too?
> 
>   i'm looking into that now. AFAICT, i'm trying to build a stock
> core-image-minimal with genericarm64, i don't think i'm selecting
> anything out of the ordinary. i certainly haven't added (to my
> knowledge) anything related to the initramfs-boot. i did select:
> 
>   INIT_MANAGER = "systemd"
> 
> but that should not have made a difference, correct? i will keep
> looking. i am open to suggestions.

That should not have such huge impact. poky-altcfg is using this
and builds fine upstream.

Something else in your build config is maybe changing
MACHINE_EXTRA_RRECOMMENDS or runtime dependencies of other
SW components to bring in more stuff.

You can also check via buildhistory what gets pulled in
and why.

Cheers,

-Mikko
