Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=208.79.240.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168859;
	b=dJ0qn7P9b6ws1p60GVIJzQDCk1VKq/iGq0sNv78FcldvFRfQ4fMRFkUCI02qU5hbffVq
	 fPCtqaRQwRDWiTXXL18HJyUqCwh1cCpuoT17g2Gi9bKQm1MEwS1kJCO1jNoASQFbut968
	 +9O+yDMPhJZxNjuIQ4IcWJb1Ei2lJ6yIWuhi49CcoQAwNcdcP8o98142Z/N1XUb/ZE4RC
	 kW2PgjFKLzHdLD0/DqGYDC0lpZzy8O7WZh/mtMCfj7xNfv5bqOmlQxbAO5TSA+nZ/Zk8y
	 y58Bo6BddWfs8Asb9sui54uYm1lBeJqzGvnbMAn6ZOVvfRIkIsCqjBY6YSSV06m1ygw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168859;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rollernet-Abuse:X-Rollernet-Submit;
	bh=2t99VqP2Geo6TkO72WpVKAoi3bWTcvtxWAu1sDzSPfw=;
	b=Z5UGFX8Ismx45/8LvmRcgtMBPZofdtscD6+yQIVpnFbzIMMIEcPTWxR/XDd1DjD4uVTh
	 iQ2ztJYXuTa1nu2JrWcC7IDVNf3zyR3P9udTmlSc4Eip/Pe8OrNNJvCL7dmYrmf/3MyZU
	 vSqlyXnGQlPGMasW7xxHqXRXSOg22LEQnt5rIZLREq06XONpofDBsqYEL+qf9X2/j/Kt5
	 B8DimYHQEUzXfX8nC97yuW87vf6OZWrhNH8JXi6cjAlnBPXuVW92Kj1f4pj7JFwEHei4G
	 2FPv4mfzX0eOQai0016aA4cD8Ucnr0XNo09zMW77kvNetReMn30ZfCDZVH6MhYMgDmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=integralblue.com;
	spf=pass smtp.mailfrom=integralblue.com;
	dkim=pass header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b="lGea8V/2";
	arc=none smtp.remote-ip=208.79.240.5
Received: from smtpauth.rollernet.us (smtpauth.rollernet.us [208.79.240.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC65606A31A;
	Fri, 25 Dec 2026 03:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EC65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=integralblue.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=integralblue.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b=lGea8V/2
Received: from smtpauth.rollernet.us (localhost [127.0.0.1])
	by smtpauth.rollernet.us (Postfix) with ESMTP id A1FF52800C2E;
	Thu, 24 Dec 2026 19:20:39 -0800 (PST)
Received: from irrational.integralblue.com (pool-173-76-3-207.bstnma.fios.verizon.net [173.76.3.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by smtpauth.rollernet.us (Postfix) with ESMTPSA;
	Thu, 24 Dec 2026 19:20:39 -0800 (PST)
Received: by irrational.integralblue.com (Postfix, from userid 1000)
	id CA21467160D; Thu, 24 Dec 2026 22:20:03 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=integralblue.com;
	s=s202612; t=1798168803;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2t99VqP2Geo6TkO72WpVKAoi3bWTcvtxWAu1sDzSPfw=;
	b=lGea8V/2CYxdDCT5rKH3ywmK3RC21uSibEYQRS770Tdr8YMn8m4XzF0Y8NZJEMW8JmPmAl
	SL8c2zJAD7ey89LA7/HhtdcwxALQAwMLQcmNvqsxJ4++zIwUPlKGIkvBQfN/4Iccb3vmLj
	uCpHqgflDcF3aWEwsh9mlG+e1/LGXOPr2Nb+rB6AFiUMQbu/QoMbM5q0OXFitr7r2U+/y0
	H/g4xVxY6yyAjnxfr3W+QwDcsibLS2gqJSQCxhG0SkpI3KexXX2YESLF5c+i3DEZiavgLA
	MToWGneVav+FmpMORng5DM/MMVGn/SH6ANpJZjUTTUUvry8r7PFK0mPMhlAVNB+fqwt4eQ
	v6SdaM03rrCcX4DpWLuWwh4RbXuLQ2GovGPMNiUEDnDylt1voyCZtVXNtZ7CFKMkKraVcc
	E+T8R/0Y0/dBM1MWy7UhdESgoZCmO0tJ+cyOYaA/SoJswFsjIc+K9rl3DBkRYj3nDweMSL
	NIXaXmOS3w8r4gxsyr4s9+qA+2wVb8tptVvx+MFFSuWSOgPOblO9UjXVBWBgoDlczbDuRk
	09AwipmuD9kAKKxULvwe+rxOk9RXPkzHDE0RMrvclrasfSTiinlNdwxrPH9OY+wRTAJdV0
	qd7/pESeXv2WC2mX9+xe3N5Fg/5ziB31NLpmH2aoRP+eAovAXlsno=
From: Craig Andrews <candrews@integralblue.com>
To: Anush Veeranala <j@gnu.org>
Cc: Craig Andrews <candrews@integralblue.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Helge Deller <deller@gmx.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Scott Wells <gscottwells@protonmail.com>,
	John Mehawej <john.mehawej@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/3] drm/fb-helper: Keep blanked outputs off across restores and pans
Date: Thu, 24 Dec 2026 22:20:03 -0500
Message-ID: <20261225032003.117431-1-candrews@integralblue.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <cover.1798137943.git.j@gnu.org>
References: <cover.1798137943.git.j@gnu.org>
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
X-Rollernet-Abuse: mailto:abuse@rollernet.us https://www.rollernet.us/policy
X-Rollernet-Submit: Submit ID 1e1576.6b2de107.900ab.0

On Fri, 25 Dec 2026 00:50:41 +0530, Anush Veeranala wrote:
> Not tested: legacy DRM drivers, other fbdev drivers, and
> real hardware.

Thanks for the series. I tested it on real hardware and it fixes the
problem I reported.

Hardware: Radeon RX 580 (Polaris 10, DCE 11.2) with amdgpu, two monitors
(DisplayPort 1920x1080 and HDMI 1920x1200), text console only.

Kernel: 7.4.0 (Gentoo) with all three patches backported. The only
change needed was context in patch 1: 7.4 calls
fbcon_del_cursor_work_sync() in fbcon_release().

I read the connectors' DPMS state and the CRTCs' active from debugfs,
with drm.debug=0x17 and no other DRM clients open:

- Console blanked, then renderD128 opened and closed (the case I
  reported): the lastclose restore runs, both CRTCs stay inactive and
  the monitors stay off.
- Console blanked, then chvt to another VT and back: the monitors stay
  off. The log shows the check-only commits from patch 3, and no
  dc_commit_streams.
- Unblank through /sys/class/graphics/fb0/blank: both monitors turn on.
- Console unblanked, then renderD128 opened and closed: the restore
  runs and the monitors stay on.

The normal consoleblank=300 timeout also turns both monitors off. GPU
power then drops from about 28 W to 7.6 W.

For the series, as backported to 7.4.0:

Tested-by: Craig Andrews <candrews@integralblue.com>

Please disregard the patch I sent with my report; this series replaces
it. Mine read fb_info->blank, which stays FB_BLANK_POWERDOWN from
register_framebuffer() until the first blank or unblank, so from reading
the code, a restore before then could turn off an unblanked console.

Thanks,
Craig
