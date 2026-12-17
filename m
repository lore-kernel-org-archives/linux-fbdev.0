Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542814;
	b=O+IvvBDkwAJewv2IkQtTMuISVukIAvOkAMycueVeKTDFk6wxw5Qt4277mIOZq1iUYHyM
	 8C9q6DObUepWG92UN+PUvhEKhYRxos5FnEf1xm8r5uJT1lLLepsiRIrkPFtYZUAtU9CuU
	 n7ynk4KKZPVYuSsDfQW70JxPUeLuUqltFKGPXR1PRJTfa+1x5kWKCmRD5Dl4J1yqbBuFb
	 fWAnxB4P2dxBntf4xLYYRh+SApPIH7PQXkcGBiQkSddGVcmOsqhjTgWWlQzFWB8bE7t7V
	 15uLfxBFKTSksSg/T7ekQ7PUPsonmm+Xo/RLqJRWF5j34Jk3ALCLJ51nEI/1PGaNh0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542814;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=bK93V3z89S70Mau4Fde7IW9klBJy9DVFaKUbQKgJ+5A=;
	b=NfBrhqaoyXjq40HYUeqFAHyowc2qqq4GaOvM2qt4Pga3T+W7xlKjaaEfQs81Et/d1Mwf
	 VbQUQnX1gU1lV3qmNdY45ZVVozVeES6z1OjWCbry5t7jc6MQ/O1ERjOvE8f1YNS7JaofL
	 oqzSwDhe8n1SNwOGR0LvrEhetHvS6oeGJx0ESDYrPs253tTp9S9LUjMeZxOp14FwD5rX0
	 4I98cpZyOKaH47rkxIu4M3C5CCh2hJNr5otOZ36QOrCPVoFmEtVvDKh/LmYik8Y7IHXTo
	 gip4OfPdbLukzmetdtPJPquWaaDoONFTUiOHpByW/GJ8Jyac28DX7e9w4TzpjpAdsjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=P1NQRiCS;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD223606A337;
	Thu, 17 Dec 2026 21:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD223606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=P1NQRiCS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797542812;
	bh=UPkuu0ZZMVOCYSC2PoyzWg1LhUj0rFAoYHpEAat2XP0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=P1NQRiCSghUqsqyTuE/NM0j2z8r6ujTN/JQzloV9P60EQYOwo79XXb52X+4LVJG91
	 J73+PhDxFEXHhTCH1+u91laLEOuFAWKFX+mHFK2Lnw8vRPb4aHaXqRM4NFe5HvX/Sp
	 QOjVWgnkSEZc/FIDL/6bj6OAIRZJb7BXqpPNvnF/KyxY9cr4zxz0zG7/JI/0yEdy0O
	 2NxJuKzWLMKiFAgK7JIuI7AoXbrhWVEZyo46mL1TySSbMBb/zpQ/LKLbDDDCXqEx4p
	 IlN51pHspXzwRFdsGwoGXF0gJFzn9MSmxMtRNUMGmQWKRb1jeRskmklL4pohWSyoa1
	 G/t+INXt1VafA==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 2806817E079B;
	Thu, 17 Dec 2026 22:26:52 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 17 Dec 2026 23:26:35 +0200
Subject: [PATCH v4 02/24] video/hdmi: Define SPD InfoFrame vendor/product
 field lengths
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
Message-Id: <20261217-drm-conn-hdmi-cleanup-v4-2-47945d3f6b71@collabora.com>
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

The HDMI specification defines the SPD InfoFrame Vendor Name and
Product Description as fixed-size fields of 8 and 16 bytes
respectively.

Add defines for those lengths and use them in place of the related
magic numbers, including the payload offsets and the log format
precisions.  While at it, fix the continuation line alignment in
hdmi_spd_infoframe_log().

No functional change intended.

Reviewed-by: Maxime Ripard <mripard@kernel.org>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/video/hdmi.c | 20 +++++++++++++-------
 include/linux/hdmi.h |  7 +++++--
 2 files changed, 18 insertions(+), 9 deletions(-)

diff --git a/drivers/video/hdmi.c b/drivers/video/hdmi.c
index cd18121afa20..7eeadac2de69 100644
--- a/drivers/video/hdmi.c
+++ b/drivers/video/hdmi.c
@@ -304,9 +304,11 @@ ssize_t hdmi_spd_infoframe_pack_only(const struct hdmi_spd_infoframe *frame,
 	ptr += HDMI_INFOFRAME_HEADER_SIZE;
 
 	memcpy(ptr, frame->vendor, sizeof(frame->vendor));
-	memcpy(ptr + 8, frame->product, sizeof(frame->product));
+	memcpy(ptr + HDMI_SPD_INFOFRAME_VENDOR_LEN, frame->product,
+	       sizeof(frame->product));
 
-	ptr[24] = frame->sdi;
+	ptr[HDMI_SPD_INFOFRAME_VENDOR_LEN + HDMI_SPD_INFOFRAME_PRODUCT_LEN] =
+		frame->sdi;
 
 	hdmi_infoframe_set_checksum(buffer, length);
 
@@ -1284,10 +1286,12 @@ static void hdmi_spd_infoframe_log(const char *level,
 	hdmi_infoframe_log_header(level, dev,
 				  (const struct hdmi_any_infoframe *)frame);
 
-	hdmi_log("    vendor: %.8s\n", frame->vendor);
-	hdmi_log("    product: %.16s\n", frame->product);
+	hdmi_log("    vendor: %.*s\n", HDMI_SPD_INFOFRAME_VENDOR_LEN,
+		 frame->vendor);
+	hdmi_log("    product: %.*s\n", HDMI_SPD_INFOFRAME_PRODUCT_LEN,
+		 frame->product);
 	hdmi_log("    source device information: %s (0x%x)\n",
-		hdmi_spd_sdi_get_name(frame->sdi), frame->sdi);
+		 hdmi_spd_sdi_get_name(frame->sdi), frame->sdi);
 }
 
 static const char *
@@ -1642,11 +1646,13 @@ static int hdmi_spd_infoframe_unpack(struct hdmi_spd_infoframe *frame,
 
 	ptr += HDMI_INFOFRAME_HEADER_SIZE;
 
-	ret = hdmi_spd_infoframe_init(frame, ptr, ptr + 8);
+	ret = hdmi_spd_infoframe_init(frame, ptr,
+				      ptr + HDMI_SPD_INFOFRAME_VENDOR_LEN);
 	if (ret)
 		return ret;
 
-	frame->sdi = ptr[24];
+	frame->sdi = ptr[HDMI_SPD_INFOFRAME_VENDOR_LEN +
+			 HDMI_SPD_INFOFRAME_PRODUCT_LEN];
 
 	return 0;
 }
diff --git a/include/linux/hdmi.h b/include/linux/hdmi.h
index 08922d5330d6..7d96821b486d 100644
--- a/include/linux/hdmi.h
+++ b/include/linux/hdmi.h
@@ -267,12 +267,15 @@ enum hdmi_spd_sdi {
 	HDMI_SPD_SDI_PMP,
 };
 
+#define HDMI_SPD_INFOFRAME_VENDOR_LEN	8
+#define HDMI_SPD_INFOFRAME_PRODUCT_LEN	16
+
 struct hdmi_spd_infoframe {
 	enum hdmi_infoframe_type type;
 	unsigned char version;
 	unsigned char length;
-	char vendor[8] __nonstring;
-	char product[16] __nonstring;
+	char vendor[HDMI_SPD_INFOFRAME_VENDOR_LEN] __nonstring;
+	char product[HDMI_SPD_INFOFRAME_PRODUCT_LEN] __nonstring;
 	enum hdmi_spd_sdi sdi;
 };
 

-- 
2.56.0

