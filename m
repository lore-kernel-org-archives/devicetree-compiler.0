Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630677;
	b=Hq0UMXK9Q2nqDnSyx7KLNtD07voMpjUSOKxP0B3SOG4o0kDC8KIEZjYjooCR1z9fG9aR
	 IayrsIdJ0QyyvNMFjo0xhPCVUc3odJMRijI6wIdkh0hRM79paRvjFgXTbGZYlXQuqzkoW
	 FgKUlmnL9FCIHN7FEDIBO3m07SRAzMG04ECmvf+J7WV6e50MLO7Ll8ojZsCZexP7IJeZN
	 xQQk3HZP6cdQELrtCLcuk4XreUudESTI+GMx88LXnQFXDXPwBH1vY8C9ad0WpnDxwFzGn
	 ag1pxn1gFkGyCRlMvs8mGORgWFMpy6qimSDWTGr9G6PPAEP0WsYsdzCQMeLSkNX7cwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
	b=wyCE82ZLFDU2MsGw4GnHhGYg3TZ997JDUfEQ+0E1jkjqCWcXVbx78WyHNgTCSHe+t+ov
	 UGUJFbx5CmWut5uzjDq8Ki1W8Gd/mMYUY4+qLdj6Qh7i5qucFs+RE8XSjxjkhqpbsSQ9i
	 Xdo2b4kXUKSlVQRPX4HXx3AwU++TqrG2LV1aOS/61aBJmtbl9im1Np9Lv5V6tdaKVa4IS
	 eyJjgyAztnCM2wPv7GfzC4eplGzbQFCDxBpsp+E27nTLLGBCXa9V/AVgH48uVkDJf1MvW
	 32PtcVi/q5ujSz744vP/rGP2/xkMudgnlDAf3MF09a4kjFv9BZJeA+JXxFEiiwu+G5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nnrHzi4n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09CDB606A32E
	for <Devicetree-compiler@vger.kernel.org>; Fri, 18 Dec 2026 21:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09CDB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nnrHzi4n
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c567956a12fso436172366b.2
        for <Devicetree-compiler@vger.kernel.org>; Fri, 18 Dec 2026 13:51:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630675; cv=none;
        d=google.com; s=arc-20260327;
        b=AAiwDGfbfRj5l8u+yTR8xsdvxqTntwFwoJeiebUplcxrrhniZ63k47jEO8aEO7gRYE
         0201GELfEnLFMlwk2+9MKrlfGD9ffF7EybZRBPhg2s7hLy9ShvEJWi7lXcE+8tBPV9nF
         dmI/Klg7bYrUzXlL1TwpjGXDcaXCjVmgqPrDxxerFDiq02JhR56jug+tIuI16121q732
         eu2ktXOKdnn7oi7Zroyaa5YtZ91DHQ9aXiL6+1nNFgcm28MIdyHpYjAbqagnwD+jtce7
         Ryuph75VvAPo1xykOFxNv/X5JRxpgz1d0AW2fyr1/r4u8kx4gblfGBybGrDbU+F5oc7Z
         yn/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        fh=Nwb5XdDvdBTbv4/RDAqembn8kU5S9MY5Mg79HMC8e5Y=;
        b=Cr57s5PVb+YTcVr0zFN/c6I3++QGB/XeQvxgL0p9qwXGqSrBgjX+zJ2xfX2hl6y3cB
         cF9BRoQH5C6tm5LA9+UXbGqs5KvQ6GcGrh/lE5YFeMrQ55JGCe9xBS7tqmvhfi6PwrFb
         TJyk0Cc9tfHkeu+YsUwKpdPja8SJ1UI34jLAeJO7Mdsf1L9yddJqkitROw4jDH9ZaSsO
         sgPvqVh8F+BJuLb7RYbLGsyySooJVgEv8P5Wtuys24GEWVJGrJ6miiH831SyGRdS0HgL
         ePHWJuW+iCpMNTLeSIAparTHJxL58nL6f3cjNLO42bH+Oive55R4rXdLrrcd9hjWEmLR
         lUQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630675; x=1798235475; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        b=nnrHzi4nHXYAAfym903CrtHUQIzofmEJpkMCCIPxGre7kzE5oEXP0c4xKot1ivmci+
         Ogu2rF9SLf8J2tyCU4o2DtKI2cYmeftYMcLdLEt3crlwYFR4lUtHFIXI3XEy+7Fw8S/x
         ON3N/Waa8el8dfl1Y6Nz1BJJdM0z3slmabSk4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630675; x=1798235475;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        b=2F8RC1FyqGJEW4MPcgxLyswfmfnm/8wUOK4zvtRHixFJBGSJ2/Y/DcT/VHYh/C1Flo
         mFWXt8yKmQeObZGvst6eefmo6pKji6WpjR/lfAxP3w96Q5JgJYFniLdzJQawrJi2tWxP
         /IZdjl0kseA+r3tzGg1i8HYHbSZH+fjlu7OfjS1Pd1+jiRNgP+PzlhlEsaFQpZ2drLtl
         7+U//RXiyJOo2h3BJ1+8OEs+MSRpeLrF6mj4UqDM7xBvSxYRGNkidQiUCyjrSKJRFpAR
         /vwSr7+KeTwqxy1wXRGxlTcUvHEirW63QJF/pLwkL0blhFydB/ppHt//JoI6tEKtf41w
         R75w==
X-Gm-Message-State: AB4q+uF657gATt4nrEn6o9u4hGrko2PIWiX4LD4FanYFX+XA9iXKeLVQ
	4vz8Qnikic6SsYh/htrs0MDIjPo6PaNJhciXY19w57h/243YxcZ7sOwtV6ISsuq0VMmXmFd6s2I
	pOpXaOoB9BmFb8AevpjBievrS/1rUffMZ0Ky8kG7t
X-Gm-Gg: AZFdTZeZ4prUk2p0ohmAF+Bc1HgdwV4H0oRB9rhM91zMhSqYX8ZajM/QDFa1ij+XVf1
	n5MZmkeU5d0IbL/EAgi2xK/7vkwtV9cZ8JjlWZpxXeeOTebq8zPVv4Np083IiOVSO+KnDK6l9oG
	WlqfQ/oA9AWLciADKaPfF84tY8/wcbno6xMjwLfLYsT5xCykcGA5rsuUwoaVWnBercACmTcQpw0
	sib/epHHNKMunPmZDhO8Ct43Xlu4bB9ds5X4n4ZcXkEeVEm1UbknjaX836Ci1XhiwOWvc38WoY9
	qEdpDb9MbXlTALVjxtwi50OobP+IgvS7Uppq5iawtqilj6415R8Js4uSOVf7KZZr0SIlGd3R5T0
	lo8cKarDTI9If4vdF4zZzlthuq4kSFWvX38tFQ1glvXRtKprh5igH4b2viSp1ZeK9NkA+EjxxLq
	q778GGidlvKF9z5Az9qMETfTLFA0366uEwzTYOQA==
X-Received: by 2002:a17:906:c106:b0:c55:a19e:e2b9 with SMTP id
 a640c23a62f3a-c56a35bce69mr456937066b.24.1797630675454; Fri, 18 Dec 2026
 13:51:15 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 21:51:13 +0000
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:38:25 -0800
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.4.Idfb669fd6c518bc86e45d8555f159c0ec611a6f9@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.4.Idfb669fd6c518bc86e45d8555f159c0ec611a6f9@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 21:51:13 +0000
X-Gm-Features: Aa3M54pYs2Wo9Lb8fBpi97R8VyOcL_yGBc5ydsXWpqojevc9Sc1ZEVamfxGo-Ps
Message-ID: <CAFLszTgqXhQwCWbj9pqtPJG6nm+fa8CVPH2-p-6UhBMS_cn1TQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 4/5] arm64: dts: google: lga: Add lga.fitconfig FIT
 configuration file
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
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Douglas,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> arm64: dts: google: lga: Add lga.fitconfig FIT configuration file
>
> Add a FIT configuration file (`lga.fitconfig`) listing the Google Tensor
> G5 (LGA) Pixel 10 family boards (`lga-blazer.dtb`, `lga-frankel.dtb`,
> and `lga-mustang.dtb`) along with board and SoC ID/revision metadata in
> each configuration's `match-1` subnode [1], allowing the LGA FIT image
> to be built with:
>
>   make \
>     FIT_CONFIG=google/lga.fitconfig \
>     FIT_COMPRESSION=none \
>     FIT_FACTOR_DTBS=1 \
>     FDTFACTOR_ARGS="--strip-local-fixups --single-base-dtb" \
>     image.fit
>
> NOTE: At the moment, Pixel 10 doesn't directly boot from a FIT
> image. However, packaging scripts will be able to take an image as
> built above and convert it into a format that the bootloader can
> handle.
>
> [...]
>
>  arch/arm64/boot/dts/google/lga.fitconfig | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)

>     make \
>       FIT_CONFIG=google/lga.fitconfig \
>       FIT_COMPRESSION=none \

Patch 3 says that fdtfactor handles compressed FDT nodes, so why is
FIT_COMPRESSION=none needed here? If the Pixel packaging scripts can't
cope with compressed images (the kernel or the overlays), please can
you say so in the commit message?

> diff --git a/arch/arm64/boot/dts/google/lga.fitconfig b/arch/arm64/boot/dts/google/lga.fitconfig
> @@ -0,0 +1,22 @@
> +[lga-blazer.dtb]
> +match-1/compatible = google,board-id
> +match-1/board-id = 0x070406
> +match-1/board-rev = 0x010000
> +match-1/soc-id = 0x0005
> +match-1/soc-rev = 0x010000

The match-node text in [1] leaves each scheme for the vendor that owns
the prefix to define and document. That covers the properties and
their encoding, how the bootloader compares them (exact match, mask,
minimum revision) and how the scheme combines with the configuration's
compatible string. As far as I can tell, 'google,board-id' is not
documented anywhere in this series, so the numbers are magic. It isn't
clear how 0x070406 breaks down, or whether board-rev = 0x010000
matches only that revision or that revision and later. That matters
when someone adds a new board or a second revision of one. Please can
you document the scheme, even if only as a comment block at the top of
this file? A short document elsewhere, linked from here, would also
work and would let other packaging tools rely on it.

Regards,
Simon
