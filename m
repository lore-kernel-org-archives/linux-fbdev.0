Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513154;
	b=ux+PUxgW+5NZoGxLQyEoSEVfOTRxQ/SPp5LOM12+pWO0Xw4rw6YPziMreQ25DdNdRzsW
	 KdextJTVZdC6k4Up2wpQrTj/lqjmznJF0wQVUKX+vSarU9nU2BepcYs313u+SqhXhAuMX
	 1WLxUb9h3x/CdHb4GkZ7kqdN1whHAKxdr4A5fDIRBEjneR8UC5udLaGr0x2rhVNxql8gy
	 yASbbuipm3mMVzS6flN6+86BKQJ+OV+WBfyMfzyKhPrSd3JlUMKmUrowBHY1/7V6iC/3g
	 xW/JiQ5nzdeWMF7mzXFn4kM/SHHdVrb2nBMrfVI9vunTIV5AupI02Hz7L4JTaTUeLkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dGhHAuJS1Z+RXZT4HiLO22KjddW4bk1nbhpivEM1sZU=;
	b=1jsjUCmUhw1fDJ/Qlq4C5BO1lGAQ4r+ZyBi1tE7iZWnL1QdVBralcJ/j2FPCSClGyAqZ
	 H/0o/Uah/QZPa0//4p5JamaX4UO6watNXuELq+GfmPup6z/+DtYBVYXeDFhoIceiED3oY
	 pfVghW566QvZktj+BWBeNXgWlEwh906tqPqtvZGRRYTCwk1FPPg6COU3fxj0AoJlE1isI
	 qY6LhJMjsRl2jQEVE6SlpAZYfOV2V3LepjTix0qJJHi7QQ71FxGlwG51VCVat83BXO3mC
	 GLmmDWctnzJqZwiPYFN2xiYiFnKXdWnndBvZbwhtJm0Oc/FnqvKkvfzHuQQ1rcBrTZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q9hEkYDY;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F25606A332
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 13:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F25606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q9hEkYDY
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f045b921caso4210335ad.3
        for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 05:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513154; x=1798117954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dGhHAuJS1Z+RXZT4HiLO22KjddW4bk1nbhpivEM1sZU=;
        b=Q9hEkYDYUtzKf8JXJpW4rKGxZI1RzU3axr78maS/CpD64RDa3+cZ+T6fPg2IInRCl5
         g0vMI46AHL43JtDmbc+8xe9hTvlOYGaSDQzzCI2qp+ElwaG30rX9blv2dUYY0oGUcsWV
         2Z6DzX2VSSFEMuSl3I/QfJWnp//JeiTHwwLe5Be5bdrJp/vGTzQe2d8XscLIbZFy2nPf
         f5gXn+iX2GGdX5XHcBHDeuqJdlnXB9LnyYyDfjHoK1ZpQXy/4WLcZh9CN/fEVR5TSrXf
         eJuulpEh8L1rQet7Rwc3KbuoNLlXnlzctO1VjPfPXjocN31CSFlJAsa7Dba8oek3KE9N
         CReA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513154; x=1798117954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dGhHAuJS1Z+RXZT4HiLO22KjddW4bk1nbhpivEM1sZU=;
        b=gnrsogwjGwEqgDhhtN+E0ckOpwR+YLn252WVYit/pyFYcA/idqJoylMcJPHJBAXLoI
         eBpR05x8HrBJ2GzIVNIwl/mGpcGWOw3Eof6n0p7Ddp/iKOfhnS/IboSNdI71c/x/RrR3
         zSAdB6/iHiDXm6PoCiM9oX2nVmMrBsyElhVFrkWDWZz9qpwptFi9NjB1ZKib3EGPtCbd
         k6kcVkFzhqwsLouT4BxFPMAPRmHTmQ1qNHMge7J8IsuC8y806yK8BtXwGjzGNxYEAHGx
         4Ek7rNjTT9t9elIn0gHO1rgQCNlG+XeyQlgZ9r155VRjLdzsI+yBkeg9UP6l4fNF6SZX
         BoLA==
X-Forwarded-Encrypted: i=1; AL+hErHlxwXRYDng0V/ll4bputhJQ4ZGy2wAKFl1CYAOIuS7UfIgegieRWHy63xNMxDTQkVNC6U8QQZ+y9IhuQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJUGNfaPIRQnWD7aL6GuI+15gybxoGnvDYl8tVGJhdji+HQ3Jn
	0tMVFH/gJV8AVSne9RnCLBnUFlpXtnHgdXAYFX6XIypHY/Ud/MaENKI7q2hZFQ==
X-Gm-Gg: AZFdTZfvY0LAIen0zQYyi8YHJl+39L9Ly/gUIguLjn/YmZErVmsYKKge0k7lRXYr66T
	Lo7pKtoWx/MaPp5SauILk3nBRhbJoLyO0NfYBrAvh01sU/8DqfW5MhlpQ3NF1nsOhCUwd5BmbQd
	FLiZJyo81zTn4aMKMBqaI2XQuVZrfmFnBkKS+AOoXLpAPT5+7+mYOyuBRgHwVP/R3aKWdLhtduL
	QgH32IZ+KscLeV2ObRE9Guxo3NoQ2QjacVplfyIEfXlakfB7NH1mfPrSps1pLt7QBTml/4zjYBp
	1ExNdw27LaBrETCk7cShQUJwi7FIrzBT6EOuBSdP6uKI6axNRugXKGMwbwRU7zTS7cV3iq3vSMi
	iWDBf2PBJVfpE3hoT6vAdkEHAALArcrT+w+5g2jUNq0V0FlWajwBoHPoXhgmRhY9xRz2jvJ7PHA
	gmVtRtJRv0Gvw2dJyRzuJhmRnjZGMrhS6LZuNLKtDn1FF7fa5ewfb1iamqJh2Nh4rSBhM0QV5Mk
	FpkaHDF8gOkhxEqNYZFXJk+Ov2AaUMAQ60HHgng7RaqCldIwOyZEvaZkfv5vvG4g1PhICslaugb
	vi4t5nayojmCcxS3Lqsp6yA0rdnQyPz6v1t6pUax5bzW+FMnlrWcFEmbPLSdamOoFCiizCGjBw=
	=
X-Received: by 2002:a17:903:19ce:b0:2f5:2d2f:dc06 with SMTP id d9443c01a7336-2f54905eea1mr18073665ad.42.1797513153581;
        Thu, 17 Dec 2026 05:12:33 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.223.141])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54a95032asm16517225ad.54.2026.12.17.05.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:12:33 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: gregkh@linuxfoundation.org
Cc: sudipm.mukherjee@gmail.com,
	teddy.wang@siliconmotion.com,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: sm750fb: set color offsets on the requested var in check_var
Date: Thu, 17 Dec 2026 13:12:27 +0000
Message-ID: <20261217131227.45764-1-prpatra1782@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217131119.45654-1-prpatra1782@gmail.com>
References: <20261217131119.45654-1-prpatra1782@gmail.com>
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

Sorry, this patch was sent twice by mistake. Both copies are identical;
please ignore this one. The original is:
https://lore.kernel.org/linux-staging/20261217123033.45259-1-prpatra1782@gmail.com/

Thanks,
Prapti
