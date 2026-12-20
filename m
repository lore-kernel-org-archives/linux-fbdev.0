Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768833;
	b=vu1iIfGKMI57tfVH//vEE5D3QJBaT/mxWAIYKaLqJO3uGi/0AAdN9Yl9NhvjsEVYDt8L
	 Mgk76gV0spAfSpCQPd0gfuwrJjhaRH0mo4dLDNWmw00S9UeCpWDJjFaAXqmveh1+1UFXy
	 thhCPd7Jd2ZpYivFykqf7yqeMfsbcsyrKUSHLwKjKguJlyht5ge3P6nyI84/qkpSYx1kX
	 fts3Gei4Ck7jfcMef6aZIlAn3hdLEnRW/3M82dHlqPBp/gIPFguIF3XzYjOigtRt3AydT
	 DU7uuHOkv2dj0uLypKddmXkhXoOzsAyXnN5elDNwj/pnWR8SbHyZawvAdP8Ddoex04g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768833;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=wvSiPpWGDuahq2go80Woo0Vyrnwy8O/m6uyLdSpqitY=;
	b=ye/0kK2SrAHWlQhEXIVEpGZyiNeqbr3Kim/mxZjuxSu1NWx1Ex+D4vb5LzXBe6OtfHNg
	 OEh8tubz9zXvfjeTNAGozJsm13hLFKDYBEnhs15sxSyOuBroKRoR46BLqb7MI1xvu6VHu
	 F5WHeXtOSiuoPTwo6dwgs8qEmkUaolQz27EMnJdkRacKQdYbTi4IDNbpyc068a8PACeub
	 7Bqi+wfULAnKy7F+S1b5j+3aorHR/BVt2VttdjL6MsvH2nHua6kB2USTbIGdzsPCo+ZOm
	 FPRMl6Me4XoYJJbKvltg1L/XEWdFHjel15ndjTzApmKpzd3/ariwPgbnaGcE+ZVd7qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=snFg5VFu;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3239C606A332
	for <linux-fbdev@vger.kernel.org>; Sun, 20 Dec 2026 12:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3239C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=snFg5VFu
DKIM2-Signature:  i=1; m=1; t=1797768830;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LWZiZGV2QHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:gv+1LUSCj80PG7ZsfC9lhvlpqMKv
   1HUn48OD8he6gP+7st3yT4gG3Lx4aft2R3FS9JPEK9nalBAIZ2NvrngGPtgdxonnswcixUPOX3E
   SodJ04KJYCdRauGmkGcm2Is6ZX7g1GDFfn5wyGDumLfa7wngssmdL+mgd7oQeoRTsCj3NtL5uj2
   ySje5Ziv3YHd10rTsWFpH0NBpdb3i73HL6sIKpyIXSsW9tGf2Tz0yPmwI+UAsVII46eudL5tdlR
   Kvp5tA8Zj5bZqJLxWatCH7lnTAo0UMnH2JKdZlsDcE4ocIRxhry8ur98yGZsl8XKZoYdbp2+Yik
   hyJXonC4iVW2uQ==;
Message-Instance:  m=1;
 h=sha256:
   1dTfJpMJknzKOq5Yndtq1sXfulyTeapmmQx5005yD2s=:
   tUy1MsvEVO4J6B4l8Ync4RR/UwKqOJ5XvLNhIXo8+TA=,
  sha512:
   xeOm+nA4jMOwApIU9S4C51wyiC6VtgSYX07N4Epa9OPYDiqYTdNChzsuWTYPWhj7n/Jey7rCcDtFhVOPW17azQ==:
   cp2ThL5PLvoZu7wvGCOGRiEnTHNWebV3jpfYS2QoX9rbojk2ydwA+K5I8KU0yrtwtZ9tvR35sbO7sCem2Cc0Sw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797768830; x=1798373630; i=deller@gmx.de;
	bh=wvSiPpWGDuahq2go80Woo0Vyrnwy8O/m6uyLdSpqitY=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=snFg5VFuqVKdaRZ+9fLjFvULWbFjO0OTR2kk9hNEEIueYQGYIx3PrxMFPcVtdgqA
	 vNAL8A+yiTYTOdWrQ2G1vHNkGyq/Xd75PmToEbqWQQsYDZq8UxKljeMWBP1TvWvdV
	 jhJ1tQSWQS3ALXoeNQwQFbFjojrXVMNTZ5ow5XELC7+rHUf+3qhQVlS1F9msSIIPV
	 uQJNSijiOcjhMW44U0lRNpkr+DB0lRJDGSsvTTibwW39QSjaWCOBALFhY/PZYjGA1
	 /mJlfPYWodvz7RB6Vqo8YH4ubaJAYgcBgEwgOqXn+aeYhtblNgdLIgovd8C2j/cDp
	 OtUsn2XnRWKI0/9dXw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N5GDv-1yLhLY3uL7-00sgHe; Sun, 20
 Dec 2026 13:08:26 +0100
Message-ID: <5f3154ec-07b0-423c-88ef-55dc25d3139c@gmx.de>
Date: Sun, 20 Dec 2026 13:08:24 +0100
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
Subject: Re: [PATCH 1/4] fbdev: omapfb: Copy compatible strings with measured
 lengths
To: Ilyas Mallah <github@ilyasm.dev>, linux-fbdev@vger.kernel.org
Cc: linux-omap@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261220104115.7415-1-github@ilyasm.dev>
 <20261220104115.7415-2-github@ilyasm.dev>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261220104115.7415-2-github@ilyasm.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:81/wDtfjEx4WAJ+Z+OXM+ZYaeodEiyj2UyGkcSRQHOmWdWckGcc
 +1HitJuS2KX1lkRGlF8m4zj38rhizJEru2W+zXA+bgTViSaiinPlQdJChfUjUgw6DwuSuGm
 JagCScCTpxcu/T3Nellfh7sUMQuc025Uw8kT+a9q5B7eZkUY+u61tF7i47IkuSzQCR7jE5J
 ZDIiVsuA/tiZKB9E/+GrA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:VVA0fawYfBc=;AUN6+6fmgHxHsv5JhrMuuDhtmY4
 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
 wJazCGzoNL1Xhwjw55sDM7tT

On 12/20/26 11:41, Ilyas Mallah wrote:
> The OMAP DSS boot code prepends "omapdss," to each string in the
> compatible property. The prefix has a fixed length, and the original
> string lengths include each terminating NUL. Copy those bytes directly
> and allocate the destination from the same lengths.
>=20
> Require the property to end with NUL before walking it. Keep the
> allocation size within the range of the property length field, and free
> both allocations if the property cannot be installed.
>=20
> Link: https://docs.kernel.org/process/deprecated.html#strcpy
> Signed-off-by: Ilyas Mallah <github@ilyasm.dev>

has this been runtime tested?

Helge


> ---
>   .../omap2/omapfb/dss/omapdss-boot-init.c      | 105 +++++++-----------
>   1 file changed, 43 insertions(+), 62 deletions(-)
>=20
> diff --git a/drivers/video/fbdev/omap2/omapfb/dss/omapdss-boot-init.c b/=
drivers/video/fbdev/omap2/omapfb/dss/omapdss-boot-init.c
> index 154347e5dd..f3b8256b0f 100644
> --- a/drivers/video/fbdev/omap2/omapfb/dss/omapdss-boot-init.c
> +++ b/drivers/video/fbdev/omap2/omapfb/dss/omapdss-boot-init.c
> @@ -16,7 +16,9 @@
>   #include <linux/kernel.h>
>   #include <linux/of.h>
>   #include <linux/of_graph.h>
> +#include <linux/overflow.h>
>   #include <linux/slab.h>
> +#include <linux/string.h>
>   #include <linux/list.h>
>  =20
>   static struct list_head dss_conv_list __initdata;
> @@ -29,83 +31,62 @@ struct dss_conv_node {
>   	bool root;
>   };
>  =20
> -static int __init omapdss_count_strings(const struct property *prop)
> -{
> -	const char *p =3D prop->value;
> -	int l =3D 0, total =3D 0;
> -	int i;
> -
> -	for (i =3D 0; total < prop->length; total +=3D l, p +=3D l, i++)
> -		l =3D strlen(p) + 1;
> -
> -	return i;
> -}
> -
> -static void __init omapdss_update_prop(struct device_node *node, char *=
compat,
> -	int len)
> -{
> -	struct property *prop;
> -
> -	prop =3D kzalloc_obj(*prop);
> -	if (!prop)
> -		return;
> -
> -	prop->name =3D "compatible";
> -	prop->value =3D compat;
> -	prop->length =3D len;
> -
> -	of_update_property(node, prop);
> -}
> -
> -static void __init omapdss_prefix_strcpy(char *dst, int dst_len,
> -	const char *src, int src_len)
> -{
> -	size_t total =3D 0;
> -
> -	while (total < src_len) {
> -		size_t l =3D strlen(src) + 1;
> -
> -		strcpy(dst, prefix);
> -		dst +=3D strlen(prefix);
> -
> -		strcpy(dst, src);
> -		dst +=3D l;
> -
> -		src +=3D l;
> -		total +=3D l;
> -	}
> -}
> -
>   /* prepend compatible property strings with "omapdss," */
>   static void __init omapdss_omapify_node(struct device_node *node)
>   {
> -	struct property *prop;
> -	char *new_compat;
> -	int num_strs;
> -	int new_len;
> +	const size_t prefix_len =3D sizeof(prefix) - 1;
> +	const struct property *prop;
> +	struct property *new_prop;
> +	const char *src, *end, *p;
> +	char *dst;
> +	size_t num_strs =3D 0;
> +	size_t new_len;
>  =20
>   	prop =3D of_find_property(node, "compatible", NULL);
> -
> -	if (!prop || !prop->value)
> +	if (!prop || !prop->value || prop->length <=3D 0)
>   		return;
>  =20
> -	if (strnlen(prop->value, prop->length) >=3D prop->length)
> +	src =3D prop->value;
> +	end =3D src + prop->length;
> +	if (end[-1] !=3D '\0')
>   		return;
>  =20
> -	/* is it already prefixed? */
> -	if (strncmp(prefix, prop->value, strlen(prefix)) =3D=3D 0)
> +	if (!strncmp(src, prefix, prefix_len))
>   		return;
>  =20
> -	num_strs =3D omapdss_count_strings(prop);
> +	for (p =3D src; p < end; p +=3D strlen(p) + 1)
> +		num_strs++;
>  =20
> -	new_len =3D prop->length + strlen(prefix) * num_strs;
> -	new_compat =3D kmalloc(new_len, GFP_KERNEL);
> -	if (!new_compat)
> +	new_len =3D size_add(prop->length, size_mul(prefix_len, num_strs));
> +	if (new_len > INT_MAX)
>   		return;
>  =20
> -	omapdss_prefix_strcpy(new_compat, new_len, prop->value, prop->length);
> +	new_prop =3D kzalloc_obj(*new_prop);
> +	if (!new_prop)
> +		return;
> +	new_prop->value =3D kmalloc(new_len, GFP_KERNEL);
> +	if (!new_prop->value) {
> +		kfree(new_prop);
> +		return;
> +	}
> +	new_prop->name =3D "compatible";
> +	new_prop->length =3D new_len;
> +
> +	dst =3D new_prop->value;
> +	for (p =3D src; p < end;) {
> +		size_t len =3D strlen(p) + 1;
> +
> +		memcpy(dst, prefix, prefix_len);
> +		dst +=3D prefix_len;
> +		memcpy(dst, p, len);
> +		dst +=3D len;
> +		p +=3D len;
> +	}
>  =20
> -	omapdss_update_prop(node, new_compat, new_len);
> +	if (of_update_property(node, new_prop)) {
> +		kfree(new_prop->value);
> +		kfree(new_prop);
> +	}
>   }
>  =20
>   static void __init omapdss_add_to_list(struct device_node *node, bool =
root)

