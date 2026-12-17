Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530614;
	b=J432l8Hd/TxV5I5dwFPt6KlT5L1Padp5t2Fcu+8WB6lWjf1EtecqXCXA0fAIKZywbvyz
	 YDuYClz0F+dwqztFWZS4ctSowxxbaEs2vJKLmz12suZYZdaNEaLcqewGVt2in4lTxUd6N
	 8pFxdprvO3EPKAsokftYpyKCjwAEgCxAAVQ2w1X7DAOSnnH9V5Rh0nHC3izp5Y0w5R4cT
	 7feKV5oJzhA6iHTpSIvGgM0ZhkDWzlAbAVFGAK5m3PJPNSJfy8NDOcErUVubx/0S5xUMJ
	 FYIlQywGQJTrL51V62w53bmKYzwT+S86+og4GkelDExqyfs1HPR4PaXF6Co1F3oMS4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530614;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=7P1OxhlmFGvZRMt2/2KDlBf2KYLOI3GulI+U5Iv9YzU=;
	b=bz/UFS5P1UfCaVHWWx6OcQ+3jGCFHRdI4NHCvwai+uUVa5fEUB+f7/HRR0+MOD0QhEUY
	 5o7yG3zS213StSC++6KVi7ADC5s/x9yx9L3+DqrBIUJACmGNnFJ8+2aot6Gp1ihOVlnWu
	 hErJRmCo9KqaVm21qqEqw+0c24EltYSPILql9rIiIQ+RbXxAzM2NEWiCW1YcHVUmPRHuY
	 P0LYHeMLVz3X4/KFim/7NDrdk6neg22YICcJW135XQ3JtQ3aETzb8n5feHIavtNj8az2b
	 lB2tYrFghLzo4JytbA1ltL5hTX+g4orgsKMdNKWDOOg4Fcsl8VcFwQ1UveaXaLv8oGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ot1d5ydf;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82C4606A33C
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 18:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C82C4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ot1d5ydf
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 24278C072AE;
	Thu, 17 Dec 2026 18:03:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7B7AC60439;
	Thu, 17 Dec 2026 18:03:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 32BB0103C1285;
	Thu, 17 Dec 2026 19:03:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797530611; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7P1OxhlmFGvZRMt2/2KDlBf2KYLOI3GulI+U5Iv9YzU=;
	b=Ot1d5ydfOVOGFXfUDE0AeNiqJkaH/Gf4Nh3fxTI8+sfMd8SHDMjg+pQOSxuNUe9N7nmaw3
	5GcfOuKAfuEUQCMvjkF5YQ+oz+4Q9Dxua1spQJmNKhR5QuSFQpsBYU/uZcTaMlqbjo6g5j
	H7lxDzeo9EbbQ0SWKuPuCdc6X18pccqd0H+01Id7AETTdlKFiUqhDj0xJDocbaO56zRc59
	ZkOC1EtBR/sAbYG5pFd9CRJcrlG+rB0q8sCBAnhI2XLsqQ5HK7fciOQKCeqiIUJiiGAXNG
	IStrr5XDxZrlyY7wBXG1UjcFwDuWNdqT/OTg0iVsPkedxInUT6yn0BnFG3yVxQ==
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
Subject: Re: [PATCH v3 11/24] drm/connector: Fix comment in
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
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-11-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-11-3e838d2231b2@collabora.com>
Date: Thu, 17 Dec 2026 19:02:41 +0100
Message-Id: <179753056176.816964.2875101421285055443.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 17 Dec 2026 15:08:44 +0200, Cristian Ciocaltea <cristian.ciocaltea@collabora.com> wrote:
> The comment related to the computation of maximum TMDS character rate
> refers to a non-existent caps->max_tmds_char_rate, a left-over from the
> early stages of development.
> 
> Update the statement to reference hdmi_funcs->supported_tmds_char_rate.
> While at it, replace the incorrect "determinate" with "determine" in the
> same comment block.
> 
> [...]

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

