Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.205.8.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937287;
	b=3ynG4fCF8jM+NrxTMT65KOlYD3nTsauNs7dSV3NZmtQw/+1kxEQxoCpcQq4uR4vQ3nz4
	 8c4EB/pF8gKxMgjvhbb7JBmhNUxyxT/c3vQnbsbRdJY0kkqcRTRd+i0YOdkOKdIeBDWvr
	 E07JtYc70iV+lNntwZEe6ULaD1n2InyLzr5d2kCdMkhg0/MtPqJEONhbpkYqqouh1VMht
	 cBoIjCvUFibzgAq4fYdPmLI6/Wt4xFA7vRfKm1ZSf6JYd8gh0+1kJFPGlbEMndOAfbZ0J
	 Fc2fMy4zBTdwzEUiD76/wnK3ziZYNk6SQPDxHvVavAka3nyfwNNxGUzYU75UYA7tiHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937287;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=xuUhw/oegsNWUlM2Dut8hiyNqdgQ17KolgJnDs89TV4=;
	b=nsj7iAjErWlrrMuyIg8CVfusNEzT4KpyLQU653SKmgSK5689D4URJv/tl1b0y6Y2Z3PL
	 k+UGdTDOf/JgJMsDk8PuzteaCYFpTaY6NE5ID93iVyJi10AglB6AV/tcOokF75W+9nGLV
	 6a2wSuzeJsxDntamfoJY9RUmzPGgheMqOffxdhkgXTJgIHUk2os1pbYcbLJnbMO1mQF02
	 8YJcuB9vhTgy3FrHXQ4WwBk6c3RICCK4RH9LE94tkr0KoPwBBZqc5KC6aqxmoVGI7xTDL
	 x9LhSCkRcPEPXkjGqojU5EWFZ9vo4jQIckl5Vs3Ssb4NeQroZ/SuwoWiwkSgJLiGELQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dujemihanovic.xyz;
	spf=pass smtp.mailfrom=dujemihanovic.xyz;
	dkim=pass header.d=dujemihanovic.xyz header.i=@dujemihanovic.xyz header.a=rsa-sha256 header.s=default header.b=o3yY8CEB;
	arc=none smtp.remote-ip=37.205.8.231
Received: from vinatta.cz (vinatta.cz [37.205.8.231])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C34606A31D
	for <linux-fbdev@vger.kernel.org>; Thu, 10 Dec 2026 21:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63C34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dujemihanovic.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dujemihanovic.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dujemihanovic.xyz header.i=@dujemihanovic.xyz header.a=rsa-sha256 header.s=default header.b=o3yY8CEB
DKIM-Signature: a=rsa-sha256; bh=xuUhw/oegsNWUlM2Dut8hiyNqdgQ17KolgJnDs89TV4=;
 c=relaxed/relaxed; d=dujemihanovic.xyz;
 h=Subject:Subject:To:To:Cc:Cc:From:From:Date:Date:MIME-Version:MIME-Version:Content-Type:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Reply-To:In-Reply-To:In-Reply-To:Message-Id:Message-Id:References:References:Autocrypt:Openpgp;
 i=@dujemihanovic.xyz; s=default; t=1796937259; v=1; x=1797369259;
 b=o3yY8CEBfJyLtlyLlARyoBla+8Kw3Fn3gaqh5M5KIi1C4reePAD+OWEUSg/ulkBN0bzmbVc9
 Q8YXrKNjZc1i5UabxpwKNoBUxUcL5a32l5NwLQg2YEHVw1rEC79O/h/mgomKxvcaoPHsKqsaNzN
 JQAnQccXugCA4xyXCJGgmx6tH18GHAMiFsfo2vIJcDCmaM9Yfb3qa/xU8EFCIZEK1GrJ5hujbgj
 WshZW7cGf3opXXmzlxxznecKI1DAXIIDa8rZ98LzkYg/hEuDP7J3x2yWcJvQZktpKQjgm8YeU3a
 Xl/uPYwwpRIPwXD9hdgTwvAfjwxHQ7hhPsC+9UucEzz3A==
Received: by vinatta.cz (envelope-sender <duje@dujemihanovic.xyz>) with
 ESMTPS id f84db745; Thu, 10 Dec 2026 22:14:19 +0100
Message-ID: <a46bae3f-4b03-4940-9e4b-e637804c399c@dujemihanovic.xyz>
Date: Thu, 10 Dec 2026 22:13:57 +0100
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
Subject: Re: [PATCH 2/3] backlight: ktd2801: Initialize properties before
 device registration
To: Thorsten Blum <blum@kernel.org>, Lee Jones <lee@kernel.org>,
 Daniel Thompson <danielt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
 Helge Deller <deller@gmx.de>, Linus Walleij <linusw@kernel.org>,
 Jin Park <jinyoungp@nvidia.com>, Samuel Ortiz <sameo@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 Karel Balej <balejk@matfyz.cz>
References: <20261119230733.790573-4-blum@kernel.org>
 <20261119230733.790573-5-blum@kernel.org>
Content-Language: en-US
From: =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>
In-Reply-To: <20261119230733.790573-5-blum@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 11/20/2026 12:07 AM, Thorsten Blum wrote:
> The backlight API requires max_brightness to be supplied at device
> registration and not to be modified afterwards. KTD2801 currently sets
> it after registering the device, allowing userspace to read a maximum
> brightness of 0 before the configured value is applied.
> 
> Pass the initial brightness and the maximum brightness to
> devm_backlight_device_register() to set them before the sysfs attributes
> become visible to userspace.
> 
> Fixes: a5554f1b5bc3 ("backlight: Add Kinetic KTD2801 Backlight support")
> Signed-off-by: Thorsten Blum <blum@kernel.org>

Acked-by: Duje Mihanović <duje@dujemihanovic.xyz>

Regards,
--
Duje
