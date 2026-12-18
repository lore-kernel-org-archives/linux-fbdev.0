Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591134;
	b=fGbnizxPilxdxMjj7+SCjE61tHgQFF+Hp0IcRvZZL/vDAc7CmNlppGySrxKNBvn13Pl0
	 j4V8zhvpT5PjcZkZN6fn1uMqESJhFqLKi+sno3EPQ4u9zjAUNS12TOhfRF+UctrVDU1Ve
	 itP4hEx6sPL2h0SHJM6LZElhDJqxzv1TViqKBiPFiJotCku4SWDyjugwoZmjWF57GszMX
	 JHVvi0o9xB59rOiyFL1uJN1LbNHtA/aIIrTLSiBOX7Id5N+tX4R75D0Bl3+NorbeHKKzH
	 SrT5LliObx+KPULQgq9DxxyCakiT5Dcc5qgiLY99JxefUfNwe2aqsp94RcJm7umTbDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uREsKIEDczdDVdj720bXK/T41S+3ar5PxkrrHsI/TEM=;
	b=DEKl1rV3AfDDKmxoAdqUJiT2zq/vTdg5eXvLjoO4rPJZ7OEbO6Vdfk0QSrTka1Ss2ay1
	 cTxn2AvD8q6NaDO5IUNV8/cqhmy25JCDaeJYOL2jKkZxhdFkq6kzjBRNafyrOuGAFzgJb
	 tcfUJKZALDuilQEBj2azhcttc9o0Mn7yAznkhn3RiRs2S7yTP7JcQ+emPgaeFS/wVr0w/
	 6oJGFOwnwhDsK5J9l2gW13ISqO6S4PRBiK0MZy9CXFApK9IDFmJqOdiUqPt+7qGDC9zTQ
	 o813Wtw454MDYR3b0cQ542JMKJ389mVhCXaJB1ixKDhJ6JMucH/4yZxvHBu1Za5EnrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmDBLBnm;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCA9606A6B0
	for <linux-fbdev@vger.kernel.org>; Fri, 18 Dec 2026 10:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DCA9606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmDBLBnm
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so9283245e9.1
        for <linux-fbdev@vger.kernel.org>; Fri, 18 Dec 2026 02:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591133; x=1798195933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uREsKIEDczdDVdj720bXK/T41S+3ar5PxkrrHsI/TEM=;
        b=fmDBLBnmNONyhRjNeiBVoi2bTz58BytpSlm/ph+mfMpxd+ajrVwMHIC8cX1Yj5qH3T
         4zdi34qmE587A5TjQMNZH3qNX2eKPYRDqvXgtWuDtLavaV7IOa3exWMFC+qGUqNILWfk
         N8td9ouoFfOMyfpI3fUQ0UwYQZ9CLrJvrpBTCLTWusUCzFPD+3jZHU+cUU2SxKY0UbB/
         JP537hN5DWF8X6Vj9M7kMKklIGYyYfC+c1l+2wjAHgeKOjP9bSDNkOAI6Z6y7gD9yauX
         dJvXkNMU173d6ISPupY2/uc4YXLmyBjIslXjDmSYCX/8Wwxf9zlGfZfeKaTxd/wetXCS
         8nLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591133; x=1798195933;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uREsKIEDczdDVdj720bXK/T41S+3ar5PxkrrHsI/TEM=;
        b=AR041ZPcrvoKIKCQzpdPNTCK7pEgIIE+dJ28SH2Ov2oS/bq/ZFFMuohmAd0tI+OVCE
         BwN1xCPOXBP7/vnS8KJocUS7M/e+psepdWZ+ZehZkIIOsqA5uX5UH3rv7GQHkUwU5dTF
         RpBKOk7hkZOWGMMIsx8+ziCEFFgkUo/ggdOHKGSwkBT49Gksr9wyMmJ8JGNctXnM+Mwh
         xpVW6UexN/fSHwvfG1UYf04zboHMrai/Fht/5WP7LsqRrxdmT8ZZDHGSsEfHXDx2QEwo
         Of+Pu1BMIGJEpovNrqn9iWuD7APPNxA+vDlfsOih2hjqWymDQ5p0+1HDBnyEiB53xeVn
         D0hQ==
X-Forwarded-Encrypted: i=1; AL+hErFEvW8SZM5NxFcsIrznL1Ag+EmM+YwrzIrCxscFiprOoa+TXsrGSKdm+WEWW4uUB0LmlHH2jir5x9S3oQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFgPXAIIpXwNoHqSmnk3wEmDIhFfXH939SiGfE59ioadn/5r0zu
	dKy+aSoiqdp3OzeVWGp1liVNzD2NWPVB2OEn6f8ADOtZ5grrCYHTLG2J
X-Gm-Gg: AZFdTZfkX64cMYoP/GW8MbPjZqkTfC2lSLJyPm9JdY8bWtRGXr4G7ZEfOUMZQQDmSEO
	YKQ6p/8BPtfweOH6ue2OwcFxe2Ibi8WiPcwbv9MZa0g5UeW1c6SlmQKfUJ6oHRADtOHQpKQCbkA
	ru91Y9GKFHS9FKDRXlQZYYDDNL1h+sogHk72lCVFWFs6A/+Fh/thgPa4xjW3ajcZaR7c00iL5wf
	aZddX+gS9z0k7a7n2dc3xp2ES1tDuZBLghjPa1skVp3kiZuBfCYM8u6ypwftFBLxhPBOsMKcb2+
	37rX8xifQDar68JjiKD5KIc9LIqJD9CoQLpaT0kQTA+cnDd5kcpEhZTz0yuupuZ0/11SnV0rnR9
	c79tc+hjGol9RBK9VrwDlsjPTE1CKoikHubz+AlvQ3CPb2drRzqGplRC9R3gF7r5CavcQDuBK7B
	WVj3eQ7PP7b7lW+VDLMZt0ZMtuM7A8etqi6Zre0j1ojyGHx8aON546TN9bYzpNZhqHCVhj1Txcx
	XYD9FP0FX9ZNGVBFUae/UODds0FY8YQ4LIfe2IGZbASuBqdBlcETZralybfDKgzpT51pYfisiE4
	JUnDxN6tXxcBWC2TI5AuorKaIVaPsIX2S3vnNpYI7/xx2SqBGPET+U/jXvmAqSua7MXqQjq7emc
	ZZA==
X-Received: by 2002:a05:600c:4e08:b0:4bd:a137:ec20 with SMTP id 5b1f17b1804b1-4bda5f6a0f7mr25207265e9.26.1797591132725;
        Fri, 18 Dec 2026 02:52:12 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:12 -0800 (PST)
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
Subject: [PATCH v8 5/6] drm: docs: remove bootsplash from TODO
Date: Fri, 18 Dec 2026 11:51:59 +0100
Message-Id: <20261218105200.1179158-6-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218105200.1179158-1-maximpedraza@gmail.com>
References: <20261218105200.1179158-1-maximpedraza@gmail.com>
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

From: Francesco Valla <francesco@valla.it>

Now that a splash client exists, remove the bootsplash task from the
TODO list for the DRM subsystem.

Signed-off-by: Francesco Valla <francesco@valla.it>
Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 Documentation/gpu/todo.rst | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/Documentation/gpu/todo.rst b/Documentation/gpu/todo.rst
index e6d36f8da086..5e987e18bfcd 100644
--- a/Documentation/gpu/todo.rst
+++ b/Documentation/gpu/todo.rst
@@ -756,23 +756,6 @@ See drivers/gpu/drm/amd/display/TODO for tasks.
 
 Contact: Harry Wentland, Alex Deucher
 
-Bootsplash
-==========
-
-There is support in place now for writing internal DRM clients making it
-possible to pick up the bootsplash work that was rejected because it was written
-for fbdev.
-
-- [v6,8/8] drm/client: Hack: Add bootsplash example
-  https://patchwork.freedesktop.org/patch/306579/
-
-- [RFC PATCH v2 00/13] Kernel based bootsplash
-  https://lore.kernel.org/r/20171213194755.3409-1-mstaudt@suse.de
-
-Contact: Sam Ravnborg
-
-Level: Advanced
-
 Brightness handling on devices with multiple internal panels
 ============================================================
 
-- 
2.39.5

