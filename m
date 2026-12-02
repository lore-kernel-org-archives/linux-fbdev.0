Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178030;
	b=Y4d1XaxY1uSQvYVYxOZKEMnSXcrNuK4vcIaxxMHjjcX2xlWnLpt/WxHhei/Wq7J09Yls
	 Z0y7WtnorCwS/IrBWr65RW4b637HSFL5fgL2DLzsI/woFUbmUDKGYoF3TrO6xOxm4XHJ7
	 XsJbG2FANheZX9qe9v1PAJy26kWQ/81X48LV3SY802AyRvmGSPQpC9e9MubLuiWD1RQmr
	 7L+Z13z5H/AvnOoYUXfG+ZWmLIXM3+RETnf1oxUWRt4zuleSKLFb9F2Y5KxkeX6qwiBpP
	 55hX28WAJIuf06JhnnXtdwbMYSP2ZKub6Nc0/5Z9Jtm16mm7g7LlYNtL7NYOyvZbYlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178030;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=PxD4DxYSLEzudQtLOJsejqK4cXdZoa5pNvDVtrQWe+I=;
	b=hrtZ20KVQQVRUzArNXqGk5avpyQ1QEgueQ/p1L/4j0pZo2GEVm7QnkqcFyl4TWea+TIR
	 FTqQJXsBmsaOfkBO7Wws22mIdbGLoCMMF1JA8fMAYp/vrGxMKWZ25OSXx20+HXnNQhpK2
	 SmlbFAbEssLG6zukuj3M86syUNEh0ZoFSY2YsgASIexIJsWKgMjLlW2iHhRUxuVxHIuO6
	 NMbWTIPcS4WIimJctD9jyex/fl1S1NYlWSj8qI0RQtKsNJYSeGbiL8ww1ZvsxPLAuBzeY
	 +AzF248mVTwREJp+fqLmS5TRaCr8rtc3iOPlNchYHRtvN+yQ9iAs9j1ENZBDKwtaYPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=nxc7zVmt;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDCB606A330;
	Wed,  2 Dec 2026 02:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EDCB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=nxc7zVmt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796178025;
	bh=VS+vXj8gkV0ma/beO9At0YTD8tQyu3aFlHRk+sGr8/U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=nxc7zVmtZ5UiXXsoUwTL7yv1DXWDX440X3MOCwyfHlloVmWbhp7H5uJaDIW0DrKGl
	 uB82fmN1fWmqxe8gtCUKrgtm4jxcXQijWu+RdKVwWluYvyfcebLmWY7D3Gr0sRCXQf
	 +MB8IPlSKhAuxAGf88zTt7eZBueclYSJ7aNOT114NBOYNErzVCphYpXS/gTtmT2xon
	 Ettwt/uu9ESYDzFRSvHJ0x6sNjHmBBbOcty4UqHZpEjYmMDvODLG8bKIxR0EBy9wYz
	 szX5s9c/WFtihx58BzEm3U06Z91hd+6a+/RJTk53XaxKTNHqldwO7SP36hfFUyatxB
	 gkh08WiikZMKQ==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id BE63C17E3689;
	Wed, 02 Dec 2026 03:20:25 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 02 Dec 2026 04:20:04 +0200
Subject: [PATCH v2 10/25] drm/connector: Drop redundant max_bpc field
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-drm-conn-hdmi-cleanup-v2-10-ba7d32550ea4@collabora.com>
References: <20261202-drm-conn-hdmi-cleanup-v2-0-ba7d32550ea4@collabora.com>
In-Reply-To: <20261202-drm-conn-hdmi-cleanup-v2-0-ba7d32550ea4@collabora.com>
To: Helge Deller <deller@gmx.de>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sam Ravnborg <sam@ravnborg.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Diederik de Haas <diederik@cknow-tech.com>, 
 =?utf-8?q?Robin_R=C3=A4ber?= <robin.raebi@gmail.com>, 
 Igor Paunovic <royalnet026@gmail.com>
X-Mailer: b4 0.15.2

Now that all users migrated to the new drmm_connector_hdmi_init()
signature, max_bpc is provided through struct drm_connector_hdmi_funcs,
a reference to which is already stored in drm_connector_hdmi.

Drop the redundant connector->max_bpc field and point its users to
hdmi.funcs->max_bpc instead.

Tested-by: Diederik de Haas <diederik@cknow-tech.com>  # NanoPC-T6 LTS, Rock 5B
Reviewed-by: Maxime Ripard <mripard@kernel.org>
Tested-by: Robin Räber <robin.raebi@gmail.com>
Tested-by: Igor Paunovic <royalnet026@gmail.com> # RK3588 Orange Pi 5 Plus, dual HDMI
Acked-by: Maxime Ripard <mripard@kernel.org>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/display/drm_hdmi_state_helper.c | 6 +++---
 drivers/gpu/drm/drm_connector.c                 | 2 --
 include/drm/drm_connector.h                     | 5 -----
 3 files changed, 3 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
index c10cc580d0d4..7889a65f0802 100644
--- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
+++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
@@ -320,7 +320,7 @@
 void __drm_atomic_helper_connector_hdmi_state_init(struct drm_connector_state *new_conn_state,
 						   struct drm_connector *connector)
 {
-	unsigned int max_bpc = connector->max_bpc;
+	unsigned int max_bpc = connector->hdmi.funcs ? connector->hdmi.funcs->max_bpc : 0;
 
 	new_conn_state->max_bpc = max_bpc;
 	new_conn_state->max_requested_bpc = max_bpc;
@@ -686,7 +686,7 @@ hdmi_compute_config(const struct drm_connector *connector,
 	}
 
 	max_bpc = clamp_t(unsigned int, conn_state->max_bpc,
-			  8, connector->max_bpc);
+			  8, connector->hdmi.funcs->max_bpc);
 
 	if (conn_state->color_format != DRM_CONNECTOR_COLOR_FORMAT_AUTO) {
 		switch (conn_state->color_format) {
@@ -817,7 +817,7 @@ static int hdmi_generate_hdr_infoframe(const struct drm_connector *connector,
 	if (!connector->hdmi.funcs->hdr_drm.write_infoframe)
 		return 0;
 
-	if (connector->max_bpc < 10)
+	if (connector->hdmi.funcs->max_bpc < 10)
 		return 0;
 
 	if (!conn_state->hdr_output_metadata)
diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
index 0cb38d4427e2..3fda52515b33 100644
--- a/drivers/gpu/drm/drm_connector.c
+++ b/drivers/gpu/drm/drm_connector.c
@@ -658,8 +658,6 @@ int drmm_connector_hdmi_init(struct drm_device *dev,
 	}
 
 	drm_connector_attach_max_bpc_property(connector, 8, hdmi_funcs->max_bpc);
-	/* TODO: remove after conversion to new drmm_connector_hdmi_init() */
-	connector->max_bpc = hdmi_funcs->max_bpc;
 
 	if (hdmi_funcs->max_bpc > 8)
 		drm_connector_attach_hdr_output_metadata_property(connector);
diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
index f7a060b728f8..2d4890dc585a 100644
--- a/include/drm/drm_connector.h
+++ b/include/drm/drm_connector.h
@@ -2501,11 +2501,6 @@ struct drm_connector {
 	 */
 	struct drm_property_blob *path_blob_ptr;
 
-	/**
-	 * @max_bpc: Maximum bits per color channel the connector supports.
-	 */
-	unsigned int max_bpc;
-
 	/**
 	 * @max_bpc_property: Default connector property for the max bpc to be
 	 * driven out of the connector.

-- 
2.56.0

