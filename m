Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178026;
	b=CPseFfKZlnI/YgIbnIJkC43xaQtAB0DwVIGsfAS7hsQp0LfS0nJgDKlb0j75+3WN6COh
	 4CnYmoA+kkv19MwLg2yPMyEX03NHLj+lyXYP+dwkaROFINn2sOUJHt1uQ+w2ViH0shltn
	 CIeyD5+6eb1VGaC1KsBjbpnl6v7ws29go3zTbQ45VQGaMi1s0jeMGLQcqDS8oKcDmXZFf
	 Vz7PPd8qkXFYczcl/Kmwij74MnRfAfKAnoVsv2G5BE0QVG+Gtm6/Xb4xs6P/Wnfn7mjdp
	 xi2ChiAK5TvFBKVGTfalbpJK6WNOuraOhaUFX6nzNq0+5LHAVduUhoU97ukwwKkSDQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178026;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=dm3LGeBwlyWWbsL2c5ruJTULPsxDbGOpDi3vUwcNpMY=;
	b=azigkRZRjmX2EJfH57EdQXCe5rYZMwHF9cZd3k4lQOOqM4S1fuUS8hubqX0gxl34j23i
	 J0GDaK9mdF4EQis2KjzqB0CMC3Oa3zbjGOJ31jlRRHU6eu9LXVd8eNMgXVlwTusnpOQW0
	 oIK0NtCW3k6GSpeaHdzwG6o3vJtUVZ5UXYK3U9kbqlA6LqfppVAwMwX3MFxTp9bAcJpUN
	 lkNYfxx8yXmfQAJYLc5ADmZondwoyc2r9AYLKTN9+IlQiAyqOPMYfQoaYQGEV1b/v8XJH
	 mLcA1mQomKdLuFfaIXxnGdTymOlH8rOmXre/FlHVZa2SJEDhYIQfxE+xAOp6YsKeSUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=NmBtftpm;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47460606A322;
	Wed,  2 Dec 2026 02:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47460606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=NmBtftpm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796178018;
	bh=MussHfnoCzVm/dch2BXd7+QiTUMujWyXhd+PMVOZ+uk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=NmBtftpmkOdoNdnBJvsZmsYutevj6xU4dvDp3RuxHavEglzYqM9jkBuWNITnkdKRH
	 yFEQODr78zmz6j+DzumNfc9MyOIIJXGBPWqQdum6UTMukxvx4CkwKzgQLRPhx+hZ+9
	 cREaJPCOsJhBYWXnIVxk1LUbyJYsiGYhSRgDpu9jSAvEl1Uxdk3yx8gMuHWhrCSsbr
	 bk7up8UNIHFkIVDbJXyGElpNQM2kO2byYHJT6TtktkOqVghcgUkaifArcgxEyVi3lp
	 W1yiEzceHexfrdk06PSZ5yOjLzZR5QSzZSamdxjlONqZ2WJs9b+o0bPxhgZKiavHFf
	 SwMUIjfJkgbLg==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id BA74E17E0883;
	Wed, 02 Dec 2026 03:20:18 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 02 Dec 2026 04:19:55 +0200
Subject: [PATCH v2 01/25] video/hdmi: Copy SPD vendor/product with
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
Message-Id: <20261202-drm-conn-hdmi-cleanup-v2-1-ba7d32550ea4@collabora.com>
References: <20261202-drm-conn-hdmi-cleanup-v2-0-ba7d32550ea4@collabora.com>
In-Reply-To: <20261202-drm-conn-hdmi-cleanup-v2-0-ba7d32550ea4@collabora.com>
To: Helge Deller <deller@gmx.de>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sam Ravnborg <sam@ravnborg.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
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

