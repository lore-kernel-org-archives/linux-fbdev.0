Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530611;
	b=YFpeh33bxdxZNAuZQsXAE/9gF5zNmxpQ5wpFJ2ooarsjUGVK6PBjvfzk42yUBrBS2mDh
	 PqV4e0Z9GMCFzsQ/mosnV187pmQE2xOx9KVwWK98d1phv2E/ldKtd3iNz19jf6DoEa8++
	 Ygyyasnq13gf+KqrHJHpUnVTA/1J3h/4cOiT7CC9y8VuRRsNM49XNYkSHvpQ+bKgfDjMV
	 beMUI0yThFjgfIHltA57SMlRTsdMOLeuOVmALezfZ/1FUxs+YNB7KobMnrXLUDpEVo9YC
	 P9Kx8AD8r5Biptq7/CsNMzqVSbR924sy96phWTwXBCrjJdY3bnWoYfjCPpSoDkVWsmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530611;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=WOj0X+hMKPcZdScqi6WT65UCS4jwdjvq7+q/HFO2bHE=;
	b=vAM3d49rJGCudj/qbhBp6h7RtQm8sitQHfdn+AT6e9TkcsaPZYHc8rVM1L7BdK59O/ND
	 EtD82rbWlYAkGUpcUwj2nNeeCEN4+mYWW0cwEpRhG2uAVE/IdWK5/FtyblTEsIpb3J0XL
	 3YCu0KaCrnl9TsXpHLyL6xUmffTPry9Y+YltxPWE3nsb3c4/lKKBxaYGJqYiwhMnxT3C5
	 mWMRPsLL8ZfcKQ94NcojZm3qtcoZVMd+GCuAbKWQNvLJx7CQVQihuhbNa/LnP0uQkMmEv
	 W5bfg2URhJ61ln3AcZRM402B4xgM8ySUadJuFHV23Hz4O/WrBU9xvg/rY1A+OKJTaPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1mZFkgm9;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F538606A6A2;
	Thu, 17 Dec 2026 18:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F538606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1mZFkgm9
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 0737D1A1B08;
	Thu, 17 Dec 2026 18:03:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D046060439;
	Thu, 17 Dec 2026 18:03:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B29A0103C1126;
	Thu, 17 Dec 2026 19:03:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797530608; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=WOj0X+hMKPcZdScqi6WT65UCS4jwdjvq7+q/HFO2bHE=;
	b=1mZFkgm9Y7dOWbnZc0e6V4AvTKQV3I4kpcA3Xp2Z9aWY71z7PLRa+QtvW0Bcu0dV9w3y0m
	dUQjW7Q09aVtw/SP+at+JaBB9OIWF+NWXmI2R4fqi9bOebbAa11LBE3kRtQB/x5CGBFkWb
	GWdOZmBbGpuc4YmSS5ylh9ETS4UHPj7Z27m3qb/Tmg2yrfv9qDY6vnKlAkkDlHXs5G6jIH
	wUYk0ekruFHeypGlBMejUCTFKZjlGBYpoeWqZiJ7zkUnNL7j1tL9qnI0l/jCBIrwsUjTN6
	P5jKh1oi4YSGaC+M/WQjsCQTpMe3yMFl5ZRSfFUj1UqZgiUf5Lt4DbTEYRCdQg==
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
Subject: Re: [PATCH v3 09/24] drm/connector: Drop redundant max_bpc field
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
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-9-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-9-3e838d2231b2@collabora.com>
Date: Thu, 17 Dec 2026 19:02:41 +0100
Message-Id: <179753056175.816964.17684903059614390258.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 17 Dec 2026 15:08:42 +0200, Cristian Ciocaltea <cristian.ciocaltea@collabora.com> wrote:
> Now that all users migrated to the new drmm_connector_hdmi_init()
> signature, max_bpc is provided through struct drm_connector_hdmi_funcs,
> a reference to which is already stored in drm_connector_hdmi.
> 
> Drop the redundant connector->max_bpc field and point its users to
> hdmi.funcs->max_bpc instead.
> 
> [...]

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

