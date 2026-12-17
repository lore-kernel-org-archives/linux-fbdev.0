Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502157;
	b=o0iMyxX24UE6wzQKY3SsLIFRCdXP6PeDo4JAV3tcphoGhUGwZ1CaBNe21sJKqnzhf3pN
	 +ROYjv3CC7yt3oO12LF1kb/lIX6OvW+vQu58eQh2l91u0LAkcc6ehjNcbxpQGiYdtjUKR
	 gr6GsC4Rzprqz6ZTFsUcouZVE1kLK4gyvtpNy5F+1nwebm8GYkkHzAcIKzFmlR06HZFoE
	 gw1yvbD2IdAMSZdGNCsSS9wKMTqku6QOyZyGWKMdeyu/wBJxOj8rWKSkJvc4LuLdqdyVS
	 wLU41dxAA2+R15XLW9x22Q51iIKGvKGk6QSV2D7nTKqLZsz7GaxaIKttSq27NCHSO4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502157;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=;
	b=e8qWWnsZfguTrQYQuVjdTF+BQsqvWygL9b8G92cTkMZ0neYyQru7rhQnQizNkOBKfxxV
	 1HXcr5uAADBOJ9GknsdUjQ4uZ5A3/mrED/Gm+6tOVSBvm5QA5djN0x0ZtOL2VS4RQryd6
	 r4ihgedO96MnTEAy0//jyg9mb6Sxzi4iUX8TvaQeVcmHcmPkTYvXnOaV2ONed8//K84As
	 habJ/34IiRG6WPGsSRius//8cJ5GEYhpHlznf4OMCy3WsXHsMrZ5v67694tHultGDsMPg
	 /X2SNxfmZHyQCN/dKYdgxJpYycet9DcUxJPphY4ZVDEVPZmC2Co2QoTbzXwLFGeWDOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TaTZJPKH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvuOEM83;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC26606A692
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC26606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TaTZJPKH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvuOEM83
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bhBD2773852
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=; b=TaTZJPKHYViFAcWA
	fx8V0bfvriwcr2bNk2KD3HzyfCQLPy1en0bswD+2nMBQoKeoocFGjC0p6DcIkA7l
	+f0//qxQqNl6v2ZP+xGD0U0IULL+YYA0T1TIEl2gXy+VUvz7myYwmlmF3rm7dNhg
	Wf4Sqny48l2iLI4h3PDSer//YI1By9U5MQeNvqLBN3QQR8aO65ZOmXYeH6CuOEFA
	0RGWIwfJ2LxEQc4d6N479OrPo4OFjh4S9PCtDEZ3TQlJLLoDay4/V9OZV336IDwH
	caWZoab/prUsVrHoSF1EWC7VZv1CrmBEWOAHT14T4ck4Gs8KNvASDV3VBfe6D8Bb
	1DhtUA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygpdb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:16 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so96710485a.2
        for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 02:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502155; x=1798106955; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=;
        b=VvuOEM83wd1vMxj2Eyv99S7nNaDA257Eb8yZhwhGhXQwIB33dxqJEjGXs+xTtci0Ct
         /RzxXtZONAn6/7pPFULzx64JLTBu+He26YiieFwAzT19q5fsqxcPQ43eccmYh+bcTovt
         hD8d5PcDg3BcX8W7aii8keIkTDYC7UsTeT2l4AVAwYn9OnWxrLP1+ZY/z6b5gIzlpVF8
         tI8gdW9RTqpe0JXKBxAAdclnsA4jSDKd32k28ACAxK+WRA9So5C1Xx1PZFObKdW9bmaW
         TpVh3kXbbb/LekkdaS2hBxXsemwnMYEHJ8fg/a/XZUYOohZcjl34O0Twp9j4m/QJ9NW9
         d3lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502155; x=1798106955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=;
        b=BVQyUzgPiVqET8ycfdzC0+4QhyCWRGKpnF99ssK0FWSScmM/idfAkFAr+aQgeiExic
         JxAVxltFGrf74pPJYqqJPuQEsjQ3VwS+4cNviUFbHrp3myWJMEVFWsZoqf7c9GGUVHtR
         V7Q0r8QvUSaEKhdA+YtrFoy7ydtedLSX8WJuxbc7x3O3MSjPwAAptlHkfZUW1FE5mint
         IDr44xnyllaSMer/kMxiWB52pi+tPH8smIdjyTGWLfAYFZ+6HII6dT2S53vrFWx49OJz
         n7Srv+C/mJvN6jMizhKhpbQySS6DaFw5QlD1ayywyRpgAxZpn1CxxCCipbBj63b2bzor
         hdTg==
X-Forwarded-Encrypted: i=1; AL+hErFmx1lBJjnhoSf3NIhwdYEQts9ykG/rEL1XmIdWONfUbVsUuzvNZlWFsA/ocf+wIgARzCpJBNrX7P3Hrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2LbDFmVnzU/Asyno4vKzFJMTLlTWk3gdlxzdne8Gf3IeXIwNH
	xxAXN48DzLQ8eAludkQuq8987MfsvK5+01Hd2DoN858wrTBQAlQsbT6P6qrsH1sENdBo42qCVy9
	m8qPCZMfDUROre9eal1rNppJ/4WfkRnChcgMZgCTAE/fGoScTheV2LnA9xS1OJzSNyg==
X-Gm-Gg: AZFdTZefvh28iPerZkdfKhBWVvzyMEnsi+K6M2rBHTqVuc6w1ikc0z1eWZJmW5JTjE4
	oD//9vPI3kxddEKXhRlRFfX01oRhlYIH51Y31huHP7FNDK6gu8Mk7INwh+l1xb+7Fr03P/3XOC1
	CEDcMTdmGIgSBDT4gLaQiQt6ktBM8bu/FbHAgq3k6VRqI3Qg3sPMWOkq75xyXOkcXmQSiDJooeA
	6Hkltsr+QsYWvWRKzGuXshK3rL+umYkRdshxIcRQkKoODVc78UhqqGLpQyDWA6RnKij9R6MtA4A
	Ukhynr3PBWJ6ULsBGxzTSRoBBN7UNgFWd3wUZS0KsOzzdSHp+OkjOd4Ws+kA43De4CI4iUFNsMN
	G+GiOXSFqCAqohRfIMl6DxvH0syaUp/vR34DS3mgRAQnNe2L7Ziccp9gjUJaVi98fH3y6jqRu6V
	ruceLO9AisU0uL+QbyvgGSR1021HxjmKB9jGzYrcTXUqwkKVJu4Q83h/9QHNggAsFsbZ0QHdZ5
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr137936185a.51.1797502155252;
        Thu, 17 Dec 2026 02:09:15 -0800 (PST)
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr137933985a.51.1797502154785;
        Thu, 17 Dec 2026 02:09:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:08:58 +0200
Subject: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit restarts
 to ten per second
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
Message-Id: <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1683;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=QR0FVzKQMV0dTQMrfHh7slnqUNg1yE9mZKY3y2Y24fI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TB0iXo8dU4RzHq0z4yryOPTEJoZANAFM9lr
 ai910wEbl6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wQAKCRCLPIo+Aiko
 1WDHB/9lEJ8qlYKbQzUtORc1aWSyDaFa9+aJpSXHdiK3sEsFdYZospfn8Bbz8+m4J8SmNPzNBYz
 3XkJLekm0njEdoak9rpNXbSco94DN9vXNTvQTBOtJY5LDeFx8ZRqTiOPyi2yCYFA+nzYKqhGGFn
 6ga9TxDYlEn2TRsMyg/TYIQcr9tAWyo8ljvphUa0OzJ3Dxizn/2mmoVIwKTxUbytaSBRQ5YQLbL
 bJR+4a1JdVtCX0XKi2Cn5UcDxUkT4r17EaslpwAnx5a3fGJJGs2t3KxchR0/ASU/e8OzjGrEBNn
 ukG6dsZhk7Q6D9BROln/MmDS6enJJs/R3G5lFWIL0PyEbH51
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23b4cc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=SDY1R_MP-aHvWO7LYdAA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXzYdnzNV+t18R
 9dYhYt7s9bS8xXizw8/wZQVpboJpxFYGWX9AvtfKyc/q9SiAVn7S9MZQ6CTd3kQQ7KWF5XPWclP
 /Ar5QQznDpR33WSep6BpdEK87beLG7c=
X-Proofpoint-ORIG-GUID: 8yymVuF8fOCKOlp2Oq3RfDj9WtAkXjt-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX/nEa52sA79PY
 Ztm1dIMYz7oey4xBY2yJk30hjeiybrs7H0svwcSPAH+N5cxZDeqeAvORBK4LADeXGFvSJkWHd2J
 EHsI8WxN9/Qz8pVEA5yTTIS9XxgTL3CTuhmoG8gIXxcd2WYgbKu1L9tn+OQLtojH7ISTGqlWqAK
 SJM7Me0dlD+UcdhZIwXo0p7yi3jBzaINghw5xforYa2u82tt12YcC3c62Q4/UiokUIH9e4bGwpf
 jULDhYufUIUTCojUvgBGTYL+trVRkILflRTFxhajP+SOrCV6zO79htl8uAelyiCcmv+kvMyqtOO
 pDWWa7zpEntdSE8M5XYfRNuRNLUfNSmoVKt9zsWsx3EtW9q2BAD5im6aLQDuh1RZHSLfHML9mj3
 ofv2b+8HH4Q68h76iznPb3snmwWJDw+z3sksk8//uD8ypZQJznpZtZROBn3rV+EgwAUBcGuJnE7
 6bCzMkSojizgPaLEqkQ==
X-Proofpoint-GUID: 8yymVuF8fOCKOlp2Oq3RfDj9WtAkXjt-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

The short-circuit handler is meant to restart the module up to ten
times within a second and keep the outputs off after that. However the
window start is moved to the time of every fault, so the handler only
looks at the gap since the previous fault: occasional faults coming
less than a second apart, e.g. one every 0.8s, never reset the counter
and eventually turn the outputs off for good. On top of that the limit
is checked with a '>' before the counter is incremented, allowing
eleven restarts.

Start the window at the first fault only and stop at ten restarts.

Fixes: be8c26474857 ("regulator: add Qualcomm LCDB driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/qcom-lcdb-regulator.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/qcom-lcdb-regulator.c b/drivers/regulator/qcom-lcdb-regulator.c
index bb2d4ee23ad5..f7731f4e7ba5 100644
--- a/drivers/regulator/qcom-lcdb-regulator.c
+++ b/drivers/regulator/qcom-lcdb-regulator.c
@@ -356,14 +356,14 @@ static bool qcom_lcdb_handle_sc(struct qcom_lcdb *lcdb)
 
 	if (ktime_us_delta(ktime_get(), lcdb->sc_time) > LCDB_SC_RESET_CNT_DLY_US) {
 		lcdb->sc_count = 0;
-	} else if (lcdb->sc_count > LCDB_SC_CNT_MAX) {
+		lcdb->sc_time = ktime_get();
+	} else if (lcdb->sc_count >= LCDB_SC_CNT_MAX) {
 		dev_err(lcdb->dev, "persistent short circuit, keeping the outputs off\n");
 		lcdb->sc_disabled = true;
 		return true;
 	}
 
 	lcdb->sc_count++;
-	lcdb->sc_time = ktime_get();
 
 	if (qcom_lcdb_module_enable(lcdb)) {
 		dev_err(lcdb->dev, "failed to recover from a short circuit\n");

-- 
2.47.3

