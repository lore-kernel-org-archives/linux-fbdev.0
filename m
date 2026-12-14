Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249267;
	b=NTH24+gphiQjaUyI+G7G4e2hGB3Wesy7C0BfP2kVhaxiaUSTje6nJsetAFMeSYRCpLWo
	 PZ1e2SryZBr8CcaUBYa4l7A3BgYLvXTEVzTXIG76huXQpJJfA45KxyYjYneAOu0SawaJ8
	 ffk0bydWyumrFh9EOSS5Jmewl/x9bm+RJFs24mvxlZtt8okPKGZ4LbFulvhhXVzqUQCm0
	 5uoSinykkHGN1wVcTUT1zUi4N6E6HLpIE2NTtlw02lpjK59t+dPB3SpSTtizM4Vl9Jdak
	 tWzlKHQCt3ooiVAG/rS88GPxsYm2N57wQhsDbHimCpcOgHceOp6EXPYWpn2WFsmZZZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249267;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=+yPf/JDD3MhekljUuIyCb3AEKEFvtkPO5HqxLxWwwEk=;
	b=mhOm+0c21xvChUTsT3mofdWBdEU+UDOJlgi6dGRaMk+fFsQunkIw2rY1aakbbb8ffTlk
	 evU3glSKyEdFItH3oD0anLNWhlO1vS9oDSOwAqXTeaoV8uy8x3ipyUDU2Tg4YVqm0Qd7F
	 nZR1igSiyemF6o0oDTpe3jukUTuagaZOPuRb2F4pc/RRhovDlKMYezS47OxMkM2wYdQdw
	 +d5F2Ks6DU60g6BA9DIXlkch9D25erb4jGVN40y0XlCN/PjFxodkbhs7Yl1y2SwYGuw0J
	 VDKsNMoE4eN5dKfwPB+b9umaX0YgtWXL+xrr3zXdJjBVHZRT66asJIOqL/e07ZWN7Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jV46FyNS;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kCBKMU8c;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F217606A31D
	for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 11:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F217606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jV46FyNS;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kCBKMU8c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797249265;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+yPf/JDD3MhekljUuIyCb3AEKEFvtkPO5HqxLxWwwEk=;
	b=jV46FyNSKthDKdqWi32tftyWYz0IQSFYsn6PU/2uUG+YY+jCUcR/jr8TCcgNqFLqifImOq
	oF+scFXUGpJvtbv9qqy7JaUqwCv0vXMVC978hDgIsEb1fOWD4zBMilEJjBzXN5EOOokHom
	rdaLEZMkgHamqKlFiRxak1xyEN2/rG8=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-557-ffFxKLKeOm2wYYzBJjZx0w-1; Mon, 14 Dec 2026 11:54:24 +0000
X-MC-Unique: ffFxKLKeOm2wYYzBJjZx0w-1
X-Mimecast-MFC-AGG-ID: ffFxKLKeOm2wYYzBJjZx0w_1797249263
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc2a904758so27847715e9.2
        for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 03:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797249263; x=1797854063; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+yPf/JDD3MhekljUuIyCb3AEKEFvtkPO5HqxLxWwwEk=;
        b=kCBKMU8c9hNfqgTRxZgcVdi9VBQZ4iZ76vKBwf7+Dao5I5lvrvi0NzmrSz9/K3wsSV
         myI261g1lixM0P/nSSatwc4N2aHZ6h3VheRBVNL3QQaaxh4tcgmmtyslbKQHxAtzKX8j
         zIBFtuamVtR+GFtFMLb9INwoU3apsQajmxhEcsedqr93zJGlIqxsVutKAmM+395uQ7E7
         mV1B7DHSGrXjdSl8lXm6sWhokF9rdRZU5HC2ySnpRxssS6OhHibkpVBSu20a3TejE+qg
         HXtXk0b4orvcxP4WnE3rAZKeinHqGaNHJ5v4UAcmEsdIlAhmcEFMUu1YghTp3iA9Xzzi
         8A5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249263; x=1797854063;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+yPf/JDD3MhekljUuIyCb3AEKEFvtkPO5HqxLxWwwEk=;
        b=Ty6Ai1BuZg5Sx0wt7C+swuKsNLxKoMsXEwfOcB4neGAV5EFDTEpvm2DA65ys6EPEfI
         9sOPOhtxQrzX6BSdpv03nX8qAMwCMYviZFKiv3o+QQjPJ9iYpvW5Zxad6A2szZiabYH7
         ij24c3Yow+ZzRNXMZcMGNwDXxsz+ZXZDpxnplENNGs8HLbkOT0Gb6yktQdpO60N4FAMt
         27FQkV0pXgICDGw7212Fgc0zT1FagqYm8SMGxSFbdWI+GpUmeeJYUemQdA/xcDX4l0oP
         2UIEecQN1bW8ZLdavSq37uZxtjbGdgDUnBaj8O8Jze5J52eaQBlOj6QkAaVksHGnQRqB
         H9TQ==
X-Forwarded-Encrypted: i=1; AL+hErERiWhaSZoKuiCt6wKtZCy1XN0F39/wX3kMZi+YKVMcfZaLa79m7T3qB0RcUcJJXECYQwLG4pLPWPVfJA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8IS48UK3zcZr8Hh/ppaX+cp1izdGIzfVQWj3EAxnYYBSyrXfb4
	pI1HSp99xZkxtOZkG0ruOuB0G1NAvLTYO79/k2vIGpHJG2ukKWVew2pPBlTa/rYm/JE+dc6Wxqa
	WghftdzZc53UyjomcNcYpmAC2TN3wgzJyvhwBcim6zABS6/q+bI0x4ug0MdQt9iM+
X-Gm-Gg: AZFdTZdYPjFtM+FKlNvG9+gy8GfDwQwgzG+I7KQNyxn/GIwyeONKmIqw/OiPNMi/7TU
	ps9sPEr7GP3ekqn4EcRjESZ+aHpcGbweWLyjfwjdildyA7qVowwou+7PouVtKgurcinzHwvNELd
	Ob56r5F3RFW49mG7YokJ+xQpsIDstAQ2ha1qE3qdpk/qSNidCfrTZm6fKRJluZR5LGZDa2uicBd
	sACGwpzCHpaydA2EvPANh2QZBrp7jqUrWr/QRUTWWYSpYYcQycr+7ZGO7Nu0pX/helftdLSyxFv
	geQ3GLgqkzViEMui77WydycRSR7PboTMPnbmyTIH923iypvjwXxGX4x8y+jJr2RALpbbqp7rap7
	m5Hdu6QHOLYo54O9LHOIphUBXxoc0XFlbCvX/ZdTLdK9Njw1PwnDHWruYVVrLgNokJ5Hf2Mdv4Z
	K6ChOTGafpvftDsGOAiYms/LfpiLX+CPOI2wYxYFk=
X-Received: by 2002:a05:600c:540e:b0:4bc:1d27:6912 with SMTP id 5b1f17b1804b1-4bc34d95d1amr117358605e9.34.1797249262975;
        Mon, 14 Dec 2026 03:54:22 -0800 (PST)
X-Received: by 2002:a05:600c:540e:b0:4bc:1d27:6912 with SMTP id 5b1f17b1804b1-4bc34d95d1amr117358175e9.34.1797249262487;
        Mon, 14 Dec 2026 03:54:22 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261266sm10289425f8f.46.2026.12.14.03.54.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:54:21 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Mikhail Rudenko <xyzzy@yandex-team.ru>
Cc: Ard Biesheuvel <ardb@kernel.org>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, Thomas  Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Peter  Jones <pjones@redhat.com>, Helge Deller
 <deller@gmx.de>, Hans de Goede <hansg@kernel.org>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-efi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v3 2/3] video: acquire firmware framebuffer apertures
 before mapping
In-Reply-To: <86pkv484q5.fsf@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-2-126a3425417c@yandex-team.ru>
 <xlv1wlpcnn2d.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
 <86pkv484q5.fsf@yandex-team.ru>
Date: Mon, 14 Dec 2026 12:54:21 +0100
Message-ID: <xlv1qzfknklu.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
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

> On 2026-12-14 at 12:01 +01, Javier Martinez Canillas <javierm@redhat.com> wrote:
>
>> Mikhail Rudenko <xyzzy@yandex-team.ru> writes:
>>
>>> efifb and simplefb acquire their framebuffer apertures after mapping the
>>> framebuffer. Move acquisition ahead of mapping, so each driver claims
>>> the range before accessing it.
>>>
>>> Also check the framebuffer size against the memory resource before
>>> simpledrm acquires the aperture.
>>>
>>
>> I think is better if you split the simpledrm change as a separate patch.
>> Usually Helge merge the fbdev patches and the simpledrm change will go
>> through drm-misc.
>
> Yes, will do it in v4 soon. Should I keep your Acked-by on both resulting
> patches (that will be simple mechanical split, no functional change)?
>

Sure, fine by me.

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
