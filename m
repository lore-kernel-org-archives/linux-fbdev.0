Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029536;
	b=MLWHTYovc1erpswwtZBgBQEddQnb4DlPzFH9qL3hEJo9msHwbzEUnk2ixUIdb3hnEpj9
	 R07hF2kDjkSq6GnAvHFnwC2S1F2joulPZnUKkYD8BjJQ7uR9vjOAu0mPBvfsm/d3s0N3s
	 2uyQN9GHTsm3YnHH1uY2faNtJCE3qrSy4zUb0qUECavASE/7+h6RMjU/AMzGjU65TTsqg
	 km7Sc64UyvgY/y21BOM2hcTQ1Z2iAcccW2dr55iA0+PtGD5gz7IjOPZr8DDKU6fnJ9AXB
	 Ibg/OvBGcfn2we4DLE0ppwfE/N9tFZd5/gWdEBqvahp9TviHIu9QpwtOMCTslW5E/Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029536;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=yVRCH/5b4PkRDHecfjqRgE/9MW7pXyJ7bN/ulp4F8gM=;
	b=qkD2XDcAKVCA+M1AwALdm+RTbL0mzL4XhXIWkhVgz5kX+sBNQM5Un668+7Kft1dWz0jG
	 0q47qu8xwyWyq4pl9cDeBaMxNWFJiWavqf97N7pkDHHlGVtJAVi+hr/cxBzKUn1QJyrtG
	 SLVDoXr+B/WdC8QtA+yHkuIptcSmbTETfaijXOFkrW3bBkWLHl5egAdq0In0lWUPePExr
	 Y7G8NJfBIHP61hboGYQCWu/TX5KTQT+b90HMSM3xlYg5EvuDGX677fQ0zj8/jHy8Fn+ib
	 a35Ek+p3HCTl6hRZtjjxW4WgilgraPwTj6ryOP5eVZ7F4AqS2/sKueh4wTBqIWt7UMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Px2lj0BV;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB7F60A2601;
	Wed, 23 Dec 2026 12:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB7F60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Px2lj0BV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029534;
	bh=bfyQPc5SDI6J4AnauFhmsTog57mVhjBsBTD4vAbZpFw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Px2lj0BVxYWhQR/EIweTXOGvPSQXGrz6QNvsfLs8EgACD/15UnpmlLY5kUlgPA9c0
	 /bDvwMJUv9iIW5xnRSIk0J8Whblk9gR1nTQZMWe2ThtYIqoZJpe5Y54wMDIvgzf+xS
	 uJYvKMqVUXWLJ1twNTo1/4wFxu0ElZUWoQ5pdosUQ/zlVw8kpgZH1gXjKT+rRbw4+k
	 ADqTCuwpbNHnUC5xzW0cTwDDBhatVvhfjR6Zeqj/P96O0AR0gaNyZy8tEb6en+9pc0
	 AgpUEngmPk7mhvNys0UC3PLWjxvziCbxVECTldP9iHCy1VmmzPGPFz+UZIt8Pa6d1V
	 fmdBsgmDgk0Dg==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E8FF117E3CBB;
	Wed, 23 Dec 2026 13:38:53 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:44 +0200
Subject: [PATCH 16/27] drm/rockchip: dw_hdmi_qp: Wire up FRL operating mode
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
Message-Id: <20261223-hdmi21-frl-v1-16-ec4c74878c2e@collabora.com>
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

Enable HDMI 2.1 FRL mode in the Rockchip platform glue driver for the
DesignWare HDMI QP controller:

- Switch PHY mode selection to use phy_set_mode_ext() with
  PHY_HDMI_MODE_FRL or PHY_HDMI_MODE_TMDS depending on the active link
  operation mode, tracked via the frl_enabled flag in the CRTC state.

- Drive the frl_enable GPIO and set the HDMI 2.1 mode bit in the
  relevant GRF SoC control registers to reflect the active link mode.

- Implement .set_frl_rate() to allow the bridge's FLT state machine to
  reconfigure the PHY to a lower FRL rate during training fallback.

- Provide the FRL rate limits at bind time, capping RK3588 at 10 Gbps
  per lane due to a known flicker issue at higher rates.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c | 101 +++++++++++++++++++++----
 1 file changed, 86 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
index 166cb1b2f845..bee257d89a7a 100644
--- a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
+++ b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 /*
  * Copyright (c) 2021-2022 Rockchip Electronics Co., Ltd.
- * Copyright (c) 2024 Collabora Ltd.
+ * Copyright (c) 2024-2026 Collabora Ltd.
  *
  * Author: Algea Cao <algea.cao@rock-chips.com>
  * Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
@@ -60,6 +60,7 @@
 #define RK3588_HDMI0_HPD_INT_CLR	BIT(12)
 #define RK3588_HDMI1_HPD_INT_MSK	BIT(15)
 #define RK3588_HDMI1_HPD_INT_CLR	BIT(14)
+
 #define RK3588_GRF_SOC_CON7		0x031c
 #define RK3588_HPD_HDMI0_IO_EN_MASK	BIT(12)
 #define RK3588_HPD_HDMI1_IO_EN_MASK	BIT(13)
@@ -68,7 +69,11 @@
 #define RK3588_HDMI0_OHPD_INT		BIT(17)
 #define RK3588_HDMI1_LEVEL_INT		BIT(24)
 #define RK3588_HDMI1_OHPD_INT		BIT(25)
+
 #define RK3588_GRF_VO1_CON3		0x000c
+#define RK3588_GRF_VO1_CON4		0x0010
+#define RK3588_HDMI21_MASK		BIT(0)
+
 #define RK3588_GRF_VO1_CON6		0x0018
 #define RK3588_COLOR_DEPTH_MASK		GENMASK(7, 4)
 #define RK3588_8BPC			0x0
@@ -78,6 +83,8 @@
 #define RK3588_SDAIN_MASK		BIT(10)
 #define RK3588_MODE_MASK		BIT(11)
 #define RK3588_I2S_SEL_MASK		BIT(13)
+
+#define RK3588_GRF_VO1_CON7		0x001c
 #define RK3588_GRF_VO1_CON9		0x0024
 #define RK3588_HDMI0_GRANT_SEL		BIT(10)
 #define RK3588_HDMI1_GRANT_SEL		BIT(12)
@@ -152,10 +159,18 @@ dw_hdmi_qp_rockchip_encoder_atomic_enable(struct drm_encoder *encoder,
 {
 	struct rockchip_hdmi_qp *hdmi = to_rockchip_hdmi_qp(encoder);
 	struct drm_crtc *crtc = encoder->crtc;
+	struct drm_connector_state *conn_state;
 	struct drm_crtc_state *crtc_state;
+	struct drm_connector *connector;
+	struct rockchip_crtc_state *rks;
 
-	/* Unconditionally switch to TMDS as FRL is not yet supported */
-	gpiod_set_value_cansleep(hdmi->frl_enable_gpio, 0);
+	connector = drm_atomic_get_new_connector_for_encoder(state, encoder);
+	if (WARN_ON(!connector))
+		return;
+
+	conn_state = drm_atomic_get_new_connector_state(state, connector);
+	if (WARN_ON(!conn_state))
+		return;
 
 	if (!crtc)
 		return;
@@ -164,8 +179,17 @@ dw_hdmi_qp_rockchip_encoder_atomic_enable(struct drm_encoder *encoder,
 	if (!crtc_state)
 		return;
 
+	rks = to_rockchip_crtc_state(crtc_state);
+
+	gpiod_set_value_cansleep(hdmi->frl_enable_gpio, rks->frl_enabled);
+
 	if (hdmi->ctrl_ops->enc_init)
-		hdmi->ctrl_ops->enc_init(hdmi, to_rockchip_crtc_state(crtc_state));
+		hdmi->ctrl_ops->enc_init(hdmi, rks);
+
+	dev_dbg(hdmi->dev, "%s port=%d tmds=%llu frl=%ux%u bpc=%u\n",
+		__func__, hdmi->port_id, conn_state->hdmi.tmds_char_rate,
+		conn_state->hdmi.frl_rate_per_lane, conn_state->hdmi.frl_lanes,
+		conn_state->hdmi.output_bpc);
 }
 
 /**
@@ -225,6 +249,7 @@ dw_hdmi_qp_rockchip_encoder_atomic_check(struct drm_encoder *encoder,
 	struct rockchip_crtc_state *s = to_rockchip_crtc_state(crtc_state);
 	struct rockchip_hdmi_qp *hdmi = to_rockchip_hdmi_qp(encoder);
 	union phy_configure_opts phy_cfg = {};
+	enum phy_hdmi_mode mode;
 	int ingest_fmt;
 	int ret;
 
@@ -256,20 +281,37 @@ dw_hdmi_qp_rockchip_encoder_atomic_check(struct drm_encoder *encoder,
 		return -EINVAL;
 	}
 
-	phy_cfg.hdmi.tmds_char_rate = conn_state->hdmi.tmds_char_rate;
-	phy_cfg.hdmi.bpc = dw_hdmi_qp_rockchip_phy_bpc(s, conn_state);
-
-	ret = phy_configure(hdmi->phy, &phy_cfg);
-	if (!ret) {
-		hdmi->tmds_char_rate = conn_state->hdmi.tmds_char_rate;
-		s->output_type = DRM_MODE_CONNECTOR_HDMIA;
-		s->output_bpc = conn_state->hdmi.output_bpc;
-		s->bus_format = ingest_fmt;
+	if (conn_state->hdmi.frl_rate_per_lane) {
+		s->frl_enabled = true;
+		mode = PHY_HDMI_MODE_FRL;
+		phy_cfg.hdmi.frl.rate_per_lane = conn_state->hdmi.frl_rate_per_lane;
+		phy_cfg.hdmi.frl.lanes = conn_state->hdmi.frl_lanes;
 	} else {
-		dev_err(hdmi->dev, "Failed to configure phy: %d\n", ret);
+		s->frl_enabled = false;
+		mode = PHY_HDMI_MODE_TMDS;
+		phy_cfg.hdmi.tmds_char_rate = conn_state->hdmi.tmds_char_rate;
+		phy_cfg.hdmi.bpc = dw_hdmi_qp_rockchip_phy_bpc(s, conn_state);
 	}
 
-	return ret;
+	ret = phy_set_mode_ext(hdmi->phy, PHY_MODE_HDMI, mode);
+	if (ret) {
+		dev_err(hdmi->dev, "Failed to switch phy mode: %d\n", ret);
+		return ret;
+	}
+
+	ret = phy_configure(hdmi->phy, &phy_cfg);
+	if (ret) {
+		dev_err(hdmi->dev, "Failed to configure phy: %d\n", ret);
+		return ret;
+	}
+
+	hdmi->tmds_char_rate = conn_state->hdmi.tmds_char_rate;
+
+	s->output_type = DRM_MODE_CONNECTOR_HDMIA;
+	s->output_bpc = conn_state->hdmi.output_bpc;
+	s->bus_format = ingest_fmt;
+
+	return 0;
 }
 
 static const struct
@@ -355,12 +397,28 @@ static void dw_hdmi_qp_rk3588_disable_hpd(struct dw_hdmi_qp *dw_hdmi, void *data
 	cancel_delayed_work(&hdmi->hpd_work);
 }
 
+static int dw_hdmi_qp_rk3588_set_frl_rate(struct dw_hdmi_qp *dw_hdmi, void *data,
+					  u8 rate_per_lane, u8 lanes)
+{
+	struct rockchip_hdmi_qp *hdmi = (struct rockchip_hdmi_qp *)data;
+	union phy_configure_opts phy_cfg = {};
+
+	if (!rate_per_lane || !lanes)
+		return -EINVAL;
+
+	phy_cfg.hdmi.frl.rate_per_lane = rate_per_lane;
+	phy_cfg.hdmi.frl.lanes = lanes;
+
+	return phy_configure(hdmi->phy, &phy_cfg);
+}
+
 static const struct dw_hdmi_qp_phy_ops rk3588_hdmi_phy_ops = {
 	.init		= dw_hdmi_qp_rk3588_phy_init,
 	.disable	= dw_hdmi_qp_rk3588_phy_disable,
 	.read_hpd	= dw_hdmi_qp_rk3588_read_hpd,
 	.enable_hpd	= dw_hdmi_qp_rk3588_enable_hpd,
 	.disable_hpd	= dw_hdmi_qp_rk3588_disable_hpd,
+	.set_frl_rate	= dw_hdmi_qp_rk3588_set_frl_rate,
 };
 
 static enum drm_connector_status
@@ -418,6 +476,7 @@ static const struct dw_hdmi_qp_phy_ops rk3576_hdmi_phy_ops = {
 	.read_hpd	= dw_hdmi_qp_rk3576_read_hpd,
 	.enable_hpd	= dw_hdmi_qp_rk3576_enable_hpd,
 	.disable_hpd	= dw_hdmi_qp_rk3576_disable_hpd,
+	.set_frl_rate	= dw_hdmi_qp_rk3588_set_frl_rate,
 };
 
 static void dw_hdmi_qp_rk3588_hpd_work(struct work_struct *work)
@@ -531,6 +590,9 @@ static void dw_hdmi_qp_rk3576_enc_init(struct rockchip_hdmi_qp *hdmi,
 	int color = dw_hdmi_qp_rockchip_bus_fmt_to_reg(state->bus_format);
 	u32 val;
 
+	val = FIELD_PREP_WM16(RK3576_HDMI_FRL_MOD, state->frl_enabled);
+	regmap_write(hdmi->vo_regmap, RK3576_VO0_GRF_SOC_CON1, val);
+
 	if (state->output_bpc == 10)
 		val = FIELD_PREP_WM16(RK3576_COLOR_DEPTH_MASK, RK3576_10BPC);
 	else
@@ -548,6 +610,11 @@ static void dw_hdmi_qp_rk3588_enc_init(struct rockchip_hdmi_qp *hdmi,
 	int color = dw_hdmi_qp_rockchip_bus_fmt_to_reg(state->bus_format);
 	u32 val;
 
+	val = FIELD_PREP_WM16(RK3588_HDMI21_MASK, state->frl_enabled);
+	regmap_write(hdmi->vo_regmap,
+		     hdmi->port_id ? RK3588_GRF_VO1_CON7 : RK3588_GRF_VO1_CON4,
+		     val);
+
 	if (state->output_bpc == 10)
 		val = FIELD_PREP_WM16(RK3588_COLOR_DEPTH_MASK, RK3588_10BPC);
 	else
@@ -580,6 +647,8 @@ struct rockchip_hdmi_qp_cfg {
 	unsigned int port_ids[MAX_HDMI_PORT_NUM];
 	const struct rockchip_hdmi_qp_ctrl_ops *ctrl_ops;
 	const struct dw_hdmi_qp_phy_ops *phy_ops;
+	u8 max_frl_rate_per_lane;
+	u8 max_frl_lanes;
 };
 
 static const struct rockchip_hdmi_qp_cfg rk3576_hdmi_cfg = {
@@ -665,6 +734,8 @@ static int dw_hdmi_qp_rockchip_bind(struct device *dev, struct device *master,
 	plat_data.phy_ops = cfg->phy_ops;
 	plat_data.phy_data = hdmi;
 	plat_data.max_bpc = 10;
+	plat_data.max_frl_rate_per_lane = cfg->max_frl_rate_per_lane;
+	plat_data.max_frl_lanes = cfg->max_frl_lanes;
 
 	plat_data.supported_formats = BIT(DRM_OUTPUT_COLOR_FORMAT_RGB444) |
 				      BIT(DRM_OUTPUT_COLOR_FORMAT_YCBCR444) |

-- 
2.56.0

