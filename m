Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540623;
	b=L+jrxJPeX5NINup6FHken61J5Iqr93QOJLluC8GKy3jft4rVLPvjF4jC3lGkQJp4/gk6
	 5w56A9ynMF+g7zdTdm9HbtwxZ83Zr5S0U8amBlq0W4inkjDhKdGaMEu7gpP42p4YTFN6P
	 AY51LSnSSP0LzCjhDVdCPuEopvouKcxe5/S3sL0kS4vpVjJRCLLMZceiS+meyFzHgB/Rx
	 jCC0f5Ky0pOwFabCMEzobng34s3jyXRZfSeZlIChowZeGEc4mfDAA7fzCTnDMRHsDNVyE
	 Bs1IWFNU0HMEomH66I0Cy19X5oFWe3BwQO44xkPXbiRK0ugbeRhUMJHjbACKgwCplZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540623;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=VBPkaM6/ITspruEcCdV4LwHWhF9KZMz442lrtbnmekI=;
	b=BrKfkitdk7X7I4rH6lO2BIZOC1AzVxV2SOYYEPogfr7/ZH44cOTkPAZ8zqDEpHTbiXMz
	 kAOvdRdeWNnku3AWOfhJ4Rsng4eIwvfGiaC1+zh35nAFcS6zJf13tYMAzvQB4sosF5wdk
	 7ltPJ6JcuY+JkFrWklc4l0ksW+Ib/Ifu9R0//AA5GXnrZD/HQMn1TxBNJzroYcaWl3rwq
	 swcPKGZmWEA8LtUp2NcCVQA0WjzDIMME77gXtcaNiEupU8y/5MB81h0BEK5vxxQQID0KW
	 Htn8hVjw9wT4jtDaCBhbGcMnsXskrWjXfUOQAuFxcXP9AyYGUoPjdZK6pMEoPI2y1+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NRxo57xG;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31BF606A31F
	for <linux-fbdev@vger.kernel.org>; Tue, 29 Dec 2026 10:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A31BF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NRxo57xG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798540622; x=1830076622;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=VBPkaM6/ITspruEcCdV4LwHWhF9KZMz442lrtbnmekI=;
  b=NRxo57xG7YHOOe4fVTMQQFZG9NXisBI9/7GATilT8X4xsOPVylxDhJgQ
   rKsiX5aq9ibU9GheWhYLPvyPM+dUZETiatwEIapJmKCflxVBToAy+IzeO
   q3mw3nzK8H8lJnm3z6QRdyFYBzU8aDiNZu6ZIxZNSc4K6vKILLLybpqEf
   5J0XCvivJsTjc1eHwV3XibySoWNjSe/hxk9ImIwxYztCVeBm/hpejZ2in
   7Kq5FKhkfPKhyvWK57awZ9N0B0APvM9qfkmHE2qevBVHzfCvKzIkJkRce
   lPz/vopMy7KnciuqHEo4cUPSWbvwdJb0xi6Bq4Sl1X1Ov00GapW7CYDnx
   Q==;
X-CSE-ConnectionGUID: 74kkrSQ7Rpu4fQgTjwiooA==
X-CSE-MsgGUID: HGinxlpIQ6mKvWoVqrs+Ng==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7479111"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7479111"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 02:37:01 -0800
X-CSE-ConnectionGUID: xts8L4yuSJWrEv3QqLdDug==
X-CSE-MsgGUID: cbjLGL33Q1iAGdHIV91FMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20736594"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 02:36:59 -0800
Date: Tue, 29 Dec 2026 12:36:57 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: yashdodia.work@gmail.com
Cc: andy@kernel.org, gregkh@linuxfoundation.org,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
Message-ID: <azONSat6n3o-mita@ashevche-desk.local>
References: <20261229-staging-fbtft-init-sentinel-v1-1-eecafa1a58ab@gmail.com>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229-staging-fbtft-init-sentinel-v1-1-eecafa1a58ab@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 29, 2026 at 03:48:30PM +0530, Yash Dodia via B4 Relay wrote:
> 
> fbtft_init_display_from_property() allocates count + 1 elements so
> that the pre-increment reads at the end of the init sequence stay in
> bounds. Only count elements are filled from the device property, so
> the extra sentinel element is uninitialized when it is read into val
> after the last command or delay entry.
> 
> Use kzalloc_objs() instead of kmalloc_objs() so the sentinel reads as
> zero, which is neither a command nor a delay marker, and the loops
> terminate on the index check without consuming uninitialized memory.

> Build tested with CONFIG_FB_TFT=m on x86_64 defconfig; no hardware test.

This should go after the '---' line below.

> Fixes: 4bcd9eae7310 ("fbtft: Fix the initialization from property algorithm")
> Signed-off-by: Yash Dodia <yashdodia.work@gmail.com>
> ---
> Resend with no code change. Previous mail was mangled by Gmail.
> Sending via b4 relay as Andy suggested.

...

> -	values = kmalloc_objs(*values, count + 1);
> +	values = kzalloc_objs(*values, count + 1);

Nice, but have you read the code?

>  	if (!values)
>  		return -ENOMEM;

...

NAK. Please, try to understand what code does before modifying it.

-- 
With Best Regards,
Andy Shevchenko


