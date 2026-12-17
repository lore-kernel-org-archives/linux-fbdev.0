Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512932;
	b=SqnToaZ7JFgcNruk+naZgVru38DEhCZ5SUMI8SYe4kwCYbvuZJjefZZ5gVzZxC9kRJ2a
	 kT839NP3oSTfqBjKPVsyMf1Jpd5O2M+7RF5LrDV0fJdSbzQ0XWv4Og5CLDEFyUr+8LGoP
	 LuGfj18wht28gI6cfNbwTD9/G+5L5je0uedjncP5+861oDEwCygzYBdNe6+emuOu+imnr
	 JBW9kdP8XrlBfiDMdtDIfHxUyXhBlECmzYRl+HyI/YJ2+B7W1ImtD/7Ocpkkys2w10CNk
	 6kXr3OAiYyb/XqRR4ZYUH/AgD/gD7a26HSxfvwi7taWM1AK40ML5Lt8LHacISGvA5lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512932;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=atGjzYSd5WEOt87S33qIrgbkb7a0CWd+MI/NOAlNel8=;
	b=Wv2FTE6jEAG4jv4IPR3RU5clMvztjDekwO45T/G0l2wQ4nHJbHxWUFv8nXFOb9dSR+ru
	 HHpNzMBBXcD7EIj7aeXpHSr40L8LmsMZI75sUJ8MZoBh1YY0elojMAsI/LbijdBb9gS7L
	 /7A+YTWiP4tD2GpjLTd59rrVFbEVrkiDEiI8p5yKUSG76C0+Yg8apX9Hm8FXQV9ONvpOx
	 ycYZtH+nyBpGgycmx63XykcEXalZCEdX7uv09fnC7sUHrPG5AdiYlLw6wfSUoK+333X5P
	 rOUUrI5UlOvruWevziNws6rM18/iARVRoCLcsrwa4B1dl6yLPlNIQABA3IE6NmADspw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=SqWUtVQe;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E6D60A2603;
	Thu, 17 Dec 2026 13:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03E6D60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=SqWUtVQe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797512930;
	bh=0kkoGV38u7Wgv/2J/dTBH9QmfhoxSsBdCyAqfaAGPTw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=SqWUtVQemNi5cPEML4xVOc1PcVom8ZLv4qiVGAaEeM/gLcaTasEO5VyVmi01lbPMP
	 7uzAO5aTelDzTyxfNCyPPhGE1zLcHHujtg2tzm8n7WFiQ+1IESWjJ77GHniUYK9L3f
	 UsBWi4JxT6xCgff+d3I1r4ychYaxLgHiiieqA8PIuv56Bn26COACgxppeuPXa4zTyv
	 khtuTyGo4dlsJCykeYgaZ8ZnWD2BdDIG5ekOR0Ey5bBAYQJX8PGw393xgZUJEU3d0Q
	 NUPIa1EbWxTiVoSQLsDAKKAaJWaugVmzpGa7Lxs9xDWrjNcUmqyD21ifX10jX237Dx
	 14hrY/TGRdDRw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3EF1617E0183;
	Thu, 17 Dec 2026 14:08:50 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 17 Dec 2026 15:08:44 +0200
Subject: [PATCH v3 11/24] drm/connector: Fix comment in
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
Message-Id: <20261217-drm-conn-hdmi-cleanup-v3-11-3e838d2231b2@collabora.com>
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

The comment related to the computation of maximum TMDS character rate
refers to a non-existent caps->max_tmds_char_rate, a left-over from the
early stages of development.

Update the statement to reference hdmi_funcs->supported_tmds_char_rate.
While at it, replace the incorrect "determinate" with "determine" in the
same comment block.

Reviewed-by: Maxime Ripard <mripard@kernel.org>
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

