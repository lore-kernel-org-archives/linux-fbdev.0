Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679726;
	b=QGupA+Nxk5KU/8mLjkb6cmrbO8OwQDMjHDyqY+55I3K6gzVVaiGeVnSiMHRubNE8h2nc
	 A0HBhx8EbRXAhEbcA50UkIKX0D0qHGDrGaCjftW8jA2cMrcS0Txkzbf0D8hlBVWIqWXzX
	 iQ8mu142YKrB8mWBhnRPN0h7Emp/2GwH5cTleoF/zrRoZknItl13mZ1Ukq9+SYCv1jLJu
	 jviu22fX9qH3Q3FSJ8pGyPCF1RgJ8HoXmbMZ9B46xSIsd0NQmFtuLmp1xkwaJfyQ25as7
	 ACI7iViWRKRCECH+6g+6TsewXEz8vdU0c5P2K0T9nZQ0OGkNKBXINNJZkguF3ky9NJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679726;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=vL/Ykqmk+cc90/w3m4DBdbixXBxYYxW043rbI4rpF2s=;
	b=RqEsukLcWiG+Ftv9DW8Vqc2Rj86SMmRxdADSdJCZDj+kOQNbCFp3vGJvNNmQ1XEOcvhV
	 PCpaerEzR5XwFVKpcOMqCOnNYatH0AjJZVLe2dCiy3fwVon4htsmxy+otkmsn2W6h8GQQ
	 mgHbNb2vM97fUg1iAjDKkwWp+nYet+j8joDjonqL40L7qE5odewbBuzoiY8EHy3k68Bk7
	 Z0Gx8B11Lxgfm+ebQNRV6zS5k9B+FPFKd6j7qsKlVy9EPZzNxD26C1BuBYDGIiyEekvZ7
	 YcPQZNzTK9Zdq1f0fIva76R36LzdoPngJxnEl+4dlc0DlUEqlDGNl+3JmoFAxGa/VIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=cYz3iqcO;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A173606A6B4;
	Thu, 31 Dec 2026 01:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A173606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=cYz3iqcO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798679718;
	bh=0vikBPvy+9FopI/iVySbIRAqboENKmXLdSNjfAp+tkw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=cYz3iqcONlgbsISHxzDAd+HXri3LylzJL4RS81L77p+lXptrT8eSMZbCIfZDZkiYy
	 Xf4MMRdvzpmLz2cGLSyNfXUmCLgoxN5EgJxvrhSkzB0vzP0Z3SrkdLVcbICNaGYgD7
	 8OLsYiX32BhHd+uwwmrAJaXoX8sSMmbbRgwNrDXssX21NBECfVlF8/dXU9kzdhmEc9
	 /vBbyozon+67I5TF/d3StkkebFXV6MgArB8UI6WaBKyTWvNijd8j3AX0S+H78PAI5y
	 bYdZEgGgDKVOGoPtHd+5QrWqTllcBMMekG7cuIcYPnO7ugdZYBqfmDPngcq4NXGr3+
	 r4r6iwqRS9AEQ==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 84D1A17E0FA7;
	Thu, 31 Dec 2026 02:15:18 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 31 Dec 2026 03:14:16 +0200
Subject: [PATCH 05/11] drm/display/hdmi: Emit HF-VSIF when ALLM is enabled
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
Message-Id: <20261231-hdmi21-allm-v1-5-e7318ba37732@collabora.com>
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

Resolve whether Auto Low-Latency Mode is to be signalled to the sink in
drm_atomic_helper_connector_hdmi_check(), based on the "allm_mode"
connector property and the sink capabilities, and store the outcome in
the new drm_connector_hdmi_state.allm field.

When ALLM is to be signalled, generate an HF-VSIF (with the ALLM bit
set) instead of the legacy HDMI VSIF.  As the H14b-VSIF, and hence the
HDMI VIC, cannot be used in that case, make the AVI InfoFrame carry the
equivalent CTA-861-G VIC for the HDMI 1.4b 4Kx2K modes.

Since none of the drivers using the HDMI state helper support HDMI
Gaming VRR yet, i.e. VRR_EN signalling via the VTEM, the "Auto" mode
doesn't enable ALLM for now.  Coupling it to Gaming VRR, as required by
the HDMI 2.1 specification, section 7.6.6, is left for when such support
is added.

Note that userspace doesn't expect "allm_mode" changes to require a
modeset, while the HDMI state helper has no means to update infoframes
otherwise.  Hence a change of the ALLM state only reaches the sink on
the next modeset, similarly to HDR output metadata changes.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/display/drm_hdmi_state_helper.c | 104 ++++++++++++++++++++++--
 drivers/gpu/drm/drm_connector.c                 |   2 +
 include/drm/drm_connector.h                     |   7 ++
 3 files changed, 108 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
index 40f5b76a1cf4..fc40a28c71fc 100644
--- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
+++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
@@ -732,6 +732,18 @@ hdmi_compute_config(const struct drm_connector *connector,
 	return ret;
 }
 
+/*
+ * Whether the HDMI Forum VSIF (HF-VSIF) is to be emitted instead of the legacy
+ * HDMI VSIF, i.e. when ALLM is to be signalled to the sink, as resolved by
+ * hdmi_compute_allm().
+ */
+static bool hdmi_use_hf_vsif(const struct drm_connector *connector,
+			     const struct drm_connector_state *conn_state)
+{
+	return connector->display_info.has_hdmi_infoframe &&
+	       conn_state->hdmi.allm;
+}
+
 static int hdmi_generate_avi_infoframe(const struct drm_connector *connector,
 				       struct drm_connector_state *conn_state)
 {
@@ -752,6 +764,18 @@ static int hdmi_generate_avi_infoframe(const struct drm_connector *connector,
 	if (ret)
 		return ret;
 
+	if (hdmi_use_hf_vsif(connector, conn_state)) {
+		/*
+		 * The HDMI 1.4b 4Kx2K modes can't be signalled via an HDMI VIC
+		 * when the HF-VSIF replaces the H14b-VSIF, hence the AVI
+		 * InfoFrame must carry the equivalent CTA-861-G VIC instead.
+		 */
+		u8 cta_vic = drm_hdmi_cta_vic_from_h14b_4k_mode(mode);
+
+		if (cta_vic)
+			frame->video_code = cta_vic;
+	}
+
 	frame->colorspace =
 		output_color_format_to_hdmi_colorspace(connector,
 						       conn_state->hdmi.output_format);
@@ -834,8 +858,6 @@ static int hdmi_generate_hdmi_vendor_infoframe(const struct drm_connector *conne
 		connector_state_get_mode(conn_state);
 	struct drm_connector_hdmi_infoframe *infoframe =
 		&conn_state->hdmi.infoframes.hdmi;
-	struct hdmi_vendor_infoframe *frame =
-		&infoframe->data.vendor.hdmi;
 	int ret;
 
 	infoframe->set = false;
@@ -843,15 +865,75 @@ static int hdmi_generate_hdmi_vendor_infoframe(const struct drm_connector *conne
 	if (!info->has_hdmi_infoframe)
 		return 0;
 
-	ret = drm_hdmi_vendor_infoframe_from_display_mode(frame, connector, mode);
-	if (ret)
-		return ret;
+	if (hdmi_use_hf_vsif(connector, conn_state)) {
+		struct hdmi_forum_vendor_infoframe *frame =
+			&infoframe->data.vendor.hdmi_forum;
+
+		ret = drm_hdmi_forum_vendor_infoframe_from_display_mode(frame, connector, mode);
+		if (ret)
+			return ret;
+
+		frame->allm = conn_state->hdmi.allm;
+	} else {
+		struct hdmi_vendor_infoframe *frame =
+			&infoframe->data.vendor.hdmi;
+
+		ret = drm_hdmi_vendor_infoframe_from_display_mode(frame, connector, mode);
+		if (ret)
+			return ret;
+	}
 
 	infoframe->set = true;
 
 	return 0;
 }
 
+static int hdmi_compute_allm(const struct drm_connector *connector,
+			     struct drm_connector_state *conn_state)
+{
+	const struct drm_display_info *info = &connector->display_info;
+	bool gaming_vrr;
+
+	conn_state->hdmi.allm = false;
+
+	if (!connector->allm_mode_property)
+		return 0;
+
+	if (!info->is_hdmi || !info->hdmi.allm)
+		return 0;
+
+	if (conn_state->allm_mode == DRM_ALLM_MODE_ENABLED) {
+		conn_state->hdmi.allm = true;
+		return 0;
+	}
+
+	/*
+	 * TODO: Handle HDMI Gaming VRR support, i.e. VRR_EN signalling via the
+	 * VTEM, which no driver using the HDMI state helper provides yet.
+	 */
+	gaming_vrr = false;
+
+	/*
+	 * Per HDMI 2.1 spec, section 7.6.6, when Gaming VRR is enabled and
+	 * the sink advertises ALLM support, the source must set ALLM_Mode
+	 * in HF-VSIF.
+	 */
+	if (conn_state->allm_mode == DRM_ALLM_MODE_DISABLED) {
+		if (gaming_vrr) {
+			drm_dbg_kms(connector->dev,
+				    "[CONNECTOR:%d:%s] ALLM cannot be disabled while Gaming VRR is enabled\n",
+				    connector->base.id, connector->name);
+			return -EINVAL;
+		}
+
+		return 0;
+	}
+
+	conn_state->hdmi.allm = gaming_vrr;
+
+	return 0;
+}
+
 static int
 hdmi_generate_infoframes(const struct drm_connector *connector,
 			 struct drm_connector_state *conn_state)
@@ -918,6 +1000,18 @@ int drm_atomic_helper_connector_hdmi_check(struct drm_connector *connector,
 
 	new_conn_state->hdmi.is_limited_range = hdmi_is_limited_range(connector, new_conn_state);
 
+	/*
+	 * FIXME: A change of the resolved ALLM state only requires the HF-VSIF
+	 * to be updated, but the HDMI state helper provides no way to update
+	 * infoframes without a full modeset, since drivers only reprogram them
+	 * from their enable path. As userspace doesn't expect "allm_mode"
+	 * changes to require a modeset, the updated HF-VSIF only reaches the
+	 * sink on the next modeset, similarly to HDR output metadata changes.
+	 */
+	ret = hdmi_compute_allm(connector, new_conn_state);
+	if (ret)
+		return ret;
+
 	ret = hdmi_generate_infoframes(connector, new_conn_state);
 	if (ret)
 		return ret;
diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
index 2f15da1b67b5..9a5e604ba412 100644
--- a/drivers/gpu/drm/drm_connector.c
+++ b/drivers/gpu/drm/drm_connector.c
@@ -2551,6 +2551,8 @@ EXPORT_SYMBOL(drm_connector_attach_vrr_capable_property);
  *	ALLM is only signalled if the sink advertises support for it in its
  *	HDMI Forum VSDB or SCDB; otherwise the property has no effect.
  *	Userspace can detect sink support by parsing the EDID directly.
+ *	Depending on the driver, a change of the property value may only take
+ *	effect on the next modeset.
  */
 
 /**
diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
index b0524dd0ebc1..f5b8e9dbbce1 100644
--- a/include/drm/drm_connector.h
+++ b/include/drm/drm_connector.h
@@ -1210,6 +1210,13 @@ struct drm_connector_hdmi_state {
 	 */
 	bool is_limited_range;
 
+	/**
+	 * @allm: Is Auto Low-Latency Mode (ALLM) signalled to the sink?
+	 * Resolved from &drm_connector_state.allm_mode and the sink
+	 * capabilities.
+	 */
+	bool allm;
+
 	/**
 	 * @output_bpc: Bits per color channel to output.
 	 */

-- 
2.56.0

