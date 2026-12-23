Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992075;
	b=EAQ1KQ9/yRUT2nDzfuz71CAyD/9w1UuG5cTfpWmPBSN1OzSfHif4E3LpQULRm3WiWEBY
	 hUsxgyG0D6Dtvv7rzZZOD9iLcrYAMROqtj4scH1jhawtIlAE5ty0zPG5x7hx5ioYztapY
	 YGC3UhVkKPLFyZ12IKDE/2XdZh0o3xtXitNxwBdLSLNAs7/nlr1SPvpORTbAIAxJeS9km
	 3TFmTlVV5GSPxGfQRbg/gj9txcckUFZtWnOEM8Bd0RSSsS//fP+PmnGFky7JtrTcDrqnA
	 eOJz2AvquFtHa+WAD9BQgxnby9E9/asAa9YrserkJ65ttlcJIjgPBKxHY1oVpzI4naA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992075;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Yz2bYXUD6TZW+Ob4C07NhkWa1WUDlfyTXSHSpbYIoFs=;
	b=4df230U3ZbW0AbPCIvDmzkCpH/uYou1eHAYkpReq4SK3zjNdgo7sLz2lOLu9BtlvZrCq
	 oZa1xIyHfBG2nK+n/fMRPz2cTnfPAsckaLUO493LDwdUWAiUzpxnbv/BxgyW4gMxhVm/D
	 b7G0NUwpa8OqkCK9ibPEeBAL4uQASln0aTjAeiIJ2YZs88zaCmRGsxW7bQEMiiXFE/KMQ
	 Ky/XZyXkcq8ymI7RtEwj3FfJ+VDURpruAtJleC6BVUd3hy3KOdKqKUBWXYDzf0jZlArUK
	 EMA+0STemH3OtoVhgJrDNFEkq6Z/Toz6XBxHZaUEramGs57sHN11cw/WEgXlwEIoNiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=lZYiI9tC;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98938606A686;
	Wed, 23 Dec 2026 02:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98938606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=lZYiI9tC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797992072;
	bh=g7M+LC0dKaIqBxl8UDG1bC0oSDxSrquPmPTnB1855rE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=lZYiI9tCxMvDdrn4k+nLCu6wTLFdQwv66SaCgciCfEl7iU82mSPPZth6IEtu5aNZM
	 YkdEaT1JDJpnftYpFQBszOwjw/dBjXdysjsaF0BjR3s9nDuOJ9m23k3odbpxxATxUd
	 ALQ02jb5958jJAyev3SfXsDMmRBOQ4SkMtNSsvOFB9ARZ6eKC094RH0aebBw7M8Fx/
	 wVceEyMz1MPtSyO9D3qbzJ3aYUCIi0AgB6cb6cqG/BHmKlOPEgdKd814Dn+bFnjDek
	 yu4cJ0rl9kIEQ/hkRe3iIzXbSof9aS+i5Jzl77Eq3kN4+8HblDkC0FywYIb+NviFfQ
	 ikeg9ZN86TVRQ==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id BFB3B17E3BF4;
	Wed, 23 Dec 2026 03:14:32 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 04:14:16 +0200
Subject: [PATCH v5 3/5] drm/tests: bridge: Set supported HDMI version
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
Message-Id: <20261223-drm-conn-hdmi-cleanup-v5-3-542723c217b7@collabora.com>
References: <20261223-drm-conn-hdmi-cleanup-v5-0-542723c217b7@collabora.com>
In-Reply-To: <20261223-drm-conn-hdmi-cleanup-v5-0-542723c217b7@collabora.com>
To: Helge Deller <deller@gmx.de>, Sam Ravnborg <sam@ravnborg.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

Bridges using DRM_BRIDGE_OP_HDMI are now expected to also provide a
supported HDMI version.  This is not yet enforced, but will become
mandatory once the migration to the new HDMI connector initialization
API is completed.

Advertise HDMI 1.4 as the default for the test bridges, since that is
the highest version that does not require additional initialization
data.  This also avoids implying support for HDMI capabilities they do
not currently model.

Reviewed-by: Maxime Ripard <mripard@kernel.org>
Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/tests/drm_bridge_test.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/tests/drm_bridge_test.c b/drivers/gpu/drm/tests/drm_bridge_test.c
index 92f8be8c65dc..647ab70e54b7 100644
--- a/drivers/gpu/drm/tests/drm_bridge_test.c
+++ b/drivers/gpu/drm/tests/drm_bridge_test.c
@@ -532,6 +532,7 @@ drm_test_bridge_chain_init(struct kunit *test, unsigned int num_bridges,
 			bridge->type = DRM_MODE_CONNECTOR_HDMIA;
 			bridge->vendor = "LNX";
 			bridge->product = "KUnit";
+			bridge->supported_hdmi_ver = HDMI_VERSION_1_4;
 			bridge->supported_formats = (BIT(DRM_OUTPUT_COLOR_FORMAT_RGB444) |
 						     BIT(DRM_OUTPUT_COLOR_FORMAT_YCBCR444) |
 						     BIT(DRM_OUTPUT_COLOR_FORMAT_YCBCR422) |
@@ -634,6 +635,7 @@ drm_test_bridge_hdmi_init(struct kunit *test, const struct drm_bridge_funcs *fun
 	bridge->ops |= DRM_BRIDGE_OP_HDMI;
 	bridge->vendor = "LNX";
 	bridge->product = "KUnit";
+	bridge->supported_hdmi_ver = HDMI_VERSION_1_4;
 
 	ret = drm_kunit_bridge_add(test, bridge);
 	if (ret)

-- 
2.56.0

