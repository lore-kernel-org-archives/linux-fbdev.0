Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530605;
	b=YQ5uKrYROVw4Axu8NhAekgeGHg4NRboqjlVpBJ9UN1sgrtV1lSnOF8M/AJDQoIKMvAlJ
	 ypd0BaoES63kPPVDZbhVdcTb13XbiMjySHpne5YK08cGXZCcdzx3I+pqncd0T3tjsJDji
	 IRCIkcpu5Oure0z05suTYK8tXoIlgDX0MvebHlp5Loj6i+6MV4bn2bpkMeoa5hrNoUsaQ
	 RTfXB1hT2IF8Fe2kRI2VETd5MNlvdzrNvu3C66b/5W6RHguSYyVBt0K17unOaJYqpXnP5
	 ujwOutbb2a/iM2puSu5ZufYliQ0pxeWMKz+A09kwsOT3tnqMgUV4ClSzzZJFybzSXyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530605;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=X+H82caFndMoySiA23JCaZzZKAL9kulh31HjFVxjz2k=;
	b=oa5L1qDP0oqwcl5tIjSqe/BHdOvv2TU7kZabuZmF4oytN3/eLkV2D7VWe0BZyLmwOGr9
	 6QlfNdhLpOYuZa6kM+3yqkVhpjquvY9jArHAUlr3HInYC54kpn/6c0QfjULVSXSrIV+Tm
	 E6/lYWAO1E0AL/hToPbpvJGN8LMJuKRLMCDDx04dF4o3rocHVGlNZRU/b9PClBfBmLMpV
	 uh7vCYNd5bH1Vv39gcuwi2lim+822R6MakFMyowq3SEl6HfcHSPE+hDPLt4Hs0zh/k+OX
	 0Wi1lVUBzFsuVjwQVIJapJU3p2yCnv23HnWoZGKYwCqqDVEYRbrKquhJj1LRvw1NizQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F68WZdvO;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26E1606A32D
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 18:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F26E1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F68WZdvO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1D0F9C072AB;
	Thu, 17 Dec 2026 18:03:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7297C60439;
	Thu, 17 Dec 2026 18:03:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id ABC73103C1285;
	Thu, 17 Dec 2026 19:03:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797530598; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=X+H82caFndMoySiA23JCaZzZKAL9kulh31HjFVxjz2k=;
	b=F68WZdvOJyG9ocjCizrXQJf8xuTGsR0PadMDAtq0YIt1zJlt9BIwVnGnC1UPo3DLdN+qvV
	Vc/+eCOxqf+FIplhqEPw9xp5liSMKWp0Ob97bIh+P6vn8kAZhgFLDVmcNnMLNyY1chtaWR
	Tbt8vySbBnx6gVtM5aQt/4kGLcsBb0rd0EmYUhvvfsi1vKBmUWhYkwIerKbkUp6Ek/sjbn
	MscY/qs8uiVSW6gEadp4YjCbzX3+BDI6KWenaQ3BCJPN86rvn5H+5M14OW3hkRS36rkfA/
	06ft2r3xb+WZFUUXDShxWUsaDyDxFxj65P+W7SxOejGQiqeBq7I7oOfM539v3w==
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 07/24] drm/connector: Drop redundant hdmi
 vendor/product fields
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Helge Deller <deller@gmx.de>, Sam Ravnborg <sam@ravnborg.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Diederik de Haas <diederik@cknow-tech.com>, 
 =?utf-8?q?Robin_R=C3=A4ber?= <robin.raebi@gmail.com>, 
 Igor Paunovic <royalnet026@gmail.com>
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-7-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-7-3e838d2231b2@collabora.com>
Date: Thu, 17 Dec 2026 19:02:41 +0100
Message-Id: <179753056174.816964.2849107304691767393.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 17 Dec 2026 15:08:40 +0200, Cristian Ciocaltea <cristian.ciocaltea@collabora.com> wrote:
> Now that all users migrated to the new drmm_connector_hdmi_init()
> signature, vendor and product are provided through struct
> drm_connector_hdmi_funcs, a reference to which is already stored in
> drm_connector_hdmi.
> 
> Drop the redundant fields from drm_connector_hdmi and point its users to
> hdmi.funcs->vendor and hdmi.funcs->product instead.
> 
> [...]

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

