Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679725;
	b=CR4uwDFnuOSjkIZg/oKvP7N6ekeBR/+yOw2uyhn5IjNMCtUzUJgaESe/tnIq2UPgk6WR
	 vcYFVbPn5XOdGHF1OKwFIUwYA7nJ5ozOvb3iZUxNEHONC1hN6R19urq6q7cLiMG33FiJ+
	 n3MnLc+fz9LGkM7RwWS8NQtRIEqWg51rCYwvER03C2UQH9xNbcszizuETxCWFRsbKqVKA
	 wVbxxJvyn2N7ra3B+DxTVi8hfne3+FEs4iCQScXX80f9BMll241ymTTw5wN7liZFfD9gq
	 NAS/jwXE/U5dSr50mijK2c/l2jpjyR/+FmEtQACAn9rFk4GoXymhZgejL0V25xvTqBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679725;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=jphDBYJgdtVK/oHotZm7c7lsPQI0l9wa5jhJStGcP6Q=;
	b=fZlTs8d3GZCLqofXnpR7M91DdQJCZQwrsA4YvBkpF4Ob9Sbw4Bgys+U/8k/VlkSKnVnR
	 QyH7jmJBBytnzl6ge5FMarfk68YpBQWPqd2w153eOIMjiJNMa2xTObOHz4qqzzU2U9EHi
	 THkN8HpxhMWCV9NTPJGHwoSiy5H+jhhwVxWSs5eIk4Ulp3yG5CWsKS0NhIWcfxCKJpWIA
	 sNdtCHWMypw//ikVVJNDldKWxDQAWM1yRH3afwJnEMTTksN4zwkGQEPRh3JNDJnB07eex
	 SpQczTRmbd1Kn2fUzJCRpbym9AzUCH63FuDKHsjnq5MpOxPGTGGSTvcppvA1muQGkoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=FAlCOVDs;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49804606A6B3;
	Thu, 31 Dec 2026 01:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49804606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=FAlCOVDs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798679719;
	bh=TFffdQ7ri+eLG1YBFhb7eOtghs0T9hql13Ucg/D6DAY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=FAlCOVDsuzRO50eLMfvc2ITM2OqLphNecAA3D/7B7sz3ZDhqRawvFbb2Y0GW8TrPF
	 J96tIOFRmBW8ek3y9nWHgOAFzLjuiPo62QtRlcaqtE219rrj1Bm/YSb6R0WTQODqtY
	 bWJoSiqV+gn84f33M2lnJHbARsVFxcVay+JoN4mHkm7MH+vAdrczbqs4EeV3rhSMdk
	 NatpzfOF9nYdTY7opcejLGHNdMjiM2uv3Z0/N0WYmXgfvmaGkRmoGyYdG2B4+AdvN3
	 GaJNFvnkslg8/OKyulboaJD0MvuLLunyeWs6mPKvHD9cEEYM2gC7xcvCOeQmH1JOki
	 ieZkrvFBeVV4Q==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4F20117E0FA8;
	Thu, 31 Dec 2026 02:15:19 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 31 Dec 2026 03:14:17 +0200
Subject: [PATCH 06/11] video/hdmi: Decode HF-VSIF in hdmi_infoframe_log()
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
Message-Id: <20261231-hdmi21-allm-v1-6-e7318ba37732@collabora.com>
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

Extend the infoframe logger so that an HDMI Forum VSIF is dumped with
its actual contents (HF-VSIF version, ALLM, CCBPC, plus all 3D-related
fields when 3D_Valid is set) instead of being rejected as "not a HDMI
vendor infoframe".

Introduce two small string-table helpers (hdmi_3d_pref_2d_view and
hdmi_3d_view_depend) and dispatch on the OUI from
hdmi_vendor_any_infoframe_log() into a new
hdmi_forum_vendor_infoframe_log().

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/video/hdmi.c | 68 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/drivers/video/hdmi.c b/drivers/video/hdmi.c
index 72ee7411df84..874ad6a045a0 100644
--- a/drivers/video/hdmi.c
+++ b/drivers/video/hdmi.c
@@ -28,6 +28,7 @@
 #include <linux/export.h>
 #include <linux/hdmi.h>
 #include <linux/string.h>
+#include <linux/string_choices.h>
 #include <linux/device.h>
 
 #define hdmi_log(fmt, ...) dev_printk(level, dev, fmt, ##__VA_ARGS__)
@@ -1721,6 +1722,68 @@ hdmi_3d_structure_get_name(enum hdmi_3d_structure s3d_struct)
 	return "Reserved";
 }
 
+static const char *hdmi_3d_pref_2d_view_get_name(enum hdmi_3d_pref_2d_view view)
+{
+	switch (view) {
+	case HDMI_3D_PREF_2D_VIEW_NONE:	return "No preferred view";
+	case HDMI_3D_PREF_2D_VIEW_RIGHT: return "Right view";
+	case HDMI_3D_PREF_2D_VIEW_LEFT:	return "Left view";
+	case HDMI_3D_PREF_2D_VIEW_ANY:	return "Either view";
+	}
+	return "Reserved";
+}
+
+static const char *hdmi_3d_view_depend_get_name(enum hdmi_3d_view_depend dep)
+{
+	switch (dep) {
+	case HDMI_3D_VIEW_DEPEND_NONE:	return "No view-dependent rendering";
+	case HDMI_3D_VIEW_DEPEND_RIGHT:	return "Right view is view-dependent";
+	case HDMI_3D_VIEW_DEPEND_LEFT:	return "Left view is view-dependent";
+	case HDMI_3D_VIEW_DEPEND_BOTH:	return "Both views are view-dependent";
+	}
+	return "Reserved";
+}
+
+static void
+hdmi_forum_vendor_infoframe_log(const char *level,
+				struct device *dev,
+				const struct hdmi_forum_vendor_infoframe *hfvf)
+{
+	hdmi_log("    HF-VSIF version: %u\n", hfvf->hf_vsif_ver);
+	hdmi_log("    ALLM: %s\n", str_yes_no(hfvf->allm));
+	if (!hfvf->ccbpc)
+		hdmi_log("    CCBPC: not indicated\n");
+	else if (hfvf->ccbpc > 9)
+		hdmi_log("    CCBPC: reserved (%u)\n", hfvf->ccbpc);
+	else
+		hdmi_log("    CCBPC: %u bpc\n", hfvf->ccbpc + 7);
+
+	if (!hfvf->s3d_valid) {
+		hdmi_log("    3D: not valid\n");
+		return;
+	}
+
+	hdmi_log("    3D structure: %s\n",
+		 hdmi_3d_structure_get_name(hfvf->s3d_f_struct));
+	if (hfvf->s3d_f_struct >= HDMI_3D_STRUCTURE_SIDE_BY_SIDE_HALF)
+		hdmi_log("    3D extension data: %u\n", hfvf->s3d_f_ext_data);
+
+	if (hfvf->s3d_addinfo_present) {
+		hdmi_log("    3D dual view: %s\n", str_yes_no(hfvf->s3d_dualview));
+		hdmi_log("    3D view dependency: %s\n",
+			 hdmi_3d_view_depend_get_name(hfvf->s3d_view_depend));
+		hdmi_log("    3D preferred 2D view: %s\n",
+			 hdmi_3d_pref_2d_view_get_name(hfvf->s3d_pref_2d_view));
+	}
+
+	if (hfvf->s3d_dispdata_present)
+		hdmi_log("    3D disparity data: version %u, %u byte(s)\n",
+			 hfvf->s3d_dispdata_version, hfvf->s3d_dispdata_length);
+	if (hfvf->s3d_metadata_present)
+		hdmi_log("    3D metadata: type %u, %u byte(s)\n",
+			 hfvf->s3d_metadata_type, hfvf->s3d_metadata_length);
+}
+
 static void
 hdmi_vendor_any_infoframe_log(const char *level,
 			      struct device *dev,
@@ -1731,6 +1794,11 @@ hdmi_vendor_any_infoframe_log(const char *level,
 	hdmi_infoframe_log_header(level, dev,
 				  (const struct hdmi_any_infoframe *)frame);
 
+	if (frame->any.oui == HDMI_FORUM_IEEE_OUI) {
+		hdmi_forum_vendor_infoframe_log(level, dev, &frame->hdmi_forum);
+		return;
+	}
+
 	if (frame->any.oui != HDMI_IEEE_OUI) {
 		hdmi_log("    not a HDMI vendor infoframe\n");
 		return;

-- 
2.56.0

