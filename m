Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519474;
	b=Ri0PUBSt+w/gPwnel8t0dmkp7p3TwgTdvmarutCeYLqW2IC7+JCTIfNlltbvD9Pz2/CC
	 YDc13Dn/hHUz2RMLa0jtNMcxkA//F22yJY+cMhUHb1XdjI/W/MIVAmq3VvCsDu5tiAUwR
	 TkFaPvt+xj38NO5HqVDSAPMV4OZpVugoRuZvIeEziU04bpES1OykFe7+FbhK3i0cs/vEx
	 tDn2dDtE9yFH+9Ixq2QrnjNBWRbd++j2U5211R07UATni7EIfsCx0got7MDI6hVkBi0+r
	 nm8ZxYgFdycn1xuVriqHFRMcI1PrHjQZYzAD4HTHM+mDu633YhT2y2HnkE4KViWjH8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=;
	b=OA6W3V4FKUCtbwP7aCvb/ECJoflUhpEKfU7d9Yy8s1vPJ6XjRy0Rc2c5rhHxT47hxTmP
	 eB76HsPzOwOXcZSp/4gfDgTAB3w9+jRDPeOvuEnqLB5WA5VRUV4BVmOmsOwhcvBFCG6yN
	 4c79/YEHbJWEY9pl0KDJ0Mi5/rgtu0AHyOtIwkRY1SYRkrzBSO8WlzXU2nbCXCGaQKAqs
	 63Q0Y5WqOYlaz/PUQDL9C4K/aAq/Yt+oSPEpErP79XVgR9kJJTI6xzjlJ/Zf7VNB7vo94
	 KcrYq58idF6ShyKlrtC/yuSVU9ExXoukxW5Ih48qLDRFqs23pYz4BEESXLP/iryh7sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I0POC1vZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dzjwWKr3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE1D606A31D
	for <Devicetree-compiler@vger.kernel.org>; Thu, 17 Dec 2026 14:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I0POC1vZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dzjwWKr3
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQOk43289012
	for <Devicetree-compiler@vger.kernel.org>; Thu, 17 Dec 2026 14:57:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=; b=I0POC1vZbIS0k984
	ehTaNxQaoU2acWiMlFF+JbGllalAz8vu+NeYd1zCw5/YTvsiRqp5U3oQfWu5meOn
	QJxbDG6wwEIsyly5lg94X9wI4F+B9xOY4FFaQh4AXisfFjx49rgRW7j8mcnoGiGh
	HlgIW982mmclv02/jSxBip+SSj0Vq80jgm/AvJzD16x5deKS/sotxygEiUEfYvd1
	stociBVUaYoCui/xUr5fR7L4ygeaekTqqG/DoMP/eftFXV9WTp+guh1MNMT/bMjA
	vnZzNzJLqnwZpgC+Mfk+lyC8w3weuj90cmfDn18EI+vzh19YhAsnequaN1God2vp
	FxYJ2g==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhs67-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <Devicetree-compiler@vger.kernel.org>; Thu, 17 Dec 2026 14:57:53 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a17e55fb16so31285241.0
        for <Devicetree-compiler@vger.kernel.org>; Thu, 17 Dec 2026 06:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797519472; x=1798124272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=;
        b=dzjwWKr3XD8i6oGQyIpw4eoEzEDf2HIUYjf7bttq+qWJ1fTR9DjfypDszTtlLNM05h
         cptGaRvCkIAo/W/1mTajqGBVZctY6m13OWNp9rGzlOmkN2o3iasPd4Q5f7pZQwCGZuX9
         nm6E4qyuwhRzQQ8Q90XS4CNIBAhP571D66URSNB3rxMMtNohjr0SgOmz+PAxG1yonXcE
         9bHfzZyH1J+Cu41+H2a+DELhi9tkUC7GwnVZhFLho2O1K/97olIBBpK9LwM+Kuf3W52L
         D49ri50+sR7WCuzdGi387ngMSTI3YW274GxywETRRCNWKuUDOhrOl1XxwkFTixxbe+Yy
         CvzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519472; x=1798124272;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=;
        b=kbpYvGb6h2Y8RlgIym0vbfS8mdTkU8ImkQT6AlLg7suWx+Kt5l3BEzVO8jsPbzCkL1
         ufR/HYmvCR1dlzwLOGg1+AAAt0iTK9XeoHMUEGEAzAw0sWIFVoIbxlE7DeJy1O9F1Mee
         OOd24Qi/cnw1if64L4ubNJFsAn9mbbSM/KB89rIR8L+mygEjy8I38j44Am82sOoc58QB
         tXG+BtBvvhzhNS1WKDfNVdhNtZcfZZydFcClXgQ4IzuF/Rn0Rfzom1DwOHfBO22PeTin
         uFsQPF2kikzD+AH3FFNFpzC2iHSwFC1eMAKiZZUDnXrPP2T2po0HLXfDeJUh1Fzkz5EP
         rokw==
X-Gm-Message-State: AB4q+uHcxpRCIEqj409gs3NrfpsaXMZMd+l5c3smL+UdITS5bxLZ1JAC
	5ZXvS8gs7L5GoI32MPgnflr7iVmS4p9MpAF3HWj3LjUsa/4xfYCsM3udwITJ9zW6cG07SSvYYat
	1T8dK8AMwxr2qoUiO4JWdMMIJJ11hvrQLKhQtkuHrlubA7kxsw6cQTpIr9ixIIDDmDP1YVTeZx5
	MX
X-Gm-Gg: AZFdTZfXrCjW1tPJf4jBP8Fl/uEe1GncVyNVhxMk5tXY83gZ73IpXnYWaDQ2p01OcmT
	UxWaERDJCQzoglXm/2nX4asZYvIyLo2N7A4dycP9Rpp1QwKDDKX9ua/eyhmrCY2ZD+FHDN+dlyC
	H5hR8+ZLg0ILgIifAgQbzAdBV35LBQ+PkfwFbG4BiE9Qv5gh7M7rKQKAmwf5hoZKLU+msv1TX2R
	PAUS7PfSSnRkHCyDjbliuukrHZ08ej0j5dhDl9SHX5c+hyp0+qFaZDXyNLu/QztTVzF8gm+hMEg
	Bwi/x4UjzrhG7mWM4mU4/rpuAf/jHEIkAz11QVLHOjNBmqjLSyMXBMADDxjKdjOMXzRSn3h01wg
	wcPW+/venRw51bO4PAR/Jm2J2TfFqTDeATQhQek8FZBl1Hje+mP2wxpzjjabtnWgYAg3ZjOYCzk
	cx7O4low==
X-Received: by 2002:a05:6102:8643:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dd6c1c16bbmr713134137.3.1797519472472;
        Thu, 17 Dec 2026 06:57:52 -0800 (PST)
X-Received: by 2002:a05:6102:8643:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dd6c1c16bbmr713126137.3.1797519472025;
        Thu, 17 Dec 2026 06:57:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm2923749a12.17.2026.12.17.06.57.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:57:51 -0800 (PST)
Message-ID: <eed1da5e-a790-4448-89d0-ff64831c0d81@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:57:47 +0100
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: Michal Simek <michal.simek@amd.com>, Doug Anderson <dianders@chromium.org>
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        Julius Werner <jwerner@chromium.org>,
        =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
        linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>,
        Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        Chen-Yu Tsai <wenst@chromium.org>, Will Deacon <will@kernel.org>,
        Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org,
        Catalin Marinas <catalin.marinas@arm.com>,
        Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org,
        Saravana Kannan <saravanak@kernel.org>,
        Brian Norris <briannorris@chromium.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        cros-qcom-dts-watchers@chromium.org
References: <20261113210918.356261-1-dianders@chromium.org>
 <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
 <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
 <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
 <716a7ff2-b4cb-4d5e-b23c-7417d66cfdc5@oss.qualcomm.com>
 <CAD=FV=WuirD+ADZW+jhvYRdif4_FfEFDctgYRmEGXxCCowNwUw@mail.gmail.com>
 <e1cfd37c-5f51-4292-b05b-008828909610@amd.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <e1cfd37c-5f51-4292-b05b-008828909610@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23f871 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=cm27Pg_UAAAA:8 a=66ue7kCFh25jMv87FVwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX0V0PKbhtuNLV
 WfAkxS7cr3nHYN+9Ou72aPDZiTVCTwJKIl8A+mNO+lGEcKFZFMGZ59IAKkELmqlzQLpuse4ikQN
 vrA1yxWKbEIuwXMkZcp+DO1qVb44Pgs=
X-Proofpoint-ORIG-GUID: 147isBJr89JMNIbi9wuyadokpVE0CyCR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX7BCUK2zcMMOR
 9+GTSIYy/G/NV5IRiJ/cLFHqhDVarKxwptulZfG5ZnxFl9dSM6BxSYZrgKJOokr0A9BZPKVSMR6
 qMeoSf6Sj3A3k6DY1vt79c/Uo0GFVQQhVwc1pepR7MakgUcSIimvK1JEU5hTRC4JTtwYNf+OSp1
 /3j5rGI9/o3Kh+CIT1mH5Wqt6Ernr2odlGwixahxzgyHwcMjThUjdWpM+N2RpmjWaLD33GssiP6
 EDJ7qqyS6JiWFpsdHNjbCilWHrG/sqHmUu8IR8ojjUGDeKvrMntySM1sdj6RRB92nf1ONBCAe0+
 BXIu5gIQW6FBwTZlzK3yOxfWskNvIeFV5MhE9mjEoJmYtq8VOBx2FU4ayCpVlz7+Vka/JY6k3SD
 9XrKQEHqqYOqfqkJBkURv6UWcvqBbt2P3MDLJ9bNSHbTivpS+nyM+XPhnQ8uXTcQzzPpnvpfjAJ
 wbTeBccF61aTSwc52Bg==
X-Proofpoint-GUID: 147isBJr89JMNIbi9wuyadokpVE0CyCR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170059

On 12/17/26 3:55 PM, Michal Simek wrote:
> 
> 
> On 12/14/26 20:34, Doug Anderson wrote:
>> Hi,
>>
>> On Mon, Dec 14, 2026 at 3:13 AM Konrad Dybcio
>> <konrad.dybcio@oss.qualcomm.com> wrote:
>>>
>>> On 11/30/26 11:48 PM, Doug Anderson wrote:
>>>> Konrad,
>>>>
>>>> On Fri, Nov 27, 2026 at 4:13 AM Konrad Dybcio
>>>> <konrad.dybcio@oss.qualcomm.com> wrote:
>>>>>
>>>>> On 11/13/26 10:09 PM, Douglas Anderson wrote:
>>>>>> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
>>>>>> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
>>>>>> FIT image to be built with:
>>>>>>
>>>>>>    make \
>>>>>>      FIT_CONFIG=qcom/sc7180-trogdor.fitconfig \
>>>>>>      FIT_COMPRESSION=lz4 \
>>>>>>      FIT_FACTOR_DTBS=1 \
>>>>>>      image.fit
>>>>>>
>>>>>> Having an in-tree `.fitconfig` configuration file for Trogdor produces a
>>>>>> FIT image matching what downstream ChromeOS build scripts
>>>>>> programmatically generate, makes it easy to use `fdtfactor` on the
>>>>>> Trogdor kernel image, serves as a template for future Chromebooks (which
>>>>>> could encode board/SKU matching metadata in configuration match subnodes
>>>>>> rather than combinatorial `compatible` strings), and helps community
>>>>>> users building upstream kernels for `sc7180-trogdor` devices.
>>>>>>
>>>>>> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>>>>>> ---
>>>>>
>>>>> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>>>
>>>> Thanks for the Ack! One thing I just realized is that I messed up and
>>>> totally disregarded Michal's feedback from v1 [1], where he said:
>>>>
>>>>> I would consider in this case to put it to any folder. There are a lot of
>>>>> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMHO better
>>>>> structure.
>>>>
>>>> I don't have a strong opinion either way. Do you? If I put it in a
>>>> sub-folder, do you have an opinion of what you'd like it called?
>>>
>>> I'm not quite sure what's the subfolder supposed to do here - just
>>> hold the ITS file?
>>
>> I think so? Maybe Michal would want to clarify?
> 
> Yes. Just its files. But up2you.

In that case I think it's fine to leave it in qcom/ itself. If some
day we face the problem of them becoming too numerous, we'll just
move them.

Konrad
