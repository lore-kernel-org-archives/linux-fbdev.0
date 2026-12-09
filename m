Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856575;
	b=5IaTOTuH+RgePXw3c/R8l5tgaqvZTH422+et+x1ZogvKEF036JNHAGuBOMxfV0xCTX1N
	 3hAUyMX3D3VOBrYNoCjvxn2CJM2yI/Fvdt3EPlKFpFrwtsY1zDjEYAjnacF93JWLgzftu
	 RFtt+IrfG5/0As36ChPX4xrzoL0PoSMHWazELdR4+37aFD5wMS3beRtCouHG377d9S9KF
	 EtppVHVqrJMpsGZRCH3kVgu0Sp4VjIwqaHCfscyAoGbzawtzyBuCvmKIZe0Xbh0htqLgW
	 TiaiQL/Pppcxtblnb5tgAgj2PaOzg3hzTt7kqHtE9cqowpY8tDn6JG14bpILnu5rrgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856575;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Level;
	bh=wzXZlmqPb5HY12yepY7A/MFOk25qkaXU0anhNp5qGLs=;
	b=kNSbncmXlUZ9o0dncGIQQRjvJVB23cWyEwL/PacGPTe3/yBCSO87kmHZHuanEVoUIEQE
	 0V3Cx4pVTTVu3mZkLepfTfsSuNPpyyDZn0J/C3I8ZpppAbwWwdQxtwn006AysRfaJmycx
	 pDCzsXNH5EsU8gT1XZe715QlUfVDLb4rJ4G6dL7eUmP5UxGT1UOzJT0UCDQZpSRXCDlP8
	 oIi89drzOeVuqDQv04QlCujpa044gpKEwsB0OyS0AQBdB6gzBpa24BnfwiukIKZmlgy2H
	 bLT3KvVlz+jErW+gMhkWUgMU6Dw9k6f9iUjCBJ9pXUsDd8DWRsG6t7+f6ypVdS09K/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=dgDRXhnF;
	arc=none smtp.remote-ip=80.75.33.6
Received: from smtpout06.a1.net (smtpout06.a1.net [80.75.33.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 491FE606A31A;
	Wed,  9 Dec 2026 22:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 491FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=dgDRXhnF
Received: from [192.168.0.2] (unknown [100.81.136.164])
	by smtpout06.a1.net (Postfix) with ESMTPA id 4jl9y16CZBzGrqnn;
	Wed,  9 Dec 2026 23:49:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796856570;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wzXZlmqPb5HY12yepY7A/MFOk25qkaXU0anhNp5qGLs=;
	b=dgDRXhnFwdAxEXVF8YZkupiVDCKDAJzEcm6vGZoYzj7tfTUyzxnGb08AtFxfus5HDW/gg/
	E5n+LdNniF8vUprlinXdb/CfnWPwN/SCVKS89EnIZj/kI7navEdrZOwGiwQFlct5vj6kTp
	CV1Qn/67numoESu8t8cTQVu/EwGKofjmHaGciZqJiVR+Jk3MHNK5ZLgk2gMUveG9XasTLW
	A8nHLuzwhYBqgbDXIGedk3iqxFb6T45BlXVdAEvVdXePxdsbrh9qFRNxPdGDp+t4CLiP2R
	OOzFTOmYoRxtb1dxzeNBQZehjPyi1yBpuJU/9pCC/yJv2DEnJ+O8JXc8HRsBK+rpyEqu1P
	46FDOvPFX30d+s7W9DJXC5ppUaIzB1zhdj0fq2+Kl779Hh4EO1/k7/wGu6FaA+93TMcNZR
	1B6G2K6Ezj0tycXRIzFOpFSF9WXQ+283Nl0uQUi+/G61Bnryd+jyiZlWiSqIjoF8Npu9dY
	UTzcySrGkMI0b/6CTFBzvUnU8r9ZiOF0vYBZw1hN8OR2/Sol/n48wPIxvPr27jBpjmRY77
	vsynEhxReXi88snIozSy4qfKpk5gseBSwhPbF7v6P/EO0tjAFuZuhJ/wBa1sTqtKZNA9F3
	n3oiP73A/ZG/527alpr/78JGgmPnFSusKXE7jKHY4VkilJPMPLnO0=
Message-ID: <26856dc4-9d13-462d-bafd-49ba13f60278@a1.net>
Date: Wed, 9 Dec 2026 23:49:10 +0100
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
Subject: Re: [PATCH RESEND 03/08] viafb: fix a off by one
To: Helge Deller <deller@gmx.de>, FlorianSchandinat@gmx.de,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org
References: <0c62f3ac-8ee8-4f48-9383-1bf055fb9298@a1.net>
 <46f37b5e-1b14-484a-84b2-2dfdd47286c8@gmx.de>
Content-Language: en-US
From: Johann Klammer <klammerj@a1.net>
In-Reply-To: <46f37b5e-1b14-484a-84b2-2dfdd47286c8@gmx.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Level:

On 12/9/26 17:55, Helge Deller wrote:
> On 12/9/26 06:18, Johann Klammer wrote:
> I've applied this patch.
> Please rework the others.
> 
> Thanks!
> Helge
In what way? The LLM said it had fixed all punctuation issues, and then I unpacked another orig tree and checked if they'd apply cleanly which they didn't and I regenerated them and the LLM said I should remove the diff lines and I did that, too.

