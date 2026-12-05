Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9506.1796489903761000978
 for <yocto@lists.yoctoproject.org>;
 Sat, 05 Dec 2026 08:58:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@koansoftware-com.20260707.gappssmtp.com header.s=20260707 header.b=Sp87IA+c;
 spf=pass (domain: koansoftware.com, ip: 209.85.128.54, mailfrom: m.cavallini@koansoftware.com)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb61185057so10783895e9.1
        for <yocto@lists.yoctoproject.org>; Sat, 05 Dec 2026 08:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=koansoftware-com.20260707.gappssmtp.com; s=20260707; t=1796489902; x=1797094702; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UiYr2jEg6AXd0ap4DqceFPg65Ji/tPHsQeZ4H1/VaLs=;
        b=Sp87IA+cUtbyKZ/gW/O4Onh5w9FLAQeLIcqJQi95kl84Xf0E0HxivBmWNPOMpXAs33
         pJIuwZfG0IMjBWNRJ180avuXeiT5GtkMtq4ca9RK0ei+bsEusjq+Ct34WnEVIZT9xQSU
         oD3z9M658cwPBtjZN74W3yEncVJr6Q8DFWvYJ1EYlrI+yIJIg14Vh2bvRY+UwWTxkZs9
         ExFxcFibADfgoQRPX5quS6wS8V9jDuXJoPFMYRuzcQ4qXodqelqwaYhcwOe+wQwzxJzu
         SSMJYSwUhhVXoU04uz/H/EZfQ5jlblGbqyJ3YqO0adDqvR8MdUprOOTr9BnZw47tUbdJ
         xtPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489902; x=1797094702;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UiYr2jEg6AXd0ap4DqceFPg65Ji/tPHsQeZ4H1/VaLs=;
        b=b7OsLLEJTV4xQAWxT82ZpOox61ZRjtE+7+ANatDhSwkLFJqOoKtjxjJe9qHC/SPGGB
         jw0+KLU2hw2LhtE5sY7xhd6FUfWnMpAJUIPKdRgw6Uz5kyGAxl292xy8v4WldiL7bmmX
         TrzFb0xz+ZD1uK8kV2tTOMbr+3eq6qOlf2ZeotaTfiHvsCOsWTZL4ZqlZsCkMXF4kGvw
         N6DDmagZ8HsOBHQS70KzwWmgB/+pvdyo8C3j6pHzNNNVNtCWBoVljO0hkeqKKBnhlt3X
         8LYbepilDSrJdVxAlOCHmh4hRI51OtQkDHTm8TyyLK8mby0HcDpO/dNaG+I5cZbTyQYO
         inLg==
X-Gm-Message-State: APuU4Z/eAA8HaFpw+JIXKiZbcHDU6jXQ87uIhAn17uu5hOjINb/CzKel
	Vfngwvcqx7xEj2tRtShMk9WKeRrpaQmZsIWwiDO7A3ooGYoYlIKtLeSa+WTJybtng2eXXsGL9so
	EH5LXJ/nU
X-Gm-Gg: AZFdTZd64PpArZjQ1GxWR/hyx5wNNOcix7LmJSEAh1j3JdC35NgYgxwqCmP8O4GwYyj
	X4r/bnnTJOhNDj7lnlG77eozSUAzCImdgYLVWWIqmDQsWJAnkR+rbzIxg3OBv+4QX//Te7bEXQN
	9RbortFoWB0V3HJzbvIfhkK30jdddWCeToxN5inxHrOKD/cLTu2GmGtdnGKFpdvdY5QTzhZC04N
	7bVNkK/nKSi+p7q5k4Mh6deFJteiYLL81GXHoUgzHnwjlAuGvXkNEkwB3jloR0ng+5KCUEZM9HP
	8PQ69fRr3W50hubxF/7iMzQMdpzTPZzrau8eZRWAQe+1uSZkN9/Umuvz6dJJgUGCjMFryxaQE8y
	Xupj61ZTPbcGvVNRedmql1YUxU1SCdejQc40j6mqqBpRMCUUrhYWpSqPXyMsjYyFHSiq+c020F1
	PiVZeNzznXPdxj4UT9o/6rdvAKssF6P2V4S5iD9eZnkycySQlP9xV85vGDinZBeSQUhsr5MrQG+
	+p1TMli7Ni/lL4hwveAQz79JbJDaopd8AdAWj/vS/FXVtHu1N/kTYBdB7RE83o21fSBzCBjygeN
	8LsD/P3zMWc/2ug63GSKlarFW4Rf1t2hCXh+J2jc/G3M9mgShAAaTDc1JmmfX4jQgsrOQ1idiGc
	Lp6T3CNBLGUE=
X-Received: by 2002:a05:600c:3113:b0:4bb:6f41:39be with SMTP id 5b1f17b1804b1-4bbeb8b1578mr117929165e9.15.1796489901781;
        Sat, 05 Dec 2026 08:58:21 -0800 (PST)
Return-Path: <m.cavallini@koansoftware.com>
Received: from [192.168.1.2] (host-95-229-48-41.business.telecomitalia.it. [95.229.48.41])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17db8d5sm28783145e9.4.2026.12.05.08.58.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:58:21 -0800 (PST)
Message-ID: <d9f596c6-fcb3-448f-8a4a-a38966ed1884@koansoftware.com>
Date: Sat, 5 Dec 2026 17:58:20 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: m.cavallini@koansoftware.com
Subject: Re: [yocto] QCVECheckReport Tool
To: yocto@lists.yoctoproject.org, decicco.raffaele@gmail.com
References: <2485b007-97ed-4391-95c3-c118f786a98b@gmail.com>
Content-Language: it, en-US
From: Marco Cavallini <m.cavallini@koansoftware.com>
Organization: Koan sas - Bergamo - Italia
In-Reply-To: <2485b007-97ed-4391-95c3-c118f786a98b@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Sat, 05 Dec 2026 16:58:28 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66832

On 05/12/26 12:35, Raffaele de Cicco via yocto wrote:
> Hi All,
> 
> I'm a software developer and I have created a new tool to analyze CVE 
> Check reports in a human readable format.
> It's written in C++ with Qt framework.
> It can be used with each version of yocto CVE Check tool.
> It can import either the old report of CVE Check than the newer SBOM 
> format.
> 
> You can find it on my github page:
> https://github.com/rdecicco/QCVECheckReport
> 
> Please let me know whether you find some issues.
> 
> Thank you
> Best regards
> 
> Raffaele


Hi Raffaele,
I don't think Qt is the best choice, however thank you for sharing.

Cheers,
--
Marco Cavallini
KOAN - Abinsula Group
Bergamo, Italia
Phone : +39 351-9518710
https://KoanSoftware.com
