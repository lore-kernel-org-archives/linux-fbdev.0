Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538080;
	b=ya3aadt9mUfq5A/dlvPp2OiBZIETMLFzb0G9UqZaBzwiQo28XNVu7N/MuqBQuh3s+Sq6
	 vYrZ+k7g6YbU8wjkHPeS9tqWLz8+JBqz8JfoRgadGm+G4jKFYqEUQKKrAcB/EQqyE6Qp8
	 kSuygj/GBz8CKpkDKRU0vbBoHmTxVcZRvoCsM81vH+Ru7QbR7iGWzPYZfaKVW9dj8ljMN
	 JNmNCCe6FfSMsGgFhJGO4+jdFqaj9VL/lC6wngtAA/MzBrkbyd57zldTnCXtggy/S0aQX
	 0xkZ/Ti2OROq9iSgGpK/BGt/iKkKeOY5o+JyD8cPp+M81hC4rndHr9IizwWgJi5lzqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3rXtuD7UBP7jgbpktM1pHCYu/ZcdwKzAhVJ6T4bdCY4=;
	b=MUzf8V9pw39lnZ64UYnHXgEvUS2i932CN6C47UWXHTB7RtM7XXCx9Ckq3UNP21GH38/+
	 QCriYwzd5wVfYBHEzao1GUU4ZxgK15IM+jWhYuKzZnJaXjcyDAmr4MEtHUd8stcK/AoVv
	 PHI9KAqkheX7MieDCrIx+OZ5cQcpk0JV+Q0IKnzO5RjSnoYaXWMzjaCJOYQ1gBK5QqEe5
	 /uQRXQAgjm6a1RqD2yw3/MA74ED/6Z+v2903pKJCCUj0ddMwQ7wft6j9NFR9TFQYpAull
	 3cbwzE3LV3coG/VkdW6se9fx8HPJlsJhK3YTdlafX472lCuHQkIMixmnDB1R7lxzehw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Im9w9ApA;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA30A606A31D
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 20:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA30A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Im9w9ApA
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso877089f8f.1
        for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 12:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797538078; x=1798142878; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3rXtuD7UBP7jgbpktM1pHCYu/ZcdwKzAhVJ6T4bdCY4=;
        b=Im9w9ApAULyD1qOvaiYt3WHggT7pXd5dN6DEugHTieX5MJ27SiVLd+IEUAzk4+xaxh
         9IlHL99BAEoQZD7XBL6t+hwQNUBSk7U4jwJBQb2xXZHRdgc+kKxvFfKw1X+8j0dfXB1M
         OtBnU+gjsiTmfV67XJHIPV2/8aJ1DAAzyHYZtG1BMTtmiiV5r7+g76SsaNdqcCICjtHM
         0OFDPx4ldZwz4mfQYijaOcjIhjQw/XESUhGSXcThDHbCcFvypE3YRciGEcVy31mbpDyO
         l43fgmczwNaRUfvzdq/AMVByE0bb4BN6nY8L9Ncc0LuQLPj9YF2dtYY9Uy4sh6rVATa7
         Q+WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538078; x=1798142878;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3rXtuD7UBP7jgbpktM1pHCYu/ZcdwKzAhVJ6T4bdCY4=;
        b=WrCV2RCIudHfCfb06TpXyrxNCEf8b26IkIPpuTrn5K0H2Fhh7hu0NlEmVBDa1hyRG6
         oUOQ3AerndJNCSmaGrdBqT4KKz+O3mmLTZ4rRbmU6n5rhiUGDpYT8x7cxldTMa5N6x43
         f7+f2kXOetsPGoW6DmK7kCnxdj7V+MxE8TFU3XVCPvxjYLHbnwPxujzKKeVNBleoDD11
         3vZFMXA4RaYe6FOwBGyG45RwhrQ0LslIIcbz7bWfGyl6qmcrzE3rcDvpdTjW/imjmxyu
         JOqpOOCRoXxJ14hiKPe4phbZud9s4hNIRMquYoZo2OWKfj5voiyOk2VExBEC2zDYzhXw
         22QA==
X-Forwarded-Encrypted: i=1; AL+hErHmLgMZTkzStLg1MIm71DxPjJlb3kpFzcfIzmaF9bNTkvmQclvilmpV0KQHqqaEdrXoprcPJGtVY5ajDg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHK+2kiXKQOi5tTfeDULc9cUpiYyHkFyKJ/Ao/8x/rg3R23BQbz
	AwhXZgUm+/F9UsMn73aeqKiVI59EhPZ7KCft7i3Z1qTQeABzVwzcPUZUdEkV1W0h
X-Gm-Gg: AZFdTZc4IGwak4y1LtSlZRRN5tupKSc0x2+FLHrfCfkG91L8O77LXdeu1Vbk5dITR/+
	Ngb3C6Qy0DYZlbZWatFWu30KdYhP0gq7xUjmf4RxG71OHscNnRgmbL39jgo0VreZ1GlU8biwkjw
	BYkwDvPhaHB57by9kuUMIQzeL+D5F8NU4S0C6UXjJ5aQD7FA1O3R6WI1qrZd8rzvvobfC2ixhYK
	2kp4zVd8TghMGLYho/SItx8pIyuFX9yKkrhvkm5D5vTjQ+mzkXHXoQJhGeSH9s4mLikAjYzhu1R
	4T4NsJyQ1UQsI5Ae2Rsw8L9eQzDNXjt/59XSN88iHh+fTIwE7pC+WKmdQOJPmxsqZpDcut/VhOQ
	4VCHMoYJehv+xkdtYwV0D9bxobUysJYoZFCWSWak3kuwtd+vg+stJbrifcKKPhYmLYvt5bmx1aw
	jVnRRyHXnaw5Bqg1L5NyqB2ZxeblJrUY8N3QXWWtvJuEk4mDlbd9KqlFK8TzgGiOzr9iiETfvLl
	lUzH8aW4vEnJbfGHHrMKYwAo0ytfu4jvqjC15F4IjVvssFj2zQNFvyRP9jFkPx+LHQ5sRFKo2TX
	0foYrIqyRRsGeas/D/MpnYozxqvIKhRQwtTSGxUGFr0XB/PCIPFnYZdPsj56rWzQCiI=
X-Received: by 2002:a05:6000:40c8:b0:4e3:a4e:4370 with SMTP id ffacd0b85a97d-4ec1f1aa4bfmr5846352f8f.34.1797538077912;
        Thu, 17 Dec 2026 12:07:57 -0800 (PST)
Received: from Matej-PC (Cust-249-48.Ada-Net.cz. [95.140.249.48])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7a7sm15060544f8f.17.2026.12.17.12.07.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:07:57 -0800 (PST)
From: =?UTF-8?q?Mat=C4=9Bj=20P=C3=A1cl?= <matej.pacl@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mat=C4=9Bj=20P=C3=A1cl?= <matej.pacl@gmail.com>
Subject: [PATCH] staging: fbtft: remove excess gpios kernel-doc description
Date: Thu, 17 Dec 2026 21:07:15 +0100
Message-ID: <20261217200715.71375-1-matej.pacl@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

struct fbtft_platform_data no longer has a gpios member, which causes a
kernel-doc warning about an excess struct member description.

Remove the stale @gpios entry from the struct fbtft_platform_data
kernel-doc comment.

Signed-off-by: Matěj Pácl <matej.pacl@gmail.com>
---
 drivers/staging/fbtft/fbtft.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/staging/fbtft/fbtft.h b/drivers/staging/fbtft/fbtft.h
index 9a9c68b70..55878231e 100644
--- a/drivers/staging/fbtft/fbtft.h
+++ b/drivers/staging/fbtft/fbtft.h
@@ -122,7 +122,6 @@ struct fbtft_display {
 /**
  * struct fbtft_platform_data - Passes display specific data to the driver
  * @display: Display properties
- * @gpios: Pointer to an array of pinname to gpio mappings
  * @rotate: Display rotation angle
  * @bgr: LCD Controller BGR bit
  * @fps: Frames per second (this will go away, use @fps in @fbtft_display)
-- 
2.56.1

