Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524071;
	b=2p2IjHU6JtqgY7HEzJ0pN1/L0JwbQ8avRpMffaBSk/YGBcJCiObfX9K6eU674NI44w0i
	 1+haXbe40ZIbETWWk+PuU1mpGDCaf5Wkhy7McDJbRyS5itTNY/0aVB/Oq6qklNa1/Anb2
	 OaTLSptT2JoPbeNNNoPLXGa5OcUuiom7Mqx7ob+8cEUbEUwKm11gGO/a8FYUYHTcPtiMj
	 JBLAacxvZ59XTRgC3qGyW4P32pxkYAEljiDx10aJL+XzJMTzPfCxN7rNpH8rtk+qc/3or
	 /97eYjZtOxX5r0ys9YZVRRNm3Wa4CkF+EzaFqjQ8zYl5X4eWU2JUJ8Vjto5dZopkiaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524071;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=vjpjiqeF3HOAdg6e+XQKgTaDG86YH9+8pvvE88+urzY=;
	b=fx/YlpwvHcO3FFh8EKRYRpl/Fj7OYIDmQweFh7IPY8KDB+uCke+p4BmGEvhn/tat4i3B
	 WuCFKQp4Ro1b/aaBCn5gJ8g/RyFQCz/1pvAE1tlelxbF0hdnLg4g6F72qyXEzj81IZBhB
	 P/xjmClNnIc5fH7VMr3r7FDW6R+twaAsHFtr0qiNpXfJ5X6tVZbLXAr1TFIBbjB/9vHKP
	 4b6BkasB9XL4iP+nhyIRleaBWYw1U1QvuLm6CvwqK7RF8ga9LwyIBpSgKRFv+vPMIhYwa
	 /tGOSmfc6kgX9hTHINu5OFM7O3ZxM3s2bYm6OZa21Dd5S278JCXZcZB1OJ5v4gTtFyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Fyw8S90I;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 072D1606A336
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 16:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 072D1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Fyw8S90I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797524070;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=vjpjiqeF3HOAdg6e+XQKgTaDG86YH9+8pvvE88+urzY=;
	b=Fyw8S90IERDe/WyUTe3ofHC74NJ1tbE4FLdDdVXEJ/eUVRhF0nA5wDfRHPBtuYa87LsmPI
	JY0gs9yhhTWvJSDAR1DzduE/ftXQkoaNX2GPV+DdmZX41AhX2Zia0tnhH4LoBbk+5ujuvw
	D6HdHxHjP6O4XTUdWt7jaHxOzR6vmVs=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-10-u9hCllBgMmmnT8nrI5eJOQ-1; Thu,
 17 Dec 2026 16:14:28 +0000
X-MC-Unique: u9hCllBgMmmnT8nrI5eJOQ-1
X-Mimecast-MFC-AGG-ID: u9hCllBgMmmnT8nrI5eJOQ_1797524067
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 619C819560B2;
	Thu, 17 Dec 2026 16:14:26 +0000 (UTC)
Received: from aypatel-thinkpadp1gen8.rht.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id C57D91956086;
	Thu, 17 Dec 2026 16:14:24 +0000 (UTC)
From: Ayushi Patel <aypatel@redhat.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tomasz Unger <tomasz.unger@yahoo.pl>,
	Nam Cao <namcao@linutronix.de>,
	dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Eddie Kovsky <ekovsky@redhat.com>
Subject: [PATCH] staging: fbtft: align continuation line with open parenthesis
Date: Thu, 17 Dec 2026 11:14:16 -0500
Message-ID: <20261217161416.4085215-1-aypatel@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

Silence the checkpatch warning:

	CHECK: Alignment should match open parenthesis

Signed-off-by: Ayushi Patel <aypatel@redhat.com>
---
 drivers/staging/fbtft/fb_tinylcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
index afa8f1c740c5..d58b1247262b 100644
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
2.55.0

