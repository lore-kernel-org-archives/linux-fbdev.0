Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496855;
	b=TUyZkUuvWxoq/PPeyCGbLimmQEyuNmgz9NedzL7uNAXp8fRhGQ3Sq8GVa67Q3vKEO5eX
	 JehaI/uUXiBCoguGiYpyZoxUq/DXJKVoFpp05tA+psqPiKQbvcTw19rJtlcWhme8mZggw
	 nTCE0AYvs/N9NCIGWHpbQSQCr/Wsda+2hy+anJnWBB27voXATmmlGuBbEXtZgtYr1OzN0
	 bKVPmlWIT+iRqzu4qLufGqMEJrPzZfp/reftRPNAhQpI4A0PoDCVHRkTiclgCk8iaRJ9U
	 c3Y9xr3eo0Q+LRqdTvu3mNc6L/qSIpKt/B+5LpJ3kPYoddvipHoFSJuWBiYEkJkaetA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+z2ACkxImmGcPXwkhMCcgSCt6oRaPAtHWOWgGmHuXq8=;
	b=SaXCS1e4123JjHR2JEIM2GN+FJtuapM8XXhyi0vQU8m7IjgTJC43/uFeidcgCxU1ntI3
	 EOvl0q5wEZaZGY2yeCklmwbrsQsYwmm0Ds89PQSN8DbSmUcb30VDvAiaW9Xw8wWwlVtkr
	 zME4Cg9/e89qClkZFK3MLbr+qFoeqNl87Uc58vL/t+i0Sma+mbOeYXAAE3lsMv8/drv1n
	 rS2KUOBsHZU9jawCPnO5FcpoF7g8fJ1XbFZZKKkjURePannwR1GMYHmejt5NhDnfceI5Q
	 nQOlElr5iU6qOrMDPF3yQtnXXMxyjo9sbi6gUy03li5E9+H4ey25XeuxR7npI7WXbFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/2IkIWw";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 729DA606A688
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 08:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 729DA606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/2IkIWw
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so6906425e9.1
        for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 00:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496854; x=1798101654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+z2ACkxImmGcPXwkhMCcgSCt6oRaPAtHWOWgGmHuXq8=;
        b=k/2IkIWwF/T/57VUtymau/ZzTJ1ffx1mQuEvy1zplo8HGBcr8/3MNVfdjQhZJf/Ozm
         t/AXiG33WMcGhhikCwrht+NHOC7Z4fwort81v4D0qbUVTioeXq9eknSGa8/Ovlwa479S
         F64a1tYOX1kshc9dxhzYUoKc5lH9xt/P7LevHbFfUvx9moGqzav2T5cIDi/fMNCQVXGQ
         5A11ZRRl9T31XU+uuthOlUUPGgo2me8O91qUghRiBq4KMpRwntvHkZhdyHZ5HfL5uB2O
         Dbr/H0tVPzKjWZi1MExiQDKQ4o47HjMkouH/YjMkl/67vLOT/v/wQmHmZJU4eS9bJlza
         0bwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496854; x=1798101654;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+z2ACkxImmGcPXwkhMCcgSCt6oRaPAtHWOWgGmHuXq8=;
        b=DM8pp0VsxESlxalZjlTIr4Y7vZ4bJBOZB/CacwtWCMjPqaBABdFvNTzSlpcFfyCEW2
         +lGpxyBqhMGrgMjs790Ii73MWgMBKD8Fc0gTcmHBewuMGbcY8tbojfE0o71lN5dONwQF
         9hUfCrJh7YKz4jEbvaI4K1sPUc84Y2yhLl5ecPV/txr9nrIYGFOiHLNQPr8giR2ZOOtV
         sz6liZxI/cV1xSbIde8CQ2uipKRN6ojd4D3zqsaTPoLWr0mCBq3DatfWQmcFe/+mWx8k
         +nkZYPyyTIBgj4XPbAnmQfia5c8F1+k/ZSBwMLge4bjRTkOQUVLy7hRG6Az0vcJX8jlD
         0PHA==
X-Forwarded-Encrypted: i=1; AL+hErELazPSlNp1lyVGpSHMA09br/JHnnJC7KVYDl/CgsEjyMZ9WE3B35JVBZmqX9oViRduePcdty0z+UkliA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH/y+U5l/7Xv14oUMqWjOwKaDhoJGbEBwuppyhbk2SgLE+JAQJQ
	/DPZwL8qYRrFBRL2Ay6ZmoT7QGS7lnmmB4kNInSqsSVnsIeww07MZqrP
X-Gm-Gg: AZFdTZd8/5Zm/EfvF/ra1WoDh7xW6c9asXJGidlxEtO/tvfMrddGUk754PJTRcfo2HA
	Ay3H6IV/xaQpkVnejO8InV3Sr+nNyErd2acyAj4HXoxprHQvOh4Q9FFeltf3P5/VOpCu3bJE5tO
	lXKe8gPKphMA2RFaIVVFa6fUu8rgUfOpPbySfb+fwi5HjX5Qq4vz4XwMbDxD5MFFY/Baj9f/Tja
	cg8I3ArmHN8UtoUMCJRsPcbxR+ubjXOck6v4g/35ZaKXV/2F9Qgc6E9lxG2ruDU7YKXkbs+vsJT
	jIQGPr6w+uBVkzJO1nrlhBh0u3sVWxCjmtrmKLFrpUNALk7m6YUrk/IoTpU+lLqFQl1CqGr8jvH
	jWCL1spee49KP7jGl85Lxayst3nIrHndz6fTlfWAirq1FCunFil0ryXjtGPrjBSiuad+wSp0WZO
	yc1N4oKWLbNjRCyHNHiRzYEY86kYoMV7gI0ki65zGvxVjhCWp+ySho24u/s79PXYgvOrujXngRq
	TAZX0u/nndYdhI2S6FjecCvMM5Ox3j1+6rN9xNv6EqiyWjXjxQd5jHV3Y6KwQqO1H5uXPVxWP6O
	kXIltGUHaoX7gohyGNDUEQOCoNd0NCtiGndcXGCWtUEAgh2Jjf8rxKKa4+8dHxk2MjKlHl/jYsr
	M4g==
X-Received: by 2002:a05:600c:a301:b0:4bd:8fa0:17f3 with SMTP id 5b1f17b1804b1-4bd9902323cmr49563015e9.17.1797496853754;
        Thu, 17 Dec 2026 00:40:53 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6f9bsm10535460f8f.54.2026.12.17.00.40.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:53 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Ard Biesheuvel <ardb@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Helge Deller <deller@gmx.de>,
	Peter Jones <pjones@redhat.com>
Cc: Francesco Valla <francesco@valla.it>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Sam Ravnborg <sam@ravnborg.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	dri-devel@lists.freedesktop.org,
	linux-efi@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-embedded@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 4/6] drm: client: add splash client
Date: Thu, 17 Dec 2026 09:40:51 +0100
Message-Id: <20261217084051.4035658-1-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261116002156.1027726-5-maximpedraza@gmail.com>
References: <20261116002156.1027726-1-maximpedraza@gmail.com> <20261116002156.1027726-5-maximpedraza@gmail.com>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Thomas,

before you pick this series up: I found a bug in this patch, and I am
about to send a v8 that fixes it.

If the device is unbound while the firmware request for the BMP is
still pending, drm_splash_client_unregister() waits for fw_done. When
the request fails, the callback queues the work before it completes
fw_done, and the work can run before the second cancel_work_sync().
It then commits the modeset to a device that drm_dev_unplug() is
already tearing down. On virtio-gpu, whose virtqueues are released by
then, a GEM object is left behind and drm_mm_takedown() warns:

  Memory manager not clean during takedown.
  WARNING: drivers/gpu/drm/drm_mm.c:965 at drm_mm_takedown+0x48/0x5c

The fix is small: unregister sets a flag under splash->lock before it
cancels the work, and the work returns early once the flag is set.

v8 also carries the fix for the issue sashiko reported on this patch:
a probe that finds no connectors (an MST hub going away, for example)
leaves the modesets as they were, and the splash set the old mode up
again on a connector that may be gone. The modesets are now switched
off before every probe.

v8 should be out in the next few days, once both fixes have been
through the full test run.

Best regards,
Màxim
