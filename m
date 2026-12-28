Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798448661;
	b=KrThK23gR+wyku/L8c9mG0Cnds+GQJ4rSdrKt92XONTjaHaZGr6BImKN+hj5nMMUgTzU
	 apOvTEy4/ArrQJ+ExXdnH0YwVg09G7VMFeYqrV1VRHYsj2e9GtShEuXGEgDvDTEhrPiXk
	 f5ikIjq4sBdxYiIlKEzSRAn0/1lhKdHu6JIXFL9vixSW/7dxFBcQERzDesbkZN1wnM9te
	 8aMZMzj6E/Ig2NxluLcyQigVZl5S7nSBo5xnHF3Bx4hHTrYNXR7LTU7HR0hLXWMs3bKnd
	 1XazzYlKLun5V59KkScDCXSfChLfhpaSzF8s/VphM8UNcDC5vIgPLxyPrHPJ7gIqplQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ri7H0OthfJSSAWlI0kqrNamda8gOrMhcMhxK2fu4KtM=;
	b=wQ0drK3NxHkKSHVJLqwlIEj9vPsqI7bV6rwdwNTSL6IEBwzxerukCOe8oIvkbBLbOeSj
	 ljWhb/vCFBmt9coDfVk6wrAoscHYEUoNCy2v+5U47pO81tiNR0e0N91pMR/s9TsTKv5bZ
	 vytvLVIq9aTahJWAfqmBF/VxDaUkdq/4ePQCEbkqSlUKFcNZ+m4MhpeTxEqXd/mzpLYAP
	 ZMHkxtoA91YA0o/vE5I027FX8OtPMIA7vfjUQAY6o6xxLmY5RQRDQiOpoumUgNzdyRSqE
	 uKH7gOM2bKMxJTtNQ/aAm0iYt5Ft5JkIBesENhg0Doakt5GwrWJcKyhZfjkPFHGoCzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k80pHaa1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF6A606A682
	for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 09:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AF6A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k80pHaa1
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b922b10020so40628567b3.1
        for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 01:04:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798448660; cv=none;
        d=google.com; s=arc-20260327;
        b=Vtt1fB91tWEf707pX0wddIwMLd3Cxp8az7Yqq/WV5lvXr9wku5eRrXR9XVBVeOpf/I
         XoUCY78UytD+KyACkG2uO2B5P6Rli2nP4KAfkYdPy6wLyVfjyevfIe7OP9J7mmJ/jHJb
         oxK04Xu6sqjqnGKuOhIz6sKJNYehhkgYmYofwpCF3FGAujLN12ciCZqTx1US1Tg5Sr6f
         Uk0Fhk4yA33im6VUlyu6jV5X0Q11X4engOCKf5A+yk58Rgqqd/0XZ5VOS0dGN8QN9eqO
         T5+iCuoEYzAiSJ5EmFF2D6knk+qo7Ohky4+rFXTuVfTyjEa9wFRACt/9+wjobJJKrzVt
         hn4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ri7H0OthfJSSAWlI0kqrNamda8gOrMhcMhxK2fu4KtM=;
        fh=9kqR3J/nVofNSt6hK6uJkZBEZdYjyH1a6sLv2ueWn1w=;
        b=dkFXDVAB5RH5Zo98y+tVxWGINxYeNigWCsU0tDGCM9fcATIeFS7ZZo7ZBSH4sjkr69
         bXLW75pkBV5B2Pv5RMCmQfHtjik589aOy2yk5r9J8b+qF8KLILandDd+ofldLI1IZNtE
         g71QVUrIlWwfKri9tu9Kw9ZVE6X1Y0reBKjNU/8SfQin5+LWI2h42uPLUhq50XUtVWLL
         H5YqAHjngvyqef4KYi8S/obrM1O7/r16Zw6o9plHP2mffkdw+riT6p5glt9ThB5StyND
         xX4dqf6zF73aCfCZoaBJjHJ7FHbpu4qOnHuCwBfCzT7H1ickNUnz1MMGch5Vw7fuT8/7
         kb2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798448660; x=1799053460; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ri7H0OthfJSSAWlI0kqrNamda8gOrMhcMhxK2fu4KtM=;
        b=k80pHaa19gXsZra+U1fudNLEHmvh2Fk6cPo8IsQK1cgOrg6qwg/yr2GqB5Ds6lLYvE
         MadYTW0wUgI4tfEYlmSESigsaBKCmY5/HlbI7WECY+YfwSZliUK/Fh9ct6azw97xri6l
         6Ng4Yk856CWIuA0Q6xCPLiwnvMiDs7+yZvEbNczqGoIfvyT0I4Ksfy3uLFQrl9a4Cjhc
         g5dJ+bf18QuOomLMnVynyeMC1NGoLq5L9siD2XpqUqzfK5yjCdO/PPglSH6DQd6T7tko
         ULHTaKgTaWucy5s0hJAUSKd6mbG3z5w0fufQSa6B4SiiZSuL71tIQBKmylH5ekjXRX9b
         5gcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798448660; x=1799053460;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ri7H0OthfJSSAWlI0kqrNamda8gOrMhcMhxK2fu4KtM=;
        b=DwY+9oV7ZqYFMVLyKSTMKPv1txnGaQw4Bb7n25HvWJcdRyTGBPsvGWEPw3BPKyR/FZ
         0hJ26ck9RjcJE2/srxtqTebysMwXYx+8zvPTeTdTw5KxEHt1m8SGYQ3U3AOFJbaO8PY3
         Tzpyh+nNOf/rsaUvbCiTRpJ4PNVeoC5+00WiIm6wgwZduCGo1MT7Ruy8z4m6DCKM30ES
         5ibd65aTcYs3DRRuuWirHk4T5v5jmumXNZeCvkea3QJKEvXvk8BxnmNQTJoa47p8+P+E
         YjGSgtpqnl3yAFmiNrJBA8hpIgJW5KLed0HLrqpPZ6fLAGMpX8+3xrkPx6BOUx023LsZ
         Iopg==
X-Forwarded-Encrypted: i=1; AL+hErEN5hOjIHW9ijPE0I8Tdpjs3ltLoT6bKfA41F0ZnyVqs5kk2VqyU3RIYLdOw0JEr4Bg3WQjwa/Js81eHA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGQIuXjDndW589sjcOadJKTUD+sInVLh7zdegu/FfHhaAQ9IpMA
	F54msyxqA9oL/KHr6EPuNyQ/eObKu4HHUi5jiLFhsU/A+qfi7JdF/LygHkF031+CpYx0DEDNDP3
	Y4K4t8vr2/q+gD3LUAjxdlCq3fc7XCxQ=
X-Gm-Gg: AZFdTZcUqBckh5FH+2vyOBRTBItisIPbkJhnuwm6guzzzYT1FqSIu86XBWIxzUeRxRU
	mD0nCcmgygY9PGjB5Ss5cc1KfgbIqfojpj7BqQz1kkFXY7uqTbO00zvXSj/dwt2dbmNWPfFdtGj
	R0X7GBiEmmn+OSV65hSqtjYD4gSL2Azk1YTgLOYIPoGyk8uaHdCHuR0js68zTxakeb9Wpbr8z9G
	cqXfkepV4Ji8yp3TZ27206B22l3BGoTayymeV1aQjxopyNBOMPmnsPVgFBJ9Lx/J9D0+Bn4KxZr
	MKfmTkPsU/AcBH6yrh/yaG0y1zQ9dgeidh7iZlmSsC69YnplqNh8wErNRDAaw9NAJ/yhKj4WZYW
	UpzU/WqjFt/Fvo1ICidOl/nuHFpYox8BgxtbGPCpJFixCPVUByaqYNH3yOBBTyhgPk4BOMdoj4f
	yRnGYl94LNELnTeNnwJAqshNz3CQNQZqNqCUV9qU8RyvSE2ZoXmuMb1WvCA33Nr7Ff6Xe6Dzvm0
	yFP6obj3YYQK404jK1jbSssxamt7EOzFHZk0FSWMS0MsgUPnIT5PfqB5hI9+0Cs52J7tSpoknvX
	OSt41WaMc6H6OB1nbA==
X-Received: by 2002:a05:690e:14c4:b0:682:2bed:d04 with SMTP id
 956f58d0204a3-6822bed1080mr3671609d50.68.1798448660239; Mon, 28 Dec 2026
 01:04:20 -0800 (PST)
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223195533.698589-1-teganjain527@gmail.com>
In-Reply-To: <20261223195533.698589-1-teganjain527@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 11:03:43 +0200
X-Gm-Features: Aa3M54qxGRXcTbSCcMAnT8Ot14JI_918msrCXhCoik5XACVIVhgHqoYC45_GCVg
Message-ID: <CAHp75VdhUMBy-KNPToDjfEOv3Q1HxRh1TQH=kNryOYiqRisjLg@mail.gmail.com>
Subject: Re: [PATCH] staging: fbtft: fb_ra8875: fix newlines in dev_err() messages
To: Tegan Jain <teganjain527@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, 
	dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 9:56=E2=80=AFPM Tegan Jain <teganjain527@gmail.com>=
 wrote:
>
> Fix two missing backslashes and one missing newline in dev_err() messages

Missing period at the end.

...

> -               dev_err(par->info->device, "display size is not supported=
!!");
> +               dev_err(par->info->device, "display size is not supported=
!!\n");

While at it, you may drop at least one exclamation mark.

--=20
With Best Regards,
Andy Shevchenko
