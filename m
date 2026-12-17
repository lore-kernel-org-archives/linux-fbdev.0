Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530590;
	b=DXxPtUTypDftCesOsPBZdIiGpobpSbZowRBa3e6LoNXE/pF+Pim1nXK++8Fsw/mp9vgZ
	 gfuArI/EAUb76KntjpnRmnRht0UTuLE8CdnUwxlqvcD/ORLG029GUdzs3LfN+Yi5Vz/KM
	 V3EZ7MWJVW27IO8NLOg+6PMo5bROKFYRtqr7bYJrZCZdNAvrBWYmOnC+KS/HinfMzycNr
	 bTHYGetYj9FODLLz/PzQ7rJK7luHv/RWuxJwBg2TkBE31NXDMaCW7ZIKDSDclZitZvaa5
	 Oriqhl0mW3mymTtZymkXrinOjPXMx9lcvjbW6dp0RsWSeh5GO5tu0cH2/bQNrfvy+dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530590;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=0grDnlW0sBXeDZS7umJyaowQvWTRROPeKITum3XTFYU=;
	b=el5dIh7UaIUsh/tKkPKu2mkbk2Q0UWoap5D7MbDSUwfVOgA67+ms35lwxJUM/5mTgP/o
	 KZqGZnn22WdJg6Jz31n8R0jDQeaKaI0VEqqWSoCy2mLsGomrXrwf+9zfF7Ul+Tl3LFm19
	 l+02IqS9RE8968mzkqLAyHf5cy8pKGWthYiYQzCt9XRGoEK/tzGTfkVRIWYLsXVELH5Wu
	 6L/jaL/Qyoy3/wi5tkAwBPZLb6F1NhqbnO5sDzA5UbUo7tkiGrpncGpG/BVIts2DT84WC
	 LyI7DgQqEpCGgyckuRq/Ti0tdWUWlyV5KJNWVmUn0ov1YX1Eczcjyx6lufsR42LEI+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=q72PvHrk;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4631F606A32C
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 18:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4631F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=q72PvHrk
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id B2030C072AE;
	Thu, 17 Dec 2026 18:03:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 10EFD60439;
	Thu, 17 Dec 2026 18:03:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C14A2103C1126;
	Thu, 17 Dec 2026 19:03:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797530582; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=0grDnlW0sBXeDZS7umJyaowQvWTRROPeKITum3XTFYU=;
	b=q72PvHrktLIjUC78mdxSH/Tx3P+oygNRzkLwu1w+smEGZtPABkggZkDTkH/HH2l5+HsLIO
	c0mcijgGimf5X10LRBiqBcSmJVAdqCCOLgJDTHxTRBeJXK/ErDHQksUURyrxD42pMHpksE
	YrBvXfAZBhrNbLYwLhLFWaAbftU5m0wGUNnYvarHpd1e3Jg4A8gMLoluQ5bsc397KG9xCR
	08V133qnDT1shlCxI0m8Y0p3ahC22uJSTayL8VLlGQ0hU08R7hVCjNKo2NN7SIU6rMkAcR
	826UxfLNn6/hbO1ZvpDMl/3xxorYtG9Q9bj7knQ9DRWoPZZpYIdnoIbBZCOixg==
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 05/24] drm/tests: hdmi: Convert to
 drmm_connector_hdmi_init()
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Helge Deller <deller@gmx.de>, Sam Ravnborg <sam@ravnborg.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-5-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-5-3e838d2231b2@collabora.com>
Date: Thu, 17 Dec 2026 19:02:41 +0100
Message-Id: <179753056172.816964.16625364899034077756.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 17 Dec 2026 15:08:38 +0200, Cristian Ciocaltea <cristian.ciocaltea@collabora.com> wrote:
> Switch tests over to the new drmm_connector_hdmi_init() signature, where
> the vendor, product, supported_formats and max_bpc values previously
> passed as arguments are now provided through struct
> drm_connector_hdmi_funcs.
> 
> As a consequence, the tests exercising those values can no longer share
> the static hdmi_funcs and need a modified copy of their own.  Since the
> connector retains a pointer to it, such a copy must not live on the
> caller's stack, which is gone by the time the DRM-managed actions
> release the connector.
> 
> [...]

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

