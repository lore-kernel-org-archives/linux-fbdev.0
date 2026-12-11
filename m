Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008800;
	b=Sy6T4UGuTCYYE+0kZEEKzqtt2SAm192zKNr3/sAi+SBXc7+KwnWkCwhlWNbK7DSExj4l
	 WW0yzg57VnvCidgl7qksJKbzu5pJe18RYnFPJ9Dq5nDPgIIWJI78jEenyZVf7z9og+qhE
	 /01r72txI3s2l5amnbM5tVUolcldLB3BQ0avzEsqYFTR+VWeB6OrKmR3zFgV1OK9TXh7j
	 jYwunTEJQfnMHiAsd7j3jVycBf/vNYr1+1dPmHqnjOJZnUDLu1zce9huB+ZL7Pi2QGIyu
	 yii+GMi8vMI6zL0keh5uDKc8JJZl2SnkAyrwcDFtePpdQceyBXAFbB+HxdbnyUjGajQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b8dDatk1gPA/EHCdemuuZSsnKiEKyz1pIBgk6EK+S2Q=;
	b=ruyjeCz89Pe7WfhHhV6MS00Kgb+eWhDee8/LdPu6BuDrAW2MMND7sLfL0iYQ90ukVUSr
	 aq+Y6rzJn7KRUOiV043oz11femNw48NRUlBishNc3BQRPoJiTFq9PvhP3AOc5qQKWA335
	 2T/8xgnE9vNJOYJYla5Hup9ajTGI8kL2CZwVElRN+GH1kEogYmNxDxI3PhSfXgr+doXdP
	 oOEwt7ibxeU6yC2a4wVWC6ZDe+yHcUjEy9mIOzqju0/DDTjXh0Eh7+FjJ4TOu5WvAvLLT
	 ouglfYa8bMyzTJ2hdIWNtFaafmFszHX4+2Z01pcbrjD+8E8J8yj8pAUvr1l4BrDWpog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0iNLWbH2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE0D606A697
	for <linux-fbdev@vger.kernel.org>; Fri, 11 Dec 2026 17:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE0D606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0iNLWbH2
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4d5e645d1so8048817b3.1
        for <linux-fbdev@vger.kernel.org>; Fri, 11 Dec 2026 09:06:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797008799; cv=none;
        d=google.com; s=arc-20260327;
        b=LW3HHCmN99jKtXBIqlU8hZom1XbxOY2bh6fKBTExPM/ywDozxxpsPNRRABeithJkKe
         ja6/ScTaO8A8bxBNgoglmeX5vdFh2SPScW/o1AFYiCpoGRZ/aqoZdLqf5PDzMVRNlnyN
         KUHbf5L+968Jy9aAVNBIXj6xVXC4zsH6BnkYmu/JzzDHTmeE4yVrFCxHISxyf+6Wo9pR
         GkzoYYiynd3TkYHa3xNvYIH2QpiaA9S4KDSMO8xczrItFB12h8Of4u8XjUsyYL52m4Mf
         l4i1JX53l7uXVaYGQv2TB4uEa/4vkRBTf/wwlQ1ycGfINkAqNKw6f60zOtXzowPkAmpR
         9dgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b8dDatk1gPA/EHCdemuuZSsnKiEKyz1pIBgk6EK+S2Q=;
        fh=bXkvIHWCGKd8Jl+PU9aLuQq69wIjKP9CxcOZ7X9vHLE=;
        b=sLl6gILnkoPEid2D+hX3m9sbUofjiWEr8pjHiuGKBGokzt7/J9UMXOm05aYjiT4IQJ
         MavTIp6Jhm/va4VWvgMqTudJlckzDXgZWiBVFKjfttV9ntagr/Ei5mNCysB0dLB5JpNa
         HroZXQRGr2lZrmxrRRWtcUVxqEds6CJy51h0uWdfVlWMvBqOltR3OLLsSkQI1VaifzqC
         tmPHftZJ4k8q3T6jloar4NoFi/s6sfkVzmy2K64dB3Rwyshn17NeudJ5E32nm3PLj3kJ
         ok1lcl8rmVr643fLYdb+D+5dgPXbIP4AxHXmLjs8rKgpJrzeJ0URw4d9x8Hc9mlOgfpD
         1FvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008799; x=1797613599; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b8dDatk1gPA/EHCdemuuZSsnKiEKyz1pIBgk6EK+S2Q=;
        b=0iNLWbH2PnKLZ7WwESOcvprW88o4BZ37+GL0hkY7l2zn6L4I9lO55fY66jrM/L0b2W
         8fJac6Sc46sH9hlGYDD1iOFUrbpLmPm0jkjr/EEMxAI4kAIeymDjCdWO5/VvDRWB2YaN
         doPbGcDaYkk7RKnc2IJLeEsmSWuA2B45AYWM4GaFEeDeBQbX+Ob1mU8QlFB1j47zPOo0
         eUGW0vETVGbfL/CSJUcLtQ+rTt6wOOXT9CVzjW2+9jmjwFBZQVltH4UK8xa53UfyiEYv
         BwXB6UHOlQfvxhB/HA7i+za8nVZsvQ7LIDznX1ASIFjCKnmbX2FiGWuYAaJ2gF8qjpwW
         Eieg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008799; x=1797613599;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b8dDatk1gPA/EHCdemuuZSsnKiEKyz1pIBgk6EK+S2Q=;
        b=rhVWOL2U4sJ1Wfkfidhz3ZljomvokW+HnukRzhwL0szvYDuug/Keim8kusgnoCagHU
         3GAgNR4tlHvTa3GuKSuQemRRg4KT4azb9xYWwTUrLYOkD54LO2XmDjZVbvceEiJKUa5x
         pwcwICeYxSj7oO6aqxbybp83i4csGgQYNLz2uEAv5BgBY8rYNgHMnk1Q3oXjLiv3huPe
         6rvNd4FbR9jzVWAKKcN4j/qbDStYZEqW3OcmDZ4fcXr0YyK8dGdUO+oxBL1iJN2OYfZ4
         GqxHmRZFBa+No6unlxbXrfZ+kwUWXBYz7KNfUCNtEdBAXEka6GFC0PabNAS2a/MwDEIo
         q01Q==
X-Forwarded-Encrypted: i=1; AL+hErHKAe2malxNx8EUNb/pNuIx9rViWuG1+qVON3gtoxkyEbeLGOtskXovfgx8qEawS6KgzlITfwpsufP0Qw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFOBYFU+ZxzsUcKfnoTubdZWQRGPBiVfXiPFW1+Rc3sgD8TCF/5
	2VaZYiJBdobkb22LPRdrIHlp1+j/pKZHa0lDwg778OLMPAgCj/3xNInm/BsBNp6vocrLIGfjfeH
	+UNE9LUx+SQMsOk0ErgEiNkaRzW48uV8=
X-Gm-Gg: AZFdTZc5afZMnAmHWd45PhGi0a5ma7MuN4TdDUUjDyNXUpjEuyH14jL/0FNZycf8Zjy
	vWZwV1LfqlRa6N58FiCJ02CCP1dBfUcnCb+79SRZJ/2pofVq2b9y0+R2ySouAGNix+x29QD7Ewu
	c8eYUgVASIEj2Aq4kkW2YlqHaPizYN0NjKsFxMmVwraf7waP60wa3vDfuzjw3TZN3K7j+V09BAz
	fZe73c93tvmLAYzzUaKRAnQkVdbFijK1Q90+gQM0CfFa78vRmw0boA2KYS+h0lxK6MRE3mcTh7g
	US9BYyOFEMVz0Geg1uHJ6UNTGeIefdBkmTSCWHuOJsjHkGO8hOgfRPOfvYi6BhA7wU9mw0vZPs9
	7l2IFjfiPukg+y6CTek+JDP83QlWdy2o2ZVLN/Zfhi7DHR/lgp1QvtYrsc8Ye7WWDF37W96pDCj
	0XZb5ofnHpY5hUNbCCZ2J5wEuK4bqdKQbkaObhtKRzSch4gWeEPieOY094qYs4Y6ag/kZJvk0uf
	5x6/bW7gKw3AnsSRWReeu90ztgUi/yrkqEyGFKfTnflNSMgcFzOBbsvhmq/ag==
X-Received: by 2002:a05:690e:191b:b0:67d:a0e0:1c8 with SMTP id
 956f58d0204a3-6805007b5camr1463433d50.40.1797008799041; Fri, 11 Dec 2026
 09:06:39 -0800 (PST)
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211165208.492117-1-13343032355@163.com>
In-Reply-To: <20261211165208.492117-1-13343032355@163.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Fri, 11 Dec 2026 19:06:02 +0200
X-Gm-Features: Aa3M54r9Ukz8mwhxf7VWxFmYh7bx1CNT_QeT-6Ows0-z-ZC6G0LtRDzgJnWTI7Y
Message-ID: <CAHp75Vdrf7-crXNDSWJpq7-Qg90aT-+ZAJ8hGtMpeaxN07jenQ@mail.gmail.com>
Subject: Re: [PATCH v2] staging: fbtft: fix unaligned access in define_fbtft_write_reg
To: Zongqi Liu <13343032355@163.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Andy Shevchenko <andy@kernel.org>, 
	linux-staging@lists.linux.dev, linux-fbdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 6:52=E2=80=AFPM Zongqi Liu <13343032355@163.com> wr=
ote:
>
> When 'startbyte' is enabled, the buffer pointer is advanced by one byte
> (buf =3D par->buf + 1). For 16-bit data types (e.g., u16), this results i=
n
> an unaligned memory access when dereferencing the pointer.
>
> On architectures with strict alignment requirements (such as ARM),
> this causes an alignment fault and a kernel panic.
>
> Use put_unaligned() to safely write the data regardless of the pointer's
> alignment. The pointer arithmetic itself is left unchanged.

> ---
> Changes in v1:
>   - Use put_unaligned() instead of direct pointer dereference for
>     potentially unaligned addresses.
>

Wrong place. This patch may not be taken.

> Signed-off-by: Zongqi Liu <13343032355@163.com>

Besides the above, have you tested this on real HW? We need to see how
the problem looks like on the device.

--=20
With Best Regards,
Andy Shevchenko
