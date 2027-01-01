Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790704;
	b=bbT4MGdYr2oxXAiXi76E6rNlg6nmO2DSrI+01L9lj/4Wwj8G7lQS4isdIDD+2sF6f5wK
	 en3CPfpuyaQJbK+s7SzubKPChLtCqZ3VMKIveWHt3a6VzJLZId6KKxt+AS5ONAMWoAek+
	 1pKrriTjP+wnhz08LfFkiOOK/zUB0NdDF9uaTuIK7ZtKJ0RBq+0CWI6yZcf3G8gyKZ7aj
	 iC9h3BnaPRgFZrkuWHaXgxdKkSOwwtF/LOBAtT98Xe2cyUAQFrhMg6BUKT+F0L/OL8zc5
	 Ul3pgD8qI0rVpvGfIoPfixn/JH0p+nqfhU8YxBeAxghyXcD0y9tIvMHZyL2kN3oOSjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pZjQLYIF/I3Gct97SHpKNKbQqqdrMcu2Q1jstzOV9aM=;
	b=iZa3QQixNbAEcdsDfo8KSwz2HR8yoX9jfPGmo5DSiCEhbEwnIErVwmDAvMjcBzwAFdCN
	 ipX0O6ruTlbV00sGBw3XBvBQM/AQWtx7edPQ+ZsiMH+Pjv5x3ZNHNvoaqHWIZCAcYOMQ0
	 7KrWSbqCO8KIiT2GsmthfL3QlNoICVN+HE7lFof5SvNL9YQKdaXpBRlwHO5LurZQ0YPRN
	 CaIBoJJue5OkENqpfYGiEkc1vW5jqjVsyhkGzjZ5ZucxISip8sm17Al7BuIEs6gN3B3zf
	 ea8Xw0sOkMUaSEEH95fGhXdA2vM98Zm7vCzAJ0mmeGMoXEX5kzofRkTkp8YNtYZI7XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FW8OsIxc;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D3E2606A31F
	for <linux-fbdev@vger.kernel.org>; Fri,  1 Jan 2027 08:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D3E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FW8OsIxc
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce4b5e2cc88so932799a12.1
        for <linux-fbdev@vger.kernel.org>; Fri, 01 Jan 2027 00:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790703; x=1799395503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pZjQLYIF/I3Gct97SHpKNKbQqqdrMcu2Q1jstzOV9aM=;
        b=FW8OsIxcQyvr3upVrMUCfQg2FRPjEB+/wi8w51VwMcyPjFSbJQ1BwH6FkFyPnHR353
         3yQwjyn7QCyyGvnxlfpNuVWARCPB6yIYOrNshkjcfVjyxr75U+Tc26DMTROEcNTPv826
         CAJ4dOTSIhdZiiTWsGh5fmkQPAfPR+1Qx4PDDdW3SybrdqVOmgTxRN2jhI9KsuHetOUf
         wh8BPx6DTBsGpHkGMQo835HuacWqMhCbKk6PHW3kJnWt2I2JlT4IFDLly974Icw07wzN
         t4Yw3ngUtTjK46BFNGZEvbpjnqwrARNCx1GbHQqU/k+qpMAAjwOUf1R+tFxV2h9SJHc9
         WPSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790703; x=1799395503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pZjQLYIF/I3Gct97SHpKNKbQqqdrMcu2Q1jstzOV9aM=;
        b=YrL7K72/w47aXDlaA1OXABE9nLtqA6/3/BjsS9yLVZgQaOdbIwTP2KbvDLuSw1lidq
         Rx/DLlsY6hHINw1mhrDe3Iu+Tkxoxf943R6YFDsJKh+1cOFvSqTn16mCeSHCefOxaWhW
         L9GG0IBZF7gUwIPoDfAoSecVG3XPJCrw0JhqsDBslJOVjw3QkeNhLLIjV1+B7MSbMYgY
         kB5Ud8jUNYUyt8S5yU5IJDva/6unPuBLjx8f422+2WHfLFKSyx9Au8fpoz/y251pwKWC
         4ogxwz5kvN06Hglo886KJ33ea0l0MvY4LqGeZZneQE7IHgeP5tZSukGtnkH/f+F+GdRi
         pvxA==
X-Forwarded-Encrypted: i=1; AL+hErHyjgtRQPqORSYS+TPy0B6Sqi62xaMLJeqOSXteqpNZ39mSZ8Lz/3RqYESwfQMJX/o40pqeByCvDcvZ6A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGnKlA9nlzBm+AKupT6jGKLbrafGQDs7wdb2mJZs6y+DEw7qEaU
	qAwGuUgv96gHR1d/fX7qWWQAo5baLW7C+QIPW4+IHOGtHBPgmgMRgQNf
X-Gm-Gg: AZFdTZdaBKMD8Umoc0dBB+4T3dOVdNTBqT6StTVC/A3GroZVZIjpwjR0llT1yiiehDF
	QyduCHxWvjZsdaiW5EueniLW6zYAOkvgP0OvQGCIscTHB5cqn+Zg7fVM0+0UlomEuvKcKlAGn45
	C1ddyUu6hqZqHFskwpRE3+IvWAG+/eDm3n4TKd2dvBged1c5Log8S0mQPn0NNzlN4sW62wDBmaJ
	M79HHCYt6cdAxvxFxMJaSJwjj1EhvXij5ZYwrwhhUon2EzgRs/CXJaM/xqu9sbzcTnuHfjdeMmz
	FW6MUmEDPD7aBmyoch339mCFJkXHTPpSxj20YrW6i8DWQJZr0bETqQz8itk0IpAol9Hw84mzcQw
	SrVOyeUWI8P33tIMP+Rp6gWPj1h5PH26rUqPTK4Jz43doVYsAbI7S5UEa5Nws+iVhAo9hI+04UK
	yNvqghNsYWKER+9vkeq9aHqWUg0t0Xz6d9VNYcfjI5lp9WdDUjrG3E78lj/6sNsb9bFv3TOSrKS
	/JK3KuXy+T7i19knvqxCqZRUa1mJRL7Q4AamUvX5fzRIWg4EvWiQ0hDgFES858EtANoYSWcLZdW
	tdbbg/NfkpArbSe3vSgTnwCMvgwT+5n9XFFidD9GbkOlxKCtqKYDnhy6AjxqtzFIxho5uTQIQg/
	5hgIlj5Y5/D0oxXYII67e+hnHX1LMSGot1GnquJjCqC/I3mnNyy1+lfsVpLx2/vktidTsGFGB6b
	yx11IqG2fYo6bXYsJInQ==
X-Received: by 2002:a17:90a:6c96:b0:3bc:4f6f:e42 with SMTP id 98e67ed59e1d1-3bc4f6f1496mr6211030a91.20.1798790702932;
        Fri, 01 Jan 2027 00:05:02 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([89.167.172.7])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm60554951a91.5.2027.01.01.00.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:05:02 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: deller@gmx.de,
	mka@chromium.org,
	dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org
Subject: [PATCH] backlight: pwm_bl: Use the interval count for the linearity check
Date: Fri,  1 Jan 2027 17:04:56 +0900
Message-ID: <20270101080456.2304-1-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

pwm_backlight_is_linear() divides the difference between the last
and first brightness levels by the number of levels. This
underestimates the slope and can cause a linear table to be reported
as non-linear through the backlight scale attribute in sysfs.

For example, the AM3517 EVM has 11 levels from 0 to 100 in steps
of 10. At index 6 the driver predicts 54 instead of 60. The error
of 6 exceeds the allowed margin of 5.

Divide by the number of intervals instead. Use a divisor of one for
a single level, where there are no intervals to check.

Fixes: c0b64faf0fe6 ("backlight: pwm_bl: Set scale type for brightness curves specified in the DT")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
I used Coevon to trace the scale calculation and Codex to help find
the issue, prepare this patch, test it and write the description.

I cross-compiled pwm_bl.o for ARM and ran the extracted C function
before and after the change with brightness levels read from the
compiled DTBs. The AM3517 EVM and Dserve DSRV9703C tables changed
from non-linear to linear. The Anbernic RG Nano table remained
non-linear. A single-level test still returned linear.

No hardware testing.

 drivers/video/backlight/pwm_bl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/video/backlight/pwm_bl.c b/drivers/video/backlight/pwm_bl.c
index 3ad71ee36..8b2818eec 100644
--- a/drivers/video/backlight/pwm_bl.c
+++ b/drivers/video/backlight/pwm_bl.c
@@ -377,7 +377,7 @@ static bool pwm_backlight_is_linear(struct platform_pwm_backlight_data *data)
 	 * as (max_val - min_val) == nlevels the error at max_val is less
 	 * than 1%.
 	 */
-	unsigned int slope = (128 * (max_val - min_val)) / nlevels;
+	unsigned int slope = (128 * (max_val - min_val)) / (nlevels - 1 ?: 1);
 	unsigned int margin = (max_val - min_val) / 20; /* 5% */
 	int i;
 
