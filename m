Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530598;
	b=ME2nkd178NVUnsQC8fDB/zLy8MrJ663TP0OHWcqbNiVQaTy7WGbh39JSNqu5f5BaTiH4
	 9SnnsFvtvhDdZ11y+AtH8t6RmR3OSBEyXfvqgeQITF4wn9DkEwmyV2lZQ985rdeMFw3GH
	 BWXnOjEVnMjphxC27SO1NB/LwqNXYuRnC4LXRLVBFLzkNbc+KT8PS2tNzwY6HHmGNX+uW
	 lhSg84uA+TaY975G9HJBBJMZrDJvtRjqLiS+ATgD/taQfz5f3vPsA3S4zh5Nz9ffkO0BG
	 aQKxjVfOgBei8Mqmgny2oobPs5sLcuM9SCGzj82jgDl0Dn4Uq0nYYwdZ4fbNe4FgxfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530598;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=JE6E/pd4EorfEkVVngeuK9cBbsKXoyXSCvn54xy+pVI=;
	b=tKKdZn+Eeierjx/suyL4gs3pyYziaZX/fSOe8n8Q0TLO8+IaAQvPuMQ7I2wf8J0GLNuA
	 PPlYFtCQn/nu8/fZWkZAYAm4JfXTS/Ab+RoARP95SsLhrHbFpjGfy0Sv/qIbwva79ZVn1
	 cK2+eARqcra3gC7XdgKyhe+XXEMLpW4dMVk7DuI6KHux0eUrqKqA4ydF4zmmXMjONdsf8
	 ZQZP6y/zCHU9cyv1J4luZ2niTdcTKzrqo0iYTfRaluZsMhwpvg33dM08RYfASxNljPsyE
	 eB9Cpt/9RxYVdMQWFYFtXVGCciva/GnioJC38zOQ97Oz963A2nR/mgULwpTToNp7bDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=D3BKNC3X;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CFE606A32F;
	Thu, 17 Dec 2026 18:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2CFE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=D3BKNC3X
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 8DB874E419DA;
	Thu, 17 Dec 2026 18:03:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5B8AF60439;
	Thu, 17 Dec 2026 18:03:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 654DF103C1F48;
	Thu, 17 Dec 2026 19:03:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797530590; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=JE6E/pd4EorfEkVVngeuK9cBbsKXoyXSCvn54xy+pVI=;
	b=D3BKNC3X1TuE1UdPAd7epuM742hrzqFX1erNiFBEGgLvw0dDr1KDssFT7EoYYj5ubtbfUN
	lyPMmz0p221xN3ijfToWPWgMH8ceTKmPSeybwukxCVY9Y8G/SQGbyTow40IZyg9QylD0qz
	wucp2oFg6zFePuTmUZrFg1Rn5uCeDMN+4J3pUT13cwgfinS4F8t8iSuEAw0ny9a2O1x+Ui
	/6c6ua1O/0moROXrPtIbLtrpsvY6Vr30xOAujvrNs87sk6CjikpUUHw1biq7RTrOQlShKO
	xwFomj3NFUY+tr7wjBDDSTvj0TxqRtKjW5SVeXanUO6albG4MlDNwj/TtTN1TQ==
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
Subject: Re: [PATCH v3 06/24] drm/connector: Remove
 drmm_connector_hdmi_ini2()
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Helge Deller <deller@gmx.de>, Sam Ravnborg <sam@ravnborg.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Diederik de Haas <diederik@cknow-tech.com>, 
 =?utf-8?q?Robin_R=C3=A4ber?= <robin.raebi@gmail.com>, 
 Igor Paunovic <royalnet026@gmail.com>
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-6-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-6-3e838d2231b2@collabora.com>
Date: Thu, 17 Dec 2026 19:02:41 +0100
Message-Id: <179753056173.816964.8392567450260675292.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 17 Dec 2026 15:08:39 +0200, Cristian Ciocaltea <cristian.ciocaltea@collabora.com> wrote:
> All callers have been converted to the new drmm_connector_hdmi_init()
> signature, so drop the transitional drmm_connector_hdmi_init2() helper
> along with its declaration, EXPORT_SYMBOL() and kernel-doc.

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

