Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248959;
	b=Ds1Jcf33bG0p6zNTqzVX2mOE36B6qbEOUcpk3oRhfpBvDlc2L96Vbwg+CApHDr12oGZW
	 +8/wuFSR/aNLTlVBKt0FWakn/8FiZykexmBuzFKCXVaAvZM2LHpQnDLFqcHEkPoP0Q2Np
	 dJa0nhiAkKnsCBe6FPko7475NataIeG4MzKRPJZqLSQ8O0nOA5LWUlDieneE1cTJs45kN
	 z8JiREjj/DC9PcGS67DEDw/JSyGyVqSFcXSsvCA60qvzKxsT8Xw9Y2UjXxDRR2hIbtzbo
	 ac3gJz/Mn+PiasCcMxEghjb+KSqtwetd+hHm/NVcObxx1Sh3B9NGcKmqoEWXEdno9MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248959;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=R9CntHveFQ4fL9xosook14aaW7TmVIj2KsnsMUHfWz8=;
	b=isLTtonupvVvvGoKGcUwsqN/qop+FVnryF7OdwF2ZV7CYdowke+AH9XaRLO7gCsVkNHP
	 xdESNgHRBaTKy5pw5dEkoBB1UQVG+LYNuYWH8Loyo6JKPj8tXW1RolP62UkjXmNEeo3nR
	 wRGqu5gzoFmE6nQdUjjt8aDAL/5qPAdt3BxNDeRcVKnkvNtrh7lJ0tRMQK9AcA3JIMkJS
	 HUEeHAxrXtFj8qRWluJA+xZGmcQFPkalgq23E1YPVb48rgW9ZNgFqTc2mOMNUFFOsgefa
	 5+7B5iIrjlJTI7uzwzZyegc25sBeuH0Vy6oUFsMs4fAv3g2ymDWbnYCeQqaHeCMovaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="UnJ/kt7M";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rBIGP+Dj;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E2E606A32C
	for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 11:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28E2E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UnJ/kt7M;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rBIGP+Dj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797248958;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=R9CntHveFQ4fL9xosook14aaW7TmVIj2KsnsMUHfWz8=;
	b=UnJ/kt7MI4MTi3HeHm87yB044vCHpXzOgL8yx5eZwbEP2jP9eDtgTGa9BLqQwOtUFr1szb
	98pv8PYYWOrlTWkamqk+lFtDKbctTUD0yMHkNrpFtEofP9QqMtvPUH2vMFxwgr1hRheKUS
	8E8e5GxWeTtCTYvfzHuGwHB9pdKzbPg=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-425-61UJKgMoNUmd5qFXin0tjg-1; Mon, 14 Dec 2026 11:49:16 +0000
X-MC-Unique: 61UJKgMoNUmd5qFXin0tjg-1
X-Mimecast-MFC-AGG-ID: 61UJKgMoNUmd5qFXin0tjg_1797248955
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bd7eb04b46so6593605e9.0
        for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 03:49:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797248955; x=1797853755; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R9CntHveFQ4fL9xosook14aaW7TmVIj2KsnsMUHfWz8=;
        b=rBIGP+Djk2fukIV0xd5l2sjrWua4f2DdpFg2V5PAmsuHovSzbykYAQSDNTh8XVtFg3
         oAF6Exyyh0hBCorW3DCap1Hj7Pouw98duC0Alhlt5guRLsW7+4toOF5cMDooG/i0friO
         xxfNrKIMU/lxFeVaCgp92atzt0s46r8D//kox3zuWRuxip7zmNkG+gJlTQJnAHg9UHgx
         JX/6/UbxNUBsMMQTTNcaEkIOWHyebxGw3UOhhclsPoDnaKHcoBawFEjBfy5OJkTKmTI/
         xAIwhLIKLY0GmHMd6BDnygU1LbTVhsTc0Gm2V7WBR6gkAVKaSsTfQWMG1viBmq7dbNzK
         ca4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248955; x=1797853755;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R9CntHveFQ4fL9xosook14aaW7TmVIj2KsnsMUHfWz8=;
        b=dQJG3yf21rk9TW84pVgM4D/lo1D4UQ0O08ScEC2hrHzJIRSJt7+bmj4Dvt/NiEZRwO
         H+8vsfD0X4rR9Jlz+YyoJDxG1p8+HKXjHQ4jtKr+NByqPgLMg6AeZnwvMTtncMzVzNdf
         g+b2j2jB9N5FhQ+QnKwbOyU16ZVPjcDq7xWQIEwsDnGUCFEUIBcBqbgE4AoaX6yVMkea
         BtAbA5rB/mKKNRLhKwbCyDJMHjWIIFr5qRnQRwA7XNf3RaZBXtZYfm0d7paD5WtAP2M+
         8n1yc+veQvODbrN9QVOzXq+G0JWTMaiKNBEYf6KqY9xeT+83OExcPFq1pCCkPUGgOYyf
         Iedw==
X-Forwarded-Encrypted: i=1; AL+hErGaDj2NNhKeDiFMjzZJIj8ScyEFzxV9jQUwm+NlNmjqn5mQl6TZFp8WCjFsiUtyc3f1FmSTr33q9piihQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+J9vB4LRFn0yl5mRqx2YOGe8vPS/M4FYDsQIXOb5vx7EAvVixC
	irNLyd2Lze1btumFP1HNdivG9lgP2k2G22YEm5381UFlFIoRyFH4wm4uMU2QA2+Sc8UWezF4oyW
	8yAfHLjI8HgMXTj3kSc3I1iZ/HQCpARXH9gIUpJZty8msXMo7vkmaIgkHHsu9sxUT
X-Gm-Gg: AZFdTZdwo7I8hh6MHaXjzvBjzXvc+kTKjVTh5rx6IWKSHA2JBkP0VdyPokZJBJTdseu
	u9LM6693VCvgVLff90Am6X9gMS2gDhTR4/sgvn9Cr+Tmpbsdi6NyvrwoS6HzOvLmYZ75JB/csDf
	TCpvC5xfP7YNYuSKytnnmk6easWd50kMgAis6fjNlSmx94cYlyWw0aVuS4XuW1shoDEaDEnHMNU
	8UKOUKzvFbL5/+dJnCLJFZNM/vf9PcOm1Vawl1vcCezfNwa2GO14w3p9jj9q1XU/fmOSyu+GVXA
	cVuJ1M8uwzpp7qlUgpCNPjE3I8c7vqc33pNaeYGp+w5kU0hXpzwnXypJRIiFaXCKckgK5w6z4vG
	LMBYftloKBbBJict4BvpjM3B8HAN0kUPBa8U1Dl2pW0THYGoc5YogVr0mkNnFkV6ouzo2udI7rJ
	7brNxOD4a6RvMCz+DTsFY9Ljy8i2Mfehro9ROBeFc=
X-Received: by 2002:a05:600c:1c06:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bcc059a604mr69594945e9.9.1797248954773;
        Mon, 14 Dec 2026 03:49:14 -0800 (PST)
X-Received: by 2002:a05:600c:1c06:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bcc059a604mr69594385e9.9.1797248954192;
        Mon, 14 Dec 2026 03:49:14 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd84d3c197sm41756935e9.9.2026.12.14.03.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:49:13 -0800 (PST)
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
Subject: Re: [PATCH v3 3/3] video: aperture: hand off EFI earlycon on
 aperture ackquisition
In-Reply-To: <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
Date: Mon, 14 Dec 2026 12:49:12 +0100
Message-ID: <xlv1tskgnkuf.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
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

> With keep_bootcon, EFI earlycon can keep writing to the firmware
> framebuffer while a graphics driver takes over. Add a handoff option
> that unregisters it after framebuffer/drm device successfully acquires
> its aperture or when a conflicting-device removal helper is
> called. The option opt-in, default behavior is preserved.
>

I think you meant "The option is opt-in" here?

> When handoff option is effective, unregister the EFI earlycon when a
> graphics device driver ackquires aperture (unless it was unregistered

Is acquires. You have typos here and in the subject line.

> earlier).
>
> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
> ---

I think all this makes sense.

[...]

> @@ -240,7 +241,13 @@ int devm_aperture_acquire_for_platform_device(struct platform_device *pdev,
>  					      resource_size_t base,
>  					      resource_size_t size)
>  {
> -	return devm_aperture_acquire(&pdev->dev, base, size, aperture_detach_platform_device);
> +	int ret;
> +
> +	ret = devm_aperture_acquire(&pdev->dev, base, size, aperture_detach_platform_device);
> +	if (!ret)
> +		efi_earlycon_unregister();
> +

The only thing I don't like that much is to have calls to EFI earlycon
specific helpers here. I know that efifb is the only framebuffer-based
earlycon but what if in the future a DT based or something is added ?

Maybe instead the aperture helpers could track an earlycon console and
provide a aperture_set_earlycon() or similar helper to allow earlycon
drivers to set a console that needs to be unregistered ?

Then efi_earlycon_setup() can do something like:

        if (fb_handoff)
                aperture_set_earlycon(device->con);


and then the aperture helpers just call to aperture_retire_earlycon()
that will have the logic to unregister the earlycon set:

static void aperture_retire_earlycon(void)
{
       if (aperture_earlycon && console_is_registered(aperture_earlycon))
               unregister_console(aperture_earlycon);
}

Or maybe I'm making this more complicated that it should be and we could
refactor if we ever have another framebuffer earlycon besides efifb...

Anyway, I agree is a good idea regardless of how is made.

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
