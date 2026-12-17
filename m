Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530608;
	b=IUgksiXyvkXFcyZNDzzG3bHmUvC3ax7XlDrmdk0uKydazXbIJj1ebwXYZZfWtpgvMN5K
	 dhKnr/hd802FI7rs+vABEldaMdc8aPlqsb605XZeDC4KWDpihuRFyz8RaMOv5ywb4moOF
	 OQHHBBl9E0Iz0Z2UT1/hYyab0Uw7ymequNG08e+vjE3d4PGDSxBO7PDEErQGnJMNqXQgr
	 cy8NJ38OjJ2xEUI0WX69l3Ay3F0lTTObwGMBVoAfgFFmps+v5jrp5kVqUwvc2NgkArx/b
	 /Lx0YanCjURJiM4u6tr6bI73B/pMZtY2MZf3wAMTKwpSrCJV4UuGWWpsW/rhdxeuI5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530608;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=vUr5ljyET1YDWR+212I5Ffctpy52s1TGa82L8IvjWBY=;
	b=ycdXzl++s+HBcHFva1uXO48Ad2uWFnD8GI2z94RLM769UkJyVhLYW17G1JNZRFl7kNVP
	 /rGkfUdRnGINs53PjOlhWsNsKnjApqn7DydLkdOeW/OBnDFu7ArjWjOiL0+8c6NwpajUG
	 PmXHWnUNVSFmk/pJMR8eeECQUQXQCIgr/Dj1lG/qEVwZrVcUINGmVNyF+z/rnEQsQviNv
	 fzMabyWcDTh3gqJgtl3q9sHXrI7pHDcMFez/gIXcZgRDMgJD+tkCN1aTJ6RxI94KSAXSw
	 OW/M0FxrF+LQYCDW8XNbBde7spcbg4ULhGn6fSfFs9q3KGJVBrMlDx0lcc0dHokPqWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=STo5qTfc;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 375D0606A68E
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 18:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 375D0606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=STo5qTfc
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C67F74E419FA;
	Thu, 17 Dec 2026 18:03:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 94C5060439;
	Thu, 17 Dec 2026 18:03:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C5DBD103C125F;
	Thu, 17 Dec 2026 19:03:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797530605; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=vUr5ljyET1YDWR+212I5Ffctpy52s1TGa82L8IvjWBY=;
	b=STo5qTfcWDSoC3ZVGaFS2kvQ4lrwXD15BaWlUb/xv4MVIhY3hAKJMYeDMDlgMnukKzz/5V
	2QPbweqOZtZmx+cC2FwZR42dq24kCKUGcLxtI2pg0CRTVFdw7xceAHzaJJnvQIevbhnIxh
	zXFutllDjpzuRdctnVYRuPr4anuH1LhGCIf67Adg8CM8n39TFuNOuKWWn8A4zEevpHW4U/
	ZrZJKzX3SvqqFVvCVhwFRalSs0ps4dMNB9GVZMQg20/ffqV5ZMJzqOphkZHUKOveW3nj3J
	nES8b6fkeHrJqtk2IOkBrOaNML2AP4nP59BwET3kfawikstLJvrlZUGjsGOVCw==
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
Subject: Re: [PATCH v3 08/24] drm/connector: Drop redundant hdmi
 supported_formats field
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
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-8-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-8-3e838d2231b2@collabora.com>
Date: Thu, 17 Dec 2026 19:02:41 +0100
Message-Id: <179753056174.816964.16834606539047896529.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 17 Dec 2026 15:08:41 +0200, Cristian Ciocaltea <cristian.ciocaltea@collabora.com> wrote:
> Now that all users migrated to the new drmm_connector_hdmi_init()
> signature, supported_formats is provided through struct
> drm_connector_hdmi_funcs, a reference to which is already stored in
> drm_connector_hdmi.
> 
> Drop the redundant field from drm_connector_hdmi and point its users to
> hdmi.funcs->supported_formats instead.
> 
> [...]

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

