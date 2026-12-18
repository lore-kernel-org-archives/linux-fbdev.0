Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591127;
	b=ugyYo20PTopX/Or7qtFE1+2E6bnwG1l3Zkab8F9rONmxCoc393A/g0MUnUAPor5zsb6o
	 ItSRDsQY8xHAWLC5B45Y+oDbIPYRutySNx7LiVT9dQ1uyhnxAu1dEdraO3S0AJrNVtmKW
	 DjQfYYfBaej3c7JV5XjSS7NyxM7wATLPLe+D3QiM4I141cyTBnqOjlg8ExK75bk8AWZmR
	 56elc+JweG4DxyxU/MsF1n+pnSXJhtCkysuS9iUktZiPrrSM9sflZizkIR+MbhicUmgPZ
	 rssCA1bvzdDZtBHFCh/v8BnJOLmlOhOl5u+Jgl45tljzzUBg/JEwpyAnx1mXh2qPyVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2M6HoHkTeVcJIWfMAzqJ94aeV/R3TSw3Z3JZl8kxSXI=;
	b=NzMMmVXcNp/bH8ekW484y3owFifAkC/2VHR+doi1ACpVxJ7jRE3NB6++PCobEN2/FJum
	 MrrszZfDu59AOwMr3Za4rI7Rgi+Fe4LdfcpK7RjRba/rj4HztNFTwnsKg09CIy+CCllqs
	 oDooo8CCS3NCrv3H7to3YfA6Zs6PpAXGZKrVzIR9l4H1Vo4pTxmKP3xXdr/++1Vlpmxw6
	 SrF6CSaOsuNm+8AjgvbEAjkGrSc6VewyUtCgGSnlCouD1Bn6WBsQ2/CGEAmXEiGOKuwsv
	 x6vqgIVz1yyJ8SIf3asq+0PgjoLg9P/xAnjp3u260y/XJb0vl+IG3uIgSuIpUD2eYKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDtGGhiN;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DB6606A688
	for <linux-fbdev@vger.kernel.org>; Fri, 18 Dec 2026 10:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5DB6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDtGGhiN
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so331176f8f.1
        for <linux-fbdev@vger.kernel.org>; Fri, 18 Dec 2026 02:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591125; x=1798195925; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2M6HoHkTeVcJIWfMAzqJ94aeV/R3TSw3Z3JZl8kxSXI=;
        b=aDtGGhiNb6m7YNwhLz7KvKXW8/HknGUNLudaY3LpysD+PQYU3axHiQUSaFVRfDBN81
         DVvEqqb+xknlQtxMowYUFsxmqGlCg7eBq5ubJYBqtAvL1LV/41YdaemVR46lfg3up9/p
         WM4bvLMAnafIgKU954NKkyujPjeWrfMBCq0G3wggCZqu5rCpCBuPcOOsgXbsxPtwFN0D
         su1vgf50APPN8CaggGZ9CxICN1UlhS7UfbCalNDUMekdOQV6He5DHQVNEJPz7MIYmwca
         rgunO+DG0WBXivrqOD/rhSC31nkewKTSsQ3skS/0UFD7bLas0j+BijHRUYuMcAmTQ3WP
         pT5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591125; x=1798195925;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2M6HoHkTeVcJIWfMAzqJ94aeV/R3TSw3Z3JZl8kxSXI=;
        b=zDZLMtncnHsKNxHFXDchtWHbXShzXZhP3SgeBnl9FTgjuwVV2AWmxQR/XnIH1cH0Me
         Oamqo+1PbzSvq1C7vdmBdfp7HmtsALDa5SbACp8nitXtjpnUxijkoXiGEbMaJnbogO0k
         GTBhmCfk/INgTg/JBchYoyjx7hmRjoi0qOIgqv5YRpTz3JJWuULO61+iZc+kgpKyhrBL
         rprXN0j409H/woviEy/38V3ifLLqehJYitZyIuSElhkrpmeh2Zxq1BPCA/wLrhWlPxsy
         97pxtdU2gLQKAE/OZ96dFRY8KFfjuANpZltok5drHd4UG84VIZXiSWqmFb58Y85PQIkX
         PZOw==
X-Forwarded-Encrypted: i=1; AL+hErF1BZ/1Bz2C7mxW5YpJIhlbh2xGLxvNhsEJx0c5ftXzo33FqZB4qjCs+M1SGnFiPtvYslHm3fJgjKooIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGSFoWkUwqmG/kWpToKJ4cWHZtxbuY0stl0pbVWyK6qLqkpub5r
	xde6uR1VtJQERBfS3w6b20lDDUXDr/sSuPPpLbmCD36rSX5px0kR0XHr
X-Gm-Gg: AZFdTZech4vxfQESJPm+Cez20881HxCXwQpWAf2whRA5pB3lrol8XzRdqciQasVfbGn
	+hW6vInWwuN9G/zxYTYCy8VCopCCXLiyC9Z9Nqlx7+1l5GeOjUuD6E2NjiLwi7mCvHqvb8xAUS1
	WCkUTKCN+pqPShj41UtP6J184MIc2vN1ZviYyf6/udeJGZmHjvNDTBzhNJT9Z6eyjwBzX/oMUEK
	PT3yzDumXLhopEPgvP59W4SGz6KEQLp/DP4tuY7Zac+pej512AQ4ylZYUlWVsBZSzUijYNDVD8c
	WeljKyq/nPJ/yhCO9uSmmnMtGn7Z2IsH9jPWO0lteCE58WoiWoMKA1iPvPCcc3VpUqWVyUX2Ekc
	w3h6ZCmJiImdSRWri9A+pfyPHYRizTc3QTDIWAF4KkgWuPM1NqGJGeFiGNHJXrmfB+9j5cczfE3
	BTNdbi7emYCLQ7V/E9BEhrAGxi7C3LfDCqxRDETtBZOqbYmP7+99me/gOOHIimcJf9kg4aHCNtJ
	B3wkIF/Od+OF8KpD2VctasGe2aeKFZ7E0pbKL2kXTfmjzN11+SutE/CQGEYXPW+YlmSnLEZGcy7
	ruavfQhpc6gaH65I8k5w9iVzZEJq403nYKjPGWS/zHsm5D4/IVdhR+zdVWShvZ1iPIWPqzmNnhR
	wxQ==
X-Received: by 2002:a05:6000:4a1a:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4eb83cae112mr13118230f8f.10.1797591125107;
        Fri, 18 Dec 2026 02:52:05 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:04 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Ard Biesheuvel <ardb@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Helge Deller <deller@gmx.de>,
	Peter Jones <pjones@redhat.com>
Cc: Francesco Valla <francesco@valla.it>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Sam Ravnborg <sam@ravnborg.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	dri-devel@lists.freedesktop.org,
	linux-efi@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-embedded@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 1/6] drm/clients: Kconfig: indent DRM_CLIENT_DEFAULT with tabs
Date: Fri, 18 Dec 2026 11:51:55 +0100
Message-Id: <20261218105200.1179158-2-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218105200.1179158-1-maximpedraza@gmail.com>
References: <20261218105200.1179158-1-maximpedraza@gmail.com>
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

The body of DRM_CLIENT_DEFAULT is indented with spaces, unlike every
other entry in the file. Use tabs, so that the next client added to the
list does not have to pick one or the other.

No functional change.

Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/gpu/drm/clients/Kconfig | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/clients/Kconfig b/drivers/gpu/drm/clients/Kconfig
index 6096c623d9d5..8d8bc37ec9f2 100644
--- a/drivers/gpu/drm/clients/Kconfig
+++ b/drivers/gpu/drm/clients/Kconfig
@@ -114,10 +114,10 @@ config DRM_CLIENT_DEFAULT_LOG
 endchoice
 
 config DRM_CLIENT_DEFAULT
-       string
-       depends on DRM_CLIENT
-       default "fbdev" if DRM_CLIENT_DEFAULT_FBDEV
-       default "log" if DRM_CLIENT_DEFAULT_LOG
-       default ""
+	string
+	depends on DRM_CLIENT
+	default "fbdev" if DRM_CLIENT_DEFAULT_FBDEV
+	default "log" if DRM_CLIENT_DEFAULT_LOG
+	default ""
 
 endmenu
-- 
2.39.5

