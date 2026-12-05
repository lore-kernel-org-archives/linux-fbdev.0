Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.48.128.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509565;
	b=rt1jQVRrXZPA5m82qidhfAmpUmrAfJ41U178a3cFU5dDlTqESGj7B5Hso70uMqYf1Vnc
	 TgPPWQ+y/GtqwSyvFAmmO/jF8gD6s29zlz+oO/dm9R/RJHzPY8OSacfF5zPvW8a3I/ANS
	 0uUMdv2+h9wkaekI6o+xl7H9/okeut6IChfr86iJ9iz0ElytsLj24jwjgNqdUm3roob54
	 5nsIYsExauRPfhZdq3mC2GAvMEyTyEkgbzZmZtQdY0cr0i9DziAiUUaCxnK8HjDPwG3wx
	 pUkqkzO4qi9oeWyHUsT9lUGRQSlggya9DZWhxUuMcS7RYBaHfcVvz81oDhInAccL/tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509565;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=5fjDYLQZhNzjtrn18IOxcEHSn8zP+JvmzaCzhZUgeAw=;
	b=xcl6UBtFZwFXzbgxppt2l6dlUMKbWBjL1qVGIRVeYpHcBKneMxQLbxHqNWsAyO7FNd9R
	 Hkl5yfRbd9L9+g599yhX14Y7UJOewSQTEmjOaGyYnw2gVYr+BO5y2PnQxvKZ2HkHmvu9t
	 BQk5+iOFM+JQ1Vi5SQ6CmI4c+uVwEC5MaJBCNQEUEA/xtDt5couJCRyAOJgybraINJll+
	 lWah0OjRwBBk3jMSaiKYsbX+Z1Os/kjB40Y+HCHGbQKNh5sxv3SpmEwa/YENrJDggORbp
	 2PgLdXYKisLiCAV8TttRhFqdgOyTQiZ4wDWFkgx7ZyH2BXufF+lqUltKM76+LNoTC2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=WF6rDSZf;
	arc=none smtp.remote-ip=194.48.128.1
Received: from smtpout17.a1.net (smtpout17.a1.net [194.48.128.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBE0606A31F;
	Sat,  5 Dec 2026 22:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFBE0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=WF6rDSZf
Received: from [192.168.0.2] (unknown [100.64.120.221])
	by smtpout17.a1.net (Postfix) with ESMTPA id 4jhjcg2sCNzGrqnq;
	Sat,  5 Dec 2026 23:25:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796509555;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=5fjDYLQZhNzjtrn18IOxcEHSn8zP+JvmzaCzhZUgeAw=;
	b=WF6rDSZfeBE5V19i+pGVdBETxfyxhjHcUAE2gGfphJu5QtCXRxTdJ4uWq5T3S6zimZ+NV4
	Pvmo2RHeVPa2L2nkmsDCxuj3xyNrZ0o+qZTe6xyOclK8PoNtMtfAhGI6wnt9iXNrBM4i5c
	79kol+v1okzDTyki9dtThrZgcyWwV2k2NlJUXarLLHozva7TG4BSZmRzECyIUweEyOOeeh
	Y+9Kv6Q8XeheZK4M/6VqhdLXTUpNiDH0NiCz1lmVBC5jyGkEg1M7c+ynMTDhoxerZVgsGM
	nJNnYLXV6+14eCBbzohkq3tmC8b42bVvWyngt9Df0EQHEMFh3QjCNIfhf2JS9yQ8pr7ws2
	4xXJutGyRWewkYTlrX63qLQFz5HeHDHAJhmY72cd0Ok6iAf0upQYNbwaRvf7dS1jVThcEY
	ulLejznPpf3WpRcP3kYt5IywOlepVIhBO4DoDXqlef8oZNXSw68cC7+GQAw8Zh7aAZMSIe
	6xx6eaXmx1Ta0d4ojXuoWHIuDke00POxV1PlDLaHx/5RW7u9YPuKX0nnoRnpfTXwzQezbK
	LywhwAC1UFMFPJ7sCJ7sZM8XFrp+Y/URWyAAmz4ab0qV93JEPuJvBYvp4mWRIfc8LjdQK+
	zeFeSQmZkPibzTZU6h8gAvhMtUmMM8CpZtjjY+Ihf9vs+FAcVDXDw=
Message-ID: <7d31a484-e8cc-48ed-9b82-7a7896be0176@a1.net>
Date: Sat, 5 Dec 2026 23:25:39 +0100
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
inconsistencies in viafb.modes. wrote a perl
script to generate fb.modes from the table.
also X modelines.

Signed-off-by: Johann Klammer <klammerj@a1.net>
---
diff '--color=auto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/genmodes.pl linux-7.3.0-gentoo.work/drivers/video/fbdev/via/genmodes.pl
--- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/genmodes.pl	1970-01-01 01:00:00.000000000 +0100
+++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/genmodes.pl	2026-12-05 20:39:02.136294302 +0100
@@ -0,0 +1,58 @@
+#!/usr/bin/perl
+use strict;
+use warnings;
+use open qw< :encoding(UTF-8) >;
+
+        open(my $in,  "<",  "input.txt")  or die "Can't open input.txt: $!";
+        open(my $mo, ">",  "modelines.txt") or die "Can't open modelines.txt: $!";
+        open(my $fb, ">",  "fbmodes.txt") or die "Can't open fbmodes.txt: $!";
+	$/=undef;
+	my $file = readline($in);
+	$file =~ s{/\*.*?\*/} {}gs;
+	$/="\n";
+	$\="\n";
+	open(my $sf, '<',\$file) or die "Could not open string for reading";
+        while(<$sf>){
+        	if(
+        	my ($name, $refresh, $xres, $yres, $pixclock, $left_margin, $right_margin,
+        	$upper_margin, $lower_margin, $hsync_len, $vsync_len, $sync, $vmode, $flags)=
+        	($_ =~ /\{([^,]+),\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,([^,]+),([^,]+),([^,]+)\}/))
+        	{
+
+        		my $modeline = "# ${xres}x${yres} $refresh Hz\n";
+        		my $dcf = 1/($pixclock * 1.0e-6);
+        		my $hr = $xres;
+        		my $sh1 = $hr + $right_margin;
+        		my $sh2 = $sh1 + $hsync_len;
+        		my $hfl = $sh2 + $left_margin;
+        		my $vr = $yres;
+        		my $sv1 = $vr + $lower_margin;
+        		my $sv2 = $sv1 + $vsync_len;
+        		my $vfl = $sv2 + $upper_margin;
+        		my $mhs = sprintf '%.2f', $dcf;
+        		my $hss = " -HSync";
+        		my $vss = " -VSync";
+        		my $dbs = "";
+        		my $hrf = 1000.0*$dcf/$hfl;
+        		my $hrfs = sprintf '%.2f', $hrf;
+        		if( $sync =~ /FB_SYNC_VERT_HIGH_ACT/){ $vss = " +VSync";}
+        		if( $sync =~ /FB_SYNC_HOR_HIGH_ACT/){ $hss = " +HSync";}
+        		if( $vmode =~ /FB_VMODE_DOUBLE/){ $dbs = " DoubleScan";}
+        		print $mo "${modeline}Modeline \"${xres}x${yres}-${refresh}\" $mhs $hr $sh1 $sh2 $hfl $vr $sv1 $sv2 ${vfl}${dbs}${vss}${hss}";
+        		print $fb "mode \"${xres}x${yres}-${refresh}\"";
+        		print $fb "#D: ${mhs}MHz, H: ${hrfs}kHz, V:${refresh}Hz";
+        		print $fb "geometry $xres $yres $xres $yres 32";
+        		$hss = "";
+        		$vss = "";
+        		$dbs = "";
+        		if( $sync =~ /FB_SYNC_VERT_HIGH_ACT/){ $vss = "vsync high ";}
+        		if( $sync =~ /FB_SYNC_HOR_HIGH_ACT/){ $hss = "hsync high ";}
+        		if( $vmode =~ /FB_VMODE_DOUBLE/){ $dbs = "double true ";}
+        		print $fb "timings $pixclock $left_margin $right_margin $upper_margin $lower_margin $hsync_len $vsync_len ${hss}${vss}${dbs}endmode";
+        	}
+        }
+
+        close $in or die "$in: $!";
+        close $mo or die "$mo: $!";
+        close $fb or die "$fb: $!";
+
