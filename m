Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029539;
	b=3Zqov/t6QP8jkp4tJJJRy7l55J+DUDRVZcQlMvRHXTWGOqH2l4TDYun/vUEQx2gEVQMe
	 5guwnOTZ13UbUsphacf2phR6AfZ9T9COQa2Uv/0ASRcdMWwjkbn9BNy8qeAlr0RrtIv1Y
	 Tgw+A5Oimsr9yO4OjuXStd+iiZzdnXAQ59LwkWH16zQ1XmZhqJFjFeT+bWuXv+HdZz2Pb
	 6T7TWkOCbjB2F6MgxRpRWtMcjasYSgzRB3KyD0JdnfzQbDBg3JY1vYytId5oTqkrvFI6A
	 76hOxp/bjWG33tsd9P6YHeOoDgxjkAVfCo83ueeQho4egrGbMbOenc4L6tAuT9AWQTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029539;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=xofaNQsS0ikc87JCkzETNa10r8toYw0r+L/er0Av1qM=;
	b=XvDtEaQ+3jNIpqcrifvh2g5joa9F4CjpI06oXRb2VSBa8GQEO2siUZQ/b/gZ8EsUFHsO
	 fCXRduvdXacInjy2B82TeUOZJardCV7Vf5sg6u/LhVQ2H6a9m856V8iyRHkKCplUnU4dH
	 YAKpZeNubzkg+Q3NYucig4tGQ8521X2y5Y/fDjoApNm/uiE28E0c+Fwl37fMGF6E8HB48
	 wtc2lfPMpTTI+O9XrWHJBAUyxMQ6eQAxg+Ht7cIrhizNMya09zcx2RjTMv6NyuX5UEqF2
	 tXWaGsINGpkHkpdJYfY4mDItTCjwlNx+3OZx/gMjWhK4prkRxTNmWnNv0CyhLIBipZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ibI2Iw4X;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BAB60A5BDE;
	Wed, 23 Dec 2026 12:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71BAB60A5BDE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ibI2Iw4X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029537;
	bh=nYDH09JGpbD8XC7DaVaOB+wqQzPo6vOu3KErYTv/abY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ibI2Iw4X5WRFu6+QHkHXrBWzX5IN+49MKLpQG25NtzDlidpqJ4+3oGfX1aQqMuu+x
	 2yTfMbFZG1JOvNMUw84jjYHf8fC3QhR0ljjiz0WvcYRQ0cYKd6Y2fazMEh7Hnzc/4Z
	 u+KRTNkO31iVaobYh+B5UvbzjcN1EkAwFNIBsoP8Ot8TQD//+sKGTB6xJzqnsifhnD
	 iGCi7zy8MrxDg+kFqtqjdlsT/qYLcJITPMMsYeoRd0SNJNIuj2WIP2p3HchMYFr/Gm
	 u/lvHz7L5vEiyWsXjjINy8hXm8S/v5dKoHR/odNlshk/MKzGS6qHC9VDx6FI+RdHb/
	 seANdts/myzIw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E3BA317E3CC3;
	Wed, 23 Dec 2026 13:38:56 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:48 +0200
Subject: [PATCH 20/27] drm/display: hdmi: Add TxFFE level control to FRL
 helper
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
Message-Id: <20261223-hdmi21-frl-v1-20-ec4c74878c2e@collabora.com>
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

Extend the FRL link training state machine to handle sink requested
Transmitter Feed-Forward Equalization (TxFFE) level increases.

During LTS:3, a sink can signal that it needs a higher TxFFE level on
the source to improve signal integrity at a given FRL rate, instead of
immediately requesting a rate downgrade.  Incrementally raise the level,
applied to all lanes, via the new .frl_set_ffe_level() connector
callback, rather than dropping straight to LTS:L.

In LTS:2 and LTS:4, advertise the maximum level supported by the source
(supported_ffe_level) to the sink via drm_scdc_set_frl(), while also
resetting the active TxFFE level to 0 on the source, as required by the
HDMI 2.1 specification.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/display/drm_hdmi_helper.c | 59 ++++++++++++++++++++++++++-----
 include/drm/drm_connector.h               |  6 ++++
 2 files changed, 57 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_hdmi_helper.c b/drivers/gpu/drm/display/drm_hdmi_helper.c
index 2b8230fabe4c..f796dea8841d 100644
--- a/drivers/gpu/drm/display/drm_hdmi_helper.c
+++ b/drivers/gpu/drm/display/drm_hdmi_helper.c
@@ -940,7 +940,7 @@ drm_connector_hdmi_frl_lts1(struct drm_connector *connector)
 }
 
 /*
- * Check if sink is ready to training. Set FRL rate.
+ * Check if sink is ready to training. Set FRL rate & max FFE level.
  */
 static enum drm_hdmi_frl_lts
 drm_connector_hdmi_frl_lts2(struct drm_connector *connector)
@@ -972,6 +972,7 @@ drm_connector_hdmi_frl_lts2(struct drm_connector *connector)
 		if (val & SCDC_FLT_READY) {
 			u8 rate_per_lane = connector->hdmi.scdc_work_data.frl_rate_per_lane;
 			u8 lanes = connector->hdmi.scdc_work_data.frl_lanes;
+			u8 max_ffe = connector->hdmi.funcs->supported_ffe_level;
 
 			ret = connector->hdmi.funcs->frl_configure(connector,
 								   rate_per_lane, lanes);
@@ -981,14 +982,25 @@ drm_connector_hdmi_frl_lts2(struct drm_connector *connector)
 				return DRM_HDMI_FRL_LTSL;
 			}
 
-			drm_dbg_kms(connector->dev, "FRL LTS:2 set rate=%ux%u\n",
-				    rate_per_lane, lanes);
+			drm_dbg_kms(connector->dev, "FRL LTS:2 set rate=%ux%u max_ffe=%u\n",
+				    rate_per_lane, lanes, max_ffe);
+
+			if (max_ffe) {
+				ret = connector->hdmi.funcs->frl_set_ffe_level(connector, 0);
+				if (ret) {
+					drm_err(connector->dev,
+						"FRL LTS:2 set_ffe_level failed: %d\n", ret);
+					return DRM_HDMI_FRL_LTSL;
+				}
+			}
+
+			connector->hdmi.scdc_work_data.ffe_level = 0;
 
 			/*
 			 * Disable Read Requests and allow the sink to request
 			 * re-training.
 			 */
-			if (drm_scdc_set_frl(connector, rate_per_lane, lanes, 0))
+			if (drm_scdc_set_frl(connector, rate_per_lane, lanes, max_ffe))
 				ret = drm_scdc_writeb(connector->ddc, SCDC_CONFIG_0, 0);
 			else
 				ret = -EIO;
@@ -1123,8 +1135,27 @@ drm_connector_hdmi_frl_lts3(struct drm_connector *connector)
 			}
 
 			if (drm_hdmi_frl_ltp_any(ltp, lanes, 0xe)) {
-				drm_err(dev, "FRL LTS:3 FFE level update not expected\n");
-				return DRM_HDMI_FRL_LTSL;
+				u8 ffe_level = hdmi->scdc_work_data.ffe_level + 1;
+
+				if (!hdmi->funcs->supported_ffe_level) {
+					drm_err(dev, "FRL LTS:3 FFE level update not expected\n");
+					return DRM_HDMI_FRL_LTSL;
+				}
+
+				if (ffe_level > hdmi->funcs->supported_ffe_level) {
+					drm_err(dev, "FRL LTS:3 FFE level limit (%u) reached\n",
+						hdmi->funcs->supported_ffe_level);
+					return DRM_HDMI_FRL_LTSL;
+				}
+
+				ret = hdmi->funcs->frl_set_ffe_level(connector, ffe_level);
+				if (ret) {
+					drm_err(dev, "FRL LTS:3 set_ffe_level failed: %d\n", ret);
+					return DRM_HDMI_FRL_LTSL;
+				}
+
+				hdmi->scdc_work_data.ffe_level = ffe_level;
+				drm_dbg_kms(dev, "FRL LTS:3 FFE level up to %u\n", ffe_level);
 			} else if (drm_hdmi_frl_ltp_any(ltp, lanes, 0x3) &&
 				   !hdmi->scdc_work_data.flt_no_timeout) {
 				drm_dbg_kms(dev, "FRL LTS:3 ignore Nyquist clock pattern\n");
@@ -1162,7 +1193,7 @@ drm_connector_hdmi_frl_lts3(struct drm_connector *connector)
 static enum drm_hdmi_frl_lts
 drm_connector_hdmi_frl_lts4(struct drm_connector *connector)
 {
-	u8 try_rate_per_lane, try_lanes;
+	u8 try_rate_per_lane, try_lanes, max_ffe;
 	int ret;
 
 	if (!drm_scdc_calc_lower_frl(connector->hdmi.scdc_work_data.frl_rate_per_lane,
@@ -1182,10 +1213,22 @@ drm_connector_hdmi_frl_lts4(struct drm_connector *connector)
 		return DRM_HDMI_FRL_LTSL;
 	}
 
+	max_ffe = connector->hdmi.funcs->supported_ffe_level;
+	if (max_ffe) {
+		ret = connector->hdmi.funcs->frl_set_ffe_level(connector, 0);
+		if (ret) {
+			drm_err(connector->dev,
+				"FRL LTS:4 set_ffe_level failed: %d\n", ret);
+			return DRM_HDMI_FRL_LTSL;
+		}
+	}
+
+	connector->hdmi.scdc_work_data.ffe_level = 0;
+
 	connector->hdmi.scdc_work_data.frl_rate_per_lane = try_rate_per_lane;
 	connector->hdmi.scdc_work_data.frl_lanes = try_lanes;
 
-	if (drm_scdc_set_frl(connector, try_rate_per_lane, try_lanes, 0))
+	if (drm_scdc_set_frl(connector, try_rate_per_lane, try_lanes, max_ffe))
 		ret = drm_scdc_writeb(connector->ddc, SCDC_UPDATE_0, SCDC_FLT_UPDATE);
 	else
 		ret = -EIO;
diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
index 1b0df6b3a8b0..f25ef654ce18 100644
--- a/include/drm/drm_connector.h
+++ b/include/drm/drm_connector.h
@@ -2457,6 +2457,12 @@ struct drm_connector_hdmi {
 		 * @scdc_work only monitors the link for re-train requests.
 		 */
 		bool flt_passed;
+
+		/**
+		 * @ffe_level: Current TxFFE level, reset to 0 when training
+		 * starts at a given FRL rate.
+		 */
+		u8 ffe_level;
 	} scdc_work_data;
 
 	/**

-- 
2.56.0

