Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512941;
	b=PJuzdWQOr6REYN7Mb7PPb7b1e76NW95s4DpmsClAbye7FQdZzgSvT+2VNyRgmI0Ece+2
	 JOi6pdn5wpYGWyppADScR3itZ7e9/UADJfTgCuingy+58hnVDN3qckujvhy7oenUxYfl0
	 RVJbJdKwADo7hidUAD05fEDmb2yJ+SihLPy0tv9w1QZoA9yEYhBCLUMAnRpw+9Iq14iF/
	 Mk0MNomPcIbct/mGt07c49nNgVkyAGsTxgHusdU9/zAiLV8aCjV5lTW+GC5iAxygyNoHY
	 JoSZt5tYYTlGZpiPIv1k5WP9aMOSdxGRtvj9IcmPt4bukPqbH5N45qm/FtPTv15M1JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512941;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Xt+sYpMAXype5oXEFVZKxZPduWJqzQNqvcG1O7gUCZA=;
	b=QYU8SJJpaofiOeZDjwtqtU3WHJmHlSRIWer2vKFaiMdqQGIx03JZNneVSPfJ6de+M4Ad
	 dRPhDDgjUBG+WPS13ClHDKaKQ044YecjIMgRRbnSSC/ZFapUXkZAIolWsZJySkezJ1SXc
	 +cnP6IVt8XniDAZ4QfHQPAzqOpYe2obPZIYuxaV33TdLhJ4uNZiJfuLo1vGsM0VC8ZK9S
	 Ylmlq1+IbPwAs0wFMQpJk0vRrHwYaKYsk0e1SNf5cGF1MMfzHsmwdTkhQb2WuS3iW5k4N
	 zS6Bi601kX4Wt2JvIjV2rYAZUk3mLVaMR1x0KM9QPXN2+xtO5HpCc9ITlvkjrGXMa6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KdJm6iu9;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2E360A5BD2;
	Thu, 17 Dec 2026 13:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D2E360A5BD2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KdJm6iu9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797512938;
	bh=gQkw7DDwRisxtPSgc5IQ9q7PWEJh3Le3XGva+GqwDys=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=KdJm6iu9V77ZyOK6PXB8EQr9J7MXvoYUAiM+0uzHSzbCGfkBQecx9FNL1EHNFSROo
	 8iZzKngsi12HxUDxa8+47RNcRODOd8BXWAGP/aYDcntYnixkRgQUccGhjSrPhtINJN
	 tbNQmmKLsvbfaaVKiymk6KQe+1Li8iUnNk1tyD9M+A/UgrshGdlT3ClzZIOiDg5hLG
	 CPNlR7TXzH8RM60upEs1ZNll/ZJ8Dad092V5I5DgWiuh4yql11VPaoQ0yNMGdHWDco
	 ZuObpjnykUx/R4Ro/21NFQJ+77+watPxomEGJH7OI9jN4WHRcCE8PGEfEoMpCvfVrj
	 DlSvn2z6tTf1g==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C3D2D17E0CEA;
	Thu, 17 Dec 2026 14:08:58 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 17 Dec 2026 15:08:55 +0200
Subject: [PATCH v3 22/24] drm/tests: bridge: Set supported HDMI version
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
Message-Id: <20261217-drm-conn-hdmi-cleanup-v3-22-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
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

