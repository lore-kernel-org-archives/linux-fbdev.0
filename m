Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178028;
	b=WT6v4AZ1+SR3JXeFv07fA+oREN4FSRjvBt7XBclWih7/wG1c26F9BgH+j9UWNlxSwwSJ
	 92bZMIELe3pi7xNXD1CZNqON4HINTSVfikLOW2N594v77qLnvFQNKZ6Hymywq/jlvF6g+
	 aByGZeMbQ06vxZgYExQjh9MYIofkNBkgZFgM8uM5R8/PwZe6H6L7iBVGXW8X3JO8dub21
	 Db/Z42uowSoffR/5lX9lOjM2q4MHhYvpQHo9nhUkWSpSuj+jdZuuw5GX+aIHoMQpHAbld
	 S85NETL2jSvgLuzNYr2z+ZhZQ96IxAZF55Z90Bh9Qs7PK0oXS58G4klt2yuFB0LcIqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178028;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=CGKqjA5J1ZRfgvcsMQLUTJ0AAURjO1OgXOzC2zI9iAc=;
	b=oTbChgg7N72KKaV2xHXE1fDZf7Py3uFCpnV/QUYe++tyDaDibnQFqqf8deGSX//2GRVm
	 xiIUuBSWst17j/fTgPAgs2vqY5INDsSdVg5g/2JfhCdxZi1SBIwDkxHgxGfdr3CVAwFMw
	 D6lozmupTqiG1t3wOODRuuUC9Zq6Fa7vMtNLHvxaz+8So6HM3/bJbW+pPMvSlyokSUTu6
	 atnOwhUn5OBsLqlH4Y7jqJKDfQsZ1EBlUVheJu7p0OHtUmAAcsvg3tchvjuwthsblGEsv
	 1gOgwtT+stGFWwQpyjdbiaUwQXIrzJfWrzZg7zGZOmwMSeph0jN9bhv4oP8tbuURfAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=e1NRyQIL;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501A2606A334;
	Wed,  2 Dec 2026 02:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 501A2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=e1NRyQIL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796178021;
	bh=rWwNTejdc00ToEnZ07oKdp7mM0Jwkl9Lhs0BkJkmNq0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=e1NRyQILEb2GaVxpYDUVUHp60VWP0yxiqRiJ/Q2LcIN6A9pwSGoVyR23K91KH45FQ
	 dgW4WwNFPpmM+xadSa2uRwUzgm9CvIAsuIWu0q/iLpIhFTHL1y4xkbLPVnk2LBNFRT
	 RPy6IlAdmGQ0XnQbZi66Is2sgkM1QHymXULEO/5Za62LyfM8tHJU7O8hfB40jXVwmp
	 XkOH/ku1yiUS63WQJiS320J/qhmvS4hcQ3QoVVGDWuROYOFt786n/BgGHfxEfHbYdw
	 K5Qv75E68VuwFGHdIKTaEqhSfHS6phzNf2GwwzTRrX+mAxs9i8pLg2zVK4KzwswheP
	 oMWU/P7bnEppw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 156EB17E139C;
	Wed, 02 Dec 2026 03:20:21 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 02 Dec 2026 04:19:58 +0200
Subject: [PATCH v2 04/25] drm/display: hdmi-state-helper: Reject connectors
 lacking HDMI funcs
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
Message-Id: <20261202-drm-conn-hdmi-cleanup-v2-4-ba7d32550ea4@collabora.com>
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

Connectors not initialized via drmm_connector_hdmi_init() may still end
up in drm_atomic_helper_connector_hdmi_check(), e.g. when a driver
reuses parts of the HDMI state helpers.  Such connectors used to fail
gracefully: with max_bpc and supported_formats both zero,
hdmi_compute_config() found no usable format/bpc combination and
returned -EINVAL before hdmi_generate_infoframes() dereferenced
hdmi.funcs.

Upcoming changes replace the max_bpc and supported_formats fields with
drm_connector_hdmi_funcs counterparts, which would cause a NULL pointer
dereference in hdmi_compute_config() for such connectors.  Preserve the
existing behaviour by returning -EINVAL early when hdmi.funcs is not
set, along with a debug message, instead of running the format/bpc
computation only to have it fail with misleading messages.

While at it, fix an indentation issue in a later drm_dbg_kms() call.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/display/drm_hdmi_state_helper.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
index c50cedc7fa65..37f4810db7c6 100644
--- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
+++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
@@ -676,12 +676,18 @@ hdmi_compute_config(const struct drm_connector *connector,
 		    struct drm_connector_state *conn_state,
 		    const struct drm_display_mode *mode)
 {
-	unsigned int max_bpc = clamp_t(unsigned int,
-				       conn_state->max_bpc,
-				       8, connector->max_bpc);
 	enum drm_output_color_format fmt;
+	unsigned int max_bpc;
 	int ret;
 
+	if (!connector->hdmi.funcs) {
+		drm_dbg_kms(connector->dev, "Missing HDMI connector funcs.\n");
+		return -EINVAL;
+	}
+
+	max_bpc = clamp_t(unsigned int, conn_state->max_bpc,
+			  8, connector->max_bpc);
+
 	if (conn_state->color_format != DRM_CONNECTOR_COLOR_FORMAT_AUTO) {
 		switch (conn_state->color_format) {
 		case DRM_CONNECTOR_COLOR_FORMAT_AUTO:
@@ -701,7 +707,7 @@ hdmi_compute_config(const struct drm_connector *connector,
 			break;
 		default:
 			drm_dbg_kms(connector->dev, "HDMI does not support color format '%d'.\n",
-				conn_state->color_format);
+				    conn_state->color_format);
 			return -EINVAL;
 		}
 

-- 
2.56.0

