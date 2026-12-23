Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029535;
	b=SiNu5WYvgpKPhKkgp5bl+DLR3MOoNaZQcZ7eo8uy4gmSZSM8FdXW++7vh3BpFCrgi4J7
	 CA5+E69nEZMM4GCu02vEKHM6AzJYqQ5GudpCFu3bomznWHSuaL2VZoL3byfigUjpK3rvT
	 1SK1275DaCe/VjkrbSZ6yBIkkftn8MXpOp5GjZ2P06Z+N1R17qI8PFC6vpRzoZAkMM+8U
	 t8HJ6JjpDXDkS0p+E9KbAYCk/s0z2i3dKmKIkZfi/HnWLUECx9H27QLuChzTgALG4iL3h
	 EqLf/AM58IpXvtQqpsuH+RPf6LzK34cRGsrjhC4m/C1yQNTVUXvErdqT/5Ls1Xd93WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029535;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=9//aJn0W2ZnVGvKWWIBLKTrNzcqtr8tUefzTJ6blU2g=;
	b=Ph6kjB3oUc/JRVwVDa8D0imO7P1rm3rFf3Vb4wQnDNXDa1hACNbhELnHzaohvnyaXPBS
	 9poDvSJq/KnuDMgf3dQyHQZeNbogzNW0OD20fuDqTGXx9cgOh++MCTUmpj3G0TgVDK84g
	 1hhHzxzuTqxCnh/DGY2+TgLJ9mVnj4uKIeYZ1UopN23lvsLdbLWFVB6EvHBYRvN6WPMPK
	 Nk6kJN1MS91qw0e8J7rrF35AEBumdjRKO+fo2s1lyEmKMookVS2QHSP95fUJ8kIO0G7KQ
	 wixRRJHqru5+3CGGZVTwJ0NJsFt12ux8T4WpehblF1R7tF+cBKpCEpjJK0cgRutYVLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=gq8+KRui;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA89B60A3804;
	Wed, 23 Dec 2026 12:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA89B60A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=gq8+KRui
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029533;
	bh=VQBOxPkvUjNCKzqTy8zIxiqpRq/asMaZTFzPnDNk3p0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=gq8+KRuiNvS1fIUTGt2rL/ZDzt8Wlv7YNFltswtRYOnhKsUaVD3wZykL+52mlFES5
	 GegTATHXDpgxKibTbKR0sKvQ/syWniqbzUFGBcXhCBIdW3bmRzax91fxeBG70UWCyM
	 tob7G+kkB5hsTtnexYfXxU29PijHaLwflMAFmT/A95VjMOrYYaPGyxvjFQ4a+p8DQ4
	 7PF6dQuEcDD/RopjsGK6cC+jlRNPnNxTdGHOl6tYY0KhzSfpFJhPMBBF739uGl55DC
	 f+29mR60NEtd+XuzRstHcmS5Y9JdJHkC0a/fDesfjwwhqVT1f7L5mks61bYLhDeE7W
	 fPP/C1OIkuZ/g==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 39B3317E3CB8;
	Wed, 23 Dec 2026 13:38:53 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:43 +0200
Subject: [PATCH 15/27] drm/rockchip: dw_hdmi_qp: Switch to .atomic_enable()
 encoder hook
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
Message-Id: <20261223-hdmi21-frl-v1-15-ec4c74878c2e@collabora.com>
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

In preparation for introducing support for HDMI 2.1 FRL, which requires
access to the connector state, switch to the atomic variant of the
encoder's enable hook.

While at it, get the CRTC state from the atomic commit instead of
relying on crtc->state.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
index 8ce991a5275c..166cb1b2f845 100644
--- a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
+++ b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
@@ -21,6 +21,7 @@
 
 #include <drm/bridge/dw_hdmi_qp.h>
 #include <drm/display/drm_hdmi_helper.h>
+#include <drm/drm_atomic.h>
 #include <drm/drm_bridge_connector.h>
 #include <drm/drm_managed.h>
 #include <drm/drm_of.h>
@@ -145,19 +146,26 @@ static int __pure dw_hdmi_qp_rockchip_bus_fmt_to_reg(u32 bus_fmt)
 	return -EINVAL;
 }
 
-static void dw_hdmi_qp_rockchip_encoder_enable(struct drm_encoder *encoder)
+static void
+dw_hdmi_qp_rockchip_encoder_atomic_enable(struct drm_encoder *encoder,
+					  struct drm_atomic_commit *state)
 {
 	struct rockchip_hdmi_qp *hdmi = to_rockchip_hdmi_qp(encoder);
 	struct drm_crtc *crtc = encoder->crtc;
+	struct drm_crtc_state *crtc_state;
 
 	/* Unconditionally switch to TMDS as FRL is not yet supported */
 	gpiod_set_value_cansleep(hdmi->frl_enable_gpio, 0);
 
-	if (!crtc || !crtc->state)
+	if (!crtc)
+		return;
+
+	crtc_state = drm_atomic_get_new_crtc_state(state, crtc);
+	if (!crtc_state)
 		return;
 
 	if (hdmi->ctrl_ops->enc_init)
-		hdmi->ctrl_ops->enc_init(hdmi, to_rockchip_crtc_state(crtc->state));
+		hdmi->ctrl_ops->enc_init(hdmi, to_rockchip_crtc_state(crtc_state));
 }
 
 /**
@@ -266,7 +274,7 @@ dw_hdmi_qp_rockchip_encoder_atomic_check(struct drm_encoder *encoder,
 
 static const struct
 drm_encoder_helper_funcs dw_hdmi_qp_rockchip_encoder_helper_funcs = {
-	.enable		= dw_hdmi_qp_rockchip_encoder_enable,
+	.atomic_enable	= dw_hdmi_qp_rockchip_encoder_atomic_enable,
 	.atomic_check	= dw_hdmi_qp_rockchip_encoder_atomic_check,
 };
 

-- 
2.56.0

