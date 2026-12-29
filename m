Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563866;
	b=fMqnRerc9CYuT+q49nMHBFyjiNEw3wxB9+mOh5Ai3Cz9dZayUaveN9vb87uctn1/JEX6
	 kgozD5jOovlvmqzuIUOVBAtaQh8c3qD4092hamieDJUiQ3GSFmy9bgobdbgPSgSnZxz/I
	 AlHDpwctPmE6E7ZTzZCPukqCCtDmfMen/uKd7COLOin2kGpCReAHhmXYH9JdWke84Ul71
	 TLcbgDiZ5yG78KZjoQLIvWOU0My1flsYvVoQFtVnPSHrbQCmtBE2E0rqEiXzr4uVOUZF6
	 43N5TVCxYGEpB0KU/ewND1xY+Uy5RQKNNbxKCkROWiV2icoGy7U6PM7d/Fc3XlaXDpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563866;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=5CpS9YEJ1jKl3BdYjLGxKQ8qJIiMzWqLqZmfFXN7yBM=;
	b=RqZKRqzmTF2AdcL4BQHgRiVhpCv+gliZZ/hfagimyYzZFdBLfVPex6mVpMnX3vapUBgE
	 Sn8/fCdTxA9cSXdSzsaPIRYV0gPZ58VAEQu/7CTj38RISjUJu+Ps+LzE+ufDvh4HTWY37
	 zF6GkcEH3V2szm0YjMXZ42W1cMz0cEvj5+jHfZr4sTxM5h/br4Y+bclHZKFE/Sg0phA05
	 etVHGpJ+6BGeZKW8xkICgVnZdkYBPV9VgbJwMrGdVV6EL2ATyofIxZuy0wxS8hoxaiAHG
	 YtROgq82K/k1EclVQ8m4G0UKRfrppDFfwHsw3Kl4dIH0BfiZjEITNCHO13r3l6qlPpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b="Eh+Wl/Hj";
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C513A606A31F
	for <linux-fbdev@vger.kernel.org>; Tue, 29 Dec 2026 17:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C513A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Eh+Wl/Hj
DKIM2-Signature:  i=1; m=1; t=1798563863;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LWZiZGV2QHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:F+nBgvOaudE9Lv/xBbvnZ6GJe/mw
   fktyVPx1OCkfWQcTIjMCqxsBshq40e5SsbHmwpFS2dEdo9YDkttuTEaCKMQK+DP3jCAQF727Nc0
   A3VDU/6azbGDEHzapG66o30J5JK75tFBk6gOMjBHxU0rSKU53nRMhIMPN4uJZKosNcgKZ6bGSc/
   xd+ePikn8gbeO1qIrWJnJMLz8/0Iia7y2wM2/EvDo9AFj2NkW3IIBc6QvrVBw7jGOy9CHDhvWXe
   We673O4sZZxb3/182EDoAS0IXgvzS1s3KpxY3ilndNnZFUbM9pt0fPGeJhzapRf9kvJhJk0M1sJ
   ebxaZikeDls6Sg==;
Message-Instance:  m=1;
 h=sha256:
   YZOv6zxUvB4btNDALETZ3JUnlUN6RhoA2slBUa4V7W4=:
   BTUUXGTCLCwoqN01lMzDmZUgdlyO2ioo8dUbObuXTvQ=,
  sha512:
   N4gInK//6nbPafRWj/S48S8g1Oaaj8O7K06vgV0CVhXzD0TWOXXShJRnUtmB8h6YRO0rGUIBv3LZsW5GgQdJmw==:
   fsEUJp/pLAYf0A63dbbUPPWp+zrFABfpedJ/MssxNpZsaBVhA0puQ1etg+dWgXYOkdktwYQWEBIVK89PAyrL8g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798563863; x=1799168663; i=deller@gmx.de;
	bh=5CpS9YEJ1jKl3BdYjLGxKQ8qJIiMzWqLqZmfFXN7yBM=;
	h=X-UI-Sender-Class:From:To:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Eh+Wl/HjxC1/ivdPuTbaqCc+W6OWJ470n4fCgnhKo4TXAHXcQrihKNsDPjCTsSr+
	 OZWxDwYVuQLpQiA+SsxMf0Hvds/vn2cNxpeYDans20zieDuydnD95u15eZbVMYPlS
	 JDJar1C+i5A6/O0UT0+2M2I2+sfu/rOLYQXIV/RuiJA9OkkZ3IJWxSVTQ77YEDDRf
	 QHCJ5lebnoMmYxfo66lcl4A0Y3ClvVRrcwfumxd5NvVH9KM1OtuYMsFye6h71RU3L
	 99ZPaYgLQQ1rbf6h415SUaQHQuQXFtcWcSRljw+wDCOj2OKnrIENlpI5fDx2stAK6
	 /YQGNfdk2qNkg37N8w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mz9Ux-1yTybc1ow7-00zSGQ; Tue, 29
 Dec 2026 18:04:23 +0100
From: Helge Deller <deller@gmx.de>
To: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] fbcon: do not grow the text grid beyond the active video mode
Date: Tue, 29 Dec 2026 18:04:22 +0100
Message-ID: <179856380784.12975.1685731305678774630.b4-ty@gmx.de>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229-p-25-v1-1-9be547153b10@akamai.com>
References: <20261229-p-25-v1-1-9be547153b10@akamai.com>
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
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:AcjpvsyKDe1NUFaPtyL1t/auk3Yqs1lVbVFGwagh8YXo5RhQYkX
 bPOtqFw9DBVROR7ANSucTgHotXgKJzdB6UMPcNycwbUlMECJs2QMUULdaId3k1ja8IedJZL
 3rkoFHEjFAj52ox8/mzSsdj63ExpjXnnkwZvHL7AXzPG1nlG+7fkfp2bZ3Xm89TpOQJ924V
 3rTxloYBN7RVZCzH0ddxw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:y62yXaCOzlY=;Nkjz7NfgeP6S4qdqiG8JVJiuytr
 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


On Tue, 29 Dec 2026 14:49:23 +0200, Shahak Morag wrote:
> fbcon_resize() accepts a console size if some mode in info->modelist
> can hold it, but it only switches to that mode for a visible KD_TEXT
> console and ignores the return value of fb_set_var(). Otherwise the
> grid is resized while the active mode stays smaller.
>=20
> bit_putcs() clips to the screen, but the rotated renderers
> cw_putcs(), ud_putcs() and ccw_putcs() do not, so on a rotated
> console text is drawn past the end of the framebuffer memory.
>=20
> [...]

Applied, thanks!

[1/1] fbcon: do not grow the text grid beyond the active video mode
      commit: 325077081703da28adb6836c76462d760fcc6641

Best regards,
=2D-=20
Helge Deller <deller@gmx.de>
