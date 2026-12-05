Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431902;
	b=hT38PXBrpVZylhIKyAQ3znKWWgJ9Qwj2dBJpEvGQUHt6OitLXOU0pSsEhPDFFIgOs9N3
	 k0FH4oTN6c0MWjTx/WAnRINJ0YEcyn3VehtVIzHyilI4jR+KLjwwfx+6ajaS3ttqJZRar
	 Gj0KVxVaFosQLDcWTB2Fdb9ER78LEKoQzhgAFCUoSQ8Dr6aLB30cs8YwUliQopSxomzRh
	 kQQgY0H6qtPMr0mBUCEqNSZMMtRkex2IxRjpRjvq4Up4lLR6GGS2YC7RHYSPYcGJ7omlP
	 FUfNETA9WSGa4pBDOnrTIC67dZryXNuaz1eiW9T/tnZHnyl99cttyiQ0udFxaZ2r1jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KJ/asylHft8qeI8dYGDEeBJx4HVC2uh5t5gXtYr3C5k=;
	b=t6se3VI4zL9JfV2EdEKImpGyEU+F0Cvj7CLSk5BudrkgtBVK0bSXD/GUSg3BcZIj0NB5
	 hQ0bCS5RkvOWeMZwsd+qGedWjEwfKhtdeqiaTrAhS6skC/GW5Z5dBXxByeTQmnSDuj4KF
	 SFV4Y2iqduhK9PHtwEtUwc6NahkDUR/AOfy509/8SGehsukPBjJrazlD0M/+mTa2R9+1j
	 Kzl0NSpQBFPbzD5v+3SNL+0EOEdoPRx1BcPzIyf/aQm81/57F18rzgivfy7zqsa9dEUEW
	 mOQXS3wIbRtUyNRoPgoAflv86X7VAx6J8sbFxvLUitMrBmfD3hTQaEiNSwO8dKp/uHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OiQxr/18";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C204606A681
	for <linux-fbdev@vger.kernel.org>; Sat,  5 Dec 2026 00:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C204606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OiQxr/18
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso1377345f8f.2
        for <linux-fbdev@vger.kernel.org>; Fri, 04 Dec 2026 16:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431901; x=1797036701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJ/asylHft8qeI8dYGDEeBJx4HVC2uh5t5gXtYr3C5k=;
        b=OiQxr/18mMrxOFnJb7cmdC+dsDuXcvZiMt4/zXsA5tmh+S6makJAxvXdQ5AC7NQwbB
         RwhH/YK85d1W4QYS+jSDyUMeIuZYoYxHrIMWDTaLFCk5kXYKCl+3jiiAyGVZjW+ynnxS
         9pHxJR3QvWWBHCmWgx5Kf4mdiDUsboN8AisQp4HSLCn5aaeVPPmVE6wdG1Myda1R26G/
         pcb9RwqcA0DAHQFsvqrofYpLx+yU5P7ocLumQ8gJBjndk7OG5hy0mVyjZcjlVXsWsaDu
         ZXr+3C8HjqPodGX7/XpSBqIIjFaaGXmcCTzP+q+PGGXrbAx49eYUaE6+PKlJB9m8HrB0
         cu/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431901; x=1797036701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KJ/asylHft8qeI8dYGDEeBJx4HVC2uh5t5gXtYr3C5k=;
        b=LRJd7HRB/dEmXbel7TddpM30hpJdl1Cqu9Jy3LagKbWKtfZkobW40GXj4y5/8gFwx6
         5wY5AId9dTqwKwXveh0G69njYXm2Xrjdkx64h1mbVCtW3DowP4xfn0a5ao6NlLhppbsJ
         osozWNVwL+pm5la+tBJJ02cWQ9hsw0cmE+y+Q1Q2khRZYW13J4eFVcdq63cHaDdbCE3l
         kMJAz7T7MMGxNuVzC6Em83NtAcvD8s+EMkVoxNTHR86wz00/w9rS7dzlV1eoq3bqnB7a
         dBjeJWVhff6JCmqqqvSwjLDur6ZwG+cwOQPjro3u3bm8tFFjlBcCy0OI0Bl0m58Xis3d
         KwzA==
X-Forwarded-Encrypted: i=1; AL+hErG96LEioopGKvIkeBDwjyGFTVsxBloVpOhZfDqFcffrkOnwUr0NTvJyXlZtiyL1GgJ0m5AbyJuCZt8nhQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5U9oOLZkTwQADlO2sdBvvm6bh4gD0KV9/9VUMJeURhw/Nf/3W
	qW9WLOcik+Jq/r3eYoSxLP35tabTKc8oOiVrnFmXn2/TB7wjJ1Erzzw3
X-Gm-Gg: AZFdTZfGlxPH4ti1obPtl28m1hyaWmYbpQh+tqSjG2UvMJeLaDJBxVA8Def3gCbbjD+
	yiVXg705epGhqcllZ/BY0Zv+LwwQPYnJuc77xn++kfNg4//KAWlkGU+KuXdiX9sTKxT1XDKAH0P
	lZsDlGHkL0TaRBOsxy3SASJGGVeqn/jBzOtDxOQwNoFYw0olUOysNO7WVqqRaGSYPyxwDeUmxWs
	sH4jRmUCzPuSuJLXz/JimyHRm5EtI/t4MU0iQ262DYMES8xIAWnsKk24WBM1ciem9WAuVHPuoyo
	Qr+kl4+TD2Ak2oAvmBJcGTCPR0sV4Qdajf3/MJvtDbolTr7PLPf+Pdlb6LoSGh7d5wHwP3WxdYm
	ibo2ruvnFZxqxt9/9V7itXVSnugB73W3ao3YoaHqL/3uhaTmpIqnUriAC/Fqx9emrSu0rK8vgKs
	uJgCFjGeg5GHgpFnfbihTbIswy9wvngseDK6hxUt7XaetGmte9jldaRXM4ZGeJgY7gwoJcA84Kk
	0UwKrCrUDsUJP85OVNaM5xjaY/qW5JS44ajodtUcTCllI5H5tTTfMLZpOl3dvDKO0DPtU2akVuL
	PF2Lud18yy3GUm/tNjtUQ2No6GEVs/O+JSDr5G0TwcLl5psvwyLJ/TX7Fs5+d/hh0LEffLptSHJ
	kedtIYjBHcXy5iGujaIHwMYMPwWjfv0yuJ7nv+COhee1SH02SFydcJdJlU0m1Kyssa12Y0eNAao
	xG+3k=
X-Received: by 2002:adf:ffd0:0:b0:4b3:f000:1bdc with SMTP id ffacd0b85a97d-4d1eb8cc6eemr5795933f8f.45.1796431900718;
        Fri, 04 Dec 2026 16:51:40 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:51:39 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 5/6] backlight: aw99706: Support the led-max-microamp property
Date: Sat,  5 Dec 2026 01:51:17 +0100
Message-ID: <20261205005118.884885-6-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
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

Signed-off-by: Luka Panio <lukapanio@gmail.com>
---
 drivers/video/backlight/aw99706.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/video/backlight/aw99706.c b/drivers/video/backlight/aw99706.c
index db12ee1c979d..5e0f8ccd3c88 100644
--- a/drivers/video/backlight/aw99706.c
+++ b/drivers/video/backlight/aw99706.c
@@ -77,6 +77,7 @@ static const u32 aw99706_ulvo_thres_tbl[] = {
 
 struct aw99706_dt_prop {
 	const char * const name;
+	const char * const legacy_name;
 	int (*lookup)(const struct aw99706_dt_prop *prop, u32 dt_val, u8 *val);
 	const u32 * const lookup_tbl;
 	u8 tbl_size;
@@ -147,7 +148,8 @@ static const struct aw99706_dt_prop aw99706_dt_props[] = {
 		.def_val = 3000000,
 	},
 	{
-		.name = "awinic,iled-max-microamp",
+		.name = "led-max-microamp",
+		.legacy_name = "awinic,iled-max-microamp",
 		.lookup = aw99706_dt_property_range,
 		.min = 5000, .max = 50000, .step = 500,
 		.reg = AW99706_CFG2_REG, .mask = AW99706_ILED_MAX_MASK,
@@ -291,6 +293,10 @@ static void aw99706_dt_parse(struct aw99706_device *aw,
 	for (i = 0; i < chip->num_dt_props; i++) {
 		prop = &chip->dt_props[i];
 		ret = device_property_read_u32(aw->dev, prop->name, &dt_val);
+		if (ret < 0 && prop->legacy_name)
+			ret = device_property_read_u32(aw->dev,
+						       prop->legacy_name,
+						       &dt_val);
 		if (ret < 0)
 			dt_val = prop->def_val;
 
-- 
2.55.0

