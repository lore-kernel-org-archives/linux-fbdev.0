Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677359;
	b=EKrw5XSpxIitwlq9yemBS/P1butscaEViouL8VlFbra3DEb67QvQ0gekR8RAuxaMxobT
	 bCvfFGUB3OjMxUSCw5ZnQMXhmhNJwlwwKThe+M2tDElSQaUV3U74Af/LTAoHmUc5EJBSl
	 u6stRp5p+ijPvwu2fAJrI5MN0c+uHOxEh7Mo8ql7rEwsjj2vqIvppJebpZuWpOXzpmqt5
	 PtaqZ9srY5Lkw1o78RNIKDSTN1tPipN7twSDrlHwoWgy55nucRXZZrSIKky1q/bzPbNxe
	 5DOQvFCV6RaSJs1soxQ+6RdqBEG2Dqkk8FT42pzantp5Vw1OIdjunKbb25U5uo6YBTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=9a5jwnxuv1vpTH/QxZeN8dbaf+KOi6kBJjpRe+dESSs=;
	b=yYgeE87DHnkT9QPrF47VHmzDkQRLhg1sOAngxkJAfF6MCAcNr92AJjAg4WaCNn3afDAN
	 uTByhfHLqc6KFA0vIIQyQVM2rmhQ8m8DdQzjg8x0rZAterruhfxM3diE/MOUQDLf0TAW4
	 hrv+2YcOzKokJuyMsnh7nKml4zn0muulaBknD/aT77obF/HiDji3pRGHE/jxOTM08XPtp
	 WBkLYUcoKFe8zqXDBrrSl8wSmKwE5JvXNM+UlgTjC7jDK53VpUBtPlG9LW8zJc53qLiL0
	 IF+FDmrrT4KnqQElbIeZh7XiTYXoPNm8iNr6AV2ve+5h1OgqId2Ir//nXVXcPY3G4KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBkC5imH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71967606A331
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 10:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71967606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBkC5imH
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-680956596cbso2360625d50.0
        for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 02:49:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797677358; cv=none;
        d=google.com; s=arc-20260327;
        b=lm2HY3Ts6y/1AJjqWppQ3DWB8PHKTK4BVUqj2gENVSBCUtrt3TFab6kBxP1q+CKMDv
         YCgwdw9Z4eFmQbf3hkKXtIGo/YMd36/sJR0faJj0UQnIGXyN7j2ou03KUbapSOSF0/nW
         5mYe5KZEOT/HoqsLHb4V80CCFUUiT8NxT7k4n8hzw6xxHtQ4zvqLL4JK123HFRU4x31G
         3klsCDLhWdIc6ir2XeOTK5W63iM9Ph3G0H4oBrd9UjtABd2Nd/sUYJaG0v11CHKh6mYf
         Ed0Ldu2C1vQKgrbsQ2J0k31PURPGgbiUiurNLMwFyWHPinUQeX47TedOp+pOBu6OLnXr
         +Qcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=9a5jwnxuv1vpTH/QxZeN8dbaf+KOi6kBJjpRe+dESSs=;
        fh=vEKwbWgweUtElCxG8Ls7DzAEqZLEg2aaJjriyCVBAqQ=;
        b=dlA3fqK9ZiYrgeKOPPiE7qAOpdVm+on5g9yW+mBZODHo33xnswtPw8VCm+Il0mEKPK
         LUOMB1fvUsBKF+RBUjRMiLE7i5bYI3q3f7SmbH89tX+NuhBmR1vIUmQEZLPZ2K+8MLTC
         iaiPdThSRMre9OjCnHTKM28YSIO0qcKVZDBnF/qKyhmhQjgysVmQXMwTrDT8i0MHxxXf
         yqik/nkpt/H87VRSRAwOuN6Y3+bgZEh8+pXR+6uN6oi/xBp6wgkCOiforgsTY1hWNKvE
         7mzYHAZjqZDoOk8Xv1CKwmgA2eGtW4tAnqttx2u/2ZYIP3Rmtf5LvbkiH7Mc3H1AmE1+
         H4og==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797677358; x=1798282158; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9a5jwnxuv1vpTH/QxZeN8dbaf+KOi6kBJjpRe+dESSs=;
        b=rBkC5imHyrr3+BfG0PlmYBTGtiFrKmKBsfNF8AVNYgJT6qwWAAbl9GIswL2FNcR0hv
         vgCHAmPk9M5623tS8A17z4Gc1vN3A6Y3LM2+onDjIkBfvVSvlVQpBsdiM3RPqN8WkmM6
         HHzO9RdaTUJF0afd3qbkHbTFJup83ZWE95PZfL0MU522EW+QWWjpZPMkwUq870pv5Id9
         GeNXj5tY8iYzHI33Xi/4EGIHN4kOPrcQfNBwO9ufJ0e4/B6fdVyjWfACz7wBWFSDwQKF
         r/qy3fcJJfUi21Ce31M2hiz8dtkhSBCYoej7d/EH8jD87u/f2IqXMXRJfnQXIrIN9Cdd
         5EAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797677358; x=1798282158;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9a5jwnxuv1vpTH/QxZeN8dbaf+KOi6kBJjpRe+dESSs=;
        b=Y1tdxLyPz0j9JB7YlLn+71+xvDmByLQH7ULSMTBF6EQFmG4gI0WjcorQwwNjWovLyV
         bYdLLrUoMTeJgIJYwFPMXiF3BoViUS1Z3VkiYe0wddbl41yeY+SY0ed8cDljmlvUXlcz
         /k3+l1/HtiOVPhU/X5GFuYHPml+y8srv3BRKPhPOGFhJSSCzuhBgmvGpnFnnpkSVs/GX
         P9+rrOKYaQGr/4jnGUPlEYevWxHvyOm6JRW1lQuScPeqAr6gBabOqWEVnzkOiaHhwghd
         KU/t7JH3hO0+DT029zege/v9wYCDSGeVOnQnlI/vhXQCSJdIHhC8v09orFMttPLwHfrr
         GBqQ==
X-Forwarded-Encrypted: i=1; AL+hErHb8xAMGlpW34gY+y1XkReYupjlJ4O5ijExqc0y5adxzjpZRUyOSTUUEa6VcRSnkSHCfnOXD6bmZ4QY+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEKg6cWuJdEkLFk33jpg+As9OQvL73rqJJpH8Re7Dza739//FzP
	gjjnsYsA02cG+BWhF5tSfGwT1/9Xr6DHEF/DTJ0soYVyo8bN+R8q3CpWRveKzGVpgZK+5QRdour
	LkWb2JU0UFtmoyYfacJDCPpUDfV8RPcbLcb3RSKw=
X-Gm-Gg: AZFdTZcRBqx8fLlI0CiGnYFpS2gTUKoyp95ZFtDcavATey2xbKI8VghoR0QzpqDp7gH
	lkG8Wb3PsRtEeHIiqBD1cFC2HDCa+B0w1c+lM1+JNFwGS2CBvzz+jZezaJ1U8CwS/LjdRniboQY
	xKVbJ8O9cslbYnUTeJ5YsBdlrT6jf+RAyEqyaLYhqvwOekJ8FaciuxHMkAQXEjrUfmOc02j/f+b
	MvNn8WVemZDo24GTwv0/N8qpsa4NXUiWSPkmA7hoBt9+9RJcavRyezZECyvFswOAKl4yxIVlALG
	WY5l2QApDVv3hcHgrzEu8eDSWUB3pLnldcH/S6rErvqxY1lmHAIqNz0HZANUEtJ3XFI4eYviWXE
	tCip0nTp86jsw95/uv8XT6gO50/Vp55VAldKxIu2gNmugK/n3Znz5aHL3
X-Received: by 2002:a05:690e:1446:b0:67d:d80e:bdd with SMTP id
 956f58d0204a3-681d9ecf9e4mr442553d50.51.1797677358048; Sat, 19 Dec 2026
 02:49:18 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 19 Dec 2026 05:49:17 -0500
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: dongdongcao84@gmail.com
Date: Sat, 19 Dec 2026 05:49:17 -0500
X-Gm-Features: Aa3M54qV84P9wfR_Z9bYB8Q6COE61IYYYdiQo1Iq_Czpny54rw63l7x0X3VUtbU
Message-ID: <CAL-Ay8jXD=sVEBbwZF_bbZd+3vF3WS+T22PeQrUwHJBJL0=L-A@mail.gmail.com>
Subject: [PATCH] staging: fbtft: Align the continuation of the TinyLCD 0xE0 write
To: Andy Shevchenko <andy@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Align the second line of the 0xE0 write_reg() call in init_display()
with the first argument. This resolves the checkpatch.pl --strict
parenthesis alignment check without changing any register values.

OpenAI Codex helped identify the checkpatch finding, adjust the
indentation, build fb_tinylcd.o and draft this message.

Signed-off-by: minyu_c <dongdongcao84@gmail.com>
---
 drivers/staging/fbtft/fb_tinylcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fb_tinylcd.c
b/drivers/staging/fbtft/fb_tinylcd.c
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
2.43.0
