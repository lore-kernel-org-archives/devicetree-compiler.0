Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797521307;
	b=0mgAu05waVCR8KGWtJGqJQ8rW3IqUUaT6G4J0ZFf/OeFnZZ0XYNO8jvzbKeBrhJcgY+s
	 d33HdhhKANX4zBf7vL5vTCR/ynCJlOMekUMbWHHTRmrTcvIS9pCB23iGH5ePYDIf2F4p1
	 EQ7Z0H9O2Qg8MrkJH2+qTkh63L5SYTh25lSycGkaAFgXktJPCDjMtReDIhok5EgYgiKNu
	 ekQCbHdf6owwM+SIcXbxNv5fTf0VJuyBnpZUTv7CDVDYBZ0OxLra/5jgOrpK2gaWBhuLO
	 FkMAKuuujM3RbPh+CS76T/43FmNlRStCZHEl4aOazcT9djDlSaCt+HY59sJ/HX/vMZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=YOSzG3mFP7NfsCykfOFgg5khPheVuhuD1HlQ0SxmG3I=;
	b=MeoWG71xYVCaResEZDXcq5C+AEb/V7cc1vxkXSXYjQlGo4V5MQCM0JIoB9fhi/nDUBT5
	 WCHS+natwhFcbExAuk4+YxFuRT1JwM97gx7Vd0iY2rxCgeoaVVH19SpBG9W+msp4/qZ1X
	 4+0nHX6QG7zACUcMnm9SB3fbpbgPaq4bbb8CB/EyaOKkV9gnAINxRG6rjXGdMpDQV57yS
	 pZxV7tXntdkhr1FRymeIZ11BOKrF/MQzFTFRS8mW6GX2W4NHHqhZPClJYEQ+j2f7TdjHY
	 dfBwn8ViwGm00LRVQbXpR33VT1FXANLdZhv6SknQZV/jmyDOqrWrw84l07VtZKWUNnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=evw1bKDC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE1C606A329
	for <Devicetree-compiler@vger.kernel.org>; Thu, 17 Dec 2026 15:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE1C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=evw1bKDC
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso520230a91.2
        for <Devicetree-compiler@vger.kernel.org>; Thu, 17 Dec 2026 07:28:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797521307; cv=none;
        d=google.com; s=arc-20260327;
        b=mRRHtQ5oPFZNoA+VKwpZXRyj1SAu7bbdKq/tHS4aAapdlNZxDt6GnjLIrXXvJ3MISp
         4iM2r7PZL0s1n5x+0CgtY2AiiJijwL+pXR8j47uwMrHDyOHUlh/zWwG0BZ0I0KX5tr4t
         s1uyf+3KbDDtkyjcZxmPGYiv7SNknrAyUwKmYyWz7QDIzfbnnf2gcZ+9TjOLPDJrmQJP
         GB10FW9//f5YxvcnJwuZ0kwZYhnxOQRkl/0wrFRSNaB0lmAMC/X/3LENrR0gV4aEvr47
         JaNqKTYVWWhTbMKcj0cU31oSrRzSujhrGO5f9VvdRV7lGUhHqkmVWHSkUg11qbDM+cHF
         b09w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=YOSzG3mFP7NfsCykfOFgg5khPheVuhuD1HlQ0SxmG3I=;
        fh=+lTa2Mn8eBk9a1EVqShtBsAjNAQWqSaKKo+3pzHzQYM=;
        b=EO3sTrINDjqmglmuq/ntm8qUZZS9CH+AZtrJdc2g8L0yDM/3JlNxRNGIph1Cu1NGuj
         p6OUPIJaAMt3BLzgtKKHybUQafJKWI/NSkuwp0hJL4r3Fy8d8pP6ZhRQq1Sfmvs7nf3m
         S1PSyGLbePDZPF2aawZq7SbO5oqZGYvoFykJ8niRI6eiWT1Ep7X5bJeR7rt3D4aViq4g
         M4JmUW7s4TsQXZHb3ms3HqESNAV8TCszwT3bDEvUTzs61fALF1VpFr7GHrdLIYlLjn+p
         GFNdny430ASSfi376qpvtgQ9JHRiBkb21mIyoqiXZXxd9F3tSSJusysxSMI56uldVolt
         GP9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797521307; x=1798126107; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YOSzG3mFP7NfsCykfOFgg5khPheVuhuD1HlQ0SxmG3I=;
        b=evw1bKDCiLpqWqxM4Ujf1Rsj0MgGRqM3pfb6Dgh71T3t9O5AT/Enp2Xvwu9kYpUMJS
         Rfz3X2UrKVt1ZDzPoXAqTm91XlYrIwdSbXcYVOZM9Mi/T+jSNjqAVeUvHMwTVA6sdW+6
         b3GmOyaO5bV4yqjWPi7h6/uQFj20N3jQX9gF0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521307; x=1798126107;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YOSzG3mFP7NfsCykfOFgg5khPheVuhuD1HlQ0SxmG3I=;
        b=AMezT0HDqGTgYpQ9MQflD+hasRjHwnk4KMt5wBdZiBi0qkIO3lYMHtte59IstwBzfJ
         xmg1GLIoL/TamMksW68+MhXfr7T6Vd4IRa3GeCNITtKxBlFLKUtfqGTyXltq9XMM7L6v
         Mxiph1o+kglB2maCNom4Q9yGXUfY89ATBJOHnR6U2/RWZsoPCnVyLmNOotjpxJfZCTGV
         FYbiWYJy1ndv5GXxsCf/VsdicMxzGqZN88SFcOS4KDK+0LNeq33wyATONvxcu9Lo3D/9
         xV9GawigJjhn8KWWvxmLbu1+xutV7CBcuQpe8/HfCXR2RUUc6bxASAynPT6FPV6N8UVn
         lDNA==
X-Gm-Message-State: AB4q+uGzfOkjEpyoYvmcPARvHoO8iXS78VU/Cw7b+ZSr9D5h9X+i7Hrs
	n1dC+wzr/0ZXUFNEqiKTfb+63tH4Lif1hYm1TcXnDSiNvjFOgTm9ePMOM/8MLJZoNvkbjCpSYu9
	7RyKX7Z8a6Naf2FI2Er1dkmAWTNqSudcSE7BW7kJ4
X-Gm-Gg: AZFdTZdz4kTCzCqUebOPnda9Uzd4xoM+Mlo/gh3YAp1nWpuzvcYE+SN3WK5sygUAqba
	Vvm7Ah2sU4ImUVoVbGAYV/E/Gi+mgafOMMLQFACjCCnZfZkq5C64hAQL2cCeOvbtnBo0NB4cPuS
	6BshuNanlpDsb4JwkEOFKDi69H0lZfht30FJzhH2MXSd6lCvjcUvEWb9yZ+toEeQA8476wWJPvU
	MYzA7qz+osTa+IjpvZJJ1QaGyLmAbyJINrKJT5njQcAq/vuo9UqvShUGWItyWb79fSY9TNWyNGy
	tBwqvu2EPftftNaVqLvlQl/wF+yUF9gp8aiRdaJWAPD/KQI6fIQ3Wc1iRO985uUzQju6lT8ShwX
	BHjzyo/nriorAzt3sid/ZDHvdzkZQpkmNseX8srkKZ2NsYNFEK0aspgIrB6CYzPlqsuU78lbqgf
	8azt7xseQUyIwmwKli
X-Received: by 2002:a17:90b:224d:b0:3b9:5ce0:fe90 with SMTP id
 98e67ed59e1d1-3b97013de98mr1980771a91.64.1797521306623; Thu, 17 Dec 2026
 07:28:26 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:28:21 -0800
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:06:29 -0800
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261204153756.1926794-4-dianders@chromium.org>
References: <20261204153756.1926794-1-dianders@chromium.org> <20261204153756.1926794-4-dianders@chromium.org>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 07:28:21 -0800
X-Gm-Features: Aa3M54rLHxx51ecouPkq5hT8BNdNyogw0LIYOiHOm9PW0IAHRziFER0bkpOR7tc
Message-ID: <CAFLszTjEd4HMj61TXK8pr+pVb-KWDO=1w-6b2hZO_nQjCknQDg@mail.gmail.com>
Subject: Re: [PATCH v5 3/8] libfdt: overlay: Update base /__local_fixups__ on apply
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, 
	David Gibson <david@gibson.dropbear.id.au>, Simon Glass <sjg@chromium.org>, 
	Conor Dooley <conor+dt@kernel.org>, Devicetree@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, David Laight <david.laight.linux@gmail.com>, 
	Julius Werner <jwerner@chromium.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-12-04T15:36:37, Douglas Anderson <dianders@chromium.org> wrote:
> libfdt: overlay: Update base /__local_fixups__ on apply
>
> When a base device tree is compiled with `dtc -L` (`--local-fixups`), it
> contains a root `/__local_fixups__` node recording the byte offsets of
> all phandle references in its properties (for example, so an OS kernel
> can identify phandle cells at runtime, so a composite `.dtb` built by
> `fdtoverlay` such as Linux's `foo-dtbs := base.dtb bar.dtbo` retains
> complete phandle metadata for tools like `fdtfactor`, or so a merged
> tree matches what `dtc -L` produces).
>
> `fdt_overlay_apply()` updates the base tree's `/__symbols__` via
> `overlay_symbol_update()`, but leaves the base tree's
> `/__local_fixups__` untouched. As a result, applying an overlay to a
> base tree with `/__local_fixups__` leaves `/__local_fixups__` missing
> the phandle references introduced by the overlay (both from the
> overlay's `/__local_fixups__` and from its resolved `/__fixups__`), and
> leaves stale offsets if the overlay overwrites a base property that
> previously had phandle references.
>
> Add `overlay_local_fixups_update()`, controlled by a 3-state
> compile-time `FDT_OVERLAY_LOCAL_FIXUPS` setting in
> `libfdt/libfdt_internal.h`:
>
> - `0` (`FDT_OVERLAY_LOCAL_FIXUPS_IGNORE`): Leave `/__local_fixups__`
>   untouched. This is the `#ifndef` fallback in `libfdt_internal.h` so
>   that size-sensitive embedded environments (such as U-Boot SPL) that
>   vendor `libfdt` directly get negligible code-size impact and no
>   behavior change unless they opt in.
> - `1` (`FDT_OVERLAY_LOCAL_FIXUPS_STRIP`): Delete `/__local_fixups__`
>   from the base tree if present (~50 bytes of code), avoiding leaving a
>   stale/incomplete `/__local_fixups__` node in the merged tree.
> - `2` (`FDT_OVERLAY_LOCAL_FIXUPS_UPDATE`): Fully update the base tree's
>   `/__local_fixups__` node when present (clearing entries for
>   overwritten properties, merging offsets from the overlay's
>   `/__local_fixups__` and `/__fixups__` in sorted ascending order, and
>   pruning any subnodes that become empty). This is enabled by default in
>   `dtc`'s Meson (`-Doverlay-local-fixups=2`) and Make
>   (`OVERLAY_LOCAL_FIXUPS=2`) builds for desktop tools and tests.
>
> Assisted-by: Gemini:gemini-pro-prerelease
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  Makefile                 |   6 +-
>  libfdt/fdt_overlay.c     | 525 ++++++++++++++++++++++++++++++++++++++++++++++-
>  libfdt/fdt_rw.c          |  38 +++-
>  libfdt/libfdt.h          |   7 +
>  libfdt/libfdt_internal.h |  29 +++
>  meson.build              |   5 +
>  meson_options.txt        |   2 +
>  tests/Makefile.tests     |   6 +-
>  tests/meson.build        |   1 +
>  tests/overlay.c          | 154 ++++++++++++++
>  tests/run_tests.sh       |  32 +++
>  11 files changed, 787 insertions(+), 18 deletions(-)

Reviewed-by: Simon Glass <sjg@chromium.org>
