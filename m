Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512930;
	b=MKFkcrNCddoRQRS577u7oXIoP6mvzi32VfmqFpA0CNJJE/FEqhU3HBkbiEbJnimeGDXI
	 FD3coJ+SvM1ds3Rzz3Qkt4Ri3+bPlOBf/Om6KfEUWfW2POvYFDJN+O44T2lhHHy+73FEd
	 FS+JkBhq1s6WKGLLk8rgLRym+JRqfMlpyTNAt1cVCGXnX/M4AOwX65aEA68AI2alq7ME3
	 mokWOudnu5xszPKMiKoZHO6gERk84tEY7/ahW9EYWW6HyizV5iwD2yZu8QMVqW0ZYqNms
	 Vqfl9mxJ9bGiw5P/ycE3AVeXrfo/EYz/9D3esaKmNbsDx5OM8bmcBMXReRvtIyqjQ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512930;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=585AuRpL3DUKOEHTJWElNdQAlTh9IOWdPqMVhdor9TY=;
	b=FryCbabE/1d8yVawUdHEQVDTDnaKQu/cOHLMXjHVnPqnn+l83CyJJZHRbUpLsTundMQL
	 DbZwImhfesK7tylQsGVfiyAzH7a78hhEjUa8Jco4Gadj/zW1Hklg60BWgm6azco7d5aMY
	 OudqKjK/GdMghIqMTzp5PzQAQdVNJ6aKbrhKj+OgVWC+Upq5gPeSyotMx5IhgmIciAr+E
	 wuxbGhmR1YFUm5pPjGJwNSw7K5caKcyMU9ukNQ3JOZMugk99hqyL/w8nh63L+0/WkgFZS
	 f1+aSNNS1cgKz2kkNr+3cDrzfS/lSl2Gp+QnmcvCVwgpxem7Y8lLguyk6caEFrafA9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jn6DHeuB;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A89BF606A69E;
	Thu, 17 Dec 2026 13:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A89BF606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jn6DHeuB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797512928;
	bh=3T+vVtvA819ebGafzmU3uR3BNZQUqLU3pfKcb/uIXTY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=jn6DHeuBZV3CxzJH6WR8ZiddRYnRpvfYARkBrm7fJmycvlpOvzTlfl+Huosv7YiqI
	 CYpfbZFCad3tziKCxzbalx3nm3SgOq+I7PVE8k5EXNBi+HwAPmT+obE7b4SiTXTaBj
	 egqZ0qNoMlChH9Pde8lGgbHC4tV6rpajq5RMHpVtuCQqvLXcMFN4AKdvsm7MICCm4O
	 wWHff2A6Pd4K2anfAMkMORbEKNKk1M5Gysh6D4jlAakG4wRBMwVlQoJzZpKiqUJbNe
	 52+ILVRyacIOG8rEwhMVljZ0PMopxesVivvC0QhzF2MreNJiBw8tGu0zJChv/5KzBH
	 K+mH4aHHhdViA==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E9D5217E1072;
	Thu, 17 Dec 2026 14:08:47 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 17 Dec 2026 15:08:41 +0200
Subject: [PATCH v3 08/24] drm/connector: Drop redundant hdmi
 supported_formats field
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-drm-conn-hdmi-cleanup-v3-8-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
To: Helge Deller <deller@gmx.de>, Sam Ravnborg <sam@ravnborg.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Diederik de Haas <diederik@cknow-tech.com>, 
 =?utf-8?q?Robin_R=C3=A4ber?= <robin.raebi@gmail.com>, 
 Igor Paunovic <royalnet026@gmail.com>
X-Mailer: b4 0.15.2

Now that all users migrated to the new drmm_connector_hdmi_init()
signature, supported_formats is provided through struct
drm_connector_hdmi_funcs, a reference to which is already stored in
drm_connector_hdmi.

Drop the redundant field from drm_connector_hdmi and point its users to
hdmi.funcs->supported_formats instead.

Tested-by: Diederik de Haas <diederik@cknow-tech.com>  # NanoPC-T6 LTS, Rock 5B
Reviewed-by: Maxime Ripard <mripard@kernel.org>
Tested-by: Robin Räber <robin.raebi@gmail.com>
Tested-by: Igor Paunovic <royalnet026@gmail.com> # RK3588 Orange Pi 5 Plus, dual HDMI
Acked-by: Maxime Ripard <mripard@kernel.org>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/display/drm_hdmi_state_helper.c | 2 +-
 drivers/gpu/drm/drm_connector.c                 | 3 ---
 include/drm/drm_connector.h                     | 6 ------
 3 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
index b553ca0c5a71..48331fbf6392 100644
--- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
+++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
@@ -427,7 +427,7 @@ sink_supports_format_bpc(const struct drm_connector *connector,
 		return false;
 	}
 
-	if (!(connector->hdmi.supported_formats & BIT(format))) {
+	if (!(connector->hdmi.funcs->supported_formats & BIT(format))) {
 		drm_dbg_kms(dev, "%s format unsupported by the connector.\n",
 			    drm_hdmi_connector_get_output_format_name(format));
 		return false;
diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
index 898b619aa699..0cb38d4427e2 100644
--- a/drivers/gpu/drm/drm_connector.c
+++ b/drivers/gpu/drm/drm_connector.c
@@ -617,9 +617,6 @@ int drmm_connector_hdmi_init(struct drm_device *dev,
 	if (ret)
 		return ret;
 
-	/* TODO: remove after conversion to new drmm_connector_hdmi_init() */
-	connector->hdmi.supported_formats = hdmi_funcs->supported_formats;
-
 	/*
 	 * The supported HDMI version can be used to determinate the maximum
 	 * TMDS character rate allowed by the specification. Some controllers,
diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
index 70c73e9759e2..cbda7474b1f8 100644
--- a/include/drm/drm_connector.h
+++ b/include/drm/drm_connector.h
@@ -2180,12 +2180,6 @@ struct drm_connector_hdmi_audio {
  * struct drm_connector_hdmi - DRM Connector HDMI-related structure
  */
 struct drm_connector_hdmi {
-	/**
-	 * @supported_formats: Bitmask of @drm_output_color_format
-	 * supported by the controller.
-	 */
-	unsigned long supported_formats;
-
 	/**
 	 * @max_tmds_char_rate: Maximum TMDS character rate, in Hz,
 	 * supported by the controller.

-- 
2.56.0

