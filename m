Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316422;
	b=SAqR05/tutTuuTyLn4rMkKOA8o6GOfDg24feeIAdnsPxzxk5ckM6mK3qzo4KYcESQzak
	 fy34RXeIx6Kgh4gDRSJvaVTF6K4dWIOVgQHKKomV+C+RvQ3TMSYe1nDgwaNTri4VarZpL
	 vNqqFWgtAoAGJ3aZsmJMhuV/Z7thN+abFZJoqIGxr/x08DzHZXogh2fzS69AiRZEbwSw5
	 plFfZjCTLI1ly2UgNUJsN6Rs97CRaWCaubAv07bb7+4tIcrGM2pWzxTBhinBvueGEMq+h
	 PYCQ5aFdQ1QvipYpVn6azU5spuV0SqUEM+G9Fcs4S3LKSjKWENeZA8HDY0TyG8sWElg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=H9DwUTcZp4J1FQeMmimceNaBbrDxBb1qu+VibkGWuJ8=;
	b=naRC6N9JBRI3puLx657E2nGp2ofBfFx9PwXnYqadZwUAdn+vmOojtfrCUdJz4DnZ+/tP
	 OPf/uhfLktdhjcJxWy8cwjDeDwZMsU98L9Te8+G1E9ntma9hTl1vxnJ3PSJ46/2tqHN1t
	 F52PukplmUxTBRt8UyRqPBQMxMATOalErgvINRZ2ykgb2VTkeAvB+wJoz0Wslb8XJP6G4
	 fs5R8FtuBCywCK4l8a72SNO3tlfXcPeohGybMQyryD/rYpBFNXvR13TIAqfGx+KdAii3s
	 rLwq8AnvxdWJmrh1hm4GLpGOow+EDpUrXVZmCUpgZvIVj435ffiGtfkjgSXODiO5jIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APk9wLLf;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8B7606A321
	for <linux-fbdev@vger.kernel.org>; Tue, 15 Dec 2026 06:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E8B7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APk9wLLf
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so2129325e9.3
        for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 22:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797316420; x=1797921220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H9DwUTcZp4J1FQeMmimceNaBbrDxBb1qu+VibkGWuJ8=;
        b=APk9wLLfe8kDZMDlbrxmhIj4BXJkSl6/KlwF19Ywh4AI3L0HWanZM5z8BZ4843DvSt
         07vPAE0G4i5digeE6nyX/gnuty6VI5yAqp2H0EZk16opIw3IsUE/UZcCWsqDfxToRLeZ
         szibDK7wc9qKrlStg1Rxia7iXKpPABBGhO3V968Wm6CqpLaTvyfL1NRIoht6/4Xhuagl
         f0TZSrvfaMmNCyGkZzvUhh3jh6Psym8HTF6R3rFdKMZU70gtndV9ESaMSqoQyCt4JblB
         drekXvcPqFc2kWnOu8/2z8rFE8JesMjMzb0R7+mYNUbzpE2KL6/I5l0o9qBcMZV88bNw
         zbMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797316420; x=1797921220;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H9DwUTcZp4J1FQeMmimceNaBbrDxBb1qu+VibkGWuJ8=;
        b=qyY2JSvkzAgRdOVNX0EZrvMSVemaW3uUwCjsbE7f+9G/6MNjU/1J7t/g3n9v13rrdV
         agd6K7LKZUmvj1C88iO1Gw/9vf8/iHDnbigfvYvUqWBw8nrYV0WwBfCgHF9Vw3CF5n9u
         1AVkldvsOwAAUBvqMxQHDfUbPaRMAFbheYTBfebQbI27x7kUpe/8iiuwzI0RkTV0IGrF
         mgEOp9fLaCzr3GIAv1ZYLmHjxUPL9XboUkR6KCRBPlaCABkrwf4NXVQENXlJWYfmGBmE
         XC626Jm8xDPpLCcw9OPD3Yakmm4DuxYO96TU+GaspD5uT10HoLSyB4xzTRkpqvQOXK/b
         Y4mg==
X-Gm-Message-State: APuU4Z+qUHDIiZDqZmAKO6dsnFBCASehlHnUzVjs3O3SObxMwlUHOvdb
	PMfB6S72GHpTm6o5C9Y/S7G05G3newZKvsBcao2UkgoAFS+ymb7SsVEX
X-Gm-Gg: AZFdTZff+hDPpewh9cpLwMRHkTKOVk/2q9iR1LxBHd/ZqOdhnI3ztRbM4+cI265wY/L
	o++LgsWB8tNxOFsb0FOPeytmfZUqoKi0Z8bNLAkH78uyGUNj9AxvYaGuL5x31R79IQIdvKqENPb
	QkIauRg0M+j7XRDBzZQAyVJXi810A5wwONg7Cdah6Y6gHa6TyQ9Jml5QQCXM6xe1edkSe0PaR/7
	712F62/AcBOgjsqhYynG4JhCShVmyJILYk6qR9O5GQk8UfH9RecGijoHQ6bdSK2QXAx6/JioI5+
	mVkpQccrd1+vYqXRIZLXyESBfdByZwgNUGXK2kjCbcsAojufGUnGFfeRrDYNzPhEHSAg/lKD8in
	FxVaaE8HW0dp8EWSw0z6+o6CTcOkCWRTLQc1PcAZbLB5qkFgF22YA32w1dVALUXO47KSvIom90C
	oLjGPUmgClNfUlTT53YF49PhInJiHLNFdRGVMejW12P89cXO9VxtdADLz9s7ukVE5wRcegF4Lgt
	2MjM8WxME/q/pFhgleQDrEh29kARxk/YWUduct6d7MiHEMqXgllRmNQPTPwG1mJlRaPQ9vW59hw
	ew7VM7sqgt98SzY+0MY6bz2ChopKeA==
X-Received: by 2002:a05:600c:8519:b0:4bc:1e57:f884 with SMTP id 5b1f17b1804b1-4bd8c195e30mr15135055e9.8.1797316420242;
        Mon, 14 Dec 2026 22:33:40 -0800 (PST)
Received: from mar ([39.63.123.171])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88446966sm59529405e9.0.2026.12.14.22.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:33:40 -0800 (PST)
From: Muhammad Saqib <saqibscientist@gmail.com>
To: Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Muhammad Saqib <saqibscientist@gmail.com>
Subject: [PATCH] staging: sm750fb: remove unused variable tmp in sw_i2c_wait
Date: Tue, 15 Dec 2026 11:33:32 +0500
Message-ID: <20261215063332.118721-1-saqibscientist@gmail.com>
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

Variable tmp was assigned inside sw_i2c_wait() but never read, causing an
unused-but-set-variable compiler warning under W=1. Remove tmp and its
assignments while keeping the delay loop.

Signed-off-by: Muhammad Saqib <saqibscientist@gmail.com>
---
 drivers/staging/sm750fb/ddk750_swi2c.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/staging/sm750fb/ddk750_swi2c.c b/drivers/staging/sm750fb/ddk750_swi2c.c
index e63f3b00ec4c..55623ad35be2 100644
--- a/drivers/staging/sm750fb/ddk750_swi2c.c
+++ b/drivers/staging/sm750fb/ddk750_swi2c.c
@@ -92,12 +92,10 @@ static void sw_i2c_wait(void)
      * it's more reliable than counter loop ..
      * write 0x61 to 0x3ce and read from 0x3cf
      */
-	int i, tmp;
+	int i;
 
-	for (i = 0; i < 600; i++) {
-		tmp = i;
-		tmp += i;
-	}
+	for (i = 0; i < 600; i++)
+		;
 }
 
 /*
-- 
2.56.1

