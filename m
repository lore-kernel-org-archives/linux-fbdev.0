Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473261;
	b=PG7jhzgJZqOku+aHlP5mgchC2sO9tSuhlx8pQ8hw0Y2LalNFc95T0vVuUKHMxSqMM3YF
	 yBe8mHn/MC866LIbSZYJ96KqiNr2U4jKaAIp/L78GzEfBDELUMqLewxEeuJRGx9momjDK
	 ZT81SJR7Pl2Q/7fslYp3ztrcPUzD3SdJcAWRS2hP2CbY3Y5iex5wdMgGMAH0A7Kgy3r2I
	 9tYgJXuk79rbJOV9z/xyl0gLJ9iqYj6iXJpHpsvBZZ5oauv9XexKWzSrSosl0AME9uQPV
	 L9gTIhVC6DAxZePbhap0ijbNHc9ULCVSgyI8yRvWGhExgqJEj1i8pdWDFnOOzVJ86lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=OQ6kTIxpzuNOlbQlgjN7YXsUbtOVeE08GaXWGxz01+k=;
	b=YapZnksCvhtAp3Dc0brb/hZErtLk7bJvywwJn0O+h0BiRSehufiOV7RWJDdJq/Unn/k/
	 Z52bRUKMyFxhWaNVMF0i8j0eeGocEqbJuxiADqwtUT4XJJ50+Q/FHjbb08tgr0xMwv2bq
	 yjTPLDaqIEodsHHXP/D7Gf5MFjx6koCZhWBN1i0Ev2l9O7HCZNhnfi9ufaPDK5EwrBR5F
	 aLV/lY+C08Ni3OsQHvYBe5uQL4fzkawGjg1+qjWwypvWXmD49xTBbW/eJkTbUxPVgBGAl
	 Ow7UE6JiL17d97b+JDEWKRu9j49hQlq9UB51Gb8AAoJKJ+PiEDckt+dapZtn21a/GIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUzdIZC0;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8FF606A31F
	for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 15:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D8FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUzdIZC0
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f775b08c86so30324415ad.0
        for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 07:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798473261; x=1799078061; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OQ6kTIxpzuNOlbQlgjN7YXsUbtOVeE08GaXWGxz01+k=;
        b=RUzdIZC0LLfZEpWDnxCpEBCYpUqRzD3r1tNmgFH/jDnfLHH8D+PIdreaijt/pi0n7i
         uKVmk4L+ll8oPupimsDignN/puOzw/ujCMzKzuwMgi5+5HZOcKcoN7rSH9gIPgwOfUEK
         33JSYbgO3pX09aH62ZVhqjqxt1g3FzahVTiGDeGXAndpQwh00u2+nQZGkKNg0M9nxlPp
         M7+Hnx55dbW2NOrRUgPRwq5WA98sfg0c/gkE5EE3JltvxPttYr7MgBapDxMBhCU2rwo9
         iSQWJpcMuSXdZDwYwZC3vhpGYmHp3csDZb3CJadxQXZWrPE+EdXp8gh1HCYBLa5bG7gd
         KeDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798473261; x=1799078061;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OQ6kTIxpzuNOlbQlgjN7YXsUbtOVeE08GaXWGxz01+k=;
        b=TzZeXeas1TwRVlfgF51ateVeWESUxCHjFpeOnCLp7qXHxwFon+Oc5/6WPIlP9Iv5c0
         /7Jcxq6x2A4bQl9kk6A8cHWcQ+Oj4Rw02p5xbnZSgrK8SDRFHKEg2fU4S3EYEWMiNyr6
         wRVB80DalIonDZJvslfBqlZaruru0vUxBNmEoxUakZQvHtctTcHraLEvdfiXRPoqkYw5
         2tyr5fRz24upAVhA+u5E538T6haQMwiUtymuBkgW55T40YSfg1000cHcVsPF5YVwYOjf
         8IC4mw3pa5gil04ltZmofAyFmJ4njFLKsdtftbxXqWAj4AlLp58LMc0EVc7QnGArxdtV
         qbjw==
X-Forwarded-Encrypted: i=1; AL+hErH8ydchZYAmBhVioosb4DCZYid2z7QKH9w9SkDCLvrX3vN5mu++t70FHU3MbwdCxg4yDSgpcVUeG3lyBg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2Z6G2YKhezWy2ALPdaKw+jYWjza+Xcr+4NHegsuNLTaUWCV0s
	vaImV6bECpI46hJRA7zdonmJSpGImDIs6isGLXu5+9HgdWWi834n8zIa
X-Gm-Gg: AZFdTZeLSuwXMGQJPUTzS6bbam4IKeMuV391b/uXtVEpNIdvwKWEWcGaYpIhMzmT1dm
	pmTsQJ+ekVlfTBFwdapEZa7ZV7vg9Ehcpl151/Xl/kCTpEZgiESs9mZ4uY556r5rcdAq1ZxGQhH
	tmrqV5Hh4YkalNw8iZNqhmIHiX5OfKtlEbfCDeVHvxtJzIZXHFZMitXazk7Pr2circF2nnxhSdw
	ATZQKceadXuk9vSMUoMVjBMTzOHMcQEjYYTCSvNFd21rz4ksi4CnkVb2H8BPix65h9j6RE5r+Y8
	oWzy8m8+/CSzfQPkPCSzA/E498qfimJXSHJSgsEhdEZG2KhGsYr8J/ZAXqMvtRLr+g2mLF+psLz
	nBCpTGS5tQMZ+Rod0IfsPwdvhgZyg58Rr2zAmN82eS0PxuhN4swkqwzzX9l73BUL7dTiyHUSZ/C
	3A0KM5NANbS+HWjVSlOsg+p2iBPL+Q9X3LU5biYRNGOPbVn8Ga8+zU0wQ4X4s1ydgk0lBpjaZBd
	iFoslS7hNP3PNarTxSkB9/MaeiO3fjdYMMq5h8ypD2V210UE2NSh7W34rsCFrqBr3ar/QKpOH5V
	tw7D2Ap1Xc4lOE4AUUyqEcK7ML03kFg80bbb75w9qTTsEoo4qjqCHGHlomV69O6d8vX2volwqsS
	PLSc0/GWbcgmGrIHcQ/epiPM8/Z8OXJ87A+kKHMmqBYSQKer4Q30JL53bD6wash16pWg5VZeSBA
	==
X-Received: by 2002:a17:903:2c7:b0:2f7:2041:54aa with SMTP id d9443c01a7336-2f772394c06mr157680245ad.26.1798473260492;
        Mon, 28 Dec 2026 07:54:20 -0800 (PST)
Received: from prim-reaper ([2401:4900:5f75:c22a:2caf:4661:aa2:ff2e])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7323c9782sm162411625ad.57.2026.12.28.07.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:54:20 -0800 (PST)
Date: Mon, 28 Dec 2026 21:24:10 +0530
From: Tegan Jain <teganjain527@gmail.com>
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, 
	dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: fb_ra8875: fix newlines in dev_err()
 messages
Message-ID: <azKFeYb9sT76o_a_@prim-reaper>
References: <20261223195533.698589-1-teganjain527@gmail.com>
 <CAHp75VdhUMBy-KNPToDjfEOv3Q1HxRh1TQH=kNryOYiqRisjLg@mail.gmail.com>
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
In-Reply-To: <CAHp75VdhUMBy-KNPToDjfEOv3Q1HxRh1TQH=kNryOYiqRisjLg@mail.gmail.com>

On Mon, Dec 28, 2026 at 11:03:43AM +0200, Andy Shevchenko wrote:
> > Fix two missing backslashes and one missing newline in dev_err() messages
> 
> Missing period at the end.

I'll keep that in mind in the future, thanks!

> > -               dev_err(par->info->device, "display size is not supported!!");
> > +               dev_err(par->info->device, "display size is not supported!!\n");
> 
> While at it, you may drop at least one exclamation mark.

Noted, going to drop one exclamation mark. I'll have patch v2 ready in
24 hours, thank you!
