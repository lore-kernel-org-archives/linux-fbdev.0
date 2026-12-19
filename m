Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678791;
	b=j5TZaga4+Q0j1G4ijU6Vwl7MZVVmGjL8r30TTYikw93gz3SljFeKQ2E2D7X1/Qz5mG0Z
	 DVZO8tizg/7TJdfvN3cChHWla9ATc8wdFCDieJ/0BLpz9oGCTkRUYVDX4MrGWfF+Fzosx
	 U61KyMxaE+D+GC3sKUAd3hCKvcdf+6lzuIkvBm8XENXqUubXlQCGlmfH3l3NaTHYec5EH
	 j2fu1+f65/KE0ZeN5cVijm5DtR3b1cyuHw8BAJNWn7qXtWrqJM4wdDO+6+KcfIiOSIehW
	 ILr51LXf3FEWcaPHdTou8/ZIg5cUToT+Gd+Qp0GlWaQxwZ12aKAYtlwxKDroZ4KqYgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
	b=RUhQqYO+6Fgnw5tBHL6OFM6wOn8Z0aPvaTmGyMv5+NXH71rjkIG74ukGRCzrBp6RseBt
	 mE0XWi0+621ME0MGSob2lpg1aDwAg4PCYtBYFZInIzDcsnbfDIPJMtV/4T8k8q/MYZLKX
	 0QRtBGADo3pRaEh+U9eYNckhJ8xkUimgpBo0DDu0qdzamlkluuy3yxGdX/+M/7Y/roIb6
	 puQjYjZirp18Q7h9zFLtkcMVyD/GymXg2h6TAercwKg+/jhd0BY/FzQhOoxnsBSley0+Y
	 eUb3nCK6vJza/E4XiVn1C3ID7kM90sWb6KCEGzYYWVm1dR8SLanyiLHhT7/KOY92xaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MmJjtu1V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVB9O6Ab;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA7B606A696
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 11:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA7B606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MmJjtu1V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVB9O6Ab
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u7kC427402
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 11:13:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=; b=MmJjtu1VJElm2Mpl
	y4cjBLajprXtPQmXcfTbgZ9kVVwK85ACrNp5eTmsIB/9mTv1fvjgpO+iA/I8wl3R
	SHJsvrmtPfBecIWGKhSLgbZVTDynzBRrudGY5JRxU8kjEYicEGjXgZKqcGQiwFqg
	zs1y9tgBPuQ7k+IsC7bRImqGXuWBvmp5pRmDPcCjndbamNIn8t8ak3o8aRMJx6Bu
	0HulAmeeORxk0XuhOJh2NGtQnPOqlUF3sKyEm39/4KIQreKgOqrK1FTjE1sikAwW
	DR0nunTY/ONgLkKRoB4H3DTXOxfDsh+G/Mnheii02SOxLJxPKYvFSIUPGu0M9OyM
	f9sZIw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrry3j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 11:13:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9524f0b3854so56107785a.1
        for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 03:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678790; x=1798283590; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
        b=HVB9O6AbcKu9ZpHhFekCmKNrqWYWuk4+nO7xhdNXGRPtqBrCNp4PX9s2Ktip2dGctI
         hBAsrU0NmwiUBH6vDYW2WIr2HJJB99diFLffmltzUBBasxyB0UApskoVGz3jc2seJo3W
         jMkIW7XG/yC0DyJ4AOL33quxUu+P+eeOFl9T+KSR9SesHt52Q1Jl5oIfj+vNxSCD/GN2
         cN7cik5P9NHqZ5laVn/Bx8yJNeEfAx99cKhghlWvYz+67WBDgHDlvKFSgZXUPh9J3ARq
         eRj9ktAHhVOVCHLqamS/wbfVXwQjX/tGLeqkkZ/GCBDxpc8tYfBgU9Wi4KLCl0wYi6bR
         hBXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678790; x=1798283590;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
        b=bLmkQE/3DAO+umIgJ/46BdoU3tI6yus/+d2fnO2MJ/YgjnWqtQtuawmQeGxKXC2bBG
         rRf4Hki/vEDBHvUyosVOvIXq/VGjSiVxNIFmDq+H5+idmr5yNezLXJZtb1qaet3N2X0c
         tDYDe25fcMETJcoPDAcTtHE9vpwGxJtigDBR9Ow9YY0pLZWu1/tThbHEJnHnmrsvTwnC
         0dRc3UJV+7ZckbHl148UMVI6JvfEikgBafUNNKgOF9Z8likjwk0epV+oar05zM65qbwq
         3JYL7vhAJIUoUTFNmoMUJaK3eL42oMy1pOIRoIyJqN6cKdGmFulqY8K0wZE/SGcm1ynm
         oluQ==
X-Forwarded-Encrypted: i=1; AL+hErEmgoYvNxbLLI9NPDcuUypPRCYcroyWI/VQDNSDAtSccHrf2FTJQxVkTrrfUZBCRBu8N7xhOlBqC/ox9Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGQoLQPFrPw5GlPIuY0QWvMZ+YJJf+ILfPJEhqPphHSYs6e1xrI
	zHx4VZ18vtdxk0POWDNVPJx6merphW7neBKjWi/9SXZ7+f2QVh1Hys445VgyVxwGqA7q5MvMNxq
	Kf1E5IJfZG++aLtBPkN2LfL9rJUPvZBYtVq3pv3FSytdxeeGdYCveZeaIQ6w4T+bUA3CSBVQAnw
	==
X-Gm-Gg: AZFdTZeoUYPCsGB86XvakQiGQEZEYgOgUhRzkBXasYtcasNRFrvwgDItTJkW8K9Arz4
	oF+c+0lmaCKYp5PMFy0dRz40BEVBFU/NytVLpFZomtYpHszXXZQhdKf062oMUJnveFGjQyW0eGP
	g9lXJu+ecd1A3kFmWM1AsPdY9rGbubI08RmUALjz+RJG0SVhlUQmKHtl0daD18YH0sLxwf2Mrte
	rZwBhA05NjJisYJcDEFlxTnJqtJEQO0Clkjm2wjD8ZrCT6O5TQ8le7l055urM8AzhChIYeKkmzu
	DOeuyOHo0IFlb4PKT9tNaObCPH+yVdNhfC6vjtL++cLA9pwt/NKUed0Za4oaQnjFALnmxg6nPct
	/ToMo0zxex8fXPVAKbxR+JGcuXuWAUsgUW+OM1YM81esrQukxPUTzWevsAdNlMEx3CZzAgw2kM4
	I5XaFPF9JoDRDv5pQPkvlF/jNgxDisSEpl8xKXRpAGwWwr9rHszeDSDq2Fw/IZv6rlIza9qNOl
X-Received: by 2002:a05:620a:f04:b0:93e:c12c:f148 with SMTP id af79cd13be357-9520c421f0fmr149571085a.82.1797678789697;
        Sat, 19 Dec 2026 03:13:09 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:93e:c12c:f148 with SMTP id af79cd13be357-9520c421f0fmr149568985a.82.1797678789295;
        Sat, 19 Dec 2026 03:13:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:12:58 +0200
Subject: [PATCH v4 2/6] dt-bindings: mfd: qcom,spmi-pmic: add LCDB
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
Message-Id: <20261219-sm8150-display-card-v4-2-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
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
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=941;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bClCjUANdgTExybxvSVk38LxhiHJvTBw2gZJfaKrJQI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma6Sn/jK83ihYuovif4xL6I44n57VUMij5yq
 DX279FTpUCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmugAKCRCLPIo+Aiko
 1WYHB/48yxvQ2dxp83HvTZgDZvoq1MBUZ2YirMnirskmxOK5rxsUHcqk9LjNLZKTwgXHL7RgkBK
 +OPXunhBGq3xg2nVWxXR82mQCSa6wXLTT3/34WsnH9XfQZ1OlO2TYkawP6+8ACy4bLWE6jgmUw7
 b00+ggnxHVzt34jBXGPT8fY98whiuEbVT8ilIavnOMgaGdXMdAXzyCJmOaF+7xTuNMF90EKtMHg
 AnwTQQKTWIdLFEnjXJNlpBl6Khn45ivSveG5pOjOg9kTWM0AcTHa7vLcw3h3axJgetXooXYrkqZ
 EqtZRd7gpg/QedyG75q9YemV2GCWohmnwXBVGfOHsrw58ulZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX6pEqzRD9xm0a
 Qd54HkikyGNVZyPVjC/q1bT3EJ4Lio+44B2cThHr8/Y6sfh40sSI5bFTB57D/BSx3QDJV+f/rRw
 y93itGqhJq1vCXM6NbYPtK/MFTFdWAHQY5A69bDQA/WWTA5eLKe4UWUTuhFC6B88GO1kdiIWTV5
 62PrFPF8IA7kIQajDQJcDRyIzMWWCUGGa2EDRVj2Khw/ANgPC7hS6zNHExU0vW4DiUmFYI/poml
 0vyY7eE7crDzkY919jMQxqeW5bsbP6qQ6hR56aDA8ivf2XF7pQqIzqgRHWMUfOqelG4sYZSSY8q
 M2qSy1BBC1jLXQdh+5DekGnq3On+AvpheUfoXs9DQcQRi+s2bFI3LHrk82upyBCNUwMGFff7PVU
 VIDtubz0JaLbYVKcly1tfgpNtXAsOmLCAHzIjEKzSwfp6RZ2jP90/eKPkSKHiJcDIJms2HL5oLd
 LaO7PmrRgoBJUSyBRTA==
X-Proofpoint-GUID: nBqZcGhMlu5Fwhibpx-ksT9iDni-gdB6
X-Proofpoint-ORIG-GUID: nBqZcGhMlu5Fwhibpx-ksT9iDni-gdB6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX/hbJaRRF31GQ
 POSj2JfZEnAt9+2JcXAFZslZP1/GXbCF1WdPisKzPm8+A57ytV7wcAKiG9DJ+3MPeK3z6pFiXIh
 YM1lIaJkJkBdsPt/+vpaBSnlz+JGCQA=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b2666c6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=h4akJDAI8n_uXVjRi4cA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

Allow the LCDB regulator block as a child of the SPMI PMIC node.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..8f9beb283012 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -193,6 +193,10 @@ patternProperties:
     type: object
     $ref: /schemas/power/reset/qcom,pon.yaml#
 
+  "^regulator@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/regulator/qcom,pm8150l-lcdb.yaml#
+
   "^rtc@[0-9a-f]+$":
     type: object
     $ref: /schemas/rtc/qcom-pm8xxx-rtc.yaml#

-- 
2.47.3

