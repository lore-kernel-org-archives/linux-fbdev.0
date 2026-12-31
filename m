Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679724;
	b=vrdkIk+Gfl0AqGc8XB0jMSIauLaYcaMIXMxECfyGKAqTvhNzgkx1iumitKz1A7mRMQhz
	 ABTz6mXej5mM1r9QL2kNfu/eKFNPV3UCG1Dg+TmqIIwWXlDDGIcZrA1HKfUxI6XeVGGE9
	 Qq3eji75Jbv0zPxG3iTFEuPQyklksleWpEtuMKZrIVpUWj4je8RJEK7eguX2yDB2xPsFq
	 x8rruLEAfexZGLHtDqO+reChnUVfZri06JIK3nPAkmiLr43K/3CKiJtYT3N2pj13jbl87
	 6hzXgqXsVdMhSdNSPq7Gbi3X0tH9HvDp0ZpfrlJR+QA/l20FnJzonrmgV1mzwfiUEaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679724;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=I/xdR2ZByGVBrMHXXfjWyP+cT3ks7lKKdfBVHLmcAXU=;
	b=PiOy0L+rLlIlPLRKoyjlarZJRWdFab5NXjrR1SXt3JmnEhpyMFwCcBF+38Vn8AAeo0Ni
	 g8FLEsso/L1qp1JiK6eES4G25dfWBBDvqTx0QWAr3UebYJ8tQRG7XbZ+y36tq28OOg+G4
	 Sb+UsZ+gKywdOHRzTIrh7gPm7UiVqxg3KtylQQ25HpkzWkiBI3dWkcPz1zspJlJ6Z8L2Q
	 acWJ73GOWC63dx0gtR1TIb6vI8KveiP0A19eQPOWfqXBpCrgRiamngJzua9jQuj10VjB+
	 GGM3xCfp5MUsuNGuGxkcrLdh+RmU0JGJxRZFg8ipUc3RKd5oRiJupCj/u9LWdz/n8mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Tcjpr8uO;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20453606A684;
	Thu, 31 Dec 2026 01:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20453606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Tcjpr8uO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798679716;
	bh=7QyTgTQZxUCG63V1L/9xziPDQzMLpxj89I+eCcpCmxY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Tcjpr8uOvS/CQdQy45EA5IXKUsCegPp1nodTZkSMtqCdTxN+WcLfHJ/+kKfMKdma5
	 /CnSAthNxwM4DspcFaWkuhSlxxgvu1ga/tsn/2vH/gmb8J46qcpM5RW0bHtPLDWW2A
	 xZX5qfqfahB4Do1d/YR9OPbbd9vHwYcMz0MXXLzYwpk5Bl3FJ8U55iQ0PDW5vrxBMq
	 Lj3+GyNGUiBJiPIeoY4Jot1kgKuV/5PFkTzHcj46wh2Nrzb28MliURhZeZMvJJX4Xx
	 OGh4lqvRzcSqa+rdn2dSsuhJfGuZV001jeQQG2oNUUcfzy3z0Q3rvnDs4eXoPWyqj8
	 DDGGOIbm2ohyA==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 31D4817E0EE1;
	Thu, 31 Dec 2026 02:15:16 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 31 Dec 2026 03:14:13 +0200
Subject: [PATCH 02/11] drm/edid: Add helper to build HF-VSIF from display
 mode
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
Message-Id: <20261231-hdmi21-allm-v1-2-e7318ba37732@collabora.com>
References: <20261231-hdmi21-allm-v1-0-e7318ba37732@collabora.com>
In-Reply-To: <20261231-hdmi21-allm-v1-0-e7318ba37732@collabora.com>
To: Helge Deller <deller@gmx.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Daniel Stone <daniel.stone@collabora.com>, 
 Marius Vlad <marius.vlad@collabora.com>, kernel@collabora.com, 
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2

Add drm_hdmi_forum_vendor_infoframe_from_display_mode(), the HF-VSIF
counterpart of drm_hdmi_vendor_infoframe_from_display_mode().

The helper only populates the 3D structure fields derived from the
display mode.  The other HF-VSIF fields (e.g. ALLM, CCBPC) depend on
connector state and are left to be filled in by the caller.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/drm_edid.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 include/drm/drm_edid.h     |  5 +++++
 2 files changed, 47 insertions(+)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index cb1e9e522d28..a3511e7b5214 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -7823,6 +7823,48 @@ drm_hdmi_vendor_infoframe_from_display_mode(struct hdmi_vendor_infoframe *frame,
 }
 EXPORT_SYMBOL(drm_hdmi_vendor_infoframe_from_display_mode);
 
+/**
+ * drm_hdmi_forum_vendor_infoframe_from_display_mode() - fill an HDMI Forum
+ * vendor infoframe with data from a DRM display mode
+ * @frame: HDMI Forum Vendor InfoFrame
+ * @connector: the connector
+ * @mode: DRM display mode
+ *
+ * Initializes @frame and populates the mode-derived fields, namely the
+ * extended 3D structure / 3D_Valid fields, from @mode.
+ *
+ * The HF-VSIF is used to signal HDMI 2.x features such as Auto Low-Latency
+ * Mode (ALLM) and the colour content bit depth (CCBPC). Only the 3D-related
+ * fields are derived from the display mode here; the remaining feature-specific
+ * fields are expected to be filled in by the caller based on connector state.
+ *
+ * The caller is responsible for making sure the sink supports the HF-VSIF, i.e.
+ * it advertises an HDMI Forum Sink Capability Data Structure (HF-SCDS).
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int
+drm_hdmi_forum_vendor_infoframe_from_display_mode(struct hdmi_forum_vendor_infoframe *frame,
+						  const struct drm_connector *connector,
+						  const struct drm_display_mode *mode)
+{
+	int err;
+
+	if (!frame || !connector || !mode ||
+	    !connector->display_info.has_hdmi_infoframe)
+		return -EINVAL;
+
+	err = hdmi_forum_vendor_infoframe_init(frame);
+	if (err < 0)
+		return err;
+
+	frame->s3d_f_struct = s3d_structure_from_display_mode(mode);
+	frame->s3d_valid = (frame->s3d_f_struct != HDMI_3D_STRUCTURE_INVALID);
+
+	return 0;
+}
+EXPORT_SYMBOL(drm_hdmi_forum_vendor_infoframe_from_display_mode);
+
 static void drm_parse_tiled_block(struct drm_connector *connector,
 				  const struct displayid_block *block)
 {
diff --git a/include/drm/drm_edid.h b/include/drm/drm_edid.h
index a2617aa34edf..677f993e4f06 100644
--- a/include/drm/drm_edid.h
+++ b/include/drm/drm_edid.h
@@ -32,6 +32,7 @@ struct drm_display_mode;
 struct drm_edid;
 struct drm_printer;
 struct hdmi_avi_infoframe;
+struct hdmi_forum_vendor_infoframe;
 struct hdmi_vendor_infoframe;
 struct i2c_adapter;
 
@@ -369,6 +370,10 @@ int
 drm_hdmi_vendor_infoframe_from_display_mode(struct hdmi_vendor_infoframe *frame,
 					    const struct drm_connector *connector,
 					    const struct drm_display_mode *mode);
+int
+drm_hdmi_forum_vendor_infoframe_from_display_mode(struct hdmi_forum_vendor_infoframe *frame,
+						  const struct drm_connector *connector,
+						  const struct drm_display_mode *mode);
 
 void
 drm_hdmi_avi_infoframe_quant_range(struct hdmi_avi_infoframe *frame,

-- 
2.56.0

