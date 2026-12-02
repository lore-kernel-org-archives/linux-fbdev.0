Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178028;
	b=iUCIRfnLfkKBkS5bcWQ+0/k+ktqKm7ybZLeIKI1FNChH7JYmqLrQFDI2Hidz77IlyLiT
	 Mc+4hZI/AxRL3HrfBdPVaQ/ortJnDwB/9ttFNCdY+ZJKo0ncZ16MdPhQkJgub4qLDMiCL
	 rW9nUljxIe6hKWBjVP0xnPSqe+4BuEvvoIRgH9WJiJnpnuFuWEO0px6Qv/jTDpow01Vjs
	 gLJV4zdl8dUEPHRYRhzgXVpTIu+qzGYoO8vq5xDvc4yVJZ034nmu4GhCI9gxuN6uP8v0S
	 zc7rzQqBnFGGmGPAk5oHOG9hcA2RtfeNPoyIZ9C+bEVpJ1ClxGOxRVEERzNhzsG3lEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178028;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=jw+MrZsI04UhCut1Lcy9TfgOtgk6vMk75DWUITxs4CM=;
	b=WcKqdXZ5rpXmH8YD2zVRF3NQO4o+ZNxhgy5Y3TWpbDOCKQ1x1uKWVtaNixk9NbFboyft
	 8lYkHYeMGp7ZlVifpA1Q1Kuj3kfKBwlMHunir9l8mu30EFwGNjZN9k4adZBaZg9MgZi8k
	 iNoR/wos+v/aQExd+wAR0Y1cbjPI71vN7Y5fWKp9hreCLtRGtUoImBro8fXV4CltlrW50
	 jgY+T10DNDmm20tZ0AYASf3ENzmsh74M9365Cq9ZxOJlG+QHTmfOiWrmVFGDfqsl/n/xf
	 11sjGfZ/K29S/BvHA2sf1jFyKdIAcvKw/wv9yrUbQqFcETK2igPWt/u5xrp9bw4+wGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=mlqbfeT0;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D139606A32A;
	Wed,  2 Dec 2026 02:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D139606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=mlqbfeT0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796178020;
	bh=VA0rwkfjSh33P+agF41CZoRoNRegKroGX+B+IDlTDzs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=mlqbfeT09/uEXr6Hn70k5+ei79max4JZdvnq15zCtoBnYYkTTEIwVQMXd/9xBJsEZ
	 SmFtbvDQDaBL6eLFe8H+7KLqQiYLsOALpGo5Xjb0sLDx7Yn3ZrbakLHD6mOV274b8K
	 WnJwc6qwrSV51CMb8RJUx79Ftm8GPYjlGB2OpNICMMAsN3OhPFlfZD6nfJqiyptnHF
	 EQYrGqYyOBImCMltG2Ao8snGfHqA1X3z77O9O+auNJN3wuVWlET//eTVaUaGrGVUUR
	 9GFpchxxtBHESEmRbe6fTv612uNHzx4VCW2ycX4zBwD0PeRP6Z39yi3B70uTjXrkGt
	 6uBj1XaLTff/w==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4B23E17E0FD3;
	Wed, 02 Dec 2026 03:20:20 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 02 Dec 2026 04:19:57 +0200
Subject: [PATCH v2 03/25] drm/display: hdmi-state-helper: Drop
 drm_atomic_helper_connector_hdmi_force()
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
Message-Id: <20261202-drm-conn-hdmi-cleanup-v2-3-ba7d32550ea4@collabora.com>
References: <20261202-drm-conn-hdmi-cleanup-v2-0-ba7d32550ea4@collabora.com>
In-Reply-To: <20261202-drm-conn-hdmi-cleanup-v2-0-ba7d32550ea4@collabora.com>
To: Helge Deller <deller@gmx.de>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sam Ravnborg <sam@ravnborg.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

With all callers converted to the .force_ctx() connector helper, this
function has no users left.  Remove it.

Reviewed-by: Maxime Ripard <mripard@kernel.org>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/display/drm_hdmi_state_helper.c | 15 ---------------
 include/drm/display/drm_hdmi_state_helper.h     |  1 -
 2 files changed, 16 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
index 66ae678fc078..c50cedc7fa65 100644
--- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
+++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
@@ -1440,21 +1440,6 @@ int drm_atomic_helper_connector_hdmi_hotplug(struct drm_connector *connector,
 }
 EXPORT_SYMBOL(drm_atomic_helper_connector_hdmi_hotplug);
 
-/**
- * drm_atomic_helper_connector_hdmi_force - HDMI Connector implementation of the force callback
- * @connector: A pointer to the HDMI connector
- *
- * This function implements the .force() callback for the HDMI connectors. It
- * can either be used directly as the callback or should be called from within
- * the .force() callback implementation to maintain the HDMI-specific
- * connector's data.
- */
-void drm_atomic_helper_connector_hdmi_force(struct drm_connector *connector)
-{
-	drm_atomic_helper_connector_hdmi_update(connector, NULL, connector->status);
-}
-EXPORT_SYMBOL(drm_atomic_helper_connector_hdmi_force);
-
 /**
  * drm_atomic_helper_connector_hdmi_force_ctx - HDMI Connector implementation
  * of the force_ctx callback
diff --git a/include/drm/display/drm_hdmi_state_helper.h b/include/drm/display/drm_hdmi_state_helper.h
index 21e5a9215319..ddbfb5b80fa8 100644
--- a/include/drm/display/drm_hdmi_state_helper.h
+++ b/include/drm/display/drm_hdmi_state_helper.h
@@ -27,7 +27,6 @@ int drm_atomic_helper_connector_hdmi_update_infoframes(struct drm_connector *con
 int drm_atomic_helper_connector_hdmi_hotplug(struct drm_connector *connector,
 					     struct drm_modeset_acquire_ctx *ctx,
 					     enum drm_connector_status status);
-void drm_atomic_helper_connector_hdmi_force(struct drm_connector *connector);
 int drm_atomic_helper_connector_hdmi_force_ctx(struct drm_connector *connector,
 					       struct drm_modeset_acquire_ctx *ctx);
 

-- 
2.56.0

