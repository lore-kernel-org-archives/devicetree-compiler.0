Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548050;
	b=x/VPBDl+3Z6QBad8frtdhszyzJp25fDBVeraGzHs7jsQZQjJapVt2cvG//sqJ7CLHbdx
	 Ys20Q9C9QNta69m65f/6dcFeGLQHhteGdDEkDYE/3va+wLBfUpKGto5bZTV9hJ4HIIf4E
	 LX9KSP8gcFk0vmZCOzeDQM46q5dn6cXI+YVRN/Z0X59us4YgcxqDw78ipLMUSc2Pj01Tc
	 xtEu4E5D8WgigeZDqx4BNgEXDMJxOAJzI+BllapNJ16h8kZXFDfswW12VgA3WAVGYsrnn
	 oFko0BS1i2Hi2TlS/iG49TBV5Q1VeURvpPGPcMD0cMlEOcrMiFQDwWFU7ujpzn7kTaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
	b=ZtgQ2qO7APfZQvAex9Jhkv94k83bNPSbFBWMqGM2JJjmV+JCiQSudsyk9M67IREM7Lzv
	 0sbBk9y9ApaFBYJSviX6i10/JezkcTfwXW2aUOzZ8/XTAVutWFxu2loFzjlV9Znfd4W5k
	 PHIovLdU/fOxO5lmdZQjcy7M0gn16Cu6SwWRT58+ZhVG7qTLIefxSW9SNz0zElJjF9zeN
	 n/IBjGRXEO5UR2oOQBb/eqk2TxM2oA6dEXbomxS7T08XQhwGmAVYqBiQGUEdJ1OauyfMH
	 J9IWZVVE4wu9EsTjMmE+JOkXBbNW2/vdVVNedleFU83GVvTay508AWs+yMVgumo+UUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=i1SLX2Ij;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72823606A329
	for <Devicetree-compiler@vger.kernel.org>; Thu, 17 Dec 2026 22:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72823606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=i1SLX2Ij
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c553eed3da8so181491166b.1
        for <Devicetree-compiler@vger.kernel.org>; Thu, 17 Dec 2026 14:54:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548049; cv=none;
        d=google.com; s=arc-20260327;
        b=UqQ92uCtS/4DlTVyBTjXvtwTB14gmLJ1gOsJnGxDquW57iaFw0DNQWmXOUys4jeokx
         ab28uR5HXGyBlOiibC9dbWsuvoqWm8mF1/pHAkI4/Qg/zStWdgV6Xd9WyoldIaVBLECk
         5YVqy/OznqBf0yHNY1lf8qQLxMsqDjV7XB3Tp2qrY0k2AUuZUG9pfw/3bZki3XV3+5Ng
         U8/1Atsa8h3muwDm1NkGyJ6n1nI/0m6OHibPssk+THdIHcSS5jxp7ASmxGq3iNw77YvC
         w7X0zAyLFRoYoj5SC0a6E35wpZyNVcnHibi6dO5ADq78hL4/rk4QXQke1f0wMAnGcVDT
         2g9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
        fh=DSMW4j+WCpI8HjPPkFCOm5GTq7hknS669eYZlOQ91y4=;
        b=nyPTGGCvrCEmFF92J7U2flWWkGJ/FkAyM4hrI9Uh+ukhqvTA24GDjETXlV8D9mxMb1
         YiVG/JSI4jArB3UYaI3A39pGopUWSFP9Cyh+RxRpcg/gy1R+Qg+bJNwbxAJBJMpqCe1z
         DTrcDBHaXbMIDieEDb0w3YAUMJj1t16MfrUZTrAT4/jWkcbqRlsB8oMJtbufIMiER5uq
         ycHnxEGxJLqgYWbKiIxnIX9MofvMyuiVBITKVACPYs7gy2HVVT61DaJsQKKzrUSZZqEa
         wQS6qWbe5liCnQx6gtUZ6l/h5CvdVgZZLP9FrScDoRRrk3b3bbTmfbfcycYpdBV61+QN
         Gi/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548049; x=1798152849; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
        b=i1SLX2IjoBecLAlVnbbodwFD/kaMdM899jXEDEuS9SVrT5as5SWo1MM4NUdVxpU6h+
         YLHvOKWx3b+ybDav7RNXS1TtGkSvuXcn29Jq5Own86srluiSeAUkc0dBhl6KBQtgqwE0
         iHUPEcPGsAxZtvtD5p8mcWcRZnHnTWz+pu6zY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548049; x=1798152849;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
        b=uaRxFJb4/Ypbanb1qxsJBvKeJXh6AYcWuJcSbl/AnL5VVHPVvwaoQcH+xChasF82kM
         gIS8ZDn2b3pbI7r9YQhMoojjt6aimtE2nIgJHkM3uiA7PFc8+WFiC4nzZ88AGGDczPtX
         ae+znseo3MNaRtP4Y7AUdM6Kk2jfNBtKh5zAQ87oCBLhh+aGBIzfQnbjYmsYMnUVU4IB
         OvsRrUm38jYF0Cm7Z0R89pw8LmSTTQM2MwvZycmu8bRyvCoxe/E57ihbG9X6jfhxY+Bg
         DsNw/pvenlK5wuNXbKnn2hxMioeQC5tX2U380kSkF/W5uRyWULHXbAFOZgVA3oyHwW5X
         6l6A==
X-Gm-Message-State: AB4q+uEmZWDAcWgb8ZPv5ut0f2KmxRsbM3qq7GdHUU0mNrRNmaSSMnGa
	MoKaon/wDFEEhyLPZ2AS+9bMK8Q9+CJjZbkm3wEAXAIz6fuzP02CL6xsgywXLXBoV6tVhLfYn7E
	rCl1wPB/4jlXjsKazXvl4MTgjKfR8sZzSQiOj/rzK
X-Gm-Gg: AZFdTZdGCqDnJ489q6gyh3QA4KHM1XiYhDhBS5PvQFO9t5/1eYtDVMYKzh9idUDxxjG
	JDNhaRAPwJPFUKSZLi1s0Ago6fypkQz+6Htr8dllZTy5Hbs2vk6Fn+EWlAH8YH7nyBiJDH4umX7
	HctN0Cf7C0eogKGOic2VDDvB+MlVBJf9StsD2WBwF++J74E6p8Uzkas9lYU48JtdlU2FBGauY2A
	Rw0PEwjG6DF15B3lxhEBsEGwevPSdmuZKRlag3Qy/7Wx1dbGLUVZCYdY44+6sIKiO1u1FqTnqHu
	BwrE19SbXmyY29pZFeHhKDVtWga09ruSCqmYwdWMcm5kUJai0xsgnAIWs/nZWPtskzl5/ttxfXe
	UO4jd1HSbF7d7PRBVMveDdoft3nJK+2HoolDG+6D8Ne+LA1+U1ZbaJAnyWzgdBmkTnJw1L2CW5+
	VQQmbN4RMP88IXsq0f
X-Received: by 2002:a05:6402:2115:b0:6ba:7bee:e0b0 with SMTP id
 4fb4d7f45d1cf-6cb340f682amr2141604a12.8.1797548048956; Thu, 17 Dec 2026
 14:54:08 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 17:54:07 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:27 -0600
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 17:54:07 -0500
X-Gm-Features: Aa3M54q4cYjPw8DIFRpDr4BrbB1-B4YIGRkMjWiN3CoEy_7cHDZQj_oNwlWqN1I
Message-ID: <CAFLszTgjKC1ef3Qbg5FRLgWHn78xe7+-7qg+boSgFo3_beoTZQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	cros-qcom-dts-watchers@chromium.org
Content-Type: text/plain; charset="UTF-8"

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> arm64: dts: qcom: sc7180: Add sc7180-trogdor.fitconfig FIT config file
>
> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
> FIT image to be built with:
>
>   make \
>     FIT_CONFIG=qcom/sc7180-trogdor.fitconfig \
>     FIT_COMPRESSION=lz4 \
>     FIT_FACTOR_DTBS=1 \
>     image.fit
>
> Having an in-tree `.fitconfig` configuration file for Trogdor produces a
> FIT image matching what downstream ChromeOS build scripts
> programmatically generate, makes it easy to use `fdtfactor` on the
> Trogdor kernel image, serves as a template for future Chromebooks (which
> could encode board/SKU matching metadata in configuration match subnodes
> rather than combinatorial `compatible` strings), and helps community
> users building upstream kernels for `sc7180-trogdor` devices.
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  arch/arm64/boot/dts/qcom/sc7180-trogdor.fitconfig | 49 +++++++++++++++++++++++
>  1 file changed, 49 insertions(+)

Reviewed-by: Simon Glass <sjg@chromium.org>
