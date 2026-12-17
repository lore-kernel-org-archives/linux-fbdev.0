Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530578;
	b=Kvg5bCrfexQwv4xy1La23B2s2lbvsZTC6q46rC55f3Lj+RoUrf6k0TCjRirAEAfPvZSy
	 HhuFUexKORrONyb8Q1f1RJs+yuEodG20bbAxqLg4RJqm5hRAb0csLnQgF2FXfAehYkXvy
	 fzATfgPhyCMbBbuOsPdqPTbs1mtar8JIsGBIlKFkcVJwMr6Q9aQzCSB2QPYHqREjqpue4
	 ssje8FioUAhAsq90n0mglrfsxtU0mruQyk4H8ztUoClpEblu2LV8Ow2z7DAshYcyBOSfN
	 pgexF1qxx82rF2nfYsqlenUGqr5MOWFU/jponhwIGwuFLgzA5x89MHPc/vWwZTIyqew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530578;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=HuV5C10oSylSEWQZhs/aOBqe6FFcNb7WsYCAP5p9DFk=;
	b=YDdkG5ETnvM/mLYFV1dCs0gxp2NDIANH2RB5IefZy4oLh6rmw5IcH1pHmvUHVLsSJuE/
	 jU5Mo9NRFLvZDMkvCrMI8m0jAypAqUjYlUq/fRR/LekH4qXqv05LKJkvxVFjDdhIu80kX
	 uc9K4x0oS5yrs8Xvf58M3ibAwSWXhD+x/OjXipJkbPC93iADvc/LsyD3iHscw0qy725Vm
	 V0nINH2d1Qe7j/ScXQlJQzJUGe3HTwOvA8qhXQCX5eZO1fue7ym2SIIR/VjoAdR5hxSrG
	 iAnXgc178UUb+EYQ+kegnUCP0qG2133mPRKn3/3TJZFbGQuE12SKo29YWBwdXxxaE/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eHsCNPUS;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89AD606A31D
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 18:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D89AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eHsCNPUS
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 2FB631A1B08;
	Thu, 17 Dec 2026 18:02:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 02C5560439;
	Thu, 17 Dec 2026 18:02:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4C6E3103C1126;
	Thu, 17 Dec 2026 19:02:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797530569; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=HuV5C10oSylSEWQZhs/aOBqe6FFcNb7WsYCAP5p9DFk=;
	b=eHsCNPUSoTe7Oeil0CYibq1Hbb9FYohrjNH0H5LPIusH9h3TZnrkTscm3N4yWae0b6rrGP
	huAKrXdZOPqx0/KOVY/Fc5xHdnENoQ/6Ts7zViN7QvOrrzqvl6FzUTw3ShXu1KY78O8xDv
	KhI4xU9zlAWyz5uDBINk5XfCt7ie7Sp4kESkedtVrRbvZ21QW0JuQiIqxylAvLalBfnD+P
	I8HplAtehA1swLmHmTr/sf7C6l8kQfhyntFYQlEaM5xEzqJlRmHWFFNTz7MgmrzCZdDyw0
	VZrhZDZBh1ijZIvmc9WrbyrGgkb9IQlGafx2V01eQ8WiBX36zSIZAMfokGk64g==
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
Subject: Re: [PATCH v3 03/24] drm/display: hdmi-state-helper: Drop
 drm_atomic_helper_connector_hdmi_force()
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Helge Deller <deller@gmx.de>, Sam Ravnborg <sam@ravnborg.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-3-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-3-3e838d2231b2@collabora.com>
Date: Thu, 17 Dec 2026 19:02:41 +0100
Message-Id: <179753056169.816964.6630171838785723009.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 17 Dec 2026 15:08:36 +0200, Cristian Ciocaltea <cristian.ciocaltea@collabora.com> wrote:
> With all callers converted to the .force_ctx() connector helper, this
> function has no users left.  Remove it.

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

