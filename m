Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225314;
	b=WcsK57I8+B7vEoJChpzo8Z8xi9xV21C8KlZeSyifZ1yeeoy6D4mxUdB/58K7Ca5sBDK0
	 xvT848CFcualrFs+xEIeQlYVIydOsK24D8Le4N2RJwXhvdqMkGJXGE9+Z013o+R7My+pC
	 HMEFKz14vW1psgGzINPdR31CPt9tZir4Whsa/zcgLDbfJZS+mZleVcvD+Z/KdEVrYfdcx
	 hEu5TuAfOs2yx7KBktSMGq9phP2MsED32gSE04z4R9EAGLngEZW4znlDA+mojeZ/bCk9d
	 A4gYb9FmkkhqI0B4YO5xJro9robqX/tS0eCRpApjfV0fF5XUc1wGGqurXcxX78vQAQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=s5DLokuxr9ruNQnfDH6SPw9BRK484IltPjqThIN6r1o=;
	b=W5V7p+TX29vtJod585epRlT5xNQLlQLu0nd1GsYjYxIn51hNJ9B72Og8NjmtHJUZgVkJ
	 cuuf+yOS0PyoDSUL3sK7IeE13aKhwk22/WIRrcXGuRVyjyRduiEvS7zkln5vY4qHZjBo5
	 +LZK6JlCn1Kf3aZJUkkygFwpLAaTVMYeFeXB/nAY3MKxHki4bpo28tF/gkg/BKpNcBOlZ
	 SnLhWVd3UV7Q6lYhPSKpipQueppiPJLP2bCPUbHP8xedg1DcPEYKOaM8Snmu6dkgKQ3AR
	 sUImDIBLaWJ05RkiDJHp9FrkCriYf/BfTP1l4INjLNPUYHA1SA/pYk5QIj2y7GXgoFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3yLALhz;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E95606A325
	for <linux-fbdev@vger.kernel.org>; Wed,  2 Dec 2026 15:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82E95606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3yLALhz
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so121014115e9.1
        for <linux-fbdev@vger.kernel.org>; Wed, 02 Dec 2026 07:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225313; x=1796830113; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5DLokuxr9ruNQnfDH6SPw9BRK484IltPjqThIN6r1o=;
        b=r3yLALhzzPEUXT9ZKzU8A9CRU4CCtH+DLMC28TRJqEs4NtPNySl9COhNUNf0jG9/VG
         KFsTj4ajJDaxgzLUtpiy5IqD0M4agVFSSkEDk12u62ZcXXNMegP8YOluLx/9gLpecWK4
         YvB5SByOZ9tmyGjDW2h9BkUM4vDM+x+C/IiQ/8/TKYWKlbn/h2XMpbdaLvfQcQBy2NdG
         i5JJNmJecHYiwYD1MPJkueMZDjOp1+ZJYyFCBqfb20F8PegyqD6Lorg9EHhw+KFJoPjt
         QE5z7c3nLattmOccM/1qaB0/ilHck/2p5+t9RYnHBj6DMwZaDTZ8IQOfWJlBunQfX8Qq
         7XnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225313; x=1796830113;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5DLokuxr9ruNQnfDH6SPw9BRK484IltPjqThIN6r1o=;
        b=Qb3zYpbWLY9rNbH0/G5GMWVYSmrdEtnk3d5/u5JC+xF6KJEoNE04X6NU232F1sqa/c
         XI9DR5Ud7rj+WUvLCiC7G7QSpqLk201Nnp0aPXWrZy5h9USu5UBN/VNWPcjRQcil5MhR
         KrFr2Oh9ra8QyibQOs14zdSpJ4ndMfqeDEIvPxSv4MpuRSAwAargUa47Jgz2m8VE9mAx
         Rk7e3MuXh9M05ZZIdXZbQhGuOt6aUG6WNsRmGKJKdTtXmAeyJZYjxf8BGvIaCOESiY6Q
         5bZIAjEFW84oc+a26k1pRDHcGS7HPL2UDGRWOpTfC/eQUL5VjXmr63kT3sVI7dVZ5/hG
         y7dA==
X-Forwarded-Encrypted: i=1; AL+hErHJoNeFZ9KZTWQuNEEm4TQNqkFZ7thdAwmQRxn1wGyu0d0O7X3XQJ1YCbuXKBpJ0UOT+v6YTgo3me86ag==@vger.kernel.org
X-Gm-Message-State: APuU4Z+wsBVVk2MhbR1npsZ8xQT/2VSgSufH8kzcGGUKULsG/xYJOlmH
	1MDbWFZxcqorC+ofkA2BeH0jT0bf+ux9pFSbEuyTCt9ndu6HiQO2q7dh1Fa7FnZAD6p4MYMv
X-Gm-Gg: AZFdTZfF+sNVwNnoSA/iVqHyhw8Tos8hjQBgnN5h2LoT8Z11dt3m+zQPtbi1kY0f5vD
	OsfTv2wfqygX2KNPXr1yGGm+VHQIzHEMPz+DdLUm1p7bIxdDtlzNXIw+eBhWHsUd3ACvc09y2o2
	Kksmf8x6Ge/s2YbRJUYksjB+GBeaW2liGuYaSOAYYIDtxs6kt2QxOCNIF91WO5n8k9GTOIbBwyT
	RKhSB/ZJU9JjUTCEueOgIfdAvNXDwHIexLIFCLgJyvID8yhmFNs1+KQViEjNxWchFrrlyEA3Vk9
	we4kk3n/liICglCzTrPb3SFlWfVEQ/Ma/rKmINEwJuR3uLoJau11guuPn9kVSo2wrwrb7WHaypK
	5Ys0yf68+Zvp5XSFnUcGizCrfN4RwdIIDg1xp560Uj8umxTQGoKoCuHwmAiIV+g5JYVI225e5vE
	YolcysgO3CXxk9+ApdALlhYrIzQFlXUzpDVUuJY2LGDO0qZm81/D+X3DpK9g1Nog9zcqUY7LHki
	4EUNnF2c4gbH0zRV4eQf0TfHq/V8Bo1dSvOv+pxciUyI+SER2KlE89oEWeFZnTtBs7sKk59vGja
	rP5G3pqW+pBTSlo75v/od6DVexjpijnod7bmimjMtFcgHVqtsHJzNXnhvI015V+1pZUQNiLRWLX
	15n0OCLg9iqnUJaqA/auacbRJ8+eNjANIdl41zcVKKEYDEmANZJyVriUA6keJiH19+RgffbCQ1m
	+35siKNsG6W8c=
X-Received: by 2002:a05:600c:674b:b0:4b2:61e5:b2f4 with SMTP id 5b1f17b1804b1-4bb8880f25cmr744674495e9.11.1796225312806;
        Wed, 02 Dec 2026 07:28:32 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbbaeb1e4csm388964355e9.13.2026.12.02.07.28.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:28:32 -0800 (PST)
Date: Wed, 2 Dec 2026 18:28:28 +0300
From: Dan Carpenter <error27@gmail.com>
To: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Cc: sudip.mukherjee@gmail.com, teddy.wang@siliconmotion.com,
	gregkh@linuxfoundation.org, linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1] staging: sm750fb: add hardware-accelerated color
 imageblit support
Message-ID: <axA5HMGKTQ-xIi7z@stanley.mountain>
References: <20261202145543.121935-1-himanshu.bakshi478@gmail.com>
 <axAzp_ANsU0bbCqv@stanley.mountain>
 <CAGLmz9L4JCvb5chc2kyO2ZWRHQARYRZc7AnyL_mUzHMiw83zyg@mail.gmail.com>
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
In-Reply-To: <CAGLmz9L4JCvb5chc2kyO2ZWRHQARYRZc7AnyL_mUzHMiw83zyg@mail.gmail.com>

On Wed, Dec 02, 2026 at 08:40:06PM +0530, Himanshu Bakshi wrote:
> Hi Dan,
> 
> You are really mistaken. I developed this entire code all on my own.
> For reference, I took inspiration from aty video driver and I studied
> Sm750 SiliconMotion documentation.
> If there is any way that will clarify that I did not take any help
> from an LLM, please let me know.

Great.  Have you tested this on real hardware?

regards,
dan carpenter

