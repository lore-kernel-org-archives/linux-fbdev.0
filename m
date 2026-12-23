Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029532;
	b=lKQIP2CNLRuYKnPRyF3YCCtYLmXvIciMGIHfXl4yD/31xqBiRZ2IBR3WA0ieOhSxyfu+
	 iA9tisHKKDuLyDvYZXnIcdUyWIjPAXYXd1NDJzz3YP6ZPQXQMQM9OmHyBzfa69bqEPqh8
	 yn2vXKseZGCr7dB9hinlO2nSA0w8RNAdTjZPjtL7LyA6o5nbVz6r6oSxDbh23WIqerBEF
	 C3iIPvGlEidaokdr57yGdDAKtXgrZKIg4bXonrx8vnoA990JBeODDPElu1P+GDTLIZFjr
	 1ZYfrFHoB1WMEVlBkbUP56ulgN6nt4H+pQQy8ZYkpQH7jjtxX5iITjPW/wuR9bcna1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029532;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=b8i6CHF6fBWsLCoWkPh8MJ09BbZdvLQe/x+tVDJOphc=;
	b=S8ixlA4bxAbZTSS9MudBm2uVkRryCY7J7eNyH6y1KAQLmp4bp2eOvXEDFmySGFwDH55e
	 bMZGaLfr0HQ2LDGm3TAJQ+sFN/49kayOnSaa9fFg2EvMSASZHcxiGqP/GWa/CAV33qxjv
	 tBpV6cEjPM+0UxzO7gsthRTOlSycUWfegaJDSU4KB322gbJTqaYEvvPQsS03kjPQvuMEs
	 kNZz4bnQubjWCWA1eNRz1+CKTV/qhTJcrmHllb37TZ6Kf6T6rR58DXE/2Yk26rS3G8Ium
	 5q+c35HF7AWY91FDhmZZZAtQ0rNbxDjeheMEtsf1Y/CU0YlobXpMG4Wm3K2co1EdWjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jCZ6grFI;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8583606A33D;
	Wed, 23 Dec 2026 12:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8583606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jCZ6grFI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029530;
	bh=2ZiQ+Q1CIHzYI5tUb8xVUqQ693fJ4a/FbO8Omc7AmGM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=jCZ6grFIwIAcAWycHZDqMdiX3DD2uzjebHTlqXLz+3ZQNBt9/MGKaxbGrSBzjpfMN
	 09VofDz2D1Ih0zsfrkc2LwkF458PnHzbpFdLS2aTU4+Ud1HsRm3O9TAkyfpjt7o/uf
	 ZlMON/AFtHO5cCool5ccps6bKcdJF1vuA6MPCJGDB1qO/KZqnAIKlSAhQsuJiHI0AN
	 Td5HB6e9t74O4fVaUfM//+2YEOBc8MB7xnPjlttFWxwt1ByR7Xi2A24qQMZ2fyEZfp
	 09l+bqGQfNt2TlxXh003w/CMfHrZScFLKJ/jGOK/A/sFMWDqHE4PmhKxQlZ4a7WQ7P
	 sVDTSrrr9bVNw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4008517E3C8F;
	Wed, 23 Dec 2026 13:38:50 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:39 +0200
Subject: [PATCH 11/27] drm/display: bridge-connector: Wire up HDMI 2.1 FRL
 bridge ops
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
Message-Id: <20261223-hdmi21-frl-v1-11-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
In-Reply-To: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
To: Helge Deller <deller@gmx.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2

For bridges advertising HDMI 2.1, wire up the bridge connector's
.frl_{configure,set_ltp,tx_start,tx_stop,fallback_tmds}() callbacks to
the corresponding .hdmi_frl_*() bridge ops, and make sure the latter are
all provided.

Additionally, propagate the bridge's max FRL rate per lane and lane
count to the connector, so that the FRL helpers take the bridge limits
into account.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/display/drm_bridge_connector.c | 98 +++++++++++++++++++++++++-
 1 file changed, 97 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu/drm/display/drm_bridge_connector.c
index 2202e6044444..1caa6d16845c 100644
--- a/drivers/gpu/drm/display/drm_bridge_connector.c
+++ b/drivers/gpu/drm/display/drm_bridge_connector.c
@@ -611,6 +611,73 @@ static int drm_bridge_connector_scrambler_disable(struct drm_connector *connecto
 	return bridge->funcs->hdmi_scrambler_disable(bridge);
 }
 
+static int drm_bridge_connector_frl_configure(struct drm_connector *connector,
+					      u8 rate_per_lane, u8 lanes)
+{
+	struct drm_bridge_connector *bridge_connector =
+		to_drm_bridge_connector(connector);
+	struct drm_bridge *bridge;
+
+	bridge = bridge_connector->bridge_hdmi;
+	if (!bridge)
+		return -EINVAL;
+
+	return bridge->funcs->hdmi_frl_configure(bridge, rate_per_lane, lanes);
+}
+
+static int drm_bridge_connector_frl_set_ltp(struct drm_connector *connector,
+					    u8 ln0, u8 ln1, u8 ln2, u8 ln3)
+{
+	struct drm_bridge_connector *bridge_connector =
+		to_drm_bridge_connector(connector);
+	struct drm_bridge *bridge;
+
+	bridge = bridge_connector->bridge_hdmi;
+	if (!bridge)
+		return -EINVAL;
+
+	return bridge->funcs->hdmi_frl_set_ltp(bridge, ln0, ln1, ln2, ln3);
+}
+
+static int drm_bridge_connector_frl_tx_start(struct drm_connector *connector)
+{
+	struct drm_bridge_connector *bridge_connector =
+		to_drm_bridge_connector(connector);
+	struct drm_bridge *bridge;
+
+	bridge = bridge_connector->bridge_hdmi;
+	if (!bridge)
+		return -EINVAL;
+
+	return bridge->funcs->hdmi_frl_tx_start(bridge);
+}
+
+static int drm_bridge_connector_frl_tx_stop(struct drm_connector *connector)
+{
+	struct drm_bridge_connector *bridge_connector =
+		to_drm_bridge_connector(connector);
+	struct drm_bridge *bridge;
+
+	bridge = bridge_connector->bridge_hdmi;
+	if (!bridge)
+		return -EINVAL;
+
+	return bridge->funcs->hdmi_frl_tx_stop(bridge);
+}
+
+static int drm_bridge_connector_frl_fallback_tmds(struct drm_connector *connector)
+{
+	struct drm_bridge_connector *bridge_connector =
+		to_drm_bridge_connector(connector);
+	struct drm_bridge *bridge;
+
+	bridge = bridge_connector->bridge_hdmi;
+	if (!bridge)
+		return -EINVAL;
+
+	return bridge->funcs->hdmi_frl_fallback_tmds(bridge);
+}
+
 static const struct drm_edid *
 drm_bridge_connector_read_edid(struct drm_connector *connector)
 {
@@ -638,7 +705,7 @@ static const struct drm_connector_hdmi_funcs drm_bridge_connector_hdmi_funcs = {
 		.clear_infoframe = drm_bridge_connector_clear_hdmi_infoframe,
 		.write_infoframe = drm_bridge_connector_write_hdmi_infoframe,
 	},
-	/* scrambler, audio, hdr_drm and spd are set dynamically during init */
+	/* frl, scrambler, audio, hdr_drm and spd are set dynamically during init */
 };
 
 static const struct drm_connector_infoframe_funcs drm_bridge_connector_hdmi_audio_infoframe = {
@@ -947,6 +1014,14 @@ struct drm_connector *drm_bridge_connector_init(struct drm_device *drm,
 			     !bridge->funcs->hdmi_scrambler_disable))
 				return ERR_PTR(-EINVAL);
 
+			if (bridge->supported_hdmi_ver >= HDMI_VERSION_2_1 &&
+			    (!bridge->funcs->hdmi_frl_configure ||
+			     !bridge->funcs->hdmi_frl_set_ltp ||
+			     !bridge->funcs->hdmi_frl_tx_start ||
+			     !bridge->funcs->hdmi_frl_tx_stop ||
+			     !bridge->funcs->hdmi_frl_fallback_tmds))
+				return ERR_PTR(-EINVAL);
+
 			bridge_connector->bridge_hdmi = drm_bridge_get(bridge);
 		}
 
@@ -1050,6 +1125,14 @@ struct drm_connector *drm_bridge_connector_init(struct drm_device *drm,
 			bridge_connector->hdmi_funcs.supported_tmds_char_rate =
 				bridge_connector->bridge_hdmi->max_tmds_char_rate;
 
+		if (bridge_connector->bridge_hdmi->max_frl_rate_per_lane)
+			bridge_connector->hdmi_funcs.supported_frl_rate_per_lane =
+				bridge_connector->bridge_hdmi->max_frl_rate_per_lane;
+
+		if (bridge_connector->bridge_hdmi->max_frl_lanes)
+			bridge_connector->hdmi_funcs.supported_frl_lanes =
+				bridge_connector->bridge_hdmi->max_frl_lanes;
+
 		if (bridge_connector->bridge_hdmi->max_bpc)
 			bridge_connector->hdmi_funcs.max_bpc =
 				bridge_connector->bridge_hdmi->max_bpc;
@@ -1073,6 +1156,19 @@ struct drm_connector *drm_bridge_connector_init(struct drm_device *drm,
 				drm_bridge_connector_scrambler_disable;
 		}
 
+		if (bridge_connector->bridge_hdmi->supported_hdmi_ver >= HDMI_VERSION_2_1) {
+			bridge_connector->hdmi_funcs.frl_configure =
+				drm_bridge_connector_frl_configure;
+			bridge_connector->hdmi_funcs.frl_set_ltp =
+				drm_bridge_connector_frl_set_ltp;
+			bridge_connector->hdmi_funcs.frl_tx_start =
+				drm_bridge_connector_frl_tx_start;
+			bridge_connector->hdmi_funcs.frl_tx_stop =
+				drm_bridge_connector_frl_tx_stop;
+			bridge_connector->hdmi_funcs.frl_fallback_tmds =
+				drm_bridge_connector_frl_fallback_tmds;
+		}
+
 		ret = drmm_connector_hdmi_init(drm, connector,
 					       &drm_bridge_connector_funcs,
 					       &bridge_connector->hdmi_funcs,

-- 
2.56.0

