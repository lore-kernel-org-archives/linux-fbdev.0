Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772184;
	b=zErmkObB34oWuT77o2d8MQnCm6mSnUYCBRot6/ELuwC/840qYBqTjfWvapAsfOTF6tZO
	 dN1olwhXYpJJmmKWYU2QIAdpN4ZIIwcVwP0ExHAtp8zUqxBc7og5k7SLeJBvLjFIjl2wp
	 8BxySLCT+vK7S6yDtBnFgu4EvX9BukrYI4csk/rV2th73wcCI+B9DHwfNIXAVYJVDtdW2
	 ns7r0OeYmO1oly+EYAHEreG6dW8rbQnMjZxkUFWwasgqnxLZty3nKMj+t0j7OkSKmIPqv
	 1u5itGGf8qYNe5jaCyv1o7CG7dj2hhtaNNnkg/XoILVNxVfp4cY9FNRnZHZC8GwU97A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772184;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=PbygP5WMl0+de0gJp6/13tahfEmMobnWfXDyEP1QM7A=;
	b=2PnXTXwRiIVehRf04+aUzw6PgjyziRgsB88Gvn3jZW2rbOajWTwpSDxoFOF/0rx7SMBh
	 Rb48zA+EVdybEm2Ed7VBLb8WkJaXWvEUi/9AIkSHUHnEjZOcFf7Q9a/vqVP6opd7wFFtO
	 MIiNpoBxXHz3YAegArBq7i4iT7gHXrPpxb40Da/PRiSEAgE6sFT2l7mGqfJ3/FGYK83eQ
	 AV2J1Ow2i3pSBduxq+7uKju9BbVAm+wE3/cJjmYFLbooq1QvTH4FwFr1iKUvY5zDvrVEz
	 zKGupGCmyDjkjiVJveanUZkoHsX7HhFQTcUcNIZkWFyy09gSjOfO1Iu8hbwgCwo7+qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilyasm.dev;
	spf=pass smtp.mailfrom=ilyasm.dev;
	dkim=pass header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=VJOvTU9+;
	arc=none smtp.remote-ip=198.54.127.78
Received: from out-zbxj-a78.jellyfish.systems (out-zbxj-a78.jellyfish.systems [198.54.127.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA2C606A31A
	for <linux-fbdev@vger.kernel.org>; Sun, 20 Dec 2026 13:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFA2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=VJOvTU9+
Received: from localhost.localdomain (unknown [178.226.34.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jshYh0pNGz6tkL;
	Sun, 20 Dec 2026 13:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
	s=spacemail; t=1797772168;
	bh=PbygP5WMl0+de0gJp6/13tahfEmMobnWfXDyEP1QM7A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VJOvTU9+xNA1lTyEW3xU8ig/SArvWDsLoethlTVwOJFM+Scc/EYREpi/nelqRk/30
	 czihQhoeznXBhBa8nLOY9Hv6TVmeUYM1Niza8XT6313vfj/5+WIYeQhxJvzpgw16zr
	 w82ZSOX/XCSttFX3+Kjrf+F0yHt32XWxCstxFX0FbQ7Ha92lPF7ixEkDIWALoUA4KZ
	 Tfj7R0QVdp76vKG3/oZSTiqy2hiDu4UdnIrRttZkSXYfiTaovw2d7LV71jV0/TFnL7
	 FKMmD5RxlXWELav2MdQctZHiLksKBPyaMuy/zIMXoQqJcx6eQLymCwiJ2hngN+Z9fQ
	 rEZ+cvWgnshzQ==
From: Ilyas Mallah <github@ilyasm.dev>
To: deller@gmx.de
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v2 2/4] fbdev: pvr2fb: Parse boot options without copying them
Date: Sun, 20 Dec 2026 14:09:12 +0100
Message-ID: <20261220130913.11454-1-github@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
In-Reply-To: <53d658ea-a258-4b94-a771-09166c0d28b1@gmx.de>
References: <53d658ea-a258-4b94-a771-09166c0d28b1@gmx.de>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Envelope-From: github@ilyasm.dev

The cable and output arguments point into the option string tokenized
by strsep(). Keep those pointers until the final lookups to remove the
two strcpy() calls and their stack buffers. Preserve the last argument
for each option and skip empty arguments as before.

Link: https://docs.kernel.org/process/deprecated.html#strcpy
Signed-off-by: Ilyas Mallah <github@ilyasm.dev>
---
Changes in v2:
- Use NULL pointers as suggested by Helge. An empty "cable:" or "output:"
  argument still leaves the pointer NULL, so it is skipped as before.

v1: https://lore.kernel.org/r/20261220104115.7415-3-github@ilyasm.dev

 drivers/video/fbdev/pvr2fb.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/video/fbdev/pvr2fb.c b/drivers/video/fbdev/pvr2fb.c
index 2949022bb9..6c4eb4a2a8 100644
--- a/drivers/video/fbdev/pvr2fb.c
+++ b/drivers/video/fbdev/pvr2fb.c
@@ -1038,24 +1038,22 @@ static void pvr2fb_pci_exit(void)
 #ifndef MODULE
 static int __init pvr2fb_setup(char *options)
 {
+	const char *cable_arg = NULL;
+	const char *output_arg = NULL;
 	char *this_opt;
-	char cable_arg[80];
-	char output_arg[80];
 
 	if (!options || !*options)
 		return 0;
 
-	cable_arg[0] = output_arg[0] = 0;
-
 	while ((this_opt = strsep(&options, ","))) {
 		if (!*this_opt)
 			continue;
 		if (!strcmp(this_opt, "inverse")) {
 			fb_invert_cmaps();
 		} else if (!strncmp(this_opt, "cable:", 6)) {
-			strcpy(cable_arg, this_opt + 6);
+			cable_arg = this_opt[6] ? this_opt + 6 : NULL;
 		} else if (!strncmp(this_opt, "output:", 7)) {
-			strcpy(output_arg, this_opt + 7);
+			output_arg = this_opt[7] ? this_opt + 7 : NULL;
 		} else if (!strncmp(this_opt, "nopan", 5)) {
 			nopan = 1;
 		} else if (!strncmp(this_opt, "nowrap", 6)) {
@@ -1065,9 +1063,9 @@ static int __init pvr2fb_setup(char *options)
 		}
 	}
 
-	if (*cable_arg)
+	if (cable_arg)
 		cable_type = pvr2_get_param_val(cables, cable_arg, 3);
-	if (*output_arg)
+	if (output_arg)
 		video_output = pvr2_get_param_val(outputs, output_arg, 3);
 
 	return 0;

base-commit: 49a3e21d494c7a13ace9a20c29ea732fdef72593
prerequisite-patch-id: 45fbf99e25f2e6ca930ea97d0d55bed301e776dd
-- 
2.53.0

