Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999480;
	b=wY/xXfEHaoxySk/LyKIqvp5llu8+GiPy2v3WgUFOxN0OILN3yDIQiTqUPoJcfAoGPjHL
	 bL4PDgZRRY5/8QTGWKnG0qCq4akL+EdG9ZlqVTYdLmocK97wX5uZvgvMECo4tTbzBlHLk
	 J9Gh1wCtG2xpot45U7GYnzKCHfGG89o/sbfMdcNwwAbCLxECVjbuG2yzeGpjyV+xlOCJF
	 AQcMWuzNCxCB3kfHK+/gyUV0t/FacPIEtyhp+RvAh9jRgpToP+H84cqY4O3PE6t9U7+Fe
	 rgH9jAKFdq30RoT8Eo8lzaq2SHfRYqeBrjrdwWwFbF/4OLCI5kah7Hlq55yq4NsmRUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999480;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=PM4iIP08VPPuc4BcHXInofd3DuSJ2QL//fcS3u5gD5E=;
	b=SRwSlhLl0FFPZi3uhKrpi5qwSJEOu0PBX642fSL8LVQRToj/dIQJaVFmZMaBpIOj10qD
	 488Vbxd21iY0+Oo8ZJ3OE5GceAL5EBXa6CmVoguVtcc+Pj6MVqjLT034VIB3eytvq89n5
	 a/J7wwPUdr/96+7OtmIH2PLLtNzrbVK/TT4or0t8vqtkOjE0Og7WpMvP+6/slNmN1S+qQ
	 hskWFjVeDYm3JC+D+oe8i6EBFMGWtDnBi3OEM0zwk0w7IzMjtbzdc2qB6qLpR3ztsfbAE
	 gdKk1p2rofkSnIj44j6I80JWizzpL/JIwnTwuxin7gqh18/gSOUDbDqfv46TIY8NBZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="GNG4L9/Y";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C49606A31D
	for <linux-fbdev@vger.kernel.org>; Fri, 11 Dec 2026 14:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81C49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GNG4L9/Y
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B53014E4196D;
	Fri, 11 Dec 2026 14:31:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7BCAE60223;
	Fri, 11 Dec 2026 14:31:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 27F0411ED0B09;
	Fri, 11 Dec 2026 15:30:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796999471; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=PM4iIP08VPPuc4BcHXInofd3DuSJ2QL//fcS3u5gD5E=;
	b=GNG4L9/Y71tB9KI74EzZJS5K1QE1d5aN5AGDvqsHjRdBsJpitcxBEU7rM6lvDa4aG1Unj8
	1CqgdLZxYEy0Yez+ynHeGbCKLlIJ+t+JstuezOchltczQcIDObZDOmgV991GbpTLtMzova
	zXrBULrxEHYX5QFwsYFH5xYY14TdjT1N7RY2SZNCn39DuECUWZU/8pFHMUaN0td+IkuvSZ
	oyZzHkx++aun+bEOfmEbME4jeRPePrinteIuTpG+svzPjAjA/Zv93sI5iTod1nq/sslXoT
	jbldR2lfJrWupid20jzlY+wtPI8oyo5i2aPoLZSljYhLGnmrhrUGJtJabtHgRQ==
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 15:30:56 +0100
Message-Id: <DNHZ55MGHEJT.63GMUGXRKY9H@bootlin.com>
Subject: Re: [PATCH v11 68/74] drm/connector: Remove
 drmm_connector_hdmi_ini2()
Cc: <kernel@collabora.com>, <linux-kernel@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-sunxi@lists.linux.dev>, <linux-rockchip@lists.infradead.org>,
 <linux-fbdev@vger.kernel.org>, "Diederik de Haas" <diederik@cknow-tech.com>
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Dave
 Stevenson" <dave.stevenson@raspberrypi.com>, "Dmitry Baryshkov"
 <lumag@kernel.org>, "Andrzej Hajda" <andrzej.hajda@intel.com>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Robert Foss" <rfoss@kernel.org>,
 "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman"
 <jonas@kwiboo.se>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Luca
 Ceresoli" <luca.ceresoli@bootlin.com>, "Chen-Yu Tsai" <wens@kernel.org>,
 "Samuel Holland" <samuel@sholland.org>, =?utf-8?q?Ma=C3=ADra_Canal?=
 <mcanal@igalia.com>, "Raspberry Pi Kernel Maintenance"
 <kernel-list@raspberrypi.com>, "Raphael Gallais-Pou"
 <rgallaispou@gmail.com>, "Sandy Huang" <hjc@rock-chips.com>,
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, "Andy Yan"
 <andy.yan@rock-chips.com>, "Algea Cao" <algea.cao@rock-chips.com>, "Daniel
 Stone" <daniels@collabora.com>, "Liu Ying" <victor.liu@nxp.com>, "Phong LE"
 <ple@baylibre.com>, "Helge Deller" <deller@gmx.de>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20260901-dw-hdmi-qp-scramb-v11-0-bc12954a0688@collabora.com>
 <20260901-dw-hdmi-qp-scramb-v11-68-bc12954a0688@collabora.com>
In-Reply-To: <20260901-dw-hdmi-qp-scramb-v11-68-bc12954a0688@collabora.com>
X-Last-TLS-Session-Version: TLSv1.3

Hello Cristian,

On Tue Sep 1, 2026 at 8:51 PM CEST, Cristian Ciocaltea wrote:
> All callers have been converted to the new drmm_connector_hdmi_init()
> signature.  Remove the transitional drmm_connector_hdmi_ini2() function,
> its declaration, its EXPORT_SYMBOL() and its kernel-doc.
>
> Tested-by: Diederik de Haas <diederik@cknow-tech.com>  # NanoPC-T6 LTS, R=
ock 5B
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

Any news about removing the old drmm_connector_hdmi_ini2()?

As of current drm-misc-next it is used only by tests, so I guess the test
need to be converted to the new _init() API first. After all, testing a
function that is unused outside of testing is pretty useless, isn't it? :)

So I was wondering whether you have a specific series to do that.

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
