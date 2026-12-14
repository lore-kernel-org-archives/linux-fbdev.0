Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246094;
	b=kooYbz4rI2laPcvY2Q7O9WLHgicXb2Nj+oaMJZsF7GsT4TPYvE4UdYXGtRF5W1Gcf1qn
	 Xb/9o2m64Decooykmu1V+yUW7HJbySO1NnUqbPqXXiqSbdEOy4FWcTFenklaZxIZnFso7
	 7No9Ae4OeJxfssGkoUDvDsqBq+K6EHpOzYa5bo+OrS1rTbuJTJJO1Ugc2JZDzNSLPFSJ4
	 ey79hqG1lIUh/aR9iufoLENJxCiMrkx4Oxdl8j2Jeqw0T+bCZKiHyTyfRwF2Dh2Yu6DxG
	 HX3zVrjBcY1LXBgFCBUiWTvwiD8lDzZYUY0+anzJ8On62fSwMw0uie0K7xLjh6BKdOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246094;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=LbjqvYj0w9lx3cCk2MDSd2v9nPwbC1K3DVefjd/Qif0=;
	b=k/nBQ0HnA3UQ+NkFXuX7nCegvpZNUwPcSco4QzVMTyvlnLALxNWJJk5lFT7MUy2t6Ija
	 nVPUChSOEozAN58dSkQduGrwsxTo40CUFM26NFBmHKvfO+sIu7vYl8Lks1OE8E9Y0pR7K
	 8PqsTdiOwA23qSjPqUid+cjzCQ6E8Ppv0JJIEqr3mp/vqtYfs1uN+jyeeZSsa49BwSA5J
	 J2dRbEUmYiW5aZlmx8igTbzuBU2NnCU/dsNOODOM7HHVLph8yd6s0HY6A7lAQo5ycvTJF
	 HDv2vnegRw1U/4JfHsAf14dH3VZRntkr5HGQf/gVKOxmZSQLTQgcSaYXBVUNdI9RKeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YuG2s+mN;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PBOt9aZn;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B43F4606A31D
	for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 11:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B43F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YuG2s+mN;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PBOt9aZn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797246092;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LbjqvYj0w9lx3cCk2MDSd2v9nPwbC1K3DVefjd/Qif0=;
	b=YuG2s+mNtleBova5NK/xVhIjeNZPHQsEWom1lnj+AuHE9cUWo+RlNuuzc7BBXMs3wJKQa/
	Ln97end3fCR9O1XiLBPzbPuc5ds6L0fa+UMC4K4OkpuGipiu56TbeaTRvl32eR4KqYQPVw
	GpKzLEszFFPFM6BfEFSglt+inVODN2c=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-549-gMI9N3YXNe2gPdXCaLbNOA-1; Mon, 14 Dec 2026 11:01:19 +0000
X-MC-Unique: gMI9N3YXNe2gPdXCaLbNOA-1
X-Mimecast-MFC-AGG-ID: gMI9N3YXNe2gPdXCaLbNOA_1797246078
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc3441999fso16196375e9.0
        for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 03:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797246078; x=1797850878; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LbjqvYj0w9lx3cCk2MDSd2v9nPwbC1K3DVefjd/Qif0=;
        b=PBOt9aZnKj/08UzZNJgXchXLyd1LHXKyiaIizZU7dlW5Xj7fcCwfdqdq/fTEYOGX8z
         +d+geV39Dz2jlvC+drKxgntnXidU+ok5FlCowpIflcPgEoAwF7XEC6UxqIB26/5tIYk1
         WBrqW4BTbTy8W/yeY9UDyXL4VFg4GuJrFqKtTXAQBP6BmewE91jM/tNS5sdwrB+N4qaC
         0NJw23ibuxiA7Dhmm2b0qfT1c639vbMtw5zOf7nR/WsOkrwOUXj6gtgMMG95gcNWd8Fn
         MJBBRoSsI3N8qyfY4JcGMfk2l0MZpZ3MtFUlfJqwj8VkGkEg6jiEyYffEhe7axZaFfdH
         A3MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246078; x=1797850878;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LbjqvYj0w9lx3cCk2MDSd2v9nPwbC1K3DVefjd/Qif0=;
        b=zFEHJHGLEsKWfXFqQAuOXG7KmQ8zL3yX0uRw/8vMDY0eZsc/4Cj+iT4aQjOfedBwqk
         Kw4zgNEiCOL4ZINQb5SvpdovmphpLIsMUMEO2KnTzIKjVRRF2WEpbfsQGeZ45zg0hUEe
         6n6//tJ5eBGeLRcaAX4IoJ20dKgbxA0UDnsKeERTGm4nA2zAdQPhz14JoRS3AyFPWa8j
         lqyTFeQF8wL7k9CNKSDeaAFbWUAU/ezW/cLv9sNOr5ikCUWtIoizJOxH5vyGXDd2AFOs
         1CwQIBo5GcrpHNsAK+pZW8LonYGlb1e3EoJIKvgmC1y06pVoEdzYHyGg+V8BLOmrBNMH
         RwzQ==
X-Forwarded-Encrypted: i=1; AL+hErFBLeTQNGUkFovnX8kG7QFB9baaGGB460RtKi1TbB91Rz9gwsqiEmUg1DVhj6fuMm7Qc70i0B6jPDn/Mg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/TjlglWxsBsngG6JFNFRk4QdydEt4CPOhNffle8DhQPCzouUQC
	CKkI4B3cqrxhC0N0vw7EHj5G9bvIgx8FbJWoz9n20PqjdXF2eVL4vw2uKzAInIzxh3FbDKQYIGe
	AWPWaol/uFPIA9i5WTAG7+8xEh297Lbv3Utot51OSUvu8WRyV4670EFu46HLYPPpdzVVhHThH
X-Gm-Gg: AZFdTZcW5dkCoiCqHPcCcoVKmhTYQdV6+nWh90eLQfo/tjuolbPiacV/qdRVIxl+ssY
	Wqp1H/h6LkgGt988Dl2BEJAFoRiG1YBojJT2xy+P/94E9VYy8li3JDE3L/XaxZ+j8emSJpjf2yZ
	7lNxGqled3IvUrvGq5jeRf9U19BzChiG+m2Eww+jU1HLrxGZlfmqmvd/N+0PgrEz9aYmNuropIk
	xijEDHE7RpCaWZYim054OG/ajhgFRWW9VUkvc8LksD83JG3nPqIu3H2D71EJl6vGjMqfzu35tHp
	qd/gZ6q8r72tGHMLQFtLDX5t4doRN0igfMnX036qGAMpZBpcfMXPGx+aLN8xfK4hWZZkuV07409
	WK55+Cb5cM7cAfvwOxipn0Oq0zmMfDnHGkKcq2z5E3ha32FD4PvOEswlc/prrW0aEpK21aC62Bh
	ROKC9iIWU6CoBFkokPQa1NbhXawV01kzTrYWai/QU=
X-Received: by 2002:a05:600c:c4a7:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bd7fd6e387mr64761235e9.4.1797246077767;
        Mon, 14 Dec 2026 03:01:17 -0800 (PST)
X-Received: by 2002:a05:600c:c4a7:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bd7fd6e387mr64760755e9.4.1797246077101;
        Mon, 14 Dec 2026 03:01:17 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc393c6576sm83056045e9.0.2026.12.14.03.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:01:15 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Mikhail Rudenko <xyzzy@yandex-team.ru>, Ard Biesheuvel
 <ardb@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, Thomas
 Zimmermann <tzimmermann@suse.de>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Peter
 Jones <pjones@redhat.com>, Helge Deller <deller@gmx.de>, Hans de Goede
 <hansg@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-doc@vger.kernel.org, Mikhail Rudenko <xyzzy@yandex-team.ru>
Subject: Re: [PATCH v3 2/3] video: acquire firmware framebuffer apertures
 before mapping
In-Reply-To: <20261210-efi-earlycon-v3-2-126a3425417c@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-2-126a3425417c@yandex-team.ru>
Date: Mon, 14 Dec 2026 12:01:14 +0100
Message-ID: <xlv1wlpcnn2d.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Mikhail Rudenko <xyzzy@yandex-team.ru> writes:

> efifb and simplefb acquire their framebuffer apertures after mapping the
> framebuffer. Move acquisition ahead of mapping, so each driver claims
> the range before accessing it.
>
> Also check the framebuffer size against the memory resource before
> simpledrm acquires the aperture.
>

I think is better if you split the simpledrm change as a separate patch.
Usually Helge merge the fbdev patches and the simpledrm change will go
through drm-misc.

> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
