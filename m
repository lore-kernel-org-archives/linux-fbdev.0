Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614571;
	b=dJLHdmKHm5lCjQnhMMiMYlFfquTaTpD1oeqIixPiCAQxLhuWiVPMRySGsRl7ZZxVXkks
	 ISW6W1+IMECdUzfQAZYm1UFfTRuMOXekCcFZQaiBj4bpD1w/ipbXl/hMWdyJwjZEOcc1E
	 PZY3r6pFvfmY+nEsyDxV2Us/+4jKNkO+kEm7WCUQXl+DA+vn8fUxRFyyvEmu4lvpuCBG9
	 nSl88D3F4BU1uoYf1KpxOLv2RxPyEOuW5Vuq7pyBlhqKTfVZgIigaZNh+n8xXt6bJgF8Q
	 Sn66rplk+a1tYpo7ZZNGNx7ls9isYPKIq9TQxz2dgKovqPKhAFYuKuNIqhxFtztMTDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gEXTkv109ORF3PWh0yNlrcmI/ajz436I5Q76KYVZdLE=;
	b=izxU5Z3mv4b1i+LyezZ5UaPZo85cFKre8bHI2QmZSH1w3pyY3jRsRygAluTOmXf/Nx3s
	 fSGSp+rGpIG2VSILoV/kdksjTM87nCKOlAHKExNPrYc9kqWrzjmqOn14WEy7eaMb0rfMw
	 tCkEymOBRsQzOIk70/wxdHQUCGOWBhmGS+4lHOrM2jAliCq6T/1CVvnlyKLj+BtiY+NiW
	 E2CU3xEUxu+9MJF/mpl8dY1m2ybYoRkibVQPCb08GHe0DFSvcaTAOkLBRD39B1Rq7AO4U
	 ZADHgLIU0adR42naV2fADYMq4Jawxg9myyWMC7JGVoVeFwYwHus9HoG5GOlFJm/g/SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvseBdmF;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0C7606A31D
	for <linux-fbdev@vger.kernel.org>; Mon,  7 Dec 2026 03:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F0C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvseBdmF
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5e3f5d4b7so819023c88.0
        for <linux-fbdev@vger.kernel.org>; Sun, 06 Dec 2026 19:36:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796614570; x=1797219370; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gEXTkv109ORF3PWh0yNlrcmI/ajz436I5Q76KYVZdLE=;
        b=BvseBdmFgZhL0bbYA2OncKBLmWyRevLZ3S7wtTPUf7KPfmoAjkD1ja7UJUoYjzHKwX
         E9GNMG3UkwMGqIds60tnDom6+NE4OABYOZdY7h9xLMmG0ecwZ/IoqzvxHJJANUOcNkvd
         eEfIG2kcoxkYJ6nLyDyNVeBirXZSxuPoinxSiFlRjZZoUf/1Avo3qMxdGWCBrqqkM94W
         GLCkmOji500BVin27TjQufWUqotS/mt5SKh+knjZzlTX0JzNKAf8N1+U/tg2dqMQwLEw
         ti/KjcmZferT8uansv3D2p9L4yhkgc4jRclrnuJ4K5BmzWcCLUh9TfeVKIKeE0wY91Cc
         OEvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614570; x=1797219370;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gEXTkv109ORF3PWh0yNlrcmI/ajz436I5Q76KYVZdLE=;
        b=S7bi1T5cej9RKrlWJoLgWNxZMEYowN6cewf2nph+4k0QIvUTVQI/+Lw5nZdVrRlxC5
         UB1BWc3nBEDzuHdV9RUX/K6Om4mbpn6VUJgOh2Aq9VwveStUfULSxhg9Gb46XLUcgGz9
         nDjlZ6ahEBABLYb+qg+CTSjCzYYgMXwWb6VvljkhdO7a8yM+O+LdXqg7dUn6CBeafDRf
         qgQdhEecOUSIs9giA+DvjEs427VhVipYMfeFEnbfU3CuRbU8YfQhS1kM5xBUJF+8CKhE
         TOvwW2zGczDdDD6HiF8U8A5880zT/YCOXNrCGhTm7m7mirkICdh9QyXmZN/i7oQhGpyL
         ovHA==
X-Forwarded-Encrypted: i=1; AL+hErG0oKe3xQDBcWh4/mhMn0fMa4ENIcOrBgVkV9IpXEnHPIwA3F+JwoBSpDrD6YwvpbRJSJ18bMju0y65Cg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/rI193UQ+QDbSCkwRJnWsrVkVWKOql+8SuGzpZVzZGdLQ8t3v1
	OUDuQT6WdxLkG5DPSAbMrjuIspj71hmAMED/a7HXZn+Wn7u5Ye3urSKe
X-Gm-Gg: AZFdTZfXB7mA3OrGpNlorndXl8oxdfIK7rUHJk5wAxV+DeGDB+tXi6NOdcnPN0/K+0p
	I+ZlpSjh1wDc54NpLGhmsoAdp+2jzmhwjuzYAS2rZmi1Ln+0oZcV+LHjC+HnPwuTQyU634rz9PG
	gz1Akf69ognsASuN+pZcm+WLK3tjt9fNCmZcx9KSCcROhZc2msG4PDxp6dwOGW2tvFWIiGUDlaO
	v4HjpKp0J4Ec7uZj+Rwudvt1hWfd+OknL6y5f2YpBqAN2P6m/Lx3ovwH/4/+PEuG3ifD8XW2wRi
	eE7lIbVxIWbo2v3mRtKdOKNp1BE9+cdjVPErpifLPwMfG9s3+/6lba5gFICjVUSvZ7cGz0L6vHI
	skMVrRdE5/cmSRbQDYosB6pTIAt/bVJMWt5VvH5UM68QYUaRFQp21+JYME6GNXtngamCCczZXV6
	R2PByJf5GFmt8g9OvIZ9DSvEpQ9r1UvY2LKjbTuFr/EiEkhLtX2H1mdW9KbDknHev+YQvGMcHTa
	9YFlB++tXsfB39uAZdUl3XZffxoAhp79wA1ooOxOzjUTo68+21LjfN99evzOtJRLRE3uR2ZsR/m
	/0eB8OQ4xkBQU8I3fHlXozlysq3fV2s1ofSrAkIBllckGHwvJz5tpOZBG+3u+5RS4HuzWYXbofm
	UgkxhJQsD0kGsrcvPLiiY/26ssEhFLWbmhxxhg3uHlDlk83C8o7B6qW7aVTUIM3YoNxxC
X-Received: by 2002:a05:701b:2718:b0:1b5:4d7b:9ea8 with SMTP id a92af1059eb24-1b5d710e5aamr9586306c88.20.1796614569620;
        Sun, 06 Dec 2026 19:36:09 -0800 (PST)
Received: from carmenere ([2804:1b3:a942:433b:579a:3158:e545:ed2b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm32450504c88.14.2026.12.06.19.36.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:36:09 -0800 (PST)
Date: Mon, 7 Dec 2026 00:36:06 -0300
From: Ellian Costa <elliancarlos@gmail.com>
To: himanshu bakshi <himanshu.bakshi478@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, dennylin0707@gmail.com, 
	cenzhang@linux.microsoft.com, dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: remove macro trailing semicolon
Message-ID: <axYnjIxbrLrhATFR@carmenere>
References: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>

Hi Himanshu,

On Sun, Dec 06, 2026 at 09:18:59PM +0530, himanshu bakshi wrote:
> Testing:
> - Compile tested only

I checked every FBTFT_REGISTER_DRIVER() and FBTFT_REGISTER_SPI_DRIVER() user in drivers/staging/fbtft and all already end with a semicolon.

I also loaded and unloaded fb_tls8204 and fb_ili9341 in a QEMU VM (no display attached) with no related warnings or errors.

Reviewed-by: Ellian Costa <elliancarlos@gmail.com>

