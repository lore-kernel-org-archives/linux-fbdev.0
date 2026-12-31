Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679726;
	b=A0k/TJmU5+7az9wH6VXeGrloKsjT0aGJM/gSmNunoNYZLvAGrcfQjeHGj7lhIAJti4zI
	 Ka0s1fsXUwq6dLcCnKDjbcoNy85v0IcfHtFm/IUgDkyjZLRFZS/+yeZa7GiShRjYEyCbs
	 r2QFTmumN8Sf/qe8tw7V4mAdoOQjRWGMytQy+/EDxFJdaxAlp+YIS0o1/oyyFpMnGB0Cg
	 /sFhcyExORI1y5UzoRL8ceSyZDob5c9H9CLIdzSNaKtxwWjRYTB/VH3kXnnjmzKXkjEdx
	 MsXEZeOUGPH7P7Bdhv5jupiyeNqhdBeE4LMFMsaZo+qQV5hukRmM1wrNco53axbgvzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679726;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=VYKYCVCXb/QZw7P1X3ElCQmTo/Fx1B14ueGBeDysGyI=;
	b=KwKJX2hBjYFMN7QmZVQwBlmZrV/rhDZJCiYij/NYe31Wu4vmqSMK9IltBHGKltYIZJda
	 f20dTdG7uKLr1Zi9HVC7Ign5xso+H8rDAnpmjyxK4dpnGZmPf0c0Ugn8absuA3zeA2VUK
	 Hf1K9C+4Xluu7a46DFw4ciBW4rNMovpshN/4UlaVYtA/zLG/CNDeSuQIpFDlS9h18sBjx
	 qTtQr9SkqQ1BtbCkMJcD7ieo9I6o9zRaWelQIa6G05Cv0/Gx1rve46rC8neEw2mKsTztP
	 Xb0uDj1uhbmEjD4XDFDnUaO1PjrwKtl4n4pC18LobiC9IIZVodAFJmvpA/ePO5tg2ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=mHJ2xdFt;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE91606A6B1;
	Thu, 31 Dec 2026 01:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EE91606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=mHJ2xdFt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798679720;
	bh=jPyWd0ha4CAHGoLDWsyrj3JdDkoHulOrVKp9HJccaY0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=mHJ2xdFtMOSGDEuNkFcm8x8D2LYGLY96ekxC4U8XrIj5UAchWYX23xI5YqXA6oxj5
	 t3P6AVkXNMdA9BhSlHl5jnjlhySD0WtOA5Jwj+tv+85OiZQ8x68hCyWIwfxfbJ4I+j
	 BA37am3tEJ7HNspm1z2uKmaUJ+oAfYdXixkCqr84kXhyoBBbO/Hzo7dksDXgrV6JTP
	 MV/deIj90G0AXyOUNivnXj90Pa6Bdf9pxNLfV+FDcIxKQ/30vaFpslQONUjFCYhMl8
	 RW53hgkEqZsaK9FamvqL5ENsM+BXv15YV3P8QmRpaDI5GJhqP/gHLXx4Ffx2lkgwFj
	 ZmFqU1wYOvbeA==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1554B17E0FB8;
	Thu, 31 Dec 2026 02:15:20 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 31 Dec 2026 03:14:18 +0200
Subject: [PATCH 07/11] video/hdmi: Unpack HF-VSIF in
 hdmi_infoframe_unpack()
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
Message-Id: <20261231-hdmi21-allm-v1-7-e7318ba37732@collabora.com>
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

Extend hdmi_vendor_any_infoframe_unpack() so it recognises the HDMI
Forum OUI (0xc45dd8) in addition to the HDMI Licensing OUI (0x000c03),
validates the HF-VSIF version, and decodes all HF-VSIF fields (CCBPC,
ALLM, the variable-length 3D payload with its 3D_Ext_Data, 3D_AddInfo,
disparity data and metadata sections).  Any trailing padding beyond the
decoded HF-VSIF payload is ignored.

To keep the dispatcher readable, factor the existing legacy HDMI VSIF
decoding into hdmi_vendor_infoframe_unpack_payload() and add a parallel
hdmi_forum_vendor_infoframe_unpack_payload() helper.  The top-level
checksum/header validation is unchanged; only the maximum declared
length is now bounded by HDMI_MAX_INFOFRAME_SIZE instead of the legacy
4/5/6 byte values, so HF-VSIF lengths up to 27 are accepted.

Besides providing a complete round-trip for HF-VSIF together with the
matching pack helper, this allows HDMI receiver drivers relying on
hdmi_infoframe_unpack() to decode HF-VSIFs sent by sources, which were
rejected so far.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/video/hdmi.c | 194 +++++++++++++++++++++++++++++++++++++++------------
 1 file changed, 149 insertions(+), 45 deletions(-)

diff --git a/drivers/video/hdmi.c b/drivers/video/hdmi.c
index 874ad6a045a0..1b0b31df6ec1 100644
--- a/drivers/video/hdmi.c
+++ b/drivers/video/hdmi.c
@@ -2006,54 +2006,12 @@ static int hdmi_audio_infoframe_unpack(struct hdmi_audio_infoframe *frame,
 	return 0;
 }
 
-/**
- * hdmi_vendor_any_infoframe_unpack() - unpack binary buffer to a HDMI
- * 	vendor infoframe
- * @frame: HDMI Vendor infoframe
- * @buffer: source buffer
- * @size: size of buffer
- *
- * Unpacks the information contained in binary @buffer into a structured
- * @frame of the HDMI Vendor information frame.
- * Also verifies the checksum as required by section 5.3.5 of the HDMI 1.4
- * specification.
- *
- * Returns 0 on success or a negative error code on failure.
- */
 static int
-hdmi_vendor_any_infoframe_unpack(union hdmi_vendor_any_infoframe *frame,
-				 const void *buffer, size_t size)
+hdmi_vendor_infoframe_unpack_payload(struct hdmi_vendor_infoframe *hvf,
+				     const u8 *ptr, size_t length)
 {
-	const u8 *ptr = buffer;
-	size_t length;
-	int ret;
 	u8 hdmi_video_format;
-	struct hdmi_vendor_infoframe *hvf = &frame->hdmi;
-
-	if (size < HDMI_INFOFRAME_HEADER_SIZE)
-		return -EINVAL;
-
-	if (ptr[0] != HDMI_INFOFRAME_TYPE_VENDOR ||
-	    ptr[1] != 1 ||
-	    (ptr[2] != 4 && ptr[2] != 5 && ptr[2] != 6))
-		return -EINVAL;
-
-	length = ptr[2];
-
-	if (size < HDMI_INFOFRAME_HEADER_SIZE + length)
-		return -EINVAL;
-
-	if (hdmi_infoframe_checksum(buffer,
-				    HDMI_INFOFRAME_HEADER_SIZE + length) != 0)
-		return -EINVAL;
-
-	ptr += HDMI_INFOFRAME_HEADER_SIZE;
-
-	/* HDMI OUI */
-	if ((ptr[0] != 0x03) ||
-	    (ptr[1] != 0x0c) ||
-	    (ptr[2] != 0x00))
-		return -EINVAL;
+	int ret;
 
 	hdmi_video_format = ptr[3] >> 5;
 
@@ -2087,6 +2045,152 @@ hdmi_vendor_any_infoframe_unpack(union hdmi_vendor_any_infoframe *frame,
 	return 0;
 }
 
+static int
+hdmi_forum_vendor_infoframe_unpack_payload(struct hdmi_forum_vendor_infoframe *hfvf,
+					   const u8 *ptr, size_t length)
+{
+	size_t consumed = HDMI_FORUM_VENDOR_INFOFRAME_SIZE;
+	int ret;
+
+	/*
+	 * Minimum HF-VSIF payload is 5 bytes: OUI (3) + HF_VSIF_Version (1)
+	 * + PB5 carrying CCBPC, ALLM and 3D_Valid (1).
+	 */
+	if (length < consumed)
+		return -EINVAL;
+
+	if (ptr[3] != 1)
+		return -EINVAL;
+
+	ret = hdmi_forum_vendor_infoframe_init(hfvf);
+	if (ret)
+		return ret;
+
+	hfvf->ccbpc = (ptr[4] >> 4) & 0xf;
+	hfvf->allm = !!(ptr[4] & BIT(1));
+	hfvf->s3d_valid = !!(ptr[4] & BIT(0));
+
+	if (!hfvf->s3d_valid)
+		return 0;
+
+	if (length < consumed + 1)
+		return -EINVAL;
+
+	hfvf->s3d_f_struct = (ptr[5] >> 4) & 0xf;
+	hfvf->s3d_addinfo_present = !!(ptr[5] & BIT(3));
+	hfvf->s3d_dispdata_present = !!(ptr[5] & BIT(2));
+	hfvf->s3d_metadata_present = !!(ptr[5] & BIT(1));
+	consumed++;
+
+	if (hfvf->s3d_f_struct >= HDMI_3D_STRUCTURE_SIDE_BY_SIDE_HALF) {
+		if (length < consumed + 1)
+			return -EINVAL;
+		hfvf->s3d_f_ext_data = (ptr[consumed] >> 4) & 0xf;
+		consumed++;
+	}
+
+	if (hfvf->s3d_addinfo_present) {
+		if (length < consumed + 1)
+			return -EINVAL;
+		hfvf->s3d_dualview = !!(ptr[consumed] & BIT(4));
+		hfvf->s3d_view_depend = (ptr[consumed] >> 2) & 0x3;
+		hfvf->s3d_pref_2d_view = ptr[consumed] & 0x3;
+		consumed++;
+	}
+
+	if (hfvf->s3d_dispdata_present) {
+		u8 dlen;
+
+		if (length < consumed + 1)
+			return -EINVAL;
+		hfvf->s3d_dispdata_version = (ptr[consumed] >> 5) & 0x7;
+		dlen = ptr[consumed] & 0x1f;
+		hfvf->s3d_dispdata_length = dlen;
+		consumed++;
+		if (!dlen || length < consumed + dlen ||
+		    dlen > sizeof(hfvf->s3d_data))
+			return -EINVAL;
+		memcpy(hfvf->s3d_data, ptr + consumed, dlen);
+		consumed += dlen;
+	}
+
+	if (hfvf->s3d_metadata_present) {
+		u8 doff = hfvf->s3d_dispdata_length;
+		u8 mlen;
+
+		if (length < consumed + 1)
+			return -EINVAL;
+		hfvf->s3d_metadata_type = (ptr[consumed] >> 5) & 0x7;
+		mlen = ptr[consumed] & 0x1f;
+		hfvf->s3d_metadata_length = mlen;
+		consumed++;
+		if (!mlen || length < consumed + mlen ||
+		    doff + mlen > sizeof(hfvf->s3d_data))
+			return -EINVAL;
+		memcpy(hfvf->s3d_data + doff, ptr + consumed, mlen);
+		consumed += mlen;
+	}
+
+	/* Ignore any trailing padding beyond the decoded payload */
+	hfvf->length = consumed;
+
+	return 0;
+}
+
+/**
+ * hdmi_vendor_any_infoframe_unpack() - unpack binary buffer to a HDMI
+ *                                      vendor infoframe
+ * @frame: HDMI Vendor infoframe
+ * @buffer: source buffer
+ * @size: size of buffer
+ *
+ * Unpacks the information contained in binary @buffer into a structured
+ * @frame of the HDMI Vendor information frame.
+ * Also verifies the checksum as required by section 5.3.5 of the HDMI 1.4
+ * specification.
+ *
+ * Returns 0 on success or a negative error code on failure.
+ */
+static int
+hdmi_vendor_any_infoframe_unpack(union hdmi_vendor_any_infoframe *frame,
+				 const void *buffer, size_t size)
+{
+	const u8 *ptr = buffer;
+	size_t length;
+	unsigned int oui;
+
+	if (size < HDMI_INFOFRAME_HEADER_SIZE)
+		return -EINVAL;
+
+	if (ptr[0] != HDMI_INFOFRAME_TYPE_VENDOR ||
+	    ptr[1] != 1 ||
+	    ptr[2] < 4 || ptr[2] > HDMI_MAX_INFOFRAME_SIZE)
+		return -EINVAL;
+
+	length = ptr[2];
+
+	if (size < HDMI_INFOFRAME_HEADER_SIZE + length)
+		return -EINVAL;
+
+	if (hdmi_infoframe_checksum(buffer,
+				    HDMI_INFOFRAME_HEADER_SIZE + length) != 0)
+		return -EINVAL;
+
+	ptr += HDMI_INFOFRAME_HEADER_SIZE;
+
+	oui = (u32)ptr[2] << 16 | (u32)ptr[1] << 8 | ptr[0];
+
+	if (oui == HDMI_IEEE_OUI)
+		return hdmi_vendor_infoframe_unpack_payload(&frame->hdmi,
+							    ptr, length);
+
+	if (oui == HDMI_FORUM_IEEE_OUI)
+		return hdmi_forum_vendor_infoframe_unpack_payload(&frame->hdmi_forum,
+								  ptr, length);
+
+	return -EINVAL;
+}
+
 /**
  * hdmi_drm_infoframe_unpack_only() - unpack binary buffer of CTA-861-G DRM
  *                                    infoframe DataBytes to a HDMI DRM

-- 
2.56.0

