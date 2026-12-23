Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029527;
	b=RKc/KcBxtDbXX1VzEfVKRzDRwzAyUHUv7kd3EUbJySrPtJdY907NCdtapmUbW2o4Jhfu
	 gMZHJhqdniezuZg71HjddcZPxZ41Fm4PxmHprhiXK6vT/nhzqWMJhfis1rFxOhR1JSSPJ
	 vfD4TNPsn1tJ5XcIenKL453s9Hrn/3oyc5FZi3e7Wrtst072gCeUlCD8tzsiaYdWyqXWN
	 FNkN09uUUPaKjt1AwncRt5Gf10lY3xUtAhmRU2NSwq1+nXzzhY4jhDj/ehd0ZsBCGiPbz
	 sEjYssQicQO2zsntZBnrB2gvRbX0yVtqs5c8COqNeFQ0iqWeWxWJoYfc/V1t6h4psVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029527;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Y0cvHFPMZ5AmcnhZt+Ab3CFPGGUvu7/vA7Bfszc/e48=;
	b=njYbv+XCBZDASOTYMfVIMReGvnLWanqcuSQEkebyPROmsmU/2r/Ei78ghkbVysOzaRVP
	 ucztTzamgP2qYL/QX1s/QBORcv7tZkVe46eWMGYJ9RHqe0thtXvLmfkB5aRkGn3G9VGNQ
	 T0fKBb5Z4IDlw43aMyc9NJxH2nWrKIDoqqQVhtxS7Tfni9mQhJ7bYMQ2DB4B+QwrDI40O
	 KHdfkD1VWnGbQdyFv9xM2ujxeOPgUL3h/pgKzhQKWY0VpLngoFHraF8aKt/JhEFEY6dtT
	 DtXIsc77JsYXKuvwRu/1iy1J2hAc5+pupW9gFgd5zxfv0G/ZEFFQ699TwYASD3hb/VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=BFBwAFpv;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00F5606A68F;
	Wed, 23 Dec 2026 12:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C00F5606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=BFBwAFpv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029525;
	bh=n4QLFKRLXBSlAPdgZyNZvHbEBSC8bJSgTkHaue7LiJ0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=BFBwAFpv9IZ+2ZTxf4brv1k3tGHChcr68/G7+70bSOkUszj23DEhiSFtRAdu68RoP
	 GvlO1wCpwPHVWhp2QoI35/Q+b7+1YCrxVDTOzD353+yrzFTZiVJVqXk4znxA84LxDv
	 vBkClaQTdR9WUOWHBm0ytKHTRl1hoKnK1zxHfBNUKX6E6xqUmDmtFz2q7plG81kIvC
	 xRuybwEe6fyaPlsE8VcotMj9TzFi1Mv6IxHdMu5E0hu7uzQxudmyJkPsRxgPbLLBDw
	 1Le7u7jWGIux+dJHDkvdU/ic8Oe+vQ5EyuWz9ExnAfRA+T3Q/9rUEy+1wDQj2U0I8W
	 lQKPasanFFc8A==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0C42217E10BC;
	Wed, 23 Dec 2026 13:38:45 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:32 +0200
Subject: [PATCH 04/27] drm/display: scdc: Add missing HDMI 2.1 FRL register
 definitions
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
Message-Id: <20261223-hdmi21-frl-v1-4-ec4c74878c2e@collabora.com>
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

Add the SCDC register and bit-field definitions required to implement
the FRL link training (FLT) handshake between source and sink.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 include/drm/display/drm_scdc.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/drm/display/drm_scdc.h b/include/drm/display/drm_scdc.h
index 3532f2ee771d..175715daafcc 100644
--- a/include/drm/display/drm_scdc.h
+++ b/include/drm/display/drm_scdc.h
@@ -33,6 +33,8 @@
 #define SCDC_UPDATE_0				0x10
 #define  SCDC_RSED_UPDATE			BIT(6)
 #define  SCDC_FLT_UPDATE			BIT(5)
+#define  SCDC_FRL_START				BIT(4)
+#define  SCDC_SOURCE_TEST_UPDATE		BIT(3)
 #define  SCDC_READ_REQUEST_TEST			BIT(2)
 #define  SCDC_CED_UPDATE			BIT(1)
 #define  SCDC_STATUS_UPDATE			BIT(0)
@@ -53,6 +55,9 @@
 #define  SCDC_FRL_RATE				GENMASK(3, 0)
 #define  SCDC_FFE_LEVELS			GENMASK(7, 4)
 
+#define SCDC_SOURCE_TEST_CONFIG			0x35
+#define  SCDC_FLT_NO_TIMEOUT			BIT(5)
+
 #define SCDC_STATUS_FLAGS_0			0x40
 #define  SCDC_DSC_FAIL				BIT(7)
 #define  SCDC_FLT_READY				BIT(6)

-- 
2.56.0

