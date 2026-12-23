Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029540;
	b=gJzX2ji8tc3uSxG2xS2vTEpsWoPPiz4oDi92gbETUv9uGci/m8A3Si7FOcicl9nh+LZf
	 Ykm+GYcYO8XJqAkNbrxy9tIdK4O4GcgCOhfK5oPsNA+q7TgmGUa5V0DsE8XNKYNghr4+d
	 1rrl2GcB9Les1guHnyyj3QC3CgvIKXtbBp90SucNVg89qPFGzEEKu8U5d7ZgCDTSh2L6h
	 TKR+Hn/aY9Kdo4G/8uq5UwtrXKabFHBZR0PrwRFkFSkZLyckAxVEI4rF/L0fqWJO5SXhS
	 a1uGyfP4aebxVT8mT6UKg7lmk7f9kj/ydDDO+DI5V6XI529tZiOFZieJlqhlrFGRx8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029540;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=5mM/FipiJTqR5UsuRiX1j1JWbpGI3tfjysSlwPgdRew=;
	b=Ldh4oIbVa+yOXrLW/eijJAHhuxsKLLAt6Af4TMUeW3ZDbOu07rRz+puWvnHKr9Tpgw3/
	 QymQ4YbCXDJZXiEEMj/EQEkAFVpHq3ffE3Syy72CnAwP7DrWOlExC14UfbaOZFBmBl2Qf
	 12ATnm3OCXspe36akc2RTKQAdUhbElWmlI2C05t/dIq7VNOtSibIOiuR/8OFhh+U9SvTU
	 rBpVakmDqW1sqSgRgiLzm3NFfvGb/pmjt0FYL/EwY/ek1ERcA8FbHuGUJb/IezkhmSDBl
	 y2bPttrlfZZ8ISaOvn/xJgsxWbCJ6asUT+0z+ITyzKabOTFXHZcYWgsWScvFW6i6z/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=GWTqKEXb;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E520760A261A;
	Wed, 23 Dec 2026 12:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E520760A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=GWTqKEXb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029538;
	bh=2OFSmtcGp9O9tvZwoPfxclf+ZqVHgtHJCrVGQ73ZF6o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=GWTqKEXbhvpOHCuokvwo0xXZJCibvUaoat0kSCxSoEH5cTxEOek3/EIDNkPnr2N4w
	 PKiObHCdraTSNkKeC5P6t/znfcW10Y8U8t+A0/v4d9S/8BBPYW3YHS02qshvLqsnEM
	 JtlpJ4vbTtkgmSXoRJeSlrxlNxGnV5SuFDd613esOY/YVda60dyK4Ep9M8V2ZsKNke
	 mx3wqm1yyKskCqX1Odd5dsw9voTeVe3Nnpe7QKVxKryeHSFSsF7/hP7/TxfNQLyTVQ
	 LD8wOrWsuy3xKjI/ymvDIvxrJ/A4usKUi0h54cl+0Sdeg70/4f7uSZ2xd6oJQtICcS
	 m7ExQhZ6zGqdw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 65A8217E3CC7;
	Wed, 23 Dec 2026 13:38:58 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:50 +0200
Subject: [PATCH 22/27] drm/rockchip: dw_hdmi_qp: Wire up TxFFE level
 control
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
Message-Id: <20261223-hdmi21-frl-v1-22-ec4c74878c2e@collabora.com>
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

Implement the .set_ffe_level() PHY callback, enabling the FLT state
machine to request FFE level adjustments from the PHY during FRL link
training.

The callback delegates to phy_configure() with the requested FFE level,
using a dedicated flag to distinguish it from a regular rate
reconfiguration.  This also requires setting the platform's
max_ffe_level, so the bridge knows the upper bound to advertise to the
sink.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
index bee257d89a7a..2817b05e865a 100644
--- a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
+++ b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
@@ -9,6 +9,7 @@
 
 #include <linux/clk.h>
 #include <linux/gpio/consumer.h>
+#include <linux/hdmi.h>
 #include <linux/hw_bitfield.h>
 #include <linux/mfd/syscon.h>
 #include <linux/media-bus-format.h>
@@ -412,6 +413,18 @@ static int dw_hdmi_qp_rk3588_set_frl_rate(struct dw_hdmi_qp *dw_hdmi, void *data
 	return phy_configure(hdmi->phy, &phy_cfg);
 }
 
+static int dw_hdmi_qp_rk3588_set_ffe_level(struct dw_hdmi_qp *dw_hdmi, void *data,
+					   u8 ffe_level)
+{
+	struct rockchip_hdmi_qp *hdmi = (struct rockchip_hdmi_qp *)data;
+	union phy_configure_opts phy_cfg = {};
+
+	phy_cfg.hdmi.frl.ffe_level = ffe_level;
+	phy_cfg.hdmi.frl.set_ffe_level = true;
+
+	return phy_configure(hdmi->phy, &phy_cfg);
+}
+
 static const struct dw_hdmi_qp_phy_ops rk3588_hdmi_phy_ops = {
 	.init		= dw_hdmi_qp_rk3588_phy_init,
 	.disable	= dw_hdmi_qp_rk3588_phy_disable,
@@ -419,6 +432,7 @@ static const struct dw_hdmi_qp_phy_ops rk3588_hdmi_phy_ops = {
 	.enable_hpd	= dw_hdmi_qp_rk3588_enable_hpd,
 	.disable_hpd	= dw_hdmi_qp_rk3588_disable_hpd,
 	.set_frl_rate	= dw_hdmi_qp_rk3588_set_frl_rate,
+	.set_ffe_level	= dw_hdmi_qp_rk3588_set_ffe_level,
 };
 
 static enum drm_connector_status
@@ -477,6 +491,7 @@ static const struct dw_hdmi_qp_phy_ops rk3576_hdmi_phy_ops = {
 	.enable_hpd	= dw_hdmi_qp_rk3576_enable_hpd,
 	.disable_hpd	= dw_hdmi_qp_rk3576_disable_hpd,
 	.set_frl_rate	= dw_hdmi_qp_rk3588_set_frl_rate,
+	.set_ffe_level	= dw_hdmi_qp_rk3588_set_ffe_level,
 };
 
 static void dw_hdmi_qp_rk3588_hpd_work(struct work_struct *work)
@@ -736,6 +751,7 @@ static int dw_hdmi_qp_rockchip_bind(struct device *dev, struct device *master,
 	plat_data.max_bpc = 10;
 	plat_data.max_frl_rate_per_lane = cfg->max_frl_rate_per_lane;
 	plat_data.max_frl_lanes = cfg->max_frl_lanes;
+	plat_data.max_ffe_level = HDMI_2_1_FRL_FFE_LEVEL_MAX;
 
 	plat_data.supported_formats = BIT(DRM_OUTPUT_COLOR_FORMAT_RGB444) |
 				      BIT(DRM_OUTPUT_COLOR_FORMAT_YCBCR444) |

-- 
2.56.0

