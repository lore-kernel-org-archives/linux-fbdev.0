Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542821;
	b=F4jMg+EbmozmTqqwL0BWmpPtZ0iMPQEeGLKxEqe1XVJFh//kQUfjyMmZNFyv8NdqFBms
	 +M7Gz8bueQEphEvR5YioTENeP+ILinGREOvIj9LrODCqI8AocxbvVSeXGL5pEWxyQuRdL
	 hEwTSdBp2gTuZQgEcX402HCpXskIkMhvNMxnMVytTEOAu8hQSluBKE4qh6tchCmyT5d2I
	 grExfvS2xr+iocvwZoRSa3jvXHLk8/dtT2GM7B6Vrjrr4409fb8I7/MfaXlSVCxZVnBdQ
	 /VCUTD/P3LiaCdt0z4bu0R1XUSVczhc/6oBIZ18XTNsiYzOOMFoebs/GxeY4trJZrLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542821;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=FhGq6wnYW8dWcFUoiKChGcrEWu5JG3Q0Tkc8svmkMXw=;
	b=mYyRlXtDuHZTJcIaU54Abjz15bYwc15NfpC6VGqpUdyxiqoDjXSzAZJQd6qhdFJzLvq3
	 CEnCN/QN4t37hkvOLyCqCPPnOeON17GK1aZnLz+25nEWfd89R1kucXQLapdpYTsQ6u2pQ
	 Tbt4RRKdqJUniPYTYJivS5VIMUBm/x20Fam9pgut9h6mgvdddDhuGPZGs/lqxHGUgk5qe
	 ATKxb0qNpVU4noku2YwvQ0hTYbxUPIclZ3akWCLoKgEZkt7xahSJVEK4oS+3LGf20103U
	 HV98lVuvpYw3PuUTW3Pv0xGuloyoGEozL+xEbH63FxzzoNXWVPKNh9YqcwOno9YoqaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="R/zc/B2v";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F1D606A693;
	Thu, 17 Dec 2026 21:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06F1D606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=R/zc/B2v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797542819;
	bh=T0kroZfsOsj7SdiiiqyUTU8pbNCGsrwSvPMBPF3Vn80=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=R/zc/B2vROTV/qnmD0pqJOkgfm/tTmcdRzjzrtMvdxYTvIjDdWRfral2iR54fBBty
	 L/5ZFEczQ1IEVvsKCUNzXFFHn/tjyRffTPJ6SudtwekjQVR7KQImld4yGV13fawmkV
	 TSefJI79fkEXrGyWeCFcF+NABuQU39vvQV3WmLzd3+sXG0JBpmkqvpjmzv9L4g8qB9
	 5COH0b3y7qBaxRjIIXJ76yIpWftHOAMWx2+cP4dvEOpPxBhja7TzkhTQRRvNpbnzsf
	 M40+WTI0+q1wSS72HWA0WNkQCWarV7GSUTvdUe9e1o5LWNHO+rj6isl5tDrnrbWB0u
	 SlRMZkBD+wKhg==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 76A7E17E079B;
	Thu, 17 Dec 2026 22:26:59 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 17 Dec 2026 23:26:44 +0200
Subject: [PATCH v4 11/24] drm/connector: Fix comment in
 drmm_connector_hdmi_init()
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
Message-Id: <20261217-drm-conn-hdmi-cleanup-v4-11-47945d3f6b71@collabora.com>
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

The comment related to the computation of maximum TMDS character rate
refers to a non-existent caps->max_tmds_char_rate, a left-over from the
early stages of development.

Update the statement to reference hdmi_funcs->supported_tmds_char_rate.
While at it, replace the incorrect "determinate" with "determine" in the
same comment block.

Reviewed-by: Maxime Ripard <mripard@kernel.org>
Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/drm_connector.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
index dcae52317046..1af1fbb816b3 100644
--- a/drivers/gpu/drm/drm_connector.c
+++ b/drivers/gpu/drm/drm_connector.c
@@ -618,13 +618,13 @@ int drmm_connector_hdmi_init(struct drm_device *dev,
 		return ret;
 
 	/*
-	 * The supported HDMI version can be used to determinate the maximum
+	 * The supported HDMI version can be used to determine the maximum
 	 * TMDS character rate allowed by the specification. Some controllers,
 	 * however, may support a lower rate than that version would imply.
 	 *
-	 * A non-zero caps->max_tmds_char_rate lets drivers override this
-	 * default with the actual controller capability. A value of zero keeps
-	 * the limit inferred from supported_hdmi_ver.
+	 * A non-zero hdmi_funcs->supported_tmds_char_rate lets drivers override
+	 * this default with the actual controller capability. A value of zero
+	 * keeps the limit inferred from supported_hdmi_ver.
 	 */
 	if (hdmi_funcs->supported_hdmi_ver >= HDMI_VERSION_2_0)
 		connector->hdmi.max_tmds_char_rate = HDMI_2_0_TMDS_CHAR_RATE_MAX_HZ;

-- 
2.56.0

