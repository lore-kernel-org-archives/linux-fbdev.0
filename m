Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512924;
	b=dCNjOi3PXP4SVNK3PZqXOZRQvVHEXpscEVlMAeeLsV/6D+NpSn/2LN3oAdgF1Ob/ZpzS
	 oOYg4O/QKd5d4B9lTzUloYH6pCEVhNFtS9oY3CRG7h1emHRiXP001bzOz3lnCm87NeJ0h
	 ixM3/tR71cjFmPCjw0kCMS11BLNU0EOE4qo6sUHsFhSr2W6SRsRnW7RJorY4YSwWgp3hb
	 NWEW/qy60Jhh5i8/D37TkxKiS1WLmAHbISxRxxteRptp0VBHDy3B72viHWg38xGbyrt7m
	 tPWWPhOKds45GIIeakCgqkpsuMfuZr3eMBnH8vbF1g471ep53H+74xHWHA4yknlzPDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512924;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=dm3LGeBwlyWWbsL2c5ruJTULPsxDbGOpDi3vUwcNpMY=;
	b=ncileFm0FNA+Y9fVGd8pQ5N3XKepntu3GhqXqQmh3mEUsVzlPgKnyQMHSRT/IhvewWjj
	 yNvS32orIuivql1l/6i43Kvqc7pjdD0KSOnlstHlcgzgne+BtKV0xO08ZW8PYRVSi69C2
	 nzZLrvgRlxNiUtgndMEG0HWbGoPYv66/LKRJaKd2/dEcXy7CVQgsDYKHTLQoRB0nBzrJc
	 JTguK/H29VXztx+9K4R/1mMXjVLHA9Qlh+Pkd4jvlCHR5Ghv/lIvRcV+ui8zyBOrg+6/I
	 nbV1roaTVLYtY/HXnwteeCgtoVXmwCOeaPqmeYRVxlH2sZ1jQ9asMSD+oFMDdvWHWRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=RmEmQoLD;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473D2606A323;
	Thu, 17 Dec 2026 13:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 473D2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=RmEmQoLD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797512922;
	bh=MussHfnoCzVm/dch2BXd7+QiTUMujWyXhd+PMVOZ+uk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=RmEmQoLDu9eUaQUG3MDISh49YbAjTwHPopBN1NCbNzhl8SJb06yLqKu7WQ72sIRxe
	 ohOlW/fPl5lmGRTLmbrfWKBZle0NVXVVf2MGkxXiricb4nlZh0Dmm/9+IHb27NUGwc
	 9XuUd6FVYVG3W/RbJfzCufhtkAG1jWSwQOziy9EmF8WYBj+m2O+LYIbEHvD31YI2CP
	 qZkyq734qq40E2yQuiC8FEQttEdgB2XBj0JRlSCq5xnzQzy2kml2hPMPGBYabzUPE3
	 c/W0gpem0S0VuJo3+TpCMEwB5QZCCasoTx0pOQ+tGM3cKee36Z34Ws4+wXGybTm3Ns
	 da8uvgWKpuz3g==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 6C56117E0183;
	Thu, 17 Dec 2026 14:08:42 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 17 Dec 2026 15:08:34 +0200
Subject: [PATCH v3 01/24] video/hdmi: Copy SPD vendor/product with
 strtomem_pad()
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
Message-Id: <20261217-drm-conn-hdmi-cleanup-v3-1-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
To: Helge Deller <deller@gmx.de>, Sam Ravnborg <sam@ravnborg.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

The HDMI specification defines the SPD InfoFrame Vendor Name and Product
Description as fixed-size fields, padded with zeros and left without any
trailing NUL when a name spans the whole field.

Mark the fields as non-strings, so that the copies can be handed over to
strtomem_pad(), which implements precisely the required semantics.  This
also bounds the reads from the source strings, whereas the open-coded
strlen() could run past the end of the buffer in the
hdmi_spd_infoframe_unpack() path, where the names come straight from the
wire and are not NUL-terminated.

Fixes: 35bed3fa9ec5 ("drivers/video: Fix -Wstringop-truncation in hdmi.c")
Cc: stable@vger.kernel.org # v6.1+
Reviewed-by: Maxime Ripard <mripard@kernel.org>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/video/hdmi.c | 11 +++++------
 include/linux/hdmi.h |  4 ++--
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/video/hdmi.c b/drivers/video/hdmi.c
index 45b42f14a750..cd18121afa20 100644
--- a/drivers/video/hdmi.c
+++ b/drivers/video/hdmi.c
@@ -217,23 +217,22 @@ EXPORT_SYMBOL(hdmi_avi_infoframe_pack);
  * @vendor: vendor string
  * @product: product string
  *
+ * Both strings are copied into the fixed-size infoframe fields,
+ * truncated if too long and padded with zeros otherwise.
+ *
  * Returns 0 on success or a negative error code on failure.
  */
 int hdmi_spd_infoframe_init(struct hdmi_spd_infoframe *frame,
 			    const char *vendor, const char *product)
 {
-	size_t len;
-
 	memset(frame, 0, sizeof(*frame));
 
 	frame->type = HDMI_INFOFRAME_TYPE_SPD;
 	frame->version = 1;
 	frame->length = HDMI_SPD_INFOFRAME_SIZE;
 
-	len = strlen(vendor);
-	memcpy(frame->vendor, vendor, min(len, sizeof(frame->vendor)));
-	len = strlen(product);
-	memcpy(frame->product, product, min(len, sizeof(frame->product)));
+	strtomem_pad(frame->vendor, vendor, 0);
+	strtomem_pad(frame->product, product, 0);
 
 	return 0;
 }
diff --git a/include/linux/hdmi.h b/include/linux/hdmi.h
index b80a5ee63bb2..08922d5330d6 100644
--- a/include/linux/hdmi.h
+++ b/include/linux/hdmi.h
@@ -271,8 +271,8 @@ struct hdmi_spd_infoframe {
 	enum hdmi_infoframe_type type;
 	unsigned char version;
 	unsigned char length;
-	char vendor[8];
-	char product[16];
+	char vendor[8] __nonstring;
+	char product[16] __nonstring;
 	enum hdmi_spd_sdi sdi;
 };
 

-- 
2.56.0

