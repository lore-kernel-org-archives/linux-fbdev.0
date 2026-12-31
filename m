Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679725;
	b=R1wxUntCcMlMWTxUJxjvuq+4OD+lpp4I+VcWinIuPG5XFHX//YsPfrne6bepw/1XTzW7
	 PBEoY51L3cucHeou8yFv3lHjft7L7k5vZTlClDCHCIOBOSAqqo/az7pUA/RzTEa62YHQA
	 ZXE8QyL3Ed4Y/y5Pb53XeNNTIqWNNcJ0nXpADtqzud9EAA9jsSLL7Yln2P3t0TY95Ud3Z
	 iV08vCVzlk0NTeCopRF0K8V51TkUmxpdzsZLLlRpYRQweihHKKE8A7S7m2mrAcTbaaVfv
	 S8v2gmZSIDhLo/Z1tpmJGfvSPVA9py5BlXj7ePJHk5utcFEqJVRJLIU7rEIvZlOAmRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679725;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=mWJMPctVJHszTnLnmpXuoIDSJmDeNa7tMz//Ry21XvM=;
	b=hfoi3d//CP56AmDem/eaJRMeKolbTrkL6q89BhWA8CJSgQwYcBCd9WmoQ6nXzTmGQ3WS
	 4RqKNbuWMlHBmPuhAODcx/qYJmDe/ljsxkMEuebEeOpDz9zoxjW5qvGI3OOqblMxEWkLN
	 rbRMBAkVP/ZMG9fudzyO7SPwvvh7Jbu5HYchyuMZ+Tvr8bGTtxwyNsx8b5tdYxh/n5YOR
	 KEkjWuyLYQ2rrsN9XTkuqztqoQFVBCzgNZIn2lVEishMJPPVDcwGTGeIZu0CKpDLLe0ln
	 +Nz14XBbJe7IHgp6co3xcD/in3NayQ1SizCcjvByShpOAbP3PU4DBsPhwD2eO9OJqSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="HYN/EI3X";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E398606A6B0;
	Thu, 31 Dec 2026 01:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E398606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HYN/EI3X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798679717;
	bh=laJKYUtA+CYzln67yvpiMHJ4LHXIC08Nnfhxnw9Sk0k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=HYN/EI3XJ0weGdjDuYVSnhtmKeypB85XwncPDtuukiAP86htkh8HbRGCzKDXzUOnC
	 0mji+8qH7NBps7oGXtQAQixG3oXcrZYFJ4ESMAWmNEEikl7ZiPPEWRmhFMtDQpQJ1Z
	 r+TFF/gbDDcC5mhuSA7Ic6VqPxVMa9fwYri2lDxWkqSSVogoK41Gdexj0Oi0KC0Ons
	 oIhzgDUxc/vaUy4vF2e1HjLRdJw6gJNpC1zJd/VxNWpw8kAVnO2kzIBo9UcL6cq+Aq
	 CufgP3BfRaxD5FmJi2rqVEVRWElbbE4D1d3hWAcGHKAeJWuC9LgfblCu5HRlcRHHnA
	 dpyqqCSqwx16Q==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id B911317E0FA1;
	Thu, 31 Dec 2026 02:15:17 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 31 Dec 2026 03:14:15 +0200
Subject: [PATCH 04/11] drm/edid: Add helper to map HDMI 1.4b 4Kx2K modes to
 CTA-861-G VIC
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
Message-Id: <20261231-hdmi21-allm-v1-4-e7318ba37732@collabora.com>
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

The four HDMI 1.4b 4Kx2K modes (3840x2160@30, @25, @24 and 4096x2160@24)
are normally signalled to the sink via an HDMI VIC in the legacy HDMI
VSIF.  Whenever the HDMI VIC cannot be used, i.e. when the HDMI Forum
VSIF is used instead of the legacy HDMI VSIF, or when 3D video is
transmitted, those modes must be identified by their equivalent
CTA-861-G VIC (95, 94, 93 and 98 respectively) carried in the AVI
infoframe.

Introduce drm_hdmi_cta_vic_from_h14b_4k_mode() which, given a display
mode, matches it against the HDMI 1.4b 4Kx2K mode table and returns the
equivalent CTA-861-G VIC, or 0 if the mode is not one of those four
modes.  The new helper will be used by the HDMI state helper to fix up
the AVI VIC when emitting an HF-VSIF.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/drm_edid.c | 30 ++++++++++++++++++++++++++++++
 include/drm/drm_edid.h     |  1 +
 2 files changed, 31 insertions(+)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index a3511e7b5214..31c9c3616ae8 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -4550,6 +4550,36 @@ static bool drm_valid_hdmi_vic(u8 vic)
 	return vic > 0 && vic < ARRAY_SIZE(edid_4k_modes);
 }
 
+/* CTA-861-G VICs of the HDMI 1.4b 4Kx2K modes, indexed by HDMI VIC */
+static const u8 hdmi_4k_to_cta_vic[ARRAY_SIZE(edid_4k_modes)] = {
+	[1] = 95, [2] = 94, [3] = 93, [4] = 98,
+};
+
+/**
+ * drm_hdmi_cta_vic_from_h14b_4k_mode() - look up the CTA-861-G VIC
+ *	equivalent of an HDMI 1.4b 4Kx2K mode
+ * @mode: display mode to match
+ *
+ * The four HDMI 1.4b 4Kx2K modes are normally signalled to the sink by their
+ * HDMI VIC carried in the legacy HDMI VSIF. The HDMI VIC cannot be used when
+ * the HDMI Forum VSIF is transmitted instead of the legacy HDMI VSIF, or when
+ * 3D video is active. In those cases the sink must identify the mode through
+ * the equivalent CTA-861-G VIC carried by the AVI infoframe.
+ *
+ * Return: the equivalent CTA-861-G VIC (95, 94, 93 or 98) when @mode matches
+ * one of the four HDMI 1.4b 4Kx2K modes, 0 otherwise.
+ */
+u8 drm_hdmi_cta_vic_from_h14b_4k_mode(const struct drm_display_mode *mode)
+{
+	u8 hdmi_vic = drm_match_hdmi_mode(mode);
+
+	if (!drm_valid_hdmi_vic(hdmi_vic))
+		return 0;
+
+	return hdmi_4k_to_cta_vic[hdmi_vic];
+}
+EXPORT_SYMBOL(drm_hdmi_cta_vic_from_h14b_4k_mode);
+
 static int add_alternate_cea_modes(struct drm_connector *connector,
 				   const struct drm_edid *drm_edid)
 {
diff --git a/include/drm/drm_edid.h b/include/drm/drm_edid.h
index 677f993e4f06..3a28eb83586d 100644
--- a/include/drm/drm_edid.h
+++ b/include/drm/drm_edid.h
@@ -374,6 +374,7 @@ int
 drm_hdmi_forum_vendor_infoframe_from_display_mode(struct hdmi_forum_vendor_infoframe *frame,
 						  const struct drm_connector *connector,
 						  const struct drm_display_mode *mode);
+u8 drm_hdmi_cta_vic_from_h14b_4k_mode(const struct drm_display_mode *mode);
 
 void
 drm_hdmi_avi_infoframe_quant_range(struct hdmi_avi_infoframe *frame,

-- 
2.56.0

