Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16643.1797498664535704654
 for <yocto@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 01:11:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@sifive.com header.s=google header.b=H3KSy8Hr;
 spf=pass (domain: sifive.com, ip: 209.85.221.182, mailfrom: nylon.chen@sifive.com)
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f16faa8f51so244519e0c.2
        for <yocto@lists.yoctoproject.org>; Thu, 17 Dec 2026 01:11:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498663; cv=none;
        d=google.com; s=arc-20260327;
        b=OUf4Fc4GCCwORGXjamlDio5XYGb7rNYnNDFL/jGN1rAUkUcwfU9RpvpZam4WXHmKKj
         ENp+oqaq2ZlnxO5CxXRPldgvw+P/BXtcbe1M4UXgVHFDII851LldB1TwnHqbuKCzkPI2
         YVwdmTlB0l4dfZefqNvyV0zspafIe4mDQcM9NU86FPT28fDG8fs0L773ujRG/JJqmow+
         CG91Ypdvoln5tb4zU9FoWlBuZ9iqlOx0qXEqpfFIFaKjKlVjVCFcXbWutBEwRGgP4ct9
         mCRhybi/0ozxuAfgM3x/7mY5YrQ3lYxnfP0MKQCMZ4GTdWWFmKF6Mg06N2eYj0+4fDj1
         3fWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DjJJ3M/V3kMRlNwV8uxB6vcAZyWWgqyUfUldzIuf7UQ=;
        fh=4zXpmuzNGxT7j+TCcj6URIDQafA6OkZR/HiVyMmVbhg=;
        b=AiwhO8QGYBBlywA80sx4M9Py2JHlaEbS63b1Q/Q9f4a9vQezPK+60NdzuqY8H4Ge5c
         u10aBXg8vTQDl+ijhEJ0aZmj3/2UWBXe0flZdebldE9j9Wb96czwEHNPaEAlgdNxpf3M
         UJ4Jfxe+qopQDC2s5BGHg3/+37uKQfHIDNequVx1TdI0Eud3HnUbZBVvlVFBoW4lWB1K
         hPFdUhjY3A5RDq3GAR23jz+54fbRDYX51Z77Po/2XE31DT552m7Oakqahucydndqp9XO
         oGEC3WxruNCDwNM9wt0ZDh2X2XA0jcmUQ6M2qEHpA9okvule+ig4PdNlVXSCGepxUQqB
         RpNg==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797498663; x=1798103463; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DjJJ3M/V3kMRlNwV8uxB6vcAZyWWgqyUfUldzIuf7UQ=;
        b=H3KSy8Hrb+6FYS9cXx5JEc8lCn+rpoOHwHOctDrQnQtrh85RowJjzFDla1gfeord6S
         FjFAuleTqvrizgJ2ORpYJx569vUKYf9ai82Y3Pc3XmLXZW9ku4yf0BvbUC1295R83Vq9
         meVlK30oziY1EFde2nRnG+nlnXZRhSb721MZEB9GxDukOsPQ+Esxma1DvSpR35XZmpkm
         fm/SmpMcmN54CsZhqmpapTCzKVnRpLsJiq5sq0UaK+X+mx8FMYJdrmn1QxNpc8C2YoVM
         SPZ2kAPiTAND30D3SZ9r3vZMua2NkKdI8l4cNQ0JRlEi3pZVaiAJtKV3nLjEQX1yksSZ
         dKOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498663; x=1798103463;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DjJJ3M/V3kMRlNwV8uxB6vcAZyWWgqyUfUldzIuf7UQ=;
        b=XwveyjDIqe0mkDDh17w12oYr9LuM/Uoj1Z8/TToveP++mvWFieWARe372VSp0jwfVG
         PT3CZzQEj4nYoc+JIgLG6gQpbnT1Z1pmqPTNUOgHHoUfpjmdqJ9AFyC4qUHM8MrEK9Ui
         a7isVxA757BFhoWXGI/KurZSuzMg+h+e78ZQDq1gWVn2OWL9bkt3ar6jKICWZhFfyBRW
         wnZ2y2qHo1PCQWVwlhUCuEdKmScNInsGriDljEbNKQMMyxjFrIze3qZLKxQwCkp/Tffe
         McbM6kBWIvmsUw5XdwpJktkMedfxwJLwymAKqBk1TYC9FLr/mTtPieExPLFWJDw8l1QV
         rTmg==
X-Gm-Message-State: AB4q+uFd4Ny+YriN54C9QDzFUG9he87GfVlAaHw0VRezZWjNsFgdJ6ic
	cDDc+dSRpev5JrU7rbQm40Dba8I1rmDARf84c3k8HVnUhnq4CcoO+go+LgVkV7NcAAKxIY3PA8S
	N6IcfIfbLkkP7h/QXfOZnvzNTiq9Ulmc+MmZCK+RNCA==
X-Gm-Gg: AZFdTZf2mXxrMwIGZRDDYbe1dI1y/sczXG4R0gDPxg3+uQs0vt41/B6+0qGK+r0U7Aq
	oOkLcMHQoMaekhiW/5uCtiTN1VX41E97+6IsYof9Sci5ZPRs+6rf88qfoaa+HWhSgNzUmUiYQH+
	ve6xQ+bZt7i2diHNDus/5VHogvJJKLDZDU/4zsNF7P3oY9W+lyEV0Sbop0Jg7peVjM+RX1Rr6pM
	/rTbbDemRkCi4Yb3xWO+/7WQAHTyHStrm2ru/13buYJ7Ig858MPnbm2IQy8zmWYQX7jXom75o/X
	/L01Wha4jKWfiP2DoaQA7WXLFLPVuY/58O/5AfukONG9/cxA5sQdHfHWlaewxX6Q8Ju9imHks6i
	uP9fo6qJ3RfvQugQ3hiv+SQQwoxMxYJ8XFMw3v0gi6UJPFoA37pUy9p8FIYbb
X-Received: by 2002:a05:6122:3c4c:b0:5f0:4d03:e16f with SMTP id
 71dfb90a1353d-5f1bfb34336mr324996e0c.6.1797498663618; Thu, 17 Dec 2026
 01:11:03 -0800 (PST)
MIME-Version: 1.0
References: <92b1fbe3da82c19ed2ca7a617077f6055a74f7e3.camel@bootlin.com>
 <6C7BC2F4-364D-41C1-87CB-755547FE281E@arm.com> <CAMKF1sq=OEHMM97DiKsdBTnCdSCbsfzTLiADfyUb0=RbVBVYeA@mail.gmail.com>
 <39d5c5061d0c220d37a302b5669df66d04ca41c0.camel@bootlin.com> <CANPvuRnRmv+46uN0oebjyiq9vqePtK4p3cykLsK6zhCy=RAapw@mail.gmail.com>
In-Reply-To: <CANPvuRnRmv+46uN0oebjyiq9vqePtK4p3cykLsK6zhCy=RAapw@mail.gmail.com>
From: Nylon Chen <nylon.chen@sifive.com>
Date: Thu, 17 Dec 2026 17:10:51 +0800
X-Gm-Features: Aa3M54p4ux6sfS1y-PyPaIApb9xoS1pu-_z7fst52kcsI0tRyWkTLMH7d22w5_I
Message-ID: <CAHh=Yk8wnYJpFKuqYAM37_F5Savg2F=+o1woRKdmUv9grPb7rQ@mail.gmail.com>
Subject: Re: [yocto] [RFC] Moving OP-TEE support from meta-arm to oe-core
To: Jose Quaresma <quaresma.jose@gmail.com>
Cc: yocto@lists.yoctoproject.org, thomas.perrot@bootlin.com, 
	raj.khem@gmail.com, ross.burton@arm.com, 
	"peter.lin@sifive.com" <peter.lin@sifive.com>, 
	"meta-arm@lists.yoctoproject.org" <meta-arm@lists.yoctoproject.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Thu, 17 Dec 2026 09:11:09 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66857

Hi Jose, all,

Thanks for the suggestion to send this to the OpenEmbedded-Core list.
I agree that is the right place for the series.

I will be sending the first patch series a bit later than I had
planned. It is still in progress, and I want the build and test
results to be in good shape before posting it. Once it is ready, I
will post it to the OE-core mailing list and link it in this thread.

Best regards,
Nylon Chen

Jose Quaresma <quaresma.jose@gmail.com> =E6=96=BC 2026=E5=B9=B43=E6=9C=8831=
=E6=97=A5=E9=80=B1=E4=BA=8C =E4=B8=8B=E5=8D=889:50=E5=AF=AB=E9=81=93=EF=BC=
=9A
>
> Hi Thomas,
>
> Could this proposal be sent to the OE-core mailing list? It's probably a =
bit late for the next LTS, but it doesn't hurt to try.
>
> Jose
>
> Thomas Perrot via lists.yoctoproject.org <thomas.perrot=3Dbootlin.com@lis=
ts.yoctoproject.org> escreveu (ter=C3=A7a, 3/02/2026 =C3=A0(s) 16:29):
>>
>> Hello,
>>
>> On Thu, 2026-01-22 at 09:22 -0800, Khem Raj via lists.yoctoproject.org w=
rote:
>>
>>
>>
>> On Thu, Jan 22, 2026 at 9:05=E2=80=AFAM Ross Burton via lists.yoctoproje=
ct.org <ross.burton=3Darm.com@lists.yoctoproject.org> wrote:
>>
>> On 22 Jan 2026, at 09:33, Thomas Perrot via lists.yoctoproject.org <thom=
as.perrot=3Dbootlin.com@lists.yoctoproject.org> wrote:
>> >
>> > Hi,
>> >
>> > Currently, OP-TEE support is maintained in the meta-arm layer. However=
,
>> > OP-TEE is now being adopted by non-ARM platforms as well, notably RISC=
-
>> > V.
>> >
>> > Given this broader adoption, would it make sense to move the OP-TEE
>> > recipes from meta-arm to oe-core?
>> >
>> > I'd like to hear the community's thoughts on this.
>>
>> Copying in the meta-arm list.
>>
>> My immediate thought on this is =E2=80=9Cwould the riscv machines actual=
ly use the same recipes=E2=80=9D or is there enough forking and vendor bran=
ches happening that whilst in theory everyone is using OP-TEE, they=E2=80=
=99re not all using the _same_ optee.
>>
>> I=E2=80=99m not against moving genuinely shared recipes somewhere common=
, but I do think verifying this will actually happen is important.
>>
>> meta-arm tends to have several versions of optee at once for good reason=
=E2=80=A6 (currently one, but about to be two)
>>
>>
>>
>> I think its a good idea, but Ross's point is good too. If optee is forke=
d for every architecture that can not be a good thing. However, if we can g=
et
>> qemuarm64 and qemuriscv64 based machines use an upstream version reliabl=
y, we might be able to even help upstream to keep things sane
>> atleast for emulated machine architecture, similar to u-boot.
>>
>>
>>
>> I agree with this approach. It's worth noting that OP-TEE upstream alrea=
dy runs their test suite (xtest) on QEMU. This gives us confidence that the=
 upstream version works reliably on emulated machines.
>>
>> Starting with qemuarm64 and qemuriscv64 support in oe-core using upstrea=
m OP-TEE would be a reasonable first step, leaving vendor-specific versions=
 and hardware-specific configurations in their respective layers.
>>
>> Kind regards,
>> Thomas Perrot
>>
>> Ross
>>
>>
>>
>>
>>
>>
>> --
>>
>> Thomas Perrot, Bootlin
>> Embedded Linux and kernel engineering
>> https://bootlin.com
>>
>>
>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>> Links: You receive all messages sent to this group.
>> View/Reply Online (#66212): https://lists.yoctoproject.org/g/yocto/messa=
ge/66212
>> Mute This Topic: https://lists.yoctoproject.org/mt/117397331/5052612
>> Group Owner: yocto+owner@lists.yoctoproject.org
>> Unsubscribe: https://lists.yoctoproject.org/g/yocto/unsub [quaresma.jose=
@gmail.com]
>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>>
>
>
> --
> Best regards,
>
> Jos=C3=A9 Quaresma
