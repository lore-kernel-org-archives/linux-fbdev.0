Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313695;
	b=nhHxmFwdLafee3UwxK/YcHgG7gQFTDilMbYtdAxH5QOCjPezLfpowIKX6NnrGu662b1q
	 Cu7YyQmPLV7hijZDhsE6OnHRP7f44MvVG1V+h1vEKo+Dtn/oru/WHk7Toau40k5k5qF9W
	 pLINLkOHfXJCoRBYfc8P7wlbXmrNEjmdoiG/ANQMwcfG6pib4+EtdQIOPJx93iccyO8mk
	 cB44KZQndrX9lAnEg6DK9TUdYTb49jVugHFQkqf8vhPksXvIS87QUlXpnrjdy14xQxWYy
	 aVF/xoDs/TOHpA3RkyZm7ialOvcaU+pE/fsdwz1iGrjwO43PAzibV1ewBzpkMxyA0Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XxTVvVTjs4dgTdzWYfDK2KbzrHWBIzVmoDX7zSmjziw=;
	b=NToL+a0/pJ0Dh9rc/25FmcY7D+IgQ2fHmziIcAzoRwlQ5uA21SQYOfsBflw8NhO4CIa4
	 vG6WcGcEbleeJl0nP3xI9pVT4zLwiej2Iv3lwg9AGOgYUkM0Nv9r4IX7r+1cc/MIeowGQ
	 fMLy5mA9jJFb4meNO4tAmLLNiac+NElEWAdo8OG/pvMdqEdkIsVsJZZvFC1ImZwOg17il
	 MT0fshgUWlNFZrn35Nh00bthL0XN5n6NNbn39OQAWaeYKFM7I5NACQE+c9wpcTLk8nWzX
	 /pzPks5rGfMDD+5GKbzNPnODDW/U/Ltab6WiN9DEGxPkDAtRdI5pGiuJQ+F437QjswA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5MCa++R;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD14606A31F
	for <linux-fbdev@vger.kernel.org>; Tue, 15 Dec 2026 05:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD14606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5MCa++R
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd829e7984so3265835e9.0
        for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 21:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797313693; x=1797918493; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XxTVvVTjs4dgTdzWYfDK2KbzrHWBIzVmoDX7zSmjziw=;
        b=g5MCa++RT3lcsiz7T2v+XCTP+lrUfgj7zaLFEoOeVODKVf85XfZLdCkROjL+HxAKV/
         Gj4+r1Ylhb0KkJ1jUzOB2LIKyTygmI8cvqHJRqiThgZVfEY6gz5uUnl8qluoyxts5H+L
         /lCp9YsUmmwZ1EomfQM/3ZVFQ+lOLVmD/4TWpG5x+oWr0QcyrV7YAtA9X7o2d929hV+K
         o99qahWYGcsnHcm38vXgDuKUz48uPoafx8J8Y6B/yEy6t8RjY/1qjtGhOBFcq+dqz1C0
         2rYHaYK5YdHV2KOc6mXEBurJnkfzpKryJhZgskW+wT78mRPuWLIjr1RBPaby/5Y7a2R6
         ZgCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797313693; x=1797918493;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XxTVvVTjs4dgTdzWYfDK2KbzrHWBIzVmoDX7zSmjziw=;
        b=kYvDCNDktKnCm4XndJxeDEuQbmU1ntum4kzplJSbRnhXkDkYSRwGPf9UMJ1lwDPV5+
         6xH3sGvkWtwavIdhB26KhHlpSZOjA9gamqbE2TAnHxs25JHCLEZRDIXTZTOX9GF569WA
         +77lJcNGrvLnAFeStL+tI3aKjafHcjP4f4rHvgraYzbXd9+cRM+p9NB8ErcM64aVxx3z
         guHodBdTj/MkAwgUJni2PeK00TE6sAAxU8PMN1DwIAMFWCO44IZaPMOL2E53jImbdohE
         8I4X0Gd3eI0jhTDr4OZX7DkRi4hPlhgpXKLtXy8p/pRd7sgeaxOWJB206Sda/pS5dago
         shVA==
X-Forwarded-Encrypted: i=1; AL+hErEarCuQ+bdzQ6rLkcNIJzoxWNlQuOO9w+cA9WDpd5a9/mGsp34wtxDvHT2pD+ElE5paaWV9XpN3k8fuig==@vger.kernel.org
X-Gm-Message-State: APuU4Z/iNnsKqzHAvN15Fa6v1/XAZ3pj0L+X+2wSnl324inJtvDUereI
	oCQk+lidzvj5pBRsZxBgSGN9IFMw2J6APsmm69bDETU7EX+yQctxEboHvsEXjpv4J4lx0Nv4
X-Gm-Gg: AZFdTZcoYXqXOHPQLCYwbw5ARZF3+Aj3bae6lftH7gI/Q3wKOiK7++gN8OvMooWnyao
	rymEf2S/r1sx4BpyB2YlFzxrFnw1juGJF9sryUqaqgTuJRCbrRl4ZKzRIgAIyERBEfvvzeOYJ3q
	u9W+udxlQNnu/rmfbeZIQLlYpP0fc+DqSwYvxtROsQ8t1TSFHcHy8/+RDnd/XCwvqfbQAm7MLaD
	qhLoThVStqBDVgdnIui5iJsM7+FtSdBKKHY3BBj2bS0XAD2etMejNRrJSb1LkYWpF1DDw6bcHok
	2EGzzAHo7E0geu/ZHOVLS43vjpknVrOH5X+d9MEBChVow+jJPlCffS/iWbfzzuA9ur2s3EiPaIi
	Tm6lkOY5Cp4aua3OoHVhUPGMveNrcMixOGjXTrCl0EIOTWV57y7zxPbCi6c0vcvH/1WiNs/b3hI
	+brr1u8bn2alvPA0po3+L8uj59NESnHP99yj8n6Ufx2RIjpvWs0KOtmF+BYRifOECMEceZsI4Ss
	FhMpOnbIyXmccArAuJIukAZWFO9UrCkqabKeojDct19MNgdE9r59+2WSpg/N/aMFqPlKkOMWNmc
	ZlMIn9vgs3OEp0JyZlh19eW/UEeKJ93iXOrLLtpMd1yWJ1GOghdvzuyG62bi+y4lO5z8z1f+B9y
	StF8Kp6eqDoRUlgqd3qGhiB7kXmtZ7iH/4U1bRHFkH3wqiKGkUc5L7/bJ9erUWIM6qGUowmhKl5
	fRGTEbXzRUFk2Htw==
X-Received: by 2002:a05:600c:4e44:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bd8c1962dfmr12198785e9.10.1797313693049;
        Mon, 14 Dec 2026 21:48:13 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f295914sm1068748f8f.53.2026.12.14.21.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:48:12 -0800 (PST)
Date: Tue, 15 Dec 2026 08:48:07 +0300
From: Dan Carpenter <error27@gmail.com>
To: Matvey Poloskov <matvey.poloskov.dev@gmail.com>
Cc: Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: sm750fb: replace busy-wait loop with udelay()
 in sw_i2c_wait()
Message-ID: <ayDUlzu2HjEosxmj@stanley.mountain>
References: <20261214231256.58043-1-matvey.poloskov.dev@gmail.com>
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
In-Reply-To: <20261214231256.58043-1-matvey.poloskov.dev@gmail.com>

On Tue, Dec 15, 2026 at 08:12:53AM +0900, Matvey Poloskov wrote:
> sw_i2c_wait() currently implements a delay using a loop with dummy
> arithmetic on an unused variable 'tmp', which triggers a
> -Wunused-but-set-variable warning and can be optimized away by the
> compiler.
> 
> Replace the loop and obsolete comments with udelay(5) to ensure a
> reliable delay for bit-banged I2C operations and fix the compiler
> warning.
> 
> Signed-off-by: Matvey Poloskov <matvey.poloskov.dev@gmail.com>
> ---

We know there is a bug here but we can't do anything about it until
someone can test it.  This patch just hides the bug and makes it
harder to find in the future.

regards,
dan carpenter

