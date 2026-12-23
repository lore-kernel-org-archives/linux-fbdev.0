Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029539;
	b=1Nm0HPBaJ1SY2afdMRbBYMvjJHbKS1O1K48mD5zOteJZhIJooq0kjzjE4iZA+1MrVNWx
	 dCX+eG75zfhpmATngLy0QKgvUGpA1hEV/b97MCjZ6cLBnmoYlhb9njMlrn1m8wX72oFuX
	 Cq1dSQAU+yG4CumQ0xIKEAd+6T6IvrCkBnDlLiJNDC1E+Q7s5kFtmwvp2spMtNwPKzRZT
	 pcAE32CJAejGk/LDIu0xIEDzJPBm+b9Q9nswGeP2b7S4eQnRTvhIdEC4/RG++op1AoyqW
	 7M7xi50u5yTsRsS6M1KxZVotMJdOfLAutyK4nfGOv3I4b8s8LYNNhjf/kU0pZmk5ZqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029539;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=VdkDYY9S6qOczxRnPaVxZI4phZ1qFBA6yXy28zclmc0=;
	b=YZ2UDv9+Px7kwcT8AKFFlrTsqIl5jF2GZlsbxKZaiWwy4OyuYNaskOVuucd4fQe0Y/P4
	 6HGBvV7dXHIwQtQj9E+ekKM14uHShxChghOlHtYvt2zr4Wy/HyY0k8KUk8bpu6r5Yzw6y
	 tZuMAo0arBofJnB99kVn1D31owxxdySneVMtEwfljQ2olzlRBH80x4bDLWrrxzvx/jRQ4
	 3eEmmV4fz7p76997w2R6gPHdoqafS43zdktOr3xC0vyY1j8zVS7XXL5m7SdRZLif/5cWh
	 eq91KE9PxPxEjPArWj8lHFAs5KnrTs8wkcUNoU/nyy0CEKmO8BWLKWUym0YhTHcwQcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Q49nDkmv;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E67606A68C;
	Wed, 23 Dec 2026 12:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E67606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Q49nDkmv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029537;
	bh=A5htFML6OGG/O3Ua3AEeo+98PV6wErftCejEFnJXgT4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Q49nDkmvZIVx9xqJkZjHjn9YZjnjiqkOPjq45YUViwAX/m1ylwpV7za7jFCqFkeET
	 pMn8UHGiBHK6NEAirPIr030QC0e9IIsSEqgFedeZmxDoYRwMl3kokohEHFA0MRg5Os
	 fIUplkhp/NoG8OXBT5ytwca19/rR81JgZL6itEHje455gWSG6ES1sceQkJm2hXPHBF
	 aft5mrtBkxMWvA8z+9YiVB/t47i3tI+/xDYDqHx/JUMy4n/ktiCd5nUGuc/iGqPGAL
	 xxMDfh7590zbgcpGsmN44VnjBmNPVne1zhvQMb+qpL5d1AD6LCFlzh4wJpWpQYeHVC
	 QJdpXVUKh8JQQ==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id A1B4C17E3CC5;
	Wed, 23 Dec 2026 13:38:57 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:49 +0200
Subject: [PATCH 21/27] drm/bridge: dw-hdmi-qp: Add TxFFE level control
 support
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
Message-Id: <20261223-hdmi21-frl-v1-21-ec4c74878c2e@collabora.com>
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

Extend the QP bridge configuration with a .hdmi_frl_set_ffe_level()
callback that forwards to a new optional .set_ffe_level() PHY op,
allowing platform drivers to adjust the source TxFFE level during FRL
link training.

Also add a max_ffe_level field so platform drivers can advertise the
maximum supported TxFFE level, allowing the common FRL link training
helper to incrementally increase the level on sink TxFFE update requests
during LTS:3, instead of dropping straight back to legacy TMDS.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 14 ++++++++++++++
 include/drm/bridge/dw_hdmi_qp.h              |  4 ++++
 2 files changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
index a45f8f067ab6..77cfc30661fc 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
@@ -799,6 +799,17 @@ static int dw_hdmi_qp_bridge_frl_fallback_tmds(struct drm_bridge *bridge)
 	return 0;
 }
 
+static int dw_hdmi_qp_bridge_frl_set_ffe_level(struct drm_bridge *bridge,
+					       u8 ffe_level)
+{
+	struct dw_hdmi_qp *hdmi = bridge->driver_private;
+
+	if (!hdmi->phy.ops->set_ffe_level)
+		return -EOPNOTSUPP;
+
+	return hdmi->phy.ops->set_ffe_level(hdmi, hdmi->phy.data, ffe_level);
+}
+
 static int dw_hdmi_qp_bridge_scrambler_enable(struct drm_bridge *bridge)
 {
 	struct dw_hdmi_qp *hdmi = bridge->driver_private;
@@ -1209,6 +1220,7 @@ static const struct drm_bridge_funcs dw_hdmi_qp_bridge_funcs = {
 	.hdmi_frl_tx_start = dw_hdmi_qp_bridge_frl_tx_start,
 	.hdmi_frl_tx_stop = dw_hdmi_qp_bridge_frl_tx_stop,
 	.hdmi_frl_fallback_tmds = dw_hdmi_qp_bridge_frl_fallback_tmds,
+	.hdmi_frl_set_ffe_level = dw_hdmi_qp_bridge_frl_set_ffe_level,
 	.hdmi_scrambler_enable = dw_hdmi_qp_bridge_scrambler_enable,
 	.hdmi_scrambler_disable = dw_hdmi_qp_bridge_scrambler_disable,
 	.hdmi_clear_avi_infoframe = dw_hdmi_qp_bridge_clear_avi_infoframe,
@@ -1355,6 +1367,8 @@ struct dw_hdmi_qp *dw_hdmi_qp_bind(struct platform_device *pdev,
 			hdmi->bridge.supported_hdmi_ver = HDMI_VERSION_2_1;
 			hdmi->bridge.max_frl_rate_per_lane = plat_data->max_frl_rate_per_lane;
 			hdmi->bridge.max_frl_lanes = plat_data->max_frl_lanes;
+			if (plat_data->phy_ops->set_ffe_level)
+				hdmi->bridge.max_ffe_level = plat_data->max_ffe_level;
 		}
 	}
 
diff --git a/include/drm/bridge/dw_hdmi_qp.h b/include/drm/bridge/dw_hdmi_qp.h
index a8173257f9c0..dc301e00a964 100644
--- a/include/drm/bridge/dw_hdmi_qp.h
+++ b/include/drm/bridge/dw_hdmi_qp.h
@@ -21,6 +21,8 @@ struct dw_hdmi_qp_phy_ops {
 	void (*enable_hpd)(struct dw_hdmi_qp *hdmi, void *data);
 	void (*disable_hpd)(struct dw_hdmi_qp *hdmi, void *data);
 	int (*set_frl_rate)(struct dw_hdmi_qp *hdmi, void *data, u8 rate_per_lane, u8 lanes);
+	/* Optional, required for TxFFE level control during FRL training */
+	int (*set_ffe_level)(struct dw_hdmi_qp *hdmi, void *data, u8 ffe_level);
 };
 
 struct dw_hdmi_qp_plat_data {
@@ -36,6 +38,8 @@ struct dw_hdmi_qp_plat_data {
 	/* FRL limits */
 	u8 max_frl_rate_per_lane;
 	u8 max_frl_lanes;
+	/* Max TxFFE level (0..3), requires phy_ops->set_ffe_level() */
+	u8 max_ffe_level;
 };
 
 struct dw_hdmi_qp *dw_hdmi_qp_bind(struct platform_device *pdev,

-- 
2.56.0

