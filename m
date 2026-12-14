Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245726;
	b=ZQp44Ms2sDmhZo02v/h+4eFYJ0XVvoavi/FNsFih8ub13Y7DvToksQ5lppqyuCX8su2e
	 /VgcfK74JzO8Wm0xQ9rLcHeE9RPs10gOX+OLi5C161H0gvW/3YA84CmCjWJR9C4udWUlS
	 bTQOXhkF9gjNj5oKDqqdxG1N04zUyc/he1v8YktoZgLwkKW8h+H2mdxcUITS6bVU2b3qJ
	 y8g6Y+vla2kD5Jn7oUoAzfJtSNQAXRw4/PyrU0s9sVoGRsTu653u2ynDxfkDIGpEdpVw7
	 UKsJPu2uEMY+sxXx6cQ4E1awR93a4qpMZbMNpElbwWTwe3SdDrlppwZsP87kVlFjAEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245726;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=E7U6umjpvvTkig2nbLlc7WeSgf2yRdVxWkGuAnmhURw=;
	b=g5syd6eEuVC0W8clEfVlFCs3UwY0wKlxPhpGelQiVfEsks9EP0CrEA0K02QvTl1yqDnk
	 iQclJYAtL2FJywWNZaJDAUMqzP0R0BUvqMvGWFrO7kYBLkhjLqEIO1Jhk3MEuSJ3FVCwY
	 YZYZRc5TKpmLhek3GTBCDpTqHo4VnenAubz0hHiurhIWQwuHcn2TxLDniyGWlebQeF9tB
	 6JKoLPwP6ccDAkVTss8otRRdc2MkUn4959RdmxDYHnF+C73UT1taQalNh21AiAkfMa8Kb
	 p62XnvxT5BCbl+TTNLd27OyyzM+FKsP5LxuToVO1N4Gdl8/o91ZeAAIbfC0/Eakd+wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LdV2glEn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lOcgb0kt;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1A4606A329
	for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 10:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F1A4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LdV2glEn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lOcgb0kt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797245724;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=E7U6umjpvvTkig2nbLlc7WeSgf2yRdVxWkGuAnmhURw=;
	b=LdV2glEnKIaHfTkR+CKXpvka/+CQCKy7u/rIsvT1r4quRHXvyMYq6hlBZMfcRu87Ns2Lnz
	tPe/NgQpXeBF57URKIHGeDzDSjD9Af1/AHldnuwq7ptQvGIqeVm2VvPPZhte9jxsW+0puJ
	9Ye8BmSbQQIu+YetJaDwCFi9Dr9CToI=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-64-xWAO59sdNAOrhzJfmuOSqA-1; Mon, 14 Dec 2026 10:55:22 +0000
X-MC-Unique: xWAO59sdNAOrhzJfmuOSqA-1
X-Mimecast-MFC-AGG-ID: xWAO59sdNAOrhzJfmuOSqA_1797245721
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bca7de6f4dso9906885e9.3
        for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 02:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797245721; x=1797850521; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E7U6umjpvvTkig2nbLlc7WeSgf2yRdVxWkGuAnmhURw=;
        b=lOcgb0ktvkz7SrzLFHcp20QxSEkwRN3ZpILWx6JCb4A9pt+WjdbhXUTlMmM8vKB/nj
         dkVUE5hePEjSe/4bWCTm7Jz5WKEeFWsQ/I5zGR6Ve+B95lFxHGPKacH4St4fO+Moti9V
         jMxV/2aubsviWq5HATY8tKTmbzA4ly3wWLV+ZRkioZf5w+KX+OiLMRD/GZcCsMFGzxFK
         v0xosr9UOMgbx9N7IBVhV2mQxfFV/GBs62W84Jf5U8Wxn/kYX8noMjqDy4fVdchSS+LK
         Ao+vaIFvxANt1zycxBErN1XO8gfze/3V9s+P6k7JSekhR7OJ0ZFrLO/9rActp9QTuhLq
         jR0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245721; x=1797850521;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E7U6umjpvvTkig2nbLlc7WeSgf2yRdVxWkGuAnmhURw=;
        b=0HfgF2Z9FfdsIdwaWqLHP7Ree1Meh8Tsjz+krDHd6Sj9cF9tfyK6VaI4q6tSrYmzEa
         RBvC/gejeUF9T/mnF+jG71Q0WwMkCWhdVbTYDlqre488mnJGIRKB0DhWCGhN5vLlx8zP
         QcoS51owtL0IpteOt5Hm+lrQu9LN8rCnJ2Glrb8HNNyQEPAmKFL9lL4hjoHd69bv+KtT
         gGx0fgLAaexinN03yuHuQLlS0SSPUpNUSlVjTuj2v8O3KklD8Vlrs0s1eXKdi6INCcjo
         H9CT/Kwy0mKL+7pkFFWIKhHfwd5ROT1ckrPeCwErK1ZTbIljYcneH/ZnLjnVB4QaEPGq
         hFWw==
X-Forwarded-Encrypted: i=1; AL+hErHliRKUrQ7RW5EcfqT0mWvffeWNRfGUnK6ZjcpoOT5nCjrXeTFJ76V8LJAdSP/gFyY0ibabJFokAVb18g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+pvvR6PaVq+Y/z4yYdWuHf15PHWFEbHhyJakJdLyC4/s/+w+vU
	tikTp5vUb8jMP6S4NJzfDjpmcaEAl9yBGpOymZBiUkT86+Lz287QMjwDr+lPZIz08i7rbU489uv
	YIcObsyp6YNd5u1U+M6jTaGxah4jVj8XGOPZy4eNICsYlCKc9dc55+UPCxXlwPyWU
X-Gm-Gg: AZFdTZfduhjltVWdm8elIZZA5iTOL5eG+pIdYWtDAsBs8Ux2CXUWAAgbhhk4jg6DU2E
	mXdl/uCb4b5bJBhnPiYRj3oRxJaqfSwJnJ+c9l2SxssCnCTjhyGCfAATrTRMefIvtr8Euzq6d2I
	1+yZhJs/CZoahcCAZzAXWC16JZe2RcYbZxJF4kFqCPQ21JKnb0gyhhuLJNsF2JP2fMV7wEjsjm+
	eUtr/WXu+8KrazGCVXqr2nimMG0MIyagLnXR5A5MDWJnbOOo7NTctMOXV2uc9rrLwRSR6FIKTq7
	fHBzWjSLiZcAnYpBCTjj1C+tLdoLM4CFFSg9cooxNdAEevIp59EHenwsBVqKGmWU2bO7TfhJCpy
	bPJR/znQ03MpgKN7Uq9Db9gGYJpL4zxPlEkK3weEiKVZ/+oeffm/r4vTmLHXtqis75Ja0S31JWt
	lQ/RazqUnUxY8Dc1IUyTCuYpgtxyk+Mfgn0a5ECA0=
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bc368171bdmr114331875e9.1.1797245720736;
        Mon, 14 Dec 2026 02:55:20 -0800 (PST)
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bc368171bdmr114331285e9.1.1797245720258;
        Mon, 14 Dec 2026 02:55:20 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cab3sm9417193f8f.36.2026.12.14.02.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:55:19 -0800 (PST)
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
Subject: Re: [PATCH v3 1/3] efi: earlycon: unmap framebuffer when the
 console is unregistered
In-Reply-To: <20261210-efi-earlycon-v3-1-126a3425417c@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-1-126a3425417c@yandex-team.ru>
Date: Mon, 14 Dec 2026 11:55:18 +0100
Message-ID: <xlv1zeu8nnc9.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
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

Hello Mikhail,

> EFI earlycon currently unmaps its framebuffer at a late initcall only if
> the boot console has already been unregistered. With keep_bootcon, the
> console is still registered at that point, so the mapping is retained.
>
> Move the unmap to the console exit callback. This ties the mapping's
> lifetime to the console's lifetime and releases it after console writers
> have stopped.
>
> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
