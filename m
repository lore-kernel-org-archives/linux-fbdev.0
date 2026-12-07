Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655677;
	b=oRFgWwo5XCyv51mhtUqLyUrajPebQutqqVtzgbtIHzaeduWnNyviETGVwbWgTV9sqgya
	 Qdxv6e9lLAcZmulRToBerq4R1f7XqQfnjvePV0r+yPYz3vZAATL1swgvSfRtl0fDdVS9X
	 Wxe/i5Ieb9HXWf1mo2nfugs2mmdDr6GsczCtou1sMdl0MxwL2uAu58QQQ3Oxvv9XD+0ij
	 QV+RxMnQUJdzBA/eCfaVUvqMlR5cW7Bt7InGCIT5HyQSbzmWO9xdGWTgPKOgJRr54z0nU
	 eJ7C+t9ZEnYxd11Jm4WjbNHZwHG0mej6wsxmBooLfjTr+2NcIyMjxEoJzB2tPyjXDHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655677;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=reyydjvxhIQ7rPc5l3UfW/9iT1V9KElU11RuxCWkjgY=;
	b=kqBuAfueTeyF1ZghtM96cB9mteLKzBDF249ZJVpflSFbl3EmYoHaJhfVMTju7Tpyb+h4
	 Yh7nHAI6ZZN/OJ+YN0D+DwzN0wTUXQwpguT2KpFfhCIIQqmbDuGjUoawD4dbGvLIaUFhd
	 hXkr7AfrvkJuCyQIJlJr2lZkuCXr8bAVXhfKcfd2530kK8lfAfL6TqAaHVjvkPZlT2Uq8
	 hK1Wsh6DxPB3gj6G02TmvHS/1d0ArovB+hbV9mtF1OwofpcdiZasAV2Rij8OH09AP/Tqe
	 1oedQ1bATrTC0lo9dMF2SnKac6xbDfa8V07souA05beg1aMqQOPJXzw82EuucYYrc+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=YfkuwZ54;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109F4606A326
	for <linux-fbdev@vger.kernel.org>; Mon,  7 Dec 2026 15:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 109F4606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=YfkuwZ54
DKIM2-Signature:  i=1; m=1; t=1796655673;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LWZiZGV2QHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:uexiUqlaykbOMxYozrqfZgUQYRgl
   njppBJXDgJ/Cb9VH1v8JQB8rSudoPlbhgBMgLkn9Dr4D+4uNOB7NGo/J8XvwXXLh7BthBZ8RcuQ
   frdZbpPo+Rs+81gjjxBwmetCm3KNi0GaX2XSLd4QL//QwE944HluJSEIYRZD9f5Bi50eMXNp3iS
   gofW4uVJbN+29VLBWnFj8A7+gllPMh5RKd3Kf8pumrS2TqBwOSeJESfNG6Gi5L0rAb7rwmaQke7
   GVxtQXe1C8L+DM2dVlrIGLNeYWgHN5pU7k5wpTV0wQWjigeLt/OGtOczxUtstKJSzjun/EgGmaW
   zcNWWC618wNq4w==;
Message-Instance:  m=1;
 h=sha256:
   hV3H3CDFvZVbnxge9qJOFGStGtOn6hq83WZL75cBEO8=:
   NbDY4CHQAJ1JC8okvTbTV6OXO2MQrb6638kEXffGuXc=,
  sha512:
   SMr7RM1UtuqRnV+vRGm/STi1wf9bcaaxceIfh/60v7Wm8gNNFUQfvb+xdQmFAdzp93tGlNLP0cJb6I+wvjU4kA==:
   wn9OhM4mHK0ljEBA5YIjdp6cJCZ6Dx8A+eg2aNUDQcrgOSp27/AcWLOc0hDQ1hw0kG7x4ZLZvoRRdXNhGcTARQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796655673; x=1797260473; i=deller@gmx.de;
	bh=reyydjvxhIQ7rPc5l3UfW/9iT1V9KElU11RuxCWkjgY=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=YfkuwZ54hmli7DELYKu8vw4dctZwTfKOKimUkES7CWjnhba8hADBORemGe5aSJfC
	 Wy3X11aVWEzATg2oZgDy1kwLRzEe/dBeNcSGPUSkraCs9eXkMI4HCfULl1o7Bws+s
	 ugxqXRSQZiKnHh/mgdyfzpxlWz88WjAc/Arw6t858r0pSxeWDvU4wvtOX9dfdpQ8T
	 8NCHftLip4Xnqfg9XrSaXARFwEza9PZPNkiEhRdQKq5YC2WxPw6bZ6g2XG4smbyhw
	 rXPsh0zJUP0JX5bQxDKCw140xQl/U/pR36nTg94g0mZGUwqklMFb1JXzhuFo0GUg0
	 oqFtGDHMLsSjDv310w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N95e9-1yUFn513OZ-00y9Sw; Mon, 07
 Dec 2026 16:01:12 +0100
Message-ID: <40c34d09-168d-46bb-a734-66b4b27116ca@gmx.de>
Date: Mon, 7 Dec 2026 16:01:11 +0100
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
Subject: Re: [PATCH 07/08] viafb: add mode line converter script
To: Johann Klammer <klammerj@a1.net>, FlorianSchandinat@gmx.de,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org
References: <7d31a484-e8cc-48ed-9b82-7a7896be0176@a1.net>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <7d31a484-e8cc-48ed-9b82-7a7896be0176@a1.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:n74gY/9l9l0fiqoSgElmnIavt43QAGQD/EQU04pbl7JhmnWpSso
 7LFTJo7L4nojTdXAbDVyoBpPpXYPSOt08pqgIcORrjuysQBNejYzSsxpbiz0Z9XYbMv6RqB
 kyzKWgHY8M33IHYDkjdgCVezN6IpJ4tGKUv1Em8ZMuQGFxDUOwcJo6zbaREL3FjcY9dFuU2
 lqRpUsfj/2+PZ5iaBn+7A==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:bmgyjEJzdqE=;08OCqmf1QKtNvit4pg/6ZclFW2P
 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
 xUNTfQwllD2a8g1N8WENOchpYdchH7n3D

On 12/5/26 23:25, Johann Klammer wrote:
> There were other, more subtle
> inconsistencies in viafb.modes. wrote a perl
> script to generate fb.modes from the table.
> also X modelines.

I can see that it's useful, but looking at the fbdev code,
there is a mode database already in drivers/video/fbdev/core/modedb.c

Can't this mode database be reused for viafb driver, instead of
adding new (own) lines (as in patch #6)?
Maybe you can use this script to check the modedb database too (at least o=
nce)?

Helge
 =20
> Signed-off-by: Johann Klammer <klammerj@a1.net>
> ---
> diff '--color=3Dauto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '=
*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gen=
too.orig/drivers/video/fbdev/via/genmodes.pl linux-7.3.0-gentoo.work/drive=
rs/video/fbdev/via/genmodes.pl
> --- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/genmodes.pl	1970-01-=
01 01:00:00.000000000 +0100
> +++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/genmodes.pl	2026-12-=
05 20:39:02.136294302 +0100
> @@ -0,0 +1,58 @@
> +#!/usr/bin/perl
> +use strict;
> +use warnings;
> +use open qw< :encoding(UTF-8) >;
> +
> +        open(my $in,  "<",  "input.txt")  or die "Can't open input.txt:=
 $!";
> +        open(my $mo, ">",  "modelines.txt") or die "Can't open modeline=
s.txt: $!";
> +        open(my $fb, ">",  "fbmodes.txt") or die "Can't open fbmodes.tx=
t: $!";
> +	$/=3Dundef;
> +	my $file =3D readline($in);
> +	$file =3D~ s{/\*.*?\*/} {}gs;
> +	$/=3D"\n";
> +	$\=3D"\n";
> +	open(my $sf, '<',\$file) or die "Could not open string for reading";
> +        while(<$sf>){
> +        	if(
> +        	my ($name, $refresh, $xres, $yres, $pixclock, $left_margin, $r=
ight_margin,
> +        	$upper_margin, $lower_margin, $hsync_len, $vsync_len, $sync, $=
vmode, $flags)=3D
> +        	($_ =3D~ /\{([^,]+),\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d=
+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)=
\s*,([^,]+),([^,]+),([^,]+)\}/))
> +        	{
> +
> +        		my $modeline =3D "# ${xres}x${yres} $refresh Hz\n";
> +        		my $dcf =3D 1/($pixclock * 1.0e-6);
> +        		my $hr =3D $xres;
> +        		my $sh1 =3D $hr + $right_margin;
> +        		my $sh2 =3D $sh1 + $hsync_len;
> +        		my $hfl =3D $sh2 + $left_margin;
> +        		my $vr =3D $yres;
> +        		my $sv1 =3D $vr + $lower_margin;
> +        		my $sv2 =3D $sv1 + $vsync_len;
> +        		my $vfl =3D $sv2 + $upper_margin;
> +        		my $mhs =3D sprintf '%.2f', $dcf;
> +        		my $hss =3D " -HSync";
> +        		my $vss =3D " -VSync";
> +        		my $dbs =3D "";
> +        		my $hrf =3D 1000.0*$dcf/$hfl;
> +        		my $hrfs =3D sprintf '%.2f', $hrf;
> +        		if( $sync =3D~ /FB_SYNC_VERT_HIGH_ACT/){ $vss =3D " +VSync";}
> +        		if( $sync =3D~ /FB_SYNC_HOR_HIGH_ACT/){ $hss =3D " +HSync";}
> +        		if( $vmode =3D~ /FB_VMODE_DOUBLE/){ $dbs =3D " DoubleScan";}
> +        		print $mo "${modeline}Modeline \"${xres}x${yres}-${refresh}\"=
 $mhs $hr $sh1 $sh2 $hfl $vr $sv1 $sv2 ${vfl}${dbs}${vss}${hss}";
> +        		print $fb "mode \"${xres}x${yres}-${refresh}\"";
> +        		print $fb "#D: ${mhs}MHz, H: ${hrfs}kHz, V:${refresh}Hz";
> +        		print $fb "geometry $xres $yres $xres $yres 32";
> +        		$hss =3D "";
> +        		$vss =3D "";
> +        		$dbs =3D "";
> +        		if( $sync =3D~ /FB_SYNC_VERT_HIGH_ACT/){ $vss =3D "vsync high=
 ";}
> +        		if( $sync =3D~ /FB_SYNC_HOR_HIGH_ACT/){ $hss =3D "hsync high =
";}
> +        		if( $vmode =3D~ /FB_VMODE_DOUBLE/){ $dbs =3D "double true ";}
> +        		print $fb "timings $pixclock $left_margin $right_margin $uppe=
r_margin $lower_margin $hsync_len $vsync_len ${hss}${vss}${dbs}endmode";
> +        	}
> +        }
> +
> +        close $in or die "$in: $!";
> +        close $mo or die "$mo: $!";
> +        close $fb or die "$fb: $!";
> +

