Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542813;
	b=YPzdVhLRg47criD80y+lQxjk8Pd/QihEJhxmf2UvA2epBjtBquTXjSr+IbtsoZvLJe3t
	 h1QHh1itA+SyTN3xuJ2qaaqo/6qkvoijZfqXvRiAefiz8rVrWpOesD4ysm/MpRkgfH7th
	 xg0QssPgUkVZn1AUseEwkuVB7kyWI5tAqT+8Zr4OGAHhV894Ko69/5DWSmPkM32MCcVdx
	 to68z9rHLtcPxjB+AikYS7dgXz0r2q9U7/aYFuWj0ziSuCtw5gTZfXyn3UJRMumJN0wFK
	 sjkeF9ZAIp3WjtvPe8zFcbiht7OQy44YxcAZDfBawLR5Ed2l9K5PbWksW01S7IECIkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542813;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=dm3LGeBwlyWWbsL2c5ruJTULPsxDbGOpDi3vUwcNpMY=;
	b=XnX+EkWvq+/BacMg+/Vn+ZDN3zouH7TBjQvDQhz4JFm5DEDf1eGIqmZ2+6bRHD2qGGJk
	 PRq2rQmnH0D4nhNiDGg4SociSZoX1lAvvuICA2CHngOP5qiN++rbOH8rpMFYyOPIw+6Cq
	 PWqNf/XQzgPaXy7SUmRFM0ILLY36XJYi0a5iRB90k+JCCSJi+0vmSgj6PMWUUwIupgGAz
	 5Kvkbt4WhqJwD53dJ0SSq9xPf0H6WsO+Pn2R4AzFQv9vDAL8nw1H9PWghqdyA4faUuxxq
	 gbiOK3UzOwExe6mDIGUcdC+MN4HGnII3CTMNoRWW9l5fjsmk2pRZhjZWlNbVAFgCwpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="fPP/VuEf";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0225606A329;
	Thu, 17 Dec 2026 21:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0225606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=fPP/VuEf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797542811;
	bh=MussHfnoCzVm/dch2BXd7+QiTUMujWyXhd+PMVOZ+uk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=fPP/VuEfqCl/xznAQj4rfsy+hPrzZgtwkLg2TjLuMtg4yTvny+7aPKMVkn+xeENdS
	 wcKOEd5q1Ttm6v2lpxfoKo2Uc2HYD1Y8DNybgt0L6WENVuKc4V/C+iY/iPwB0mxQvQ
	 RnHuT6iwfj4ScFc2krwVm4e1ZJIalPSChV9FK2Jflz9WR4WIjwGnsq/KzOjn5josaC
	 C09OP95bz/YSwly8nVoAkzzkjQ5Pqjp30hMfXFqAsu/J77nco1w7EBLNL7mxgo2gqJ
	 U46bEQB2R15k4TvwYqwE2wNxGkiLY9c8bQ7YBPO7w7H3NNwUuipkg0B1QBCcpHaCY5
	 h1XXlxdkek1gA==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 585B317E0778;
	Thu, 17 Dec 2026 22:26:51 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 17 Dec 2026 23:26:34 +0200
Subject: [PATCH v4 01/24] video/hdmi: Copy SPD vendor/product with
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
Message-Id: <20261217-drm-conn-hdmi-cleanup-v4-1-47945d3f6b71@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v4-0-47945d3f6b71@collabora.com>
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v4-0-47945d3f6b71@collabora.com>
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

