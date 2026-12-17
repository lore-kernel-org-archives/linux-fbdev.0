Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530616;
	b=lhxV+S6yUMWHkkIC58eITC4nHMyFExdgUUjMBI+BYakSn6EZbFIyQASb/PNZJzCcGvsM
	 yVmVI7mDELXIWPTQn/mKAvtrvkKpdIXyzmvhoq5odtOa0zxI8+lntBD1RSTb150d7TTLn
	 rfQKIt1wge0Kvp1Iu1KtmLTUFBjXqORFgEYRclI6tkzIOQQia/6rruhTuNHFomet08tNe
	 fAURuECqF117hGNKNGUBRxsW99GtsshLgULaEE2qeee3udWO+BFEaB5g9+L6JsD/xBIHo
	 7OJAkh4a7wcuA8VVFg+Hp/qxDOHc8hugfbTNu4mm6rpobzdnLizWIIIilX+QZXGnr8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530616;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=P0dROed+bW79b9hBk2QePvNFPCv8XhzHouS/0NmUIq4=;
	b=DnacfIB3RuS0hPHNP+fEHwc5ynT3wXByomxAhbKonrAIUlbyKNWVCJmqX1n+eYAdxJ7M
	 E9cgds/Q1QLl3H1H4usGUBDXtoNMnGBHoyYGDjYHQKQg9bHD1s5bhrF4hiecv7hKsXx5d
	 U6YXBOllDqpNm8l9MXUa4bqAJP5dTuKs8SHdKEoj3Lp1yL76kX44stH7ALqg33GuQa4PU
	 U7ctaxz8FPoz4IIr3zRZ/oLBOSHtg7fymsKhV22bu+4S9t1PP53/g+AH4RkxeLBpMLvu1
	 C/p8JdHku56Ul/aSrkk7UFSh4l+N1lEbCCgnXrs6L+XEsgd25eF7a07O9wKq3OeCcmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PGyOlEHj;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2588F606A682;
	Thu, 17 Dec 2026 18:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2588F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PGyOlEHj
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 0A1091A1B10;
	Thu, 17 Dec 2026 18:03:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CE5E460439;
	Thu, 17 Dec 2026 18:03:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B6788103C1F48;
	Thu, 17 Dec 2026 19:03:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797530613; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=P0dROed+bW79b9hBk2QePvNFPCv8XhzHouS/0NmUIq4=;
	b=PGyOlEHj9++ewOVkSq5CX9CNiLQvseOCdr2XjIJhJvfSL8s1CLReVoUGAPOMc/+kDwrSG7
	4tzgVn2q4MGqHSFWnGrTdoORTw0h8VB4AVc8ttz/kEalkcHREJ7Ces0QpYlCDXXCv4rvDW
	ClpdeTlKvE2lBIxW+fAIEo6QIALH9edD9qw0UP6jRPYzheX3IRvRUafQhl+znD8BrhbmJA
	NAb3DSwvmx8Lek8M9gl84ctSpTqzqqlXlBaIkC//lTuL/28v5qf78Ga5CNxzBhm464coKG
	rWcnEmwt93Gr7abMuR7EwCFNd3ayUw9rRVD2OyOTTyKuEsseP42NMGRr16mWZA==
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
Subject: Re: [PATCH v3 22/24] drm/tests: bridge: Set supported HDMI version
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Helge Deller <deller@gmx.de>, Sam Ravnborg <sam@ravnborg.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-22-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-22-3e838d2231b2@collabora.com>
Date: Thu, 17 Dec 2026 19:02:41 +0100
Message-Id: <179753056177.816964.14302017590891775543.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 17 Dec 2026 15:08:55 +0200, Cristian Ciocaltea <cristian.ciocaltea@collabora.com> wrote:
> Bridges using DRM_BRIDGE_OP_HDMI are now expected to also provide a
> supported HDMI version.  This is not yet enforced, but will become
> mandatory once the migration to the new HDMI connector initialization
> API is completed.
> 
> Advertise HDMI 1.4 as the default for the test bridges, since that is
> the highest version that does not require additional initialization
> data.  This also avoids implying support for HDMI capabilities they do
> not currently model.
> 
> [...]

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

