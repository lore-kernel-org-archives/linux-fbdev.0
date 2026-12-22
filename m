Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941144;
	b=3KP568Mt38dvccCdy/VcybOPx0YV/RNByWQMraNVCTvxAXxLGz8BbnqbjvruuQSc59l3
	 VacXjoluXLOAYG9GEey7A3l0ebc1wgHk7r4ZETswb+WMD/S75uRVBcIZwfcmFuAvnqXkB
	 wwiP/y6VYIU8KEBWl+hlv6xECym8/mXLv7EPJgjBzruKoVsl8Km7r5iivm3QBPpR7erri
	 3ZR4c/2T2ah0t7es1NZfw3joh7g0LiXxz8KaoXXr3fsboCZeqsOLxU0iJFuwIt45Ndfef
	 Rif8MBR72WbHnzP3w8Tw84vgUlGCtzphlqF5E6re/pOmn8g7rgd1pbzXK94a4V6zKtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k6QAuPg7DUgHjuaL8VjiJtnpjmpZaZjDxpp97T12K/g=;
	b=2FapLL60+pON4X/tcMXxHdyn0KE0T+/UrP/stuUQo+4fEaWEYrPd+Mu/aWSO4qS4/aeC
	 hhmiBzESsZtLmdEHbCRGJa+KivVNwe8PfkLp8r3gfPdkGUobvOpQ+yhHhrGM1zbNl7NXW
	 4TTKfDWGat7M0CAP7Oa4I6rjNx05xucS8ACcPfbKgw49JiQSCdGElhFX4+rol0sGErTmU
	 zeGALSM5eXhIgxEqbXIxYYzC8Nf4mpp7YWeARhRbB096R7HrhT8RyU50VkKf5ZJsEsSne
	 +AMxTGdSKxTvKq5R07odJa8KcTFAgijG9uh5JLdbT6EpZLWpYX+u+mgsqZGm8XgS5CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khaVv4+3;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B36606A333
	for <linux-fbdev@vger.kernel.org>; Tue, 22 Dec 2026 12:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B36606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khaVv4+3
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so319604f8f.0
        for <linux-fbdev@vger.kernel.org>; Tue, 22 Dec 2026 04:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941143; x=1798545943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6QAuPg7DUgHjuaL8VjiJtnpjmpZaZjDxpp97T12K/g=;
        b=khaVv4+39+bKWAV/6gC1FMljNle3kMbndgWPMOkr2TELKu3MF5bBocNxl2Tf53dlvX
         RSJBVIGGPb2kC8ecYV5m6a9s3aSkXieyXylseuzRmzX+mz5s64C3a/Cb8esMycM2EfU/
         yJ9z1T2fLO5Nx4lw5jXK8CPDKE+fmhI13Vl9D9Qt0b3X576nDwW6w0X2yrqRVYZMZVor
         Z+s718Cx3cyHCvx4N0bVCwpSuKWNk44ybsy/wvfip6qNhdxcbxPhk8es8H7dshjTPE3t
         Nc+IVsVUw7/WYYqyvU3P0sEv/tyEKBDR0GqcdSwJE15cMGj/sSWmbl15pGchMECoZkUP
         pzAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941143; x=1798545943;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6QAuPg7DUgHjuaL8VjiJtnpjmpZaZjDxpp97T12K/g=;
        b=23VY+nWJ4WHzPa0OZ9bBeaTMyTumKH5/VZadruWfgMSJ0/eE4EIx7hugwRw8Q1PU8e
         J5K2TsY9DGHWBfQ66SDnwW91Av2jMvmmTKEbF6ymhASWfhwVvU5hSx59DkCSMRa39SgN
         cs5/M78pxmxblQC5ewYuKubP9j3Tpv05M4OR/rNDXfDKsPC4NTbqdV40o4lBPoQVZUKG
         bfiITLrCcEyU0qsYwx7L7CXtZEQEhuSSoTksGHNODVnnqzcAKuQJKsmoXnpfMzFScYk9
         khbIYEK8jVxsdT0saGpzwmWW0dVhI6mtVkQBybU4zXhm2TMxdF8+ihBN5dkug9ZOx7+u
         oQcw==
X-Forwarded-Encrypted: i=1; AL+hErEfTWQgVj/9Koat3blurY4rEb9mhMJb3VZ3CEryXEM44f4CXPWn4l22in3jYrlMax5G64t5YN2MjhONlg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFhavOsXdlYuV018N3WZldGc3rrezxIiaIXaW/CsSuTyclvZgHY
	aWNljioOFVXe3GhZG3hcQ66CLzpLuUpE0bhQcV8OOOhV/EeAtjlLPzvI
X-Gm-Gg: AZFdTZd4MA+1ZhiyhRz0Z3OjJaqYa+B4Nby1yACAx7OdVvAhgSACOTxEppha/TK+f3F
	kh6QoeHNTzVtrQ6iBECOF762fc4RHVWu7ke285pOmjnByiOEzU3Su8pR8xWWlLAJTWBrlJDNtDD
	k696zT4Ar/tJz2xq+S/3r+p+CAeQ3qelB9nusX/XdH63qqOTpqnuKChm6ND/lx7zcGw2DfuwGMG
	gZvkGHxZ9JZCjKyf83wNZ9mA++KBmgus7sqH8KBEqqh07Uru6W6Bl4qz9w/Lwm6JWdD+gfWBV9t
	tH6jXReJK+oSih8+qDIMzwXL+anMcDlhTHEmp88o4QkuRUfv6qqVaWkHpKVRPBfb2b2U/QcE6iI
	0/iHHLdSad1Qdu9I+AYC/7epONnNPjnkyp4EZNkY0oYBsZX0wQ3xJBuzlIjMRGw6xj3kJ2EbtZi
	6d1iXg+YTmrF6m60Wl4uoNdtietynp3M+HRH/LiOw0bYcZT3rI3bDcI/HM+7uBBZw/Dlj/9Tara
	9fUD5H5jDXdTx/8spwQf4tTBFUkDbq7CzJKlBSl+Hb/yvGcVjA/O1GLVQR6DGWdPzxmkjlEi+XM
	qViszkv6BBOMEh5AbO95JkgpK64meJJ6rw5FstAsie5djnsAxH/jvHlDFMN4Eb6OfgMYIfy8HoN
	aSLy1FauHLKWal+QAx94P0IZQIpevRrV58h1XFwsMHEv6eL/U7bXybg==
X-Received: by 2002:a05:6000:184d:b0:4ef:fb02:713b with SMTP id ffacd0b85a97d-4effb7a23cemr3299803f8f.2.1797941142776;
        Tue, 22 Dec 2026 04:05:42 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19de514sm22979409f8f.35.2026.12.22.04.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:05:42 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] staging: fbtft: align arguments with open parenthesis
Date: Tue, 22 Dec 2026 13:05:16 +0100
Message-ID: <20261222120516.21812-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Fix alignment of arguments on the second line of write_reg() in
init_display() to match the open parenthesis and clear checkpatch.pl
warning.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 drivers/staging/fbtft/fb_tinylcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
index afa8f1c74..d58b12472 100644
--- a/drivers/staging/fbtft/fb_tinylcd.c
+++ b/drivers/staging/fbtft/fb_tinylcd.c
@@ -38,7 +38,7 @@ static int init_display(struct fbtft_par *par)
 	write_reg(par, 0xE5, 0x00);
 	write_reg(par, 0xF0, 0x36, 0xA5, 0x53);
 	write_reg(par, 0xE0, 0x00, 0x35, 0x33, 0x00, 0x00, 0x00,
-		       0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
+		  0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
 	write_reg(par, MIPI_DCS_SET_PIXEL_FORMAT, 0x55);
 	write_reg(par, MIPI_DCS_EXIT_SLEEP_MODE);
 	fsleep(250);
-- 
2.53.0

