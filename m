Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763353;
	b=XEBalunO5ulHXyIv7RSa1YCR3K63y/XdFxml+0QHTxlSxhbxU6AVkOrZpCykQHbJFUff
	 jdEwP31I1kB1sb45sv7+AngWuCRodBhU9TcVuWfYOpxYtVAvFQQGWgjYFDDF/Juvf6a4k
	 9eVJPwvoqSaqZFQEOWQZUKN8G20lIcWfFYo0UhwdcletvAwUuWlijW3F0vbcWZtVC6cC2
	 fTED9zJ/aI2O9n0kcBdFhgnyliOu1YZiQ7qEFKqSQYC5WyImNR50KAeHvh+PrV2wCdp0R
	 CGsepBm7kXJYj3L3NAzukobH/mY+NuBxaZyMve058Uk5kJUIyjiWkmMisPbgjbT0k5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763353;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=I+N4XJ6n9D3Cz/X5rWFdBG47AvGAH5WSgaNjhhj9ROI=;
	b=1MP40gYhbUFDUtequjuB6/bq7slXY9ltUe8BZvZ6gDZWhkq/r3sWbZO+0XgJA1coGBCZ
	 XnDSmGnLxpjA+X4NRoKe/wSV1M59xyBWKYtcupbLgZDBGv9QoVg3CNaySYbGo6yIceRnz
	 kEzGmL0H0JVDt3BqUXsGcELWbHVVrVPJ565xG79gWTs/tJY3MlLy+5NtNsTAs7Vgec4my
	 yjTMwi2FlWEgUYekC8CWNtZacxjIZEC74KXJWtKTvtMSJdviUyndECqxgVsG9O2m9nIoy
	 1wPmpvFSkPGFuVd23nZNgZnDBB8WMzJff1MhpwQ2+JZ8IrZhFnDCSa31q8PBeVjI6Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilyasm.dev;
	spf=pass smtp.mailfrom=ilyasm.dev;
	dkim=pass header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=ZFYpxbZD;
	arc=none smtp.remote-ip=198.54.127.73
Received: from out-zbxj-a73.jellyfish.systems (out-zbxj-a73.jellyfish.systems [198.54.127.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D05606A332
	for <linux-fbdev@vger.kernel.org>; Sun, 20 Dec 2026 10:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37D05606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=ZFYpxbZD
Received: from localhost.localdomain (unknown [178.226.34.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jsdHw0LXVz8sWN;
	Sun, 20 Dec 2026 10:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
	s=spacemail; t=1797763341;
	bh=I+N4XJ6n9D3Cz/X5rWFdBG47AvGAH5WSgaNjhhj9ROI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ZFYpxbZDs4cmg8gx3ZVBoVxwOdWiBCV6S+ojb/4J13ieYNwZp1nZisZYL1RSVSdFT
	 rpDp2iQM0Mc0dt0RK0UCy13htBsp5BgfVoOXC+BW0N6GmZKbhUA4DglciJoZeK7MzU
	 xCCv+59+bltlHtxQHJHfB7/IixkdXZn/W0TApP+GAsUMh9NWN+ifKQ3dOld7YFv7cv
	 Y83dKOu3HHQdNZtfL7ybFxr2Tws3gguf6BZO14Hfqn46CrIjh3+OWsGbcxacPjgYpT
	 NDRBrMY2P5FAyPXzCGi4qivs5wMnCb6+Scm9vLwN3V2dhsiqr+6HHp3dV4qXNinwVo
	 jaiW5MBBySIEg==
From: Ilyas Mallah <github@ilyasm.dev>
To: deller@gmx.de,
	linux-fbdev@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH 2/4] fbdev: pvr2fb: Parse boot options without copying them
Date: Sun, 20 Dec 2026 11:41:12 +0100
Message-ID: <20261220104115.7415-3-github@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
In-Reply-To: <20261220104115.7415-1-github@ilyasm.dev>
References: <20261220104115.7415-1-github@ilyasm.dev>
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
 drivers/video/fbdev/pvr2fb.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/video/fbdev/pvr2fb.c b/drivers/video/fbdev/pvr2fb.c
index 2949022bb9..3e2c53990b 100644
--- a/drivers/video/fbdev/pvr2fb.c
+++ b/drivers/video/fbdev/pvr2fb.c
@@ -1038,24 +1038,22 @@ static void pvr2fb_pci_exit(void)
 #ifndef MODULE
 static int __init pvr2fb_setup(char *options)
 {
+	const char *cable_arg = "";
+	const char *output_arg = "";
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
+			cable_arg = this_opt + 6;
 		} else if (!strncmp(this_opt, "output:", 7)) {
-			strcpy(output_arg, this_opt + 7);
+			output_arg = this_opt + 7;
 		} else if (!strncmp(this_opt, "nopan", 5)) {
 			nopan = 1;
 		} else if (!strncmp(this_opt, "nowrap", 6)) {
-- 
2.53.0

