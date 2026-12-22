Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933996;
	b=TriRbXQBkeJa23Cy+tKfCH+0W5ZSaICyjxrcFPPUijawgnMlYIXE8HmUmYu4+a0z18W7
	 Amwktcw9sdMPcaDuHp83suo3NASCv1Qk9SciTXR9mjR6qEyyA6RN5bkNrGHnwNxsig/4P
	 zVKOdWcjqd5rTpj+eh6fgHs7Q9iTRYY7z1Ob/K2mKB7240p2k+60goiWNxNqTUBocCRyz
	 c43f/0ZirIXJJkC77C4NTtr4cXrqOgroPtfLcONWlCmT3riP8bkpXqrEylN4fSbJ8i8JU
	 CXzLvvZM+N6a0dxU3WPkvlMA86UXkeTuXWs0fYD5v0kNrhui6kiY5OJdoFanltkRt1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EtMwRZfgTEwOCUxEMartDFZ0O0AEkiulIhIntpKtjVA=;
	b=IGckqQX/HZDuLKjh16pR0ms7J44l+R1TNLzgivFodz0ucnpU5twLper5hXrNohFXgAoN
	 QRUM+AXBRuA90UvOfe6nSz+hbiS4shSysxSYZM1j4OS3MqrZ1ov4EWLLrRqNRGYCgMISt
	 uP755pm6USQvBfQq5FG4w11BBhLuPnv9EzTolM+G50njsMTFaxctpjqdcvqH2qvV4VWN/
	 HMvPbROqZC8Bt7OZyNWqX6LxulsXJZBFtvWsXfHUG/wQbVKiJJ+uujjQ4b26cmn4Yly4V
	 ecv7eY/GdN+5nc+vt6D/XCXPa9lNxxRyjrxFGpii9naONuW8k+xxH68zQjc11ynQWGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eA2UCVwp;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA44606A334
	for <linux-fbdev@vger.kernel.org>; Tue, 22 Dec 2026 10:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFA44606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eA2UCVwp
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efce28383aso355297f8f.1
        for <linux-fbdev@vger.kernel.org>; Tue, 22 Dec 2026 02:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797933994; x=1798538794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EtMwRZfgTEwOCUxEMartDFZ0O0AEkiulIhIntpKtjVA=;
        b=eA2UCVwpB15g31jSHBGWH8Si0HmVhGMOfajvqMgjUPlpWdjZvifaTQwqyn9GuYEhq/
         cbwChOk7cRhDqBpLtiz1glc3mHw+Gjauz51eXsVhnYoneg7KPXO/AU/JnyaEHqski1mq
         dwibN4jQ2ddJFuYiKpSbebSs1VrN//pqJ1jSnMI4tOG3AkbFvzDNAT6JWxpWLFWbfugR
         qyX3GMSe7m4cUtyf9YZG+8I/WjaNoyFtwGssY8yPXTGbb48LUW3Txv4vmHLparVJOdwY
         eAW1ESIt7X0z1KO2y4/BcnsnvaQ6VqVxUut4ekBSSatXrnQHfNHbGATeA6ua/NNvyohO
         OoCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933994; x=1798538794;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EtMwRZfgTEwOCUxEMartDFZ0O0AEkiulIhIntpKtjVA=;
        b=2kq+R5OFc6bU0+gjG/lBFTURDiBcojsWOE2OHE0MI78UcbOd1uNakxptJCfvF9mC3f
         gtWKBiNWyJAoDLWPIdMYMfSFL94wxx7QF+XoJSd2D0G7w3OqnYDPFVbcLQttgpCXKbcd
         62NHeAETSQNIAcFU3SiNKM+Fp66t3J1UlKstFEf7LVU/uv+Vn8SNkrqWKieyv0Nic32Y
         Abf3qIFVYg3ZU8d+uFRXqpPbcgq+KgHvlHFExUYFCfnT/TZ4KWzPmhLvu3/njiwSYFpP
         23m6b7VAmIvLsM8Kqub3M5mkgh2942Uw925OUZdW67XHQqUbarBQw4yiFgcvWFXym1C1
         5b3A==
X-Forwarded-Encrypted: i=1; AL+hErH5pC3B3XGcLFp7z1w/m57H+g0WSqv7D2D5F8BUSNAFAoYw0jN9484QmG1esmfbdJ8mWv7VMn8vyc1A6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHveOUTxZwgVSt1JXENBCaqCMi80HJZa3GxA0GiPb+m8qSm/DK0
	deWvQysn5asC4jmua+u11Rtij7eKtSXw1ntrWQWS/2c6J+vjgQYpb38Q
X-Gm-Gg: AZFdTZf6pqi69waBuHbaGhPq8i7EdfdipDhRNtnqfW+g1+dGtaRg98AjlkRt2BxDM40
	uItrc4U1UYvUhHgZLfOUlsN5D6jgMceVBkTLLaUEtjbBMTb01I2WWjXH0SoTo1QhFfweoKjsgJi
	xWwIBmvMvtru0p1zCNf+cnI1EG2jRAXd9mGYBFt5H9bEFyZf6i3m3XdQOB9Z30Tf5Q47RGQ97Se
	5lf0NyeaOG9emywoBUrlhW9KF0dT+8apAcIUfBIPRoyiXa2fGfNSCMpWatqxEyJVhAIJrHaPN3V
	vamj/zdNlgmbFjOf4Db2RhjzTpeqkOf69IvMVQD15FjXIjAu2qMDG5ESjAEDDLRQHQ+1zwbNH/5
	CRvhXXnE52zj7eNlfpw7PH1jj4UfQguqHeUlvEPsWRyVTIuE1inU9SJdB0D0MfFNxRDIxyxyMeG
	GMs1R0VvpI7ug4DoQ61Rs4q4ocXwqvl1r7itUe7nY7Fn18sGnerOKQ9CIAzDSb0K78WT+epIiws
	WtSr7GEgVM2hGr1BRUGI8hGin/6u0sQOpRA4wD5i3cEQFeQWey95/Vcl3/Dq9z3W1k2cUc0S5hM
	83gl5IhYpJuDCTN+542M/ucFnuxTJl2C0p4imxjPhjLQ7TrbrEycbjwS2PqdE3usw7wiwczmNw=
	=
X-Received: by 2002:a05:6000:40ce:b0:4ef:efa0:d023 with SMTP id ffacd0b85a97d-4f00dc051bemr2756519f8f.41.1797933994206;
        Tue, 22 Dec 2026 02:06:34 -0800 (PST)
Received: from mimi-cachy-NB.fritz.box ([147.78.241.59])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19de66esm22142964f8f.39.2026.12.22.02.06.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:06:33 -0800 (PST)
From: Mia Kehl <miasophie.kehl@gmail.com>
To: gregkh@linuxfoundation.org
Cc: sudipm.mukherjee@gmail.com,
	teddy.wang@siliconmotion.com,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Mia Kehl <miasophie.kehl@gmail.com>
Subject: [PATCH] staging: sm750fb: remove unused VGA PLL clock types
Date: Tue, 22 Dec 2026 11:06:19 +0100
Message-ID: <20261222100619.19269-1-miasophie.kehl@gmail.com>
X-Mailer: git-send-email 2.56.1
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

VGA0_PLL and VGA1_PLL are not used anywhere in the driver. They are the
last two entries of enum clock_type, so removing them does not change
the values of the remaining entries.

The unused entries were found, removed and compile-tested with the help
of Claude Code. Not tested on hardware.

Signed-off-by: Mia Kehl <miasophie.kehl@gmail.com>
---
 drivers/staging/sm750fb/ddk750_chip.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/staging/sm750fb/ddk750_chip.h b/drivers/staging/sm750fb/ddk750_chip.h
index 685fde67c2b5..c47f7b289382 100644
--- a/drivers/staging/sm750fb/ddk750_chip.h
+++ b/drivers/staging/sm750fb/ddk750_chip.h
@@ -35,8 +35,6 @@ enum clock_type {
 	MXCLK_PLL,
 	PRIMARY_PLL,
 	SECONDARY_PLL,
-	VGA0_PLL,
-	VGA1_PLL,
 };
 
 struct pll_value {
-- 
2.56.1

