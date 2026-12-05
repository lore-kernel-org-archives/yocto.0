Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4569.1796470561595195602
 for <yocto@lists.yoctoproject.org>;
 Sat, 05 Dec 2026 03:36:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QjRdtBfY;
 spf=pass (domain: gmail.com, ip: 209.85.221.47, mailfrom: decicco.raffaele@gmail.com)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so1512663f8f.0
        for <yocto@lists.yoctoproject.org>; Sat, 05 Dec 2026 03:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796470560; x=1797075360; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:subject:autocrypt:from
         :content-language:to:user-agent:mime-version:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CWGGiWWuSw6DZwm0CEUZntI5+Lzue7woZXMObmmBEtA=;
        b=QjRdtBfYiWq12en4Wxd3drK4snNJbONcOm5JHdtq7K/4HaR93aRDNwGNJK5aHsBvv3
         L7z7Rlm0N5/mA7XM1UpgPlHJhCmOkdcXn9wHjox8BujA81KB/x2Ya75xNH8v33VVsh5y
         ldjpxmjul4JuN9e7/clCqxGnH8WLPdFDDahfk21XCUuyPQlgo5ef1iOGjX+cCUaog7Ew
         wLM1cH586tXqLT3NKaIc/w7Ku0Tuqt5YjiKs+W5I5n4XnL6sRzoKTsMd+whmLzn9CMVn
         GPg9uC5sYTGzL4+GUr16eytiBNLIdmfc5QD2Y3tNAJ37p+azdsrCyx9qy1gAKa0DyiBu
         x5XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796470560; x=1797075360;
        h=content-transfer-encoding:content-type:subject:autocrypt:from
         :content-language:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CWGGiWWuSw6DZwm0CEUZntI5+Lzue7woZXMObmmBEtA=;
        b=zfxN3iN94zWa68rpWiGYcMO/XtBNN5fW14aAFlt0WwNMa6TTpO9nld/W9DijELsGaT
         7k2ZIfIprT5oILEUrn3J+J9FmybxhNCcquos6ae9w9dOltrufQ6YNea0054mkP4hDWOu
         sy4xSZ5v/v0OZEnqzdX7i0v0DdFV05aSGbQ57h6DzhGUA63gaYDpiIiTzTX3O8sMVZ+r
         VyRsShhyJTyBOEILHV8MaKVWtIElG0wuSxItgiYpcqKWQyTzJmZ6AWF5iyLHalkYlroE
         oU+0+dLoIrQGdyEXrA+tNe7fj3FrnK3W/A5ippnsQIiL1RMRbFtohGl/Iae4g8rXDhVi
         +YcA==
X-Gm-Message-State: APuU4Z81WBsvysV7ZtVdtA3iaDKqvIk105qrRSPNcMRblhKUklkyBklY
	zeKFhC4vLrioghxqhXwNo9PYAfgSAZhuImM/fpUL3ntex58mREdTj0sQK9u9LQ==
X-Gm-Gg: AZFdTZe2fTENehs9N8kVhghw/+txa+x5rKBBO5cBH9zM75yadmdFlfOXy0t1sgBgj9e
	lO0jrXAxL2De055z/QJKApeEC3yNtmjwVl0WX2en1+lz49XmtJJgE1zlsSBsIvHH6AgWHKm0R9R
	3ikljuaGUwcU5K5NERTRnoa6YQ3iq88kbhzY8WcCy+xCUrpfvJmE8gi4xMZMe89wqbDwC8DkKew
	ukeJVO/WoglnSG5sM67O31rxE/LJ0ODSxM9qUw77KP5wpeDMsAX/hbQehfhXOiJVExD8UAHww9Z
	O1KmuDgC8qofgx8QZ6uQbv0MRbU2Z3ZikfkJKX1SieNmsiiLwD0bSlYdwmMPGw0vzed8oTtD7G5
	ga1GmvTZCaTfVVRe3dkFtXKIruDBPDtZST7yQbDyx1Y7jHjA6jRU1/+A4zbsEc/Vd+7YWfzPzsR
	DAyQseIMJvplaTnKp4YeS1+9cQyM0Y1dhv0mAU0O4NsnRPn1M5MgloxsLoe69DppOsMu6v7bkog
	FqZWPmywOAH05LJhirtiWWvAzKI525kOlBJ4uN5lnA2ddTk3NcnNGPm2mxF+XZgQ1cJ0CJECt/0
	PxRxSVkN/Js+kLZlMlTz6aCa8OHTcdRePAY9BEMul8hLtaeuEOje7GKvTnU+0GaZbJ/8RbJD0M2
	H8Gz+08Q3DXfodMKV
X-Received: by 2002:a05:600c:8b11:b0:4a1:83f0:7c91 with SMTP id 5b1f17b1804b1-4bbeb8d0fbamr88079105e9.18.1796470560006;
        Sat, 05 Dec 2026 03:36:00 -0800 (PST)
Return-Path: <decicco.raffaele@gmail.com>
Received: from [192.168.8.140] (93-33-29-169.ip42.fastwebnet.it. [93.33.29.169])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm213556605e9.1.2026.12.05.03.35.58
        for <yocto@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 03:35:59 -0800 (PST)
Message-ID: <2485b007-97ed-4391-95c3-c118f786a98b@gmail.com>
Date: Sat, 5 Dec 2026 12:35:58 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: yocto@lists.yoctoproject.org
Content-Language: it-IT, en-GB, en-US
From: Raffaele de Cicco <decicco.raffaele@gmail.com>
Autocrypt: addr=decicco.raffaele@gmail.com; keydata=
 xsFNBFugDcIBEADLztscdBtBjuOcqDMTsEz+czcKKaoFL+CCX3s453ec7IiVptlAsKgWhoJg
 58DJLJYBJGZGfulRYEa64mq4hpFOmu8cY0aSFmXAX2PX4wxNfJjY/xE58XGoJwwucC1Q4+oR
 CeEyxXxJJH9wmc7EPP/9bJ2JkYEh2BAH/cGdiO92K1wde6AHTJOhdz15s0ghO54DFsTelOmX
 XIVLC41p/Z7TFY0NodfP1cGiyarbzcyfm5A7LEJtahifyftfetd6hyGldpiUq1mL+M+O5Ac1
 a1fKHHIffZCR+OHePke7+S0T2cHtX9xcBpaY9z0YDJk2AfnCzRBWSqT+C1xWLnr+kCXecxSZ
 RLwiZ4FADCPCSYurS6SQXnezHZScmKnZ+pq0L7P4hMsSHjM6gC4wAdGPfHCX5G/pgzo3i7q0
 upjbZaCGBWhdxejWkol6ZxW0JrH21b1kwoWUgPzzLabz5s6PGAwzijFdusli+g0dFtPW0txW
 1i9T+5D/d8d0qRtKZ/Pd/049DbweppzthQUhU9+KcqsuFDUEuoZ+wv+6JH2uwThcLw93z7zX
 UYnD9JjBVJhVB1gc50EG+/1451mCI7w4xaDzB5EoRb0YTLqC7d68QGCAYWvOiy5akPMbehzD
 7XCSgsuX1Thc5yQmW0I/OTYFI0Qb+SQ9aNhYhyyD75EW7PPINQARAQABzS5SYWZmYWVsZSBk
 ZSBDaWNjbyA8ZGVjaWNjby5yYWZmYWVsZUBnbWFpbC5jb20+wsGOBBMBCgA4FiEEmog4IRSy
 Fm1msPW/EVmOTivAEJ8FAlugDcICGwMFCwkIBwIGFQoJCAsCBBYCAwECHgECF4AACgkQEVmO
 TivAEJ9+sg/9F8cRGpVRWEz/oae+Rmdjpzvq3CHN/eI+O0cwMSXnxmtu1+RDSW+FaegO7vSt
 cetbpNuRHxq/00pw0s9VeeZIRBjTmG8fVadxxpTSVwjx+GYG610PMtg/5q1+FAHYWgMKtnOQ
 5ZURzvIAXht0vydJ3jAQ8n0hSc0XsiTTjDfl4AO3/zW6yDH0Gzy9XJn1STKEPmjc9GbMjgT1
 gWe2GjOqHRYzpCpXwq4qbbYs2F5ky0a018Qlr4Hx48qj24yfT6wizvcy+0IpwaTDSq26He5t
 /9gIWOoAZj4hl44ET1bKe6OJmiTNwQ1KQIppsZKrnoVpCjalUM2hJYwVhYy4eKL4CjEfmoA5
 oNOC8XUXR34a7Ay0/KnkvolEC5jgCOpcbjh9XaerV/+wk6ft0lxUX7X8tkLwJdu1QqQud7UL
 Ur5maoqzvhEtnuEdkV692h2KSFYJ0/sm2f2fscUUPYNQE4jagsNSrjr1T8CxtBorei1gOuZv
 hx/g1Mkb+h6wifXSwferUNZWczRVev0VscdSebuVmM0GaWPz5g9KUIdMaWbKMGDSEcepgrnC
 5DY8ZoxBLA2E3pEk4kgJemZFFGrMoaV9jKGCgIGfHOENmYL9/AdDXWiyh66adPrMPAYjxxH9
 3XLRg2u2allrrkx3E3Db8HbmshzasZK7JIEvvz7MC6cXsE3OwU0EW6ANwgEQALsuTjj++INB
 MrTdbhrcrBQ0yliTANf4uygk0zt7PsukzZfkMaY8gbTIzXLpFxKNmrh8p0syyon7U29DaNnS
 lfZiW/2Aqkumy6YVyBhq7rxLl2HlcDTxECp+VHYcX6GHSiZoqXUPhTuEVA3yofK/A2NhjAb+
 Wa0hIUM9OvZHRaviKrNh3xZrkfGGa+PIdImxT099f7iQruX4JPn5Jph8fEyZlH7wZdFRXVnQ
 F9wQC+iozfrQqAze+3mtxFIuKF/vuMmsKphGG0uQaxU4W+aU4LwHDD9h6u5Xc9tnX99mY3xG
 46bxLP4v2CGfwDnhKFgTqIcXswEfmw58EbplTdupe6xD8vvfEFX2lnQgZLlBO2QI0ko8jOZ6
 Y39tUxAMP6oveI4H5lJ4puqk2ohPVgsF05F2bBEfhPPIJMjbELhmeSiGWgaUBnUvFH5+mJGE
 5oj+RWJbERbIkwF9AQPxEBhLhBVxbgLUvlI/CYjeK53v6viOyR6OQIjWpocAO4EGWKVE3QIu
 4csTSPGn3JR5G9XGvWCiLdE6sRjVrS8JXLm4Fl7xW53T0UOmQ7eKpXPVQoFQ/AzCwisAfr9g
 OF2QIQzfnpJ75aCuSc8F+EObNSnN7tqWQqUHKRPpiKX/9uvJR7fRyb/zJMCyll2JalNpQ2D/
 XxWhx7ymtiXFBrQiY/uGk/K9ABEBAAHCwXYEGAEKACAWIQSaiDghFLIWbWaw9b8RWY5OK8AQ
 nwUCW6ANwgIbDAAKCRARWY5OK8AQn0p5EACkkWLpU7WYBDkmV99+WfbrMLlDE2wxurYpocfC
 yL3qLfnIjIKuSY79X6oa4i6wjG4AA1WLUbq6VFEM87YwWMt4EK4xPHMzSR8fHTNnosLjFcYA
 OpD+FfO2zixiV9bc3zQUp8deXXPnTfqBS+1LpoNpQm8lEg1Fvh9QGwT6tSzqeRpEVaUcBGPP
 KG1Rdu8Gjfg5eKJm6m70yYDNUhZDcMDbVYCcDDy8d3wJm8+zlQz+10NFVhH7xbOyQwUigcSy
 zE6l68oa6BFoeb5XJGLeCcuS7/0/v8VAV3xlmcYjS4bJukYpVuE7iyvZ89t0w0CjyCxh5hQF
 0bQzymHORVfD9C/thxrqNyXCYKJHMYVS055/4Z6gUmSJF8tGmwBm7GCAPXPHelIDRcBBNffF
 tdkpfg5tJIwlLSgxgIlpU3IwV3svZzINwM/9tbSrYRtNNVxNDep94D3K/7zABxnUar/eO/qR
 2UyDZC60JWaW1+dpqRuS8arkw9xuzmOD/QS8gYPWSv7B3ZvbudQ1zq3dTq6cNisUBwOHD1pm
 vYrrKKrqKr1nTSxqi+R/LcUAFHpGMFWZvqlkQ9kWWGgPDOos8SZ71NBQ0ojlT9moVUwMNK+o
 XxxW27RU7zmLAp94wXK36718vvNSn5t1okkZkP/IY+v/sryBxGZJ2sniPpO5SoAtiGI7YA==
Subject: QCVECheckReport Tool
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Sat, 05 Dec 2026 11:36:04 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66831

Hi All,

I'm a software developer and I have created a new tool to analyze CVE 
Check reports in a human readable format.
It's written in C++ with Qt framework.
It can be used with each version of yocto CVE Check tool.
It can import either the old report of CVE Check than the newer SBOM format.

You can find it on my github page:
https://github.com/rdecicco/QCVECheckReport

Please let me know whether you find some issues.

Thank you
Best regards

Raffaele

-- 
Raffaele de Cicco
eMail : decicco.raffaele@gmail.com
