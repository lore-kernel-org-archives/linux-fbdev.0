Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029526;
	b=WlXG/4PkjN+0yvYZOWUz67aRvKj1zlJLDFwiUMHQCzzEN5inXqmG/0xY7Pniu5hSiBFj
	 VJ7xvbQnh5O23mWssWMRDFisf9uPQzUWrtejqzLA98KvXWG2MVKB11gSLH6d+JE7raIuU
	 UK3l5djGkvLW8J0MCkT0JLN9ItQfV6Vgk2iUI+Rpab3M0dgKJziHrYFxLtxOgtRPx6SCU
	 6Cte2mw5Zoun87j6is/pcxIAPQjxKQHlawMtyrEVOc0esq7yfkEUQq1M6QBwu/RJ1iylC
	 fp+zGipuPA9XJ+gRv1vjPwcs0xsbEK9btjthgNpLfdI1pBPSUXbVxR9LJYE09GGUivg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029526;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=tO1vZPU6M/zIAbK94ukwdz0bMeL+f+Isi6r9eoza5bA=;
	b=FXcDDiiKlfHbAteyYpn06KA9g9SdEv62KSAojTVSuUAwjVZ2spEyUTsndldaAdW2NQRb
	 1ierNPJnHc14BqCbRHEzx7kAW3IxjNm40i1DvdN1cOxDHRHRKkzsc/iSjpZibeIEmUbNZ
	 PB0dgXwDhXc3JhQO6vhQT86R2fkcqojHeKTNzHbyEWiuc398+wrCkWZ1l2Ky4mJpr+zZX
	 5F/Gsg9ztDedZPbjxNI2J7HqIJWx5FNEcPxweEZf1BiX3r+ZDF+SEBkM6spWcf0spRlqr
	 FBt+r4RY+lbYsoyumhxtEov8T/zOzubTKf+/ExwFheELdLfCH/hAiLRMhbIb5NRGpJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=b2Hjup2e;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E86606A33C;
	Wed, 23 Dec 2026 12:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E86606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=b2Hjup2e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029524;
	bh=UPv9E6g1VZAcI4h+/c9N6Lh+9zbSJxyd/XsSTeRkwCg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=b2Hjup2eu9Y/8hvZRzE0bZExrOFKXReS0SJ5RJ4KH5Y/wFDmQGonFDslMRuNMWn4A
	 En3NisTv0R2iUiihx3DeoEsCTok7ZMJvnuuVWidjDSaYirC0PpzLzvD627fanhOD2d
	 7q6juUgaKOMyy925t24+SUj1gM0kmOu4F2SLSQI7EjQoVRSv4S6NhUaNTVimJ9+7LQ
	 tS8XnT2ouk1iakP1vTHIgs/P3SVR5SyCDX02Sq+otxQA06aZHQ2Y22uq39wanNC2LO
	 188qKZYWuTWgD9QkNlBMgXJ7PYLRTCyCIMvRA3MmJp4/YPGK0T0HqRCtJ8csz5lp1l
	 mIGXICykvQJ2w==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4EA6A17E0F9F;
	Wed, 23 Dec 2026 13:38:44 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:31 +0200
Subject: [PATCH 03/27] drm/display: scdc: Convert bit-field macros to use
 BIT() and GENMASK()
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
Message-Id: <20261223-hdmi21-frl-v1-3-ec4c74878c2e@collabora.com>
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

Replace the open-coded bit shifts and masks with the BIT() and GENMASK()
macros, and realign the definitions so that the values line up
consistently across the file.

While at it, drop SCDC_TMDS_BIT_CLOCK_RATIO_BY_10, which is defined as
(0 << 1) to denote a cleared bit.  BIT() cannot meaningfully express
this, and the symbol has no users in the tree.

No functional change intended.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 include/drm/display/drm_scdc.h | 118 +++++++++++++++++++++--------------------
 1 file changed, 60 insertions(+), 58 deletions(-)

diff --git a/include/drm/display/drm_scdc.h b/include/drm/display/drm_scdc.h
index 7f0b05b2f280..3532f2ee771d 100644
--- a/include/drm/display/drm_scdc.h
+++ b/include/drm/display/drm_scdc.h
@@ -24,84 +24,86 @@
 #ifndef DRM_SCDC_H
 #define DRM_SCDC_H
 
-#define SCDC_SINK_VERSION 0x01
+#include <linux/bits.h>
 
-#define SCDC_SOURCE_VERSION 0x02
+#define SCDC_SINK_VERSION			0x01
 
-#define SCDC_UPDATE_0 0x10
-#define  SCDC_RSED_UPDATE (1 << 6)
-#define  SCDC_FLT_UPDATE (1 << 5)
-#define  SCDC_READ_REQUEST_TEST (1 << 2)
-#define  SCDC_CED_UPDATE (1 << 1)
-#define  SCDC_STATUS_UPDATE (1 << 0)
+#define SCDC_SOURCE_VERSION			0x02
 
-#define SCDC_UPDATE_1 0x11
+#define SCDC_UPDATE_0				0x10
+#define  SCDC_RSED_UPDATE			BIT(6)
+#define  SCDC_FLT_UPDATE			BIT(5)
+#define  SCDC_READ_REQUEST_TEST			BIT(2)
+#define  SCDC_CED_UPDATE			BIT(1)
+#define  SCDC_STATUS_UPDATE			BIT(0)
 
-#define SCDC_TMDS_CONFIG 0x20
-#define  SCDC_TMDS_BIT_CLOCK_RATIO_BY_40 (1 << 1)
-#define  SCDC_TMDS_BIT_CLOCK_RATIO_BY_10 (0 << 1)
-#define  SCDC_SCRAMBLING_ENABLE (1 << 0)
+#define SCDC_UPDATE_1				0x11
 
-#define SCDC_SCRAMBLER_STATUS 0x21
-#define  SCDC_SCRAMBLING_STATUS (1 << 0)
+#define SCDC_TMDS_CONFIG			0x20
+#define  SCDC_TMDS_BIT_CLOCK_RATIO_BY_40	BIT(1)
+#define  SCDC_SCRAMBLING_ENABLE			BIT(0)
 
-#define SCDC_CONFIG_0 0x30
-#define  SCDC_READ_REQUEST_ENABLE (1 << 0)
+#define SCDC_SCRAMBLER_STATUS			0x21
+#define  SCDC_SCRAMBLING_STATUS			BIT(0)
 
-#define SCDC_CONFIG_1 0x31
-#define  SCDC_FRL_RATE   0x0f
-#define  SCDC_FFE_LEVELS 0xf0
+#define SCDC_CONFIG_0				0x30
+#define  SCDC_READ_REQUEST_ENABLE		BIT(0)
 
-#define SCDC_STATUS_FLAGS_0 0x40
-#define  SCDC_DSC_FAIL (1 << 7)
-#define  SCDC_FLT_READY (1 << 6)
-#define  SCDC_LN3_LOCK (1 << 4)
-#define  SCDC_CH2_LOCK (1 << 3)
-#define  SCDC_CH1_LOCK (1 << 2)
-#define  SCDC_CH0_LOCK (1 << 1)
-#define  SCDC_CH_LOCK_MASK (SCDC_LN3_LOCK | SCDC_CH2_LOCK | SCDC_CH1_LOCK | \
-			    SCDC_CH0_LOCK)
-#define  SCDC_CLOCK_DETECT (1 << 0)
+#define SCDC_CONFIG_1				0x31
+#define  SCDC_FRL_RATE				GENMASK(3, 0)
+#define  SCDC_FFE_LEVELS			GENMASK(7, 4)
 
-#define SCDC_STATUS_FLAGS_1 0x41
-#define  SCDC_LN_EVEN_TRAIN_PTRN 0x0f
-#define  SCDC_LN_ODD_TRAIN_PTRN 0xf0
-#define SCDC_STATUS_FLAGS_2 0x42
+#define SCDC_STATUS_FLAGS_0			0x40
+#define  SCDC_DSC_FAIL				BIT(7)
+#define  SCDC_FLT_READY				BIT(6)
+#define  SCDC_LN3_LOCK				BIT(4)
+#define  SCDC_CH2_LOCK				BIT(3)
+#define  SCDC_CH1_LOCK				BIT(2)
+#define  SCDC_CH0_LOCK				BIT(1)
+#define  SCDC_CH_LOCK_MASK			(SCDC_LN3_LOCK | SCDC_CH2_LOCK | \
+						 SCDC_CH1_LOCK | SCDC_CH0_LOCK)
+#define  SCDC_CLOCK_DETECT			BIT(0)
 
-#define SCDC_ERR_DET_0_L 0x50
-#define SCDC_ERR_DET_0_H 0x51
-#define SCDC_ERR_DET_1_L 0x52
-#define SCDC_ERR_DET_1_H 0x53
-#define SCDC_ERR_DET_2_L 0x54
-#define SCDC_ERR_DET_2_H 0x55
-#define  SCDC_CHANNEL_VALID (1 << 7)
+#define SCDC_STATUS_FLAGS_1			0x41
+#define  SCDC_LN_EVEN_TRAIN_PTRN		GENMASK(3, 0)
+#define  SCDC_LN_ODD_TRAIN_PTRN			GENMASK(7, 4)
 
-#define SCDC_ERR_DET_CHECKSUM 0x56
+#define SCDC_STATUS_FLAGS_2			0x42
 
-#define SCDC_ERR_DET_3_L 0x57
-#define SCDC_ERR_DET_3_H 0x58
+#define SCDC_ERR_DET_0_L			0x50
+#define SCDC_ERR_DET_0_H			0x51
+#define SCDC_ERR_DET_1_L			0x52
+#define SCDC_ERR_DET_1_H			0x53
+#define SCDC_ERR_DET_2_L			0x54
+#define SCDC_ERR_DET_2_H			0x55
+#define  SCDC_CHANNEL_VALID			BIT(7)
 
-#define SCDC_ERR_DET_RS_L 0x59
-#define SCDC_ERR_DET_RS_H 0x5a
+#define SCDC_ERR_DET_CHECKSUM			0x56
 
-#define SCDC_TEST_CONFIG_0 0xc0
-#define  SCDC_TEST_READ_REQUEST (1 << 7)
-#define  SCDC_TEST_READ_REQUEST_DELAY(x) ((x) & 0x7f)
+#define SCDC_ERR_DET_3_L			0x57
+#define SCDC_ERR_DET_3_H			0x58
 
-#define SCDC_MANUFACTURER_IEEE_OUI 0xd0
-#define SCDC_MANUFACTURER_IEEE_OUI_SIZE 3
+#define SCDC_ERR_DET_RS_L			0x59
+#define SCDC_ERR_DET_RS_H			0x5a
 
-#define SCDC_DEVICE_ID 0xd3
-#define SCDC_DEVICE_ID_SIZE 8
+#define SCDC_TEST_CONFIG_0			0xc0
+#define  SCDC_TEST_READ_REQUEST			BIT(7)
+#define  SCDC_TEST_READ_REQUEST_DELAY(x)	((x) & 0x7f)
 
-#define SCDC_DEVICE_HARDWARE_REVISION 0xdb
+#define SCDC_MANUFACTURER_IEEE_OUI		0xd0
+#define SCDC_MANUFACTURER_IEEE_OUI_SIZE		3
+
+#define SCDC_DEVICE_ID				0xd3
+#define SCDC_DEVICE_ID_SIZE			8
+
+#define SCDC_DEVICE_HARDWARE_REVISION		0xdb
 #define  SCDC_GET_DEVICE_HARDWARE_REVISION_MAJOR(x) (((x) >> 4) & 0xf)
 #define  SCDC_GET_DEVICE_HARDWARE_REVISION_MINOR(x) (((x) >> 0) & 0xf)
 
-#define SCDC_DEVICE_SOFTWARE_MAJOR_REVISION 0xdc
-#define SCDC_DEVICE_SOFTWARE_MINOR_REVISION 0xdd
+#define SCDC_DEVICE_SOFTWARE_MAJOR_REVISION	0xdc
+#define SCDC_DEVICE_SOFTWARE_MINOR_REVISION	0xdd
 
-#define SCDC_MANUFACTURER_SPECIFIC 0xde
-#define SCDC_MANUFACTURER_SPECIFIC_SIZE 34
+#define SCDC_MANUFACTURER_SPECIFIC		0xde
+#define SCDC_MANUFACTURER_SPECIFIC_SIZE		34
 
 #endif

-- 
2.56.0

