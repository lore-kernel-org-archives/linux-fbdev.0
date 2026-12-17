Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542831;
	b=30dv9muxBbRtishAy8jHdKN2Yqs9/OMU9VbzZvUSnWZS8H6KDhbUYBoweFSPWbz/K20P
	 p6YKnYZG2mudfejMND2SnT0nr4AyCfNZtsXjTPEVoeIqKIZamqAc2ht3JbhpJyVB2gB36
	 p34HFO39MCCsuWmnZIdiPouQJiGow8PhY/UbzS/oZxruHe9SN9bCoPHTDskIgIYwWkIqH
	 FkaKvZ8zAjzwa8o0AoXrSpcprCe1RNzy8e7uIpZdGUgreP6vfsE43IKev8yTluywScZA5
	 BSs1XH2X7BqhkS1OGhaRiw6AuK8tBytiZ6+BonXi18+mBAr7jqkf+D6hCAryyUSM0dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542831;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=o3LL7/UQf1MwO8WihJGlMqXe8qkuT5+jlNSs8L9dlWM=;
	b=MFP8oJShHR9k/tjT30km+nR5KW7IDEqd4WOhzX/ZF8K0q0Zs2fW2P0PgVGXpcJyuNvCQ
	 u415qCyp35dglJ7CLm2tGoGf47qmWQNXXMr/mke5mBNtxNdx3mXqbch3KTaBn7xj3yMMF
	 4Hf/90mUVSyR0GNzqKLKgmG36AR/MhmQo7+Z1ZQDo9Hzz6O5tnoo+fq89iNnI9HPq4Y5Z
	 TLssjatP4U6mgRGnmmqFiHz5vgcMJXoD7zYV4mVEwFaw0EnGr+KMITaSsTrZyAQdFAfbi
	 WglFns/lNWPIvJql0RP0PPRaNOFFbRpwJKquZzhp1Dn1G1NcDk/LtEL+tezE1/1XraA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=csohdeBX;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761FC60A3823;
	Thu, 17 Dec 2026 21:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 761FC60A3823
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=csohdeBX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797542829;
	bh=5M4DCyPrX1+idUj3P8/g9aSwE8/u3uywdozhd3OJLkU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=csohdeBX0jzQioTsZYMiXLUuyCwOJqjnosi+Akae2OklhBKe8VBatChmOs/G9VqB2
	 bcuR/z5q9iwa4FnWa/1h6z33usZK+7gR0tur9KO19ndiZkq0/1CQndJKYTeJSB09GO
	 4kMQytQE9WVEhDu0DK7q8qW5SOIgSsN89ZlIXTr1Acu1zVmbkDRa0EF+4Xi0pAqWI8
	 Hxa3VUjc9N0IGIjjDJr86O8hDV8fFkUTt3hPLt54+k8xN+j0Y29y4vYqzZayoCnO5w
	 iS9mP6az5UcwJed6yZCQkBKsLeoDzC5TZIHl9OtHcwl8x7XsKKejnafU+KyXfraiDa
	 YLoB2AK38lp0Q==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E5AB317E0E8E;
	Thu, 17 Dec 2026 22:27:08 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 17 Dec 2026 23:26:55 +0200
Subject: [PATCH v4 22/24] drm/tests: bridge: Set supported HDMI version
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
Message-Id: <20261217-drm-conn-hdmi-cleanup-v4-22-47945d3f6b71@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v4-0-47945d3f6b71@collabora.com>
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v4-0-47945d3f6b71@collabora.com>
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
index f56209c0ab1c..0a0e7a67a886 100644
--- a/drivers/gpu/drm/tests/drm_bridge_test.c
+++ b/drivers/gpu/drm/tests/drm_bridge_test.c
@@ -499,6 +499,7 @@ drm_test_bridge_chain_init(struct kunit *test, unsigned int num_bridges,
 			bridge->type = DRM_MODE_CONNECTOR_HDMIA;
 			bridge->vendor = "LNX";
 			bridge->product = "KUnit";
+			bridge->supported_hdmi_ver = HDMI_VERSION_1_4;
 			bridge->supported_formats = (BIT(DRM_OUTPUT_COLOR_FORMAT_RGB444) |
 						     BIT(DRM_OUTPUT_COLOR_FORMAT_YCBCR444) |
 						     BIT(DRM_OUTPUT_COLOR_FORMAT_YCBCR422) |
@@ -601,6 +602,7 @@ drm_test_bridge_hdmi_init(struct kunit *test, const struct drm_bridge_funcs *fun
 	bridge->ops |= DRM_BRIDGE_OP_HDMI;
 	bridge->vendor = "LNX";
 	bridge->product = "KUnit";
+	bridge->supported_hdmi_ver = HDMI_VERSION_1_4;
 
 	ret = drm_kunit_bridge_add(test, bridge);
 	if (ret)

-- 
2.56.0

