Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029529;
	b=StXwIZ/rEbreyAkWA9Rv5gFuOD0ft+NfScpFT13ka0XFnDxRKFt3oXpTrbbAWa+W+60n
	 tvGVYcdSQdDg9gOiT4qcLonS+yUJR5zyeh1Ih64FzqTl9P1N6nTgeydKk8ue209V2r+5/
	 TW/5/HevrNuF96VsTS3F/+r9JSMc0C0xrLlyuSvPfikSb0LR41g+R68+I3lhHeKSTAjGW
	 LECaGiS9FiS9OQDledxwkud+fb9CRitoypYhF8bkTmBd498zfoqYaCs288aI1QTWw7IXH
	 /cKegFNt1LNMNgJbirYfA/WvU/fC/9WE+49vBNJOwcga9xdmTimaXIWAqcaoR7vqSKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029529;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=HtjvtKwhqhpBLshjOHXnwPRgZJW2KVdmC/ir02ktai0=;
	b=XEtRnwHNF+6zILui11ZgRtg5jZ/A10h6o2WQMN+glbYDBVvRHBwZpjuLu4Lm3LV/LgSe
	 kafv/jWRapyV2q2GbV1yF34/+A3G8nNoP2BUC8Svv6sIfoj0NYpF/zmbKYZWkHr3/D9NN
	 u6d5N3isfw0ATTaoPo6Y002vm2lZSDXBbYix1p+R91cQzpiI8kDUOzaybfEPndt1IrfKa
	 vAUn9DO+LHNbydxz+VQrMz9JmkctzsO3oDb7IuOt1LByzqhC1rNp1bWvsgYCpTC8/Mwzg
	 fFCHB47zmPzdCZU2yp3u3EwRNhIzSwQ55J7n+bDiaEs/ZFZULk6CbOpvYA1iZjdTptw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=U3Rp+gah;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AE5606A6AF;
	Wed, 23 Dec 2026 12:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AE5606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=U3Rp+gah
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029527;
	bh=KUJCOXLcxQzwkfGgLhWznkWqvOvk07GV7vjlzMY2EVc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=U3Rp+gahuzwD/8JmZlqDnZTe0AFP0NHLYPlXuvETa513fNyUFZbAhTV78jB/Jzqgb
	 foFoTRHHvaATV/QQYysu1siGVmRb3esTXRW30zPItloOg/hGdHyG1Rwm8IIplxv+X2
	 HB4fHo3H0XwzY9ljh/O7Qe5VKUJeJaVZdbmLTNXu/ul2dBhnx27iphMQlF0w0RsPC6
	 DdMr3oLupG3wy7vg+dDDrb2vumNEYwaWAhgAOK4iRNekK+4Nw2cyy/lb12rKS+ldNX
	 2jYtTpJIsgZ76Lia3QmVtVjwpLt0tX8yO+D6Zz5DXexWl7RUWNgTMnaIy9onWJB5my
	 yXIKxn6aDbWPA==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3D19117E1540;
	Wed, 23 Dec 2026 13:38:47 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:35 +0200
Subject: [PATCH 07/27] drm/connector: hdmi: Add custom hook to filter FRL
 rates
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
Message-Id: <20261223-hdmi21-frl-v1-7-ec4c74878c2e@collabora.com>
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

Similarly to .tmds_char_rate_valid(), add an optional .frl_rate_valid()
hook to struct drm_connector_hdmi_funcs, allowing drivers to apply
additional constraints on top of the FRL rate range jointly supported by
the source and the sink for a given mode, e.g. when a bridge or encoder
only supports a subset of those rates due to hardware limitations.

The hook may also provide a preferred rate, instead of always defaulting
to the maximum one.  The core ignores the preference if it doesn't match
a valid FRL configuration, otherwise it gets clamped to the offered
range.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/display/drm_hdmi_state_helper.c | 35 ++++++++++++++++++-------
 include/drm/drm_connector.h                     | 29 ++++++++++++++++++++
 2 files changed, 55 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
index 19b174fd4b5a..1074e1147ede 100644
--- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
+++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
@@ -559,6 +559,7 @@ hdmi_clock_valid(const struct drm_connector *connector,
 	const struct drm_display_info *info = &connector->display_info;
 	const struct drm_connector_hdmi *hdmi = &connector->hdmi;
 	const struct drm_connector_hdmi_funcs *funcs = hdmi->funcs;
+	enum drm_mode_status status;
 	int ret;
 
 	if (clock > HDMI_2_0_TMDS_CHAR_RATE_MAX_HZ ||
@@ -566,7 +567,8 @@ hdmi_clock_valid(const struct drm_connector *connector,
 	    (info->max_tmds_clock && clock > info->max_tmds_clock * 1000)) {
 		unsigned int src_gbps = hdmi->max_frl_rate_per_lane * hdmi->max_frl_lanes;
 		unsigned int sink_gbps = info->hdmi.max_frl_rate_per_lane * info->hdmi.max_lanes;
-		unsigned int min_frl_gbps, max_frl_gbps;
+		unsigned int min_frl_gbps, max_frl_gbps, pref_frl_gbps = 0;
+		u8 rate_per_lane, lanes;
 
 		if (!drm_connector_hdmi_frl_supported(connector) ||
 		    !hdmi_is_valid_frl_config(info->hdmi.max_frl_rate_per_lane,
@@ -578,21 +580,36 @@ hdmi_clock_valid(const struct drm_connector *connector,
 		if (ret)
 			return MODE_CLOCK_HIGH;
 
+		if (funcs && funcs->frl_rate_valid) {
+			status = funcs->frl_rate_valid(connector, mode, min_frl_gbps,
+						       max_frl_gbps, &pref_frl_gbps);
+			if (status != MODE_OK)
+				return status;
+		}
+
+		if (!frl_gbps_out)
+			return MODE_OK;
+
+		if (pref_frl_gbps &&
+		    hdmi_frl_config_from_bandwidth(pref_frl_gbps, &rate_per_lane, &lanes))
+			pref_frl_gbps = 0;
+
 		/*
-		 * Use the highest FRL bandwidth allowed by both source and sink,
-		 * as the minimum one above is only an estimate that doesn't
-		 * account for the FRL link layer overhead beyond the 16b/18b
-		 * encoding.
+		 * Unless the driver has a preference, use the highest FRL
+		 * bandwidth allowed by both source and sink, as the minimum one
+		 * above is only an estimate that doesn't account for the FRL
+		 * link layer overhead beyond the 16b/18b encoding. A preferred
+		 * rate is clamped to the offered range, as anything below
+		 * cannot carry the mode, while anything above exceeds the
+		 * source or sink capabilities.
 		 */
-		if (frl_gbps_out)
-			*frl_gbps_out = max_frl_gbps;
+		*frl_gbps_out = clamp(min_not_zero(pref_frl_gbps, max_frl_gbps),
+				      min_frl_gbps, max_frl_gbps);
 
 		return MODE_OK;
 	}
 
 	if (funcs && funcs->tmds_char_rate_valid) {
-		enum drm_mode_status status;
-
 		status = funcs->tmds_char_rate_valid(connector, mode, clock);
 		if (status != MODE_OK)
 			return status;
diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
index c9f0dda2fdb2..1b83f3c87989 100644
--- a/include/drm/drm_connector.h
+++ b/include/drm/drm_connector.h
@@ -1582,6 +1582,35 @@ struct drm_connector_hdmi_funcs {
 				const struct drm_display_mode *mode,
 				unsigned long long tmds_rate);
 
+	/**
+	 * @frl_rate_valid:
+	 *
+	 * This callback is invoked at mode validation and atomic_check time
+	 * to let the driver apply additional constraints on top of the FRL
+	 * rate range already deemed valid for @mode by the source and the
+	 * sink.
+	 *
+	 * @min_frl_gbps and @max_frl_gbps give the inclusive range of
+	 * supported FRL rates, in Gbps.  The driver may optionally write a
+	 * preferred rate into @pref_frl_gbps, which is 0 on entry; if left
+	 * untouched, the core defaults to @max_frl_gbps.  A preferred rate not
+	 * matching a valid FRL configuration (rate per lane x lane count) is
+	 * ignored, otherwise it gets clamped by the core to the offered range.
+	 *
+	 * The @frl_rate_valid callback is optional.
+	 *
+	 * Returns:
+	 *
+	 * Either &drm_mode_status.MODE_OK or one of the failure reasons
+	 * in &enum drm_mode_status.
+	 */
+	enum drm_mode_status
+	(*frl_rate_valid)(const struct drm_connector *connector,
+			  const struct drm_display_mode *mode,
+			  unsigned int min_frl_gbps,
+			  unsigned int max_frl_gbps,
+			  unsigned int *pref_frl_gbps);
+
 	/**
 	 * @read_edid:
 	 *

-- 
2.56.0

