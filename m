Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798282789;
	b=mKwxXHOfwm1Qc/L+dCwRC4sJXGj+daY1bXMA8T1rai2RtjfReZG5VpnnBQ14RAXu+muK
	 gg52o9r/dvFIJeFkDa0IpqutqtMZGGFarmXHn7nU3GOLjKelqDFW9l4wSznl+FtTLpWTH
	 eA72FMzyvQ8oxHgM6QG1LBAmej84JHqgcKekx2DPVng1w+a6skB+EB4qgwlDgfww2azPJ
	 YctTcryGkFIls/bj2VF/0LP7jm06C58o9HO9h7NHkGusBbDHulPcwz2hexSFwBDwJ0thG
	 sNIvJ7QGQyssYHF95cSAmkv1B/Xhod82Kh8wBIsxxau9mKLMpSqMDSi7MRj6OyVLZZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798282789;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 Date:Message-ID:References:User-Agent:MIME-Version:Content-Type;
	bh=1y0Ipdm0demNUkafoP+ox0/zmq4Lq5Zcm9hQMgqN9hA=;
	b=3+UCcLPhT6ewpUbJspQKQKk/ZSbsFld3/eBGn79E9YucBlXbm+AZKHGaljxjM5YrEtqw
	 wowGXiQ/PP4LIbtbEayk+qnVNfAqbQzKx2bOCQy77xhsdYF99hrxEnqEAWOAlRL4aBnHP
	 tUmexO7srzMSem9USQ1kNGuvHJJwDtJQ7wsYAvjkDYTuZZQ0ECXdiyalM3r8fA+CFw/pl
	 R/UdIEig+N7lGmQNYgvozrgIQ9vH43GoUQ5HU65CU+urhNXJ4mvRqEmux/f9zez3plBL9
	 BadOB8sgmtbmtva2tpSBV77g3ZMvRPo1VF2OqpN5fziDXp1T335luI39YsBd2Pjfdjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=ld5QjEp4;
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B792606A31A;
	Sat, 26 Dec 2026 10:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B792606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=ld5QjEp4
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xhPV1-0007Tt-ST; Sat, 26 Dec 2026 05:59:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
	From; bh=1y0Ipdm0demNUkafoP+ox0/zmq4Lq5Zcm9hQMgqN9hA=; b=ld5QjEp4fVfDvaRPl1bF
	ocGDqaz3BJyYKOzaq5LqecdBviZNqbld3Zz6frbR7jq64ZUBkBVQhKdQ83Mk8ulVbPZsSaLCu44ri
	DVsgRtfdCVtc3Ki0b4B8by/90DtSD6R3/3gZSBhcMq7NPUWqJ0HSTUCPSTiV93c7DuGCDM9IZUZCG
	I5z4+3WvtxWGJjHjSPlfwNwVDsO/qiIJzH4JXxcALB/52wx968WJ6P3+9u2MPMHjjDxH4W4E/wqTH
	4SNH2qDB1qIrXqUW9gQmsKMWmO4Ix1idaU3DAWjEHI5cU6/41dJu61wc41NSkb+ykKvb4MtaO8GRl
	XMT9tSxu71JE+g==;
From: Anush V <j@gnu.org>
To: Craig Andrews <candrews@integralblue.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,  Maxime Ripard
 <mripard@kernel.org>,  Thomas Zimmermann <tzimmermann@suse.de>,  Helge
 Deller <deller@gmx.de>,  David Airlie <airlied@gmail.com>,  Simona Vetter
 <simona@ffwll.ch>,  Rob Clark <robin.clark@oss.qualcomm.com>,  Scott Wells
 <gscottwells@protonmail.com>,  John Mehawej <john.mehawej@gmail.com>,
  dri-devel@lists.freedesktop.org,  linux-fbdev@vger.kernel.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/3] drm/fb-helper: Keep blanked outputs off across
 restores and pans
In-Reply-To: <20261225032003.117431-1-candrews@integralblue.com>
Date: Sat, 26 Dec 2026 16:21:57 +0530
Message-ID: <87sdzkz54i.fsf@gnu.org>
References: <cover.1798137943.git.j@gnu.org>
	<20261225032003.117431-1-candrews@integralblue.com>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

> From: Craig Andrews <candrews@integralblue.com>
> Date: Thu, 24 Dec 2026 22:20:03 -0500
>
> For the series, as backported to 7.4.0:

Thanks for testing all three patches on the RX 580 and checking both
monitors across the VT switch as well as the last close. I've added
your Tested-by to all three patches in the v7 draft and noted the
7.4.0 backport in the cover letter.

Anush Veeranala
