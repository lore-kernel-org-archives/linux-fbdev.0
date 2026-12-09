Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793934;
	b=zzkCQ8KjYbVY6hlOOE1RpiFgio/x+3CPiX05QaBxPsh/gxzPFLYq4VLIyRJVzoZtEUBe
	 i+WM3g39sPvizE0mlJpKbBs0U6Xg/XSnKohrxm+hEnG33GD6IChDfYBfVtfwMlq0pHwD/
	 ekNAVJe7IrXzAvJjjbDHXV6XtO8b0m4dtw3YOH0OxPkn0vDmS70FO6jUcLaOkWLwjEd2T
	 LCMcX2hLmnjUhUo2UAtY9SmjrmYFXsMOkfeQyQopi+2EqaKAsB7dpYdHmnivdBs+0ZbNa
	 Taoge45F7+ncZWrXdab0XNKzeScywwEU9UuD0TfcBC1dJ9X9HF8SNHRYeZJJzLRPppQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793934;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=nLURDRMOStX2X6Np7WINU0udYNQsWLYpT3UM2WGLCGA=;
	b=zmSHu5wkKYpUSGeKdXkHHnl5akADSgS4MFSTHlkeDINlTmVFWZK2zNW1zAQbY5m3r7sW
	 tAjwAb2dORJelOOkAnCjtt6sTccKG5F8znGE1jyfvV/4FWw3Bkx/ZuS2QHMB+534KUcTe
	 2/edv9frYq69R3m6/EcaGOepb9U5O19vp5hJzCwmYo/tZ8Zzc04S72pUXZsKTSIUkv2hZ
	 Jlkyi4O5Ik3pU11k53x5NEE+2moIFMaJYk+oAm3qvhviDAWLWdbEMzOaJ0SdJNUCo4jR9
	 zw7e+4S4fdHdUjRKLNIg5cTafsApPwtQr5jNBmDdi4dVb3Ttbexx6+DcVSbujbY71Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=dY5ekPUj;
	arc=none smtp.remote-ip=80.75.33.5
Received: from smtpout05.a1.net (smtpout05.a1.net [80.75.33.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B900A606A31D;
	Wed,  9 Dec 2026 05:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B900A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=dY5ekPUj
Received: from [192.168.0.2] (unknown [100.70.237.21])
	by smtpout05.a1.net (Postfix) with ESMTPA id 4jkknQ1bnBzGrqnw;
	Wed,  9 Dec 2026 06:25:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796793930;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=nLURDRMOStX2X6Np7WINU0udYNQsWLYpT3UM2WGLCGA=;
	b=dY5ekPUjnflXbk9npI5iqgElRrFhGeGLu8SWSqj6NUprf5JhsYpaQaNOAwcllj4flqlrng
	AI1jnfkMoXQIeI5l20wIB/z6QTzVfPhTquHW+LG4p6fsoy6szg/DQudQWW9Uh9WloHMS8S
	aBL6SUVh4dJEekzkbbJmed6tnXVbyhh9QMOA/rAYzKPswcgJmgS/mWExqzjgKJQQQV0lQR
	0M8I565XjY4IV96FOSAxGvWGidfDEcNr5a9vmp6b7Rsi28Owgao0ksLYsIZtgq/YM0Ybvq
	OVho+Kyour9iYPddh1TkP3AlqMJtMK6a++9dx8lHLRXmw4NROLz3QMoCzsrJJpNKfn7+E6
	HG0RXy9svb4TcsMZatYL+BhFUYo812YNw1BT8vmEfb5TELyQqpCb87K5nVPdbuPkMm+HvC
	hpvprtyV29KKz3FjRyGrXYD5z23FzDyFRy34d3jcyWL3inoZbPY9AlNzFED48ew2GfcMvN
	5R93ZqR9bpJE206yx0frOLE65eA2TkraSOD0TmrE7NHD8FWwMWTlVT9py0D2sKzrexZUD7
	gVXdAxlwXRr+s4KHF6ONbkL+QjLmpXT6H4VpptobX4+wxJUGX3zwg3c9CfC/72b6hkGjd+
	f00LtwfZIaf8iUk0ZRbU3w9IGHGn/UhTrsY9+MkHxyGrfQpvLiqss=
Message-ID: <27bce341-b874-47e3-9988-c67e4259b303@a1.net>
Date: Wed, 9 Dec 2026 06:25:11 +0100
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
Subject: [PATCH 07/08] viafb: add mode line converter script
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

