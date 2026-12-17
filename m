Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512926;
	b=TFQuhvFgSgYb2DsnOMZEptEiQPfD+6UlIz7KokBLQyKFm6jlGuO7yZtbrnFswmD0nAp0
	 m4iEljyRZhYvNZe8icfjdOUgnnWxg2phg9xdKWoGiJl1g8CeVUIlH6wnizo5EOzmSopfE
	 g4xY/KBsHf8CDcaKgTPAShZRQTjYPFqfgb2HKyGrWCReyU5lDsKhJuaxDMYxOejKpjNsG
	 bGE+oV607h3pfY+bvFzgFhYPyQcDjyl5G+s8KdPwCQkbexXKBlV7puAS6g5/NrrCiMrFI
	 7PVFSWUUJY6n2CZK77zg1CtJ3eMuU0D28uwBeJngngukrHUGxMWJyXzNRvlT9vyHIhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512926;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=jw+MrZsI04UhCut1Lcy9TfgOtgk6vMk75DWUITxs4CM=;
	b=YqcKBYsSk0WaI7X+ydPLiUPEPgwbLmjgTs4IObhyznL2VYlURbjR6WxosPTqKLSoMVj7
	 BSArI+hcg1L8+K8hiGLWAe5kLhUDeAilmwrwqhiZFFpaMJUsufgthIFNWf8q0h6g/1POx
	 BCK2uQZ5NbPb3qygsMwd9mFfkHaSWh+j0IjWAFE3S/Je6gvOxlqyRrbjFREVtnWXPfQ1R
	 lhdVUhjxZWxGxHJzM2jBUWZfFH9CNUSquUHzuaM5G635Ebf3dLc7OXVK9r1AGVpo3tFXD
	 0xuZevUXo5dSwzvHjmuXG6YtmV8Q17zBKBT7lW23eMov3J0NMb8+JSv8U+i6HVnYIQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=P4eEWBt4;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1017606A334;
	Thu, 17 Dec 2026 13:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1017606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=P4eEWBt4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797512924;
	bh=VA0rwkfjSh33P+agF41CZoRoNRegKroGX+B+IDlTDzs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=P4eEWBt4A89s/nuKUmRAVEFnjVxK3VIYnzawqkToxpXGOB+74fhzq4ZgrcvG0N0hl
	 EbFmtY58qJTXPu+soR3clH74XYJQNgQHobIDABa6e7h3zvIGokG5rxIH7EJJtm2pGn
	 aeqfyvPeP27vi+tJUpIPyXrZXdNuQ7v7Wu/kbIYRsUdj4FMA29CAozWfNvqCo6HuRk
	 cg/xX5Idfh0GbCkiHXWzvBNmGCzqPpDT7IEmVll0i71qQaDwPS8YRdAUKYyKqHbesH
	 3S8a1GeQP/dPcv0ZcgcmSSGKKq+/42mcF3OguL9OfgyQ7hdsmi06MRdFUtiw7NYA3O
	 Wc4EaqFlFB/xg==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id F0ABB17E0CEA;
	Thu, 17 Dec 2026 14:08:43 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 17 Dec 2026 15:08:36 +0200
Subject: [PATCH v3 03/24] drm/display: hdmi-state-helper: Drop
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
Message-Id: <20261217-drm-conn-hdmi-cleanup-v3-3-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
To: Helge Deller <deller@gmx.de>, Sam Ravnborg <sam@ravnborg.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Luca Ceresoli <luca.ceresoli@bootlin.com>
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

