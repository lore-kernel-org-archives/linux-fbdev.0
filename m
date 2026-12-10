Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.48.128.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870343;
	b=WljFwHvDVFNSG0+jCk+RbMfGD47BQyVDMroYfKqsW5Y7JYFbKzt8t3JEEFyCb9HCY2gi
	 31NfLlOemz0CVpNb0yOShyeH1fbFFBwRRNWcwmQK4zo6BhqEaVVXrRBY6v6VVKe2OOL+W
	 jXdvgqQb3XBfaH8itA0M4dGAV+2LHEt4GgqFLrGxmagdn7Rj4C4zKUvWn0X6Be5+rWkFR
	 BajRilIwY7/81+nxzn8HRd31jI1zWK7VIcLPflEDpt2Jmzt2r5MpB0woNSEY+JVCsZYXI
	 Nht/CfTcf0EyAEIYFuggc9OMzzYUnzUhw3mFIng/zQG1cH+BbxR0xrruQz393r410DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870343;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=nLURDRMOStX2X6Np7WINU0udYNQsWLYpT3UM2WGLCGA=;
	b=piBnFwxZIfHts4xrUmuW890FynbV9tfW7BW33qy1rhEEUvAeBGWqe/oRtQwD4Y3U1KR1
	 PGQkhr+ZVL9LEQnGVVTTC9hpsPUyCGsWkkwA9PXpDBHzr22pF8VCA/xEfAxa+FmuBBrLV
	 FruNEPnB7ec97uzTNTxFUuPLof1HXAQ95oRwGkUUYX90pA5B71jYlkR5HHoK2e8zVjX+Y
	 R+ZVEekIkywDAAAKRADABVGabezteFeIz8wDzvhc9TNV4y4NAX6jDAcXRQBFVo/j+jE9R
	 vHCXrOLl6MmXbWe+jSp3t7nU20hvTGWlTI3ipZgzdX0KH6HmgaJI40Vi6fybaoggUUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=mKAYLKTx;
	arc=none smtp.remote-ip=194.48.128.1
Received: from smtpout17.a1.net (smtpout17.a1.net [194.48.128.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63532606A31A;
	Thu, 10 Dec 2026 02:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63532606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=mKAYLKTx
Received: from [192.168.0.2] (unknown [100.72.70.23])
	by smtpout17.a1.net (Postfix) with ESMTPA id 4jlH2r0FKDzGrqnr;
	Thu, 10 Dec 2026 03:38:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796870340;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=nLURDRMOStX2X6Np7WINU0udYNQsWLYpT3UM2WGLCGA=;
	b=mKAYLKTxw7zps7eECgOkstxIBxpEd/BLXiwfcdgHs9r8jwiRVeIRFVujTfF0lXTyz8YJVi
	45Ors6Bub3uV9JwdRJgEGQmMIxCk9C3s39KuWcXnx6PpEb2YYEaAyy4fINojs3NsRMTU3L
	BnhtxgZHiyLU2ilOLPS3UL+MiuOSaO4/uVUP9qaSJCebeLKH3K3d3OOx4nPwcLG9EwrjsF
	333D9vYb6BE7Cs7sWcDt4r/tOJKDYpQHh8oZAY86qNFzjKEyyHFr9EAaofTkwdcadmsVgg
	hNpA2d4NL7R4O02jkgYuuinnVEoHbThOrCrFQ3dnoPHC4ejwP8VcqvkOsE7M2QpvsfGruN
	1TwHCshTkfZ/P4BrFDh/y96Hq/FXiV/uUwi/t1EzbZqJBgp4tmM+aQlyLuZEmJ31W6XCme
	3w9NIncnhyHc45ezRZ0ENwg4ICe9gx24DQcadGLmTSAGuqdSyU7egFZJCFVVcytxInihfH
	9Bl+CMDdWyhT8iR+vTDhTJPNQsZCtYHreAOEOcSwsjK8/WsqMX4aLIMw0pRjieKfifoAMo
	izOLrCUmwBhLWpY80cBW/bJ2VbXA0CkDj7MR2f5gVlhBqCezpxI2lTJJE9L7//8NuSrABz
	D6thsaUGoNXIjcmNMiTQnnLo25VyyUgzG1rvY/UUVSkhtAH3Fyjfs=
Message-ID: <d2d4b358-09d1-40eb-927b-bcae2c859c97@a1.net>
Date: Thu, 10 Dec 2026 03:38:40 +0100
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Johann Klammer <klammerj@a1.net>
Subject: [PATCH RESEND 07/08] viafb: add mode line converter script
To: FlorianSchandinat@gmx.de, linux-kernel@vger.kernel.org,
 linux-fbdev@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Level: **

There were other, more subtle
inconsistencies in viafb.modes. Wrote a perl
script to generate fb.modes from the table.
Also X modelines.

From: Johann Klammer <klammerj@a1.net>
Assisted-by: Gemini 4 Hydrogen
Signed-off-by: Johann Klammer <klammerj@a1.net>
---
--- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/genmodes.pl	1970-01-01 01:00:00.000000000 +0100
+++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/genmodes.pl	2026-12-05 20:39:02.136294302 +0100
@@ -0,0 +1,68 @@
+#!/usr/bin/perl
+# SPDX-License-Identifier: GPL-2.0
+
+use strict;
+use warnings;
+use open qw< :encoding(UTF-8) >;
+
+open(my $in, "<", "input.txt") or die "Can't open input.txt: $!";
+open(my $mo, ">", "modelines.txt") or die "Can't open modelines.txt: $!";
+open(my $fb, ">", "fbmodes.txt") or die "Can't open fbmodes.txt: $!";
+
+$/ = undef;
+my $file = readline($in);
+$file =~ s{/\*.*?\*/}{}gs;
+$/ = "\n";
+$\ = "\n";
+
+open(my $sf, '<', \$file) or die "Could not open string for reading";
+while (<$sf>) {
+	if (my ($name, $refresh, $xres, $yres, $pixclock, $left_margin,
+		$right_margin, $upper_margin, $lower_margin, $hsync_len,
+		$vsync_len, $sync, $vmode, $flags) =
+	    ($_ =~ /\{([^,]+),\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,([^,]+),([^,]+),([^,]+)\}/)) {
+		my $modeline = "# ${xres}x${yres} $refresh Hz\n";
+		my $dcf = 1 / ($pixclock * 1.0e-6);
+		my $hr = $xres;
+		my $sh1 = $hr + $right_margin;
+		my $sh2 = $sh1 + $hsync_len;
+		my $hfl = $sh2 + $left_margin;
+		my $vr = $yres;
+		my $sv1 = $vr + $lower_margin;
+		my $sv2 = $sv1 + $vsync_len;
+		my $vfl = $sv2 + $upper_margin;
+		my $mhs = sprintf '%.2f', $dcf;
+		my $hss = " -HSync";
+		my $vss = " -VSync";
+		my $dbs = "";
+		my $hrf = 1000.0 * $dcf / $hfl;
+		my $hrfs = sprintf '%.2f', $hrf;
+
+		if ($sync =~ /FB_SYNC_VERT_HIGH_ACT/) {
+			$vss = " +VSync";
+		}
+		if ($sync =~ /FB_SYNC_HOR_HIGH_ACT/) {
+			$hss = " +HSync";
+		}
+		if ($vmode =~ /FB_VMODE_DOUBLE/) {
+			$dbs = " DoubleScan";
+		}
+		print $mo "${modeline}Modeline \"${xres}x${yres}-${refresh}\" $mhs $hr $sh1 $sh2 $hfl $vr $sv1 $sv2 ${vfl}${dbs}${vss}${hss}";
+		print $fb "mode \"${xres}x${yres}-${refresh}\"";
+		print $fb "#D: ${mhs}MHz, H: ${hrfs}kHz, V:${refresh}Hz";
+		print $fb "geometry $xres $yres $xres $yres 32";
+		$hss = "";
+		$vss = "";
+		$dbs = "";
+		if ($sync =~ /FB_SYNC_VERT_HIGH_ACT/) {
+			$vss = "vsync high ";
+		}
+		if ($sync =~ /FB_SYNC_HOR_HIGH_ACT/) {
+			$hss = "hsync high ";
+		}
+		if ($vmode =~ /FB_VMODE_DOUBLE/) {
+			$dbs = "double true ";
+		}
+		print $fb "timings $pixclock $left_margin $right_margin $upper_margin $lower_margin $hsync_len $vsync_len ${hss}${vss}${dbs}endmode";
+	}
+}
+
+close $in or die "$in: $!";
+close $mo or die "$mo: $!";
+close $fb or die "$fb: $!";

