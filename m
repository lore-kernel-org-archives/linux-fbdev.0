Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798456210;
	b=egY88DAEfxeREabB3mmeGrS6onmj4z4Ixnx7FLLuq0s3YLdyD6kWGqSdd+Ei6iB6Nk5u
	 KCHJdx54W9F4/QPRr0PWW8WnbYDdXrajzimyXW6pAk58B2PDYQMX7nQf+OtRMNiqEeHsC
	 uuo58c9PBCB6VL25wIRcT44MltWdd0AxqwQJzCwGQBjHulk60hxb3Abuu5q06Ik6K65RP
	 z5Mx35vTI3e/Y21M1YLLbQ+ihOXpcISnORp3HUoOacKvS/4pZu9DAULn0OhOsg9VDJSIJ
	 1oRs8tGFm02vYkux13QzbJS5lO6aHU2gqvRkgq7ejL1Ehu6MGlyn9SZ0qKxh4tRPMYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=k1E8CazlzOFkxT0EPw9LVepmF5jqN4g8AKKQugvv6fo=;
	b=DQpF8paJPYvz/K8mEsb1WH+39KmSMClbFdwRKwgO6cBujcel7XHcG3A5V96QJ+6bhT6k
	 jxW8sSZCo5UyFi7GZxTPyJjkpObrJ97JvDJ/2ZBFumblPt7mWURhZ1mJyzVQvCeBUOJIG
	 hrDj862tbTjYOfphbDelsWzJPoWXN+Ylq7bOFk/8P407Hr10k3Xfo5vM5mqjt7ybSWI8o
	 +Gyf9hZnBjLlciaBsv/WIE0UhW7Bgh2ESnQt8TtXKnSF9xWRjx9KA4VWYXL135WFKEa3X
	 k4QZ+7tgSqptAFFyk/FUf+8st84tQaan2yREjaaejQnuo1RaFd/Dgtg4ZvPFbZ9NcmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+V1GweR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75719606A687
	for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 11:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75719606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+V1GweR
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c5c0260906so3416198e87.0
        for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 03:10:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798456208; cv=none;
        d=google.com; s=arc-20260327;
        b=k6IMVMMBFLbM3GyseC29gS1f8awvyLFJ2cClxITdf15/OY0qneAiQzJW5Xvz/3p8hN
         mZZrmLhP1Va+jatqc0DO5BExH8Ab+VS6gk5JuzuavI4/427BCeaAOvTxdP7hPK0Ii0Y5
         FGgDVdYrzXFuUQ0mZEQWhOIIqWUzd7eFieX3I2PSYWiF4p2Ujo0fxPrtTuXpbTZtzUOD
         BSj6iGOucIs7lu7w5HGn6Q5ShXODlm1NQ/+N0coJv78Mcg/HD5BQu2yFC3qmqZg2yNmQ
         p7zHyot6nPlDCIYwTQeMEJn5l0BEoSVhWULEwNDc1v96YvFN6AH+Kn4LaovLowJ5cbz3
         VBtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=k1E8CazlzOFkxT0EPw9LVepmF5jqN4g8AKKQugvv6fo=;
        fh=1A/I6l4TpCv/VqvnmjJ+MXpF/gsryDkHvHH31CLAWqE=;
        b=tCZVyriNrCOiZLGB075U3Rg0vnvW+wMCLTUh1vHXAuIHF5aNAja/XWr8XZJTliTSIE
         ndkS6VfLBpt1opq3Enx3EMtD6pRjS7A0b8ZKt1SIDcqKLqkzFGBfGYn2Esv+r9U3eY+Y
         aKQpXlD+qWfxFqjHk5O3wjBJ+pEtuQmdtbTPWohEXh4ytjAr/4DMbYtdxoledAsQo3mY
         LmO2fwkHKXZVTSdGjFAqR8XM3awps70p9yR3VESjrdO2nYfDhK2F4P45/lKnJcZmuOX0
         QqD9ddRUcrjsY2vMnu9IZShkIMCpj0Y+p8mQ3htqZObmk1S0JDaU0rQnt3oOTqqXZ0Jn
         HRlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798456208; x=1799061008; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k1E8CazlzOFkxT0EPw9LVepmF5jqN4g8AKKQugvv6fo=;
        b=u+V1GweRNEbYCmWsTq+aq2G/hb72sseRvnPoVMCMvEQMXgs50/+ohv/3EY29HFlZxK
         1SEIh2qewi5q615iGwlCHvyRzLQl00YNohYGT2dFVHJj8POG+WS6trKJCqyufBMhnvfB
         ebtA9/NALp0TAlmfGkdwjsATnjpfk6XiufVP5JG3krBX78Xn+mGKSEZIMAcU18j2pZdX
         a/KqJ5OBNFgLcK++tiJyJq74ss4IblcosCQ+cz5W/+Jxz/+GK3gr/8FP4QVQucjgBs/j
         xJtO6Cv/ZIOrdHb8BvvPFQM3PheoAwBLUGMuXFC61nuTBYRCG04nCAoebjNnpnBdyMdx
         1dKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798456208; x=1799061008;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=k1E8CazlzOFkxT0EPw9LVepmF5jqN4g8AKKQugvv6fo=;
        b=ERy2NANTy4cAgEKa1wStihvBFKwDrtnSVY9Dg3ezhWqnY6ihqC6a0/ev5pXWonLfSy
         8qNfhG/uTK6w/dF1owx4kzT/wJNgv87yKDNDlci2TraT10agDSW4w4pB74O58RVt+UVE
         9qYSHL3Rt6U8qj3DDyCiBAkwwDMe3Mjgi/8xxA4hxVPrKztviR4hNn1/FelQb/a03YBt
         ad8/vWvQBz3Dit6caWxOcfZWCXHLeFvGWapHhxeSqj94zWfBy8ceMzKFtZIqXFqLjBGo
         uNcC+GfMSRqCjYGYgFqRrUQW+r1kl9TVra7ZoVwyaA2QhCM6wXUdVOJ4CVavOUQdajNN
         0pog==
X-Forwarded-Encrypted: i=1; AL+hErE9eT2ws0ektepC51isWPUt5/VUViDbpAashbxbLmSBHQlzsYoNnI1vu9xvGdqBkfyz9X2cpYWvv+XAdA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFIYoxhNYxsDSMsIkufgidh69/a/LLMFY7JB5OaPGpJoSyHthWk
	G+5128Q1z/vroBcPX75cG24429h0dCjCcNxbAl6ndd73YhOfPbB34iS5Y24bP+G2AHggoFRAi4s
	WbYWi9zKWBZ9HfKx4FGH8fyPBmgwggD0=
X-Gm-Gg: AZFdTZdRpn0q/5M3y1Px++/YBwyO6ClHVTgriljo9rDlSDAP3fIZiD4pRk+GO2k2PyI
	O/cZHJOzCPTdA+1kmNCyHmpJ+zxhdIN/NYz9tqQuR3e6S0bB27j0Un9MnxNkv2EXgdlwERS8CdK
	zuhMpu7J0GeLw+g5O4wZ8B577EGJpIxJ7mF5bab8iYtJzS/zquKSweuqh1z7dbT5GPa6tMBz4wh
	d7XPuxbyNDvoxbvhI75IjwFMvSVNWwF+Nw3m+HCW6YjtJ4YTIVzHmy8IMFlh5ezIIxtAqP/MNPn
	8FyDKB8d0HTVyo7GPPp9Ylp1R4pl9WCpsaI8DvWZ6Sg3Aw5xfFq+GAf4cJr5jiUTbsiTerk7DrY
	xDbKCI+/nzNyBoL0EXS4b9T7+9r0bPbv6cJFSAFmuEb1hL+yoOmbDWZcf7plf1GLY9MI8d+FDn4
	M/BGz6O7NhXRFpHyU7cPT7cEzBVFUaLYZGs/krek48tDxw2q0dEexfFmhzDiQWWF8grue8pWu8r
	p30PNc+ubhyMOG5hD/k
X-Received: by 2002:a05:6512:251e:b0:5c5:c293:931b with SMTP id
 2adb3069b0e04-5c5c2939486mr3803458e87.51.1798456208249; Mon, 28 Dec 2026
 03:10:08 -0800 (PST)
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
 <CAHp75Vfs=mJyT1cfUChafhupogcsGDxMt6+=U-a1MwWO4OFU=A@mail.gmail.com>
In-Reply-To: <CAHp75Vfs=mJyT1cfUChafhupogcsGDxMt6+=U-a1MwWO4OFU=A@mail.gmail.com>
From: Yash Dodia <yashdodia.work@gmail.com>
Date: Mon, 28 Dec 2026 16:39:56 +0530
X-Gm-Features: Aa3M54ptEBwMLxrXvnKgskW66m2-_w770yu608un_ZU5lXZmBkD2SnHWlm1i_TU
Message-ID: <CAMB3tSmidmoHUT5es3Bu3og7sY05b2ewU01Q9BU90B6Uzg7ZZg@mail.gmail.com>
Subject: Re: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, linux-staging@lists.linux.dev, 
	linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"

Hi Andy,

Sorry about that. The first mail was rejected by the staging and fbdev
lists because it had HTML in it. I sent the same patch again in plain
text so the lists would take it. There is no code change in the
resend. I should have written this clearly in the resend mail.

Thanks,
Yash
