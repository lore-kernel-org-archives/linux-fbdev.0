Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793951;
	b=OxEyy07kf+DuUH5mopWavp8ml4zw+qW+oIhbtUxdzuj/OofylLHhYKAf/P3yd5EBmD7g
	 hmScAlz5XbnvfqLMLyEhCSVRrXgA2wlZfMp5YkDYuc3145KtY4Rg95+nyowkjyj1/wTj/
	 OxRXx2URpgsmzaX3eFW1se/iZoRtNyCIVN5lUe0y4K7eCDKbscoAky7oVwyLUau6rv0sH
	 61XIJxhlmgbpr3fKGbpXy5nTo+7MdXlUe5jDJCRnkdhXkeUtdcEsrrAlitnaa2B1xrYlc
	 wuZcuI4uz0C5gjaTWs8RB39lx/5RSezCJM6xC0XU/ghIEcYyx39M2nwYlHRRst6ngnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793951;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=nLURDRMOStX2X6Np7WINU0udYNQsWLYpT3UM2WGLCGA=;
	b=jw/NLmn8SuX8DnIEk8LJhu4RJE8ws2GH8qI+eBQqZSuc5J227xZh7ToE77rD6KjRC8M5
	 eQHWJXbPtx7tEF0yue8AhLUCri52cSsY1Szu1QyHA0yGrZbzAe0l5NCr8YpdYiZhls7Vs
	 dIvuUDAkXZE3i5XE5a/aTcgRjkMiZRVNGTaTJgfGsOvkVHxed3mcCcmjx+Ns//PaJa1/8
	 O+GuMBRKHGUNQOLZG+4f3j8PWHLtw2VzxubCzf0hxGvGsRScUbEkqixgT0ZoXROXBscNs
	 UHuNFqewbgM5f1CPsO5yHvrW5o1Uz8zDzNcYPSK0JgT4U2r4F9/doeFTT9ZiQy+Ccqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=YuEoSygj;
	arc=none smtp.remote-ip=80.75.33.6
Received: from smtpout06.a1.net (smtpout06.a1.net [80.75.33.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98D8606A31D;
	Wed,  9 Dec 2026 05:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D98D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=YuEoSygj
Received: from [192.168.0.2] (unknown [100.70.237.21])
	by smtpout06.a1.net (Postfix) with ESMTPA id 4jkknd5FcczGrqnr;
	Wed,  9 Dec 2026 06:25:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796793941;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=nLURDRMOStX2X6Np7WINU0udYNQsWLYpT3UM2WGLCGA=;
	b=YuEoSygjG5Pd/dtvotzjmu1HJcxC4rxlSrNrKtOvsenTEBF1rDAvzSAjAiOTz2j3QQi2sK
	+0O/dgjx4TGf6e9KphdVqWHMfPvpIaMS4LSFtmrF3fBBKlMtBm9LmgakLdHaDIEjNy2MMU
	D/RAxvRhZf+sorN/fAPnekzke87cLb20BwyMEEN7V2KmApj2e6LNFBuMPyG9HUv3JkulwX
	Pt0OG+utfeDpN80CjJS1GRH88B/fXBXi0iYdWKTCqgl+JMXzZ5K0bDhqvBsiLcvuSo7Mlh
	9K3h7F12lbtsaSlvi6BYyjKC/4uvuwFcJfI5S2hoJJKKtWftnfFLqa/IrWn6QQSznhNYYV
	1PaMTtsUemelfOSBolZDri9GDXtL78HkfOt8MSpgb1abDPwISidSdNhheHZhN3Wu6c7okv
	3iHOVT50NuxzcBTS6DB87fq7mDGNHOjIm7vytttVLA7EIfuKl5eKPNbB4GRjlW2xgdbayL
	9jk74DX/jdU7E6cd8nbCHYBLZpJC7qREAY0cJKTKHghjlZ1Qxwhi5vyViIhilqDQ7br9bi
	rC/N/wpr+eNFkv5ePgBKyO7tlNf1i66d6DP5kyVISBrfcsCfDaxINigyuTpF24UC0VTtWg
	fx5F2LcqltH9OC0jzpvq49BlQeIPYRMjzlsdWuMahWHCDd/aTwGW8=
Message-ID: <3b9c0a3d-8f0f-477b-96d5-07b22a65be33@a1.net>
Date: Wed, 9 Dec 2026 06:25:23 +0100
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

