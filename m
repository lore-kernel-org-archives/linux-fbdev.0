Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798448468;
	b=JioJPyUp6LIyx4vWUvEQEJOwdPyCQlCXIPQrQ/nXiKoOVs1qeTGD5zlEGFcUsKl6mx5W
	 dd08KPBrSuZIWt5MSEci5UUOOinwy6JLuy8uDblQN3xxU3Huil0GlFo58y5o3YgU0WO6l
	 alusT0b8/viZ02qazJxtC9eTQMusxmRm6ABQOnCltMtQ+79A7laqlACM4gkp0ckPyXTR2
	 EDwpNCaF1c6rA29hSm7MlR+XL5w9Q3zZXIqNCgFkHbC0eAs6cgVr9CDrxRf/526DX5p/x
	 FTL7MwKVBK/aF4MudfplPRcSRpUZPZOLXGtLvtNqgveOSK46+fJqYd4RYMXFGWTnRww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0adgO6V4f1VrNKsdAD4KGWYNZqwK7w0NJYreS/V4e3M=;
	b=Qd91GJJHWblpbDpsTH4ALMb2lJCM1AcBodHcK2Q8Y3Vbvi30hDo/6LO8VCMTgPrf/YMf
	 rUTbwSEsZt1ZSr3MxtewU3XNzaD0gPhHe6AiE4ZHlrbCrpQrUqS2vxCC4rxtfTqdM2jN9
	 BRPh8j5eekkgn6UHzaMtaGJunXnBfw7HjoZk9odKfTGhF6TpeJ6zyIwTzmS97QaPyQZdi
	 dAjPEfTo/6v8IVwPsPbAg1n37O0KrFU3A2wRq0xHsd7EjshTa7cDE+gwTMs+2WIZygbT+
	 ohazrBLyJfjK4VcHKMiKSDOtn2CmBMe/OsTD5qkHlcHR2vvFP19sNfawuq+Zaco6E7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YU2BLC3b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FD7606A6A3
	for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 09:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51FD7606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YU2BLC3b
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b7e7436bbeso40086937b3.2
        for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 01:01:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798448467; cv=none;
        d=google.com; s=arc-20260327;
        b=el9JmlF6ZQxAwq5fSSeZRo8aNvrwu/M5eiM5C2glurKHKHDuryTkMukNf1YPjnT6fo
         34J2XH+3/hmzZKk+B7PpUcedYET5b/5r+ySYpc4OEhRP10A9ESD0ouoz+3GhJviskqYA
         PL4HRyqRU6mnOtEF1JjHl0FI+hfAG6Yh2uT/kNALJOmU4B4HdoFiQzlqTnr7NkLvgSkO
         sdksCcxkqYZpUtX5GNIk+Kfeomk0cnBWROPROU2yytj+xujCCqrdQW46P8yv1qJFii1/
         Eh2sN7H8cQWm3CpoTS0HpcaMFCw/MwU5nOrqr4yl0rQw4wpBIfYK3bpDRAn0/ltbBj7M
         i7Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0adgO6V4f1VrNKsdAD4KGWYNZqwK7w0NJYreS/V4e3M=;
        fh=5PTcdHZE21GUX9w14vIcmgF4+6mb6Z0zwma0elH7C5U=;
        b=XrPyIIo/UiS5fT2agI0+r2oJug0Tnx9Jum7WuA5ONZcC/RupHnA5aohbmHwFiUObom
         m0CTykuHhOp/571ffmQhnhkmpQ5IJL5JYaW+RRA2Cq2UkjNkY2yY6OIA4p7VgprwiAno
         Am9IrrmXElLCBEutWR0QqPs+ABPRJoAPYV+XEPI9q+uSpDOEthGQ17A0uVrV1a2Tmcqa
         y3zbKhjHEomfNwv19seVke4W/kLVPLFnZBztEZgGFtz9A+2J2Vx64/ucP80Ctb0q32FE
         oQgKKxLEqeSZ98MLq3RupF+u9PEIFodw6wBTqItwsSaw43iZf6+LlSjv/vTifEPSJYvt
         EGBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798448467; x=1799053267; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0adgO6V4f1VrNKsdAD4KGWYNZqwK7w0NJYreS/V4e3M=;
        b=YU2BLC3bGTqcfyBo1VuRJ3j2/RxE/2X9NVWkDkwgUP3jtlDFyjt+0k20e8weDpQ9d2
         9flmHunQubbOH341RNC8oXr0TCZMxRaLwpsRK99S1Ur0oyg2OWxHIGQaikiZR1O7XS7D
         fo6l4sc2RfyFNaRC1uxOj+1tahKLIzmOBh/8ign8Vobs2VMN8ohSXwSbJIP9XirXe5Sz
         3SEwwFcjD99RZ7Htk6f3nJ3g00ja1h2y/fooBGAYHTrbL8mleTnr3Wh/3uYhAITr8N6b
         dzCD6IdS2jenTaF4WALdR4TsSww+3wOi5TlkjzQoi0hryPxZTWDUZo1A89sB0efH5kEo
         Sqrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798448467; x=1799053267;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0adgO6V4f1VrNKsdAD4KGWYNZqwK7w0NJYreS/V4e3M=;
        b=dyFlTVvaun+Lqa6+vDPIfQdxJjy/7ySWNsCmRQv/VscVnG74J8nl2UbjDwg+3IWqS6
         ie3+loROonL/XWlWLIzn56EJFA4itJ+DSYTcM8BwbInxHHLrtg6qpzZenkOHi+tZ/g1r
         jMLp8kSGGga4kB64QuTGILiH/+Z1+o7ZlJ+N0A01s9WkzLZdqNUEdgs1XGaSmBxIB/XS
         DVv2Prx7Y6iR5gQ7M+/qBEZrbr/MwB1zOK0hX3HcXzcnaFUIGXcgiSr3OBwKrfXx1nvV
         PhZ6k2h37sevg6keiy71dgFJeHpc085el+d2G40+rEljgFGlUIi/8y1OzclQZBvmM7X+
         xLew==
X-Forwarded-Encrypted: i=1; AL+hErEhZzV+A0Mt8EBNudRpyh8D6fooZ8TT0HWmQ9akvfwN0tS8XsUjjrXQ49L5ghxdT7N3TkDRr4WJvuHu6A==@vger.kernel.org
X-Gm-Message-State: AB4q+uE56bHit8h2uAxsqcQvDG6W28BdJaNqwAI0iXWJEgS8Q+PPmuDX
	UnB6IEmBIjITba8WqB/+9PwbAt5qGYSbE+3vMGtzttEu0YVS32HaSGFbR7oImdtRkC3FfCp1dA1
	muqRYaGQxuz519ixJHkX7CUwLEajIk88=
X-Gm-Gg: AZFdTZdUS58+b7JXvNC4z71VrAzBhwW2/vt/ecvr/ylfmLEbCncHXvQSGnaiYJQenGC
	wEFg1NCgOfGDCGA6vNe3Oiy0bm7EWTAbbq+56/afHMjqAk/JvdgdSx5hResWhl9rEaCBADjUEce
	QJG+2vSySJahTeQO5rEwsuDUFVk9vRX1upxU6h1qUKXZMCHloh2rgDGRQ8ohWtZDM3JBvs1dPAH
	Rt3MtLqZfdJr1sgcimqKJdKSBAtq/P47geWNVBbxCJf3ksMsp7xCMJlInqdA69PUPRRK8GHrqFx
	ENMexLytYf0igev7psu9Rfy9+E8u5z+xXCfzaIzJ2vwTiL5uSGHVwRrB7VSbvdqBTeSBKoDnTB7
	zl8BcMtdgKjbeBqHI/0WQmmOCr4rLjYMblzGUgaQu1Myr2WkoGpNIAmlFf3U8pH/1RESoPnfenN
	FmXoJz9femJEiIU+z+vgzoGq1zhkXEOAncFLztv0jhUGe6bcDt7Y4izjm41raULHeGDfKh7V9lv
	Hnj/soi8w737lnZYKs2o1UcSve2TYNlhxXWuU9oprUg2g8eF2G4MLOvOnWy5YGPKP4msbljOQmM
	/XVS5Cwk0w0w7WQ+rM8=
X-Received: by 2002:a05:690c:d87:b0:8b9:3e98:ef02 with SMTP id
 00721157ae682-8b93e98f05fmr24433117b3.96.1798448467186; Mon, 28 Dec 2026
 01:01:07 -0800 (PST)
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMB3tSm_CWkPYEh143Nd0KvVSw=TjYCGSOwib6-YNp84b-VdDw@mail.gmail.com>
In-Reply-To: <CAMB3tSm_CWkPYEh143Nd0KvVSw=TjYCGSOwib6-YNp84b-VdDw@mail.gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 11:00:31 +0200
X-Gm-Features: Aa3M54rVHl7vnvcuWpwypcwshUhf0yV94Y1L17roHQX8y5mL4hYMDVjpe5mImJk
Message-ID: <CAHp75Vfs=mJyT1cfUChafhupogcsGDxMt6+=U-a1MwWO4OFU=A@mail.gmail.com>
Subject: Re: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
To: Yash Dodia <yashdodia.work@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, linux-staging@lists.linux.dev, 
	linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 4:29=E2=80=AFPM Yash Dodia <yashdodia.work@gmail.co=
m> wrote:
>
> Resending as plain text. The first attempt was rejected by
> linux-staging and linux-fbdev for containing HTML.
>
> fbtft_init_display_from_property() allocates count + 1 elements so
> that the pre-increment reads at the end of the init sequence stay in
> bounds. Only count elements are filled from the device property, so
> the extra sentinel element is uninitialized when it is read into val
> after the last command or delay entry.
>
> Use kzalloc_objs() instead of kmalloc_objs() so the sentinel reads as
> zero, which is neither a command nor a delay marker, and the loops
> terminate on the index check without consuming uninitialized memory.
>
> Build tested with CONFIG_FB_TFT=3Dm on x86_64 defconfig; no hardware test=
.

Why do you resend it? Where is the changelog?

--=20
With Best Regards,
Andy Shevchenko
