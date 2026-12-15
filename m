Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327945;
	b=q1QIxuqMWLiYZ/zKolBJkxX7/LAudWg+VY6NejzRBHen4WrT/VQvo3g/aMCCSAz66J5P
	 2+iiEZlyHCz2pnuvS8en5hZUvX0+zW6xVT8ojXzXEQjYt8i71yJ4lxF1UIvlHQFedqjEy
	 0FsWPuSkd0Q53+erqh20zyrLE1zXZSorLunZN5V0t/j777v10pGt0sh1ndy4++MB1C/fH
	 5r/Njaszrglk0Ars/U0vf5g7BkC32qyYyOjsvNs5Qt/IVnSGth3z7OLs4LVXANzKO+/1H
	 8dkFjtIIquVNhK6EDZGBgRlBr3GZ0+2zQtvgoanI+8BqCzK6FscQkyNgDTEpLVny2UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kzX2P0Ks+pV6T3qb79QMIFVTqQbrxsbCNImAJ047zOI=;
	b=d8FW92TYyZSdqwdwlaS88TtY1QJbaveVUw31Z525sRRScifC0IePT4kNdKq51Ts8E8yU
	 WFZ6BlMcsAJ2IgbvyykUbwUvkORRQPvi+PimD/rxURxgxkCDZOuhso7AmgClTjOdEMYnm
	 rwoQXVd9vZWsfeWuZpDHG3J4eplXle1PlatFWi3DFpkLYc/sNH3ss1JSvLf5lwgnO9ZDx
	 vt79DgjpRXbK7Z2Iia3pME3S3FxTL2oOhseutBiHDJS0+YIa/GcAmwY8GKv/vB6hs8ppI
	 iKrHFEMEJ9n0PV1b4Dn27oBLI1nX/txLzkjH2or7Qjyj5Mvc8S8WXO7aXRGLl5eyiIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXkDtyty;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57FD606A322
	for <linux-fbdev@vger.kernel.org>; Tue, 15 Dec 2026 09:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A57FD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXkDtyty
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so4077255e9.2
        for <linux-fbdev@vger.kernel.org>; Tue, 15 Dec 2026 01:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797327943; x=1797932743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzX2P0Ks+pV6T3qb79QMIFVTqQbrxsbCNImAJ047zOI=;
        b=VXkDtytyC3pk5QHHWKLyKrA9SP1kh5XvD44tgXQgdCVjUloGPMZguvhu3r5+1hg2fH
         0uy3yVAe1hAw+227b/G3cWeJsSzRLBCwHZYmiDL1oHHWKRh3rUWQr7TIc1SBZ9ZNp5+V
         Q+hbWPmmRrsupoEsnVNt7E7oBW5vb0GPd+ikTN9Mcrigk19MmeD0r0VXt3DoYt5KzOSo
         eqOeS9OxQ46hLHOjVWfpdyaYzkdiZvY8nRPTKQZyZYIM48KkdY2z3T72CXfn+C0lWhwJ
         13WZAOyFd7TYI7JxEOHoiN8+xmsPWIbW+J85aFT7faG0JiqtioNMGhgQqdP8bdPW+Yhm
         dw9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327943; x=1797932743;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kzX2P0Ks+pV6T3qb79QMIFVTqQbrxsbCNImAJ047zOI=;
        b=DA2f6aEd6u+dm+h8qvFymlw6EnnDCMh1YZPcagui2AsJYTKFu96wLv2wn30q5Pf/Dm
         DLhfNn+hFdGhVqm946tCzRsUU7Kl1UQfswseSqiyjl7i/+82EnjUWqFgyTe980v144vi
         Qcx6mqXrX2XpNDFXUik34PjV3qNLJfvOy+fR0/FfgPq8pGmUTiNHtaiskjwH0/MG/pNS
         PoCcJNQSML+f88zuY0y3xWOLx5DrVTtYpzIr0g8KEcK6RcckTD33PqG43vVy9TH3XvsD
         2RNwGne6sB0FoDsiY3VvxdHq8hbpYul2TscZkS8Nu9YGCMInlyyQIyoDdLoWGPX2ztJz
         qq2g==
X-Forwarded-Encrypted: i=1; AL+hErHnQblwUlqzx+L+mdAOQp5o6g5kMpmOvcu9vCerVauqcbm1KsxUH78rzWlLugWabDIlV45ZSU8H3n573g==@vger.kernel.org
X-Gm-Message-State: APuU4Z9SMKWsSTTyGG+A4i9eZIW32N5+qzoJL6KrEn86rRn2OJqqMokl
	l1vfwjjkE/s1XBNJB9HE7LjdDNC4n/l/eJpjWFYqOvSoiLJQUpE9kXuP
X-Gm-Gg: AZFdTZcYDUDsctpzL+hKoMKK4/dwwuCqJtownVP2JTEor7QHMX3LrJI0JS9qWhNK4ww
	Jg1xE/+esub7ln201onMc1tmFzQlEZTz5XL8ybMdfDlflhKo/EqIZR9kdGJ9QsbfdNEo07qA9GX
	hezJOuRxVD4xDznKlyQQBMSjw9Jr0LtGzvW9QmXR0V4aocf17ORxfxwQhS4XjHhf5p71Ygn8JLG
	fYLox0TM9EecFIKcvATeRmle01dvXqYOwb2fu1yxZzbcBdxdgzuEwrAwpniSOJHXjKfJGeZZJ/q
	44Sjwn1fcUdxQR/P6CwsBD0/o9+UyZFusqpchuI1k3fvuqhMNK5WuDow7OpLfdUXYvHUu4IUbHK
	XUScNIEBkbrx51/k+OKo/tY25l/QgLUytT+6z/DbrBx9iK9IeSbaFHqw1PbBXaVTlmcTvf7hsZh
	qS6OTK4aaOVZ3oSyaLQOMBW+j0enHl2C5FKVO9Aqq0vkTYR0fk1E/RnwcA//Xim44Ul51uXdN5+
	WHZb930nGWHSf1ZD4CA11hdAB1wgpGn+7UXAPTtvifjyUKXGJnlISrjjV18R6a8P7cvn5h0JTU5
	ZQV2Paa+FF6ifXtZHSs56fVfUr1qkA==
X-Received: by 2002:a05:600c:5251:b0:4bd:8c73:a94 with SMTP id 5b1f17b1804b1-4bd8c730bfamr24028995e9.7.1797327942765;
        Tue, 15 Dec 2026 01:45:42 -0800 (PST)
Received: from mar ([39.63.123.171])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm40821795e9.9.2026.12.15.01.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:45:42 -0800 (PST)
From: Muhammad Saqib <saqibscientist@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Muhammad Saqib <saqibscientist@gmail.com>
Subject: Re: [PATCH] staging: sm750fb: remove unused variable tmp in sw_i2c_wait
Date: Tue, 15 Dec 2026 14:45:35 +0500
Message-ID: <20261215094535.5522-1-saqibscientist@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026121503-appraiser-cherisher-232c@gregkh>
References: <20261215063332.118721-1-saqibscientist@gmail.com> <2026121503-appraiser-cherisher-232c@gregkh>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 15, 2026 at 07:40:18AM +0100, Greg Kroah-Hartman wrote:
> Please see the email archives for why you just created a bug :(

Hi Greg,

Thank you for pointing that out. I checked the archives and saw Dan's
explanation on sw_i2c_wait() -- this needs real hardware testing rather
than silencing the warning. I am dropping this patch.

Thanks,
Muhammad
