Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198310;
	b=ffXyxQvF8Ia/ctzhwM4caW2j+FaPHnwVonogZzxmM1sMUDOkV+QGfI6akHhJ42bajO8B
	 01lHpw8dF8DRAN76Z31ssfxiwgq8dvbszIyrfED+HsKw5e+jsslwixPBf6jYyxChLjCVz
	 8gH+sR8C4BJuOE0h915kovupKNITJRTTjOvwnV4jkDPluHykxlvdaayiGoPwNmwEDCUbF
	 bQjoYlycExPxHA3eItO7Prk904S45NvBeM1QD34meWVjMtVC3wjENjMfQRb9o1euit9Ku
	 9GmHzleRJ7nCycWqlHw9L8rr2IcvTEArnrjT71ZK0aF8m3LuTtKhD8yG30DrOS5PSmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198310;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:X-Priority:
	 X-Mailer:In-Reply-To:References:X-NTES-SC:Content-Transfer-Encoding:
	 Content-Type:MIME-Version:Message-ID:X-Coremail-Locale:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=TieQMmK22UldLLAnDqgfDXFghkf+m0kBVUEm9eAOXus=;
	b=Hlv2mOVx5iW9g35Cm2ffobvF8lf41qthqV++zvZZnrVHSMnvuRYVHrkTSN8txuOIzrnq
	 q3Xwd59TrFXuCuLC2z2xVk1nZXLJfO+RKJD05WcFsKjWmLfaVLswnEltvbntgP8arYU3K
	 uiBi0fztA3UbJvUi/YBKuHlzSKROqqlKfou1AU5Ia/24zskygfzADt5GXbppASLnuEPLL
	 eMKC5IPdPdIcTGtSAEtyTYseu4498zuDzmpSQptFYdioxQFfck1UvhHNC10r3DgvVBDVE
	 mt+ttzYkKTNcYn6tp2l33QONTF2GFH7P46fG6WGlTOZcfWGBfgiMO63Ne1/TCcdLm/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZGXcCMde;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E2C606A31A
	for <linux-fbdev@vger.kernel.org>; Wed,  2 Dec 2026 07:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36E2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZGXcCMde
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=TieQMmK22UldLLAnDqgfDXFghkf+m0kBVUEm9eAOXus=; b=Z
	GXcCMde0kMHArGCdI7s7V88j8X/aByBxY7siVYatBddfO4+582mGR3VqM8ZjGaif
	ed5u9HFs3bQowRIVWGwkVD7sNU5A49gCnLVCk2jgZXSImk/dlBCVPB7LABJl6v1E
	c/sjWGBSVzF1hKo+jArAYyUbsBl74W5T2j1xLLNF3E=
Date: Wed, 2 Dec 2026 15:58:07 +0800 (CST)
From: "Haoxiang Li" <haoxiang_li2024@163.com>
To: "Greg KH" <gregkh@linuxfoundation.org>
Cc: sudipm.mukherjee@gmail.com, teddy.wang@siliconmotion.com,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: sm750fb: Unmap PCI resources on framebuffer
 probe failure
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <2026120206-chamomile-hardcover-db75@gregkh>
References: <20261202033712.3970503-1-haoxiang_li2024@163.com>
 <2026120206-chamomile-hardcover-db75@gregkh>
X-NTES-SC: AL_Qu2SBP2St0oj4SeQbekfmUwSj+s8WsO0vf4i245fO5B+jCHr9Q4kZXxjF1Tp/OWvGgWrlx2bbRVF7eFdXZR0ZrIBqbBpYMmIIGV3vyIHZRjfdw==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <d1244ee.6a08.1a235c2c9b4.Coremail.haoxiang_li2024@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:lCgvCgD318KPzw9rjVJ6AA--.5505W
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7Q+1JGsPz4-gVwAA3g
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CkhpLAoKQXQgMjAyNi0xMi0wMiAxNTozOToyOCwgIkdyZWcgS0giIDxncmVna2hAbGludXhmb3Vu
ZGF0aW9uLm9yZz4gd3JvdGU6Cgo+Cj5Ib3cgd2FzIHRoaXMgZm91bmQgYW5kIHRlc3RlZD8KPgoK
SSBmb3VuZCB0aGlzIHdpdGggYSBzdGF0aWMgY2hlY2tlciBJIHdyb3RlLiBJIHRoZW4gdXNlZCBh
IHVzZXJzcGFjZSBoYXJuZXNzCnRvIGNvbmZpcm0gdGhhdCB0aGUgcHJvYmUgbGVhdmVzIHRoZXNl
IHJlc291cmNlcyBhbGxvY2F0ZWQgd2hlbiBhbGxvY2F0aW9uCnJldHVybnMgYW4gZXJyb3IuIFRo
ZSBwYXRjaCBpcyBjb21waWxlZCBidXQgbm90IHRlc3RlZCBvbiByZWFsIGhhcmR3YXJlCmJlY2F1
c2UgSSBkb24ndCBoYXZlIGFuIFNNNzUwIGRldmljZS4KCj5BbmQgd2h5IGFyZSB5b3UgZG9pbmcg
bXVsdGlwbGUgdGhpbmdzIGluIHRoZSBzYW1lIHBhdGNoPwo+CgpJIGluY2x1ZGVkIGFyY2hfcGh5
c193Y19kZWwoKSBiZWNhdXNlIEkgbm90aWNlZCB0aGlzIGlzIGFsc28gYSBtaXNzaW5nCndoZW4g
SSBtYW51YWwgcmV2aWV3ZWQuIEkgd2lsbCBkcm9wIHRoaXMgaWYgaXQgaXNuJ3QgYXBwcm9wcmlh
dGUgaGVyZS4KCkJlc3QgUmVnYXJkcywKSGFveGlhbmcgTGk=
