Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548044;
	b=lmFnQ+cRKj7ygYuo8QTLSpyYfFocPyJAfJM6Wwqmt+C3tfX3phqRzZx5Du0vtDCS/LPQ
	 38RBJ5dQw0+oMSjqQxMTAI0o9E871nazjjlzzCcY87Q/fC9bWeEA+v4ULZqbg/jVuxYqK
	 bY9Lxjr78lCXeuyJJyG993/EgUTwhnfXNyyEcHupQnAAObNyj6m8ymqI/i4bDC+jEUua/
	 CpxIxms6Eehd4WLSSOOjmdkMGuyxF8sY7+JBW4MildBGirrhc7MG9Fo16tqywXQQ9NOwk
	 /Yq1Ci0hgRHtA69+3Qv43QvRSScDtcXjML53ysNyQlcSd6OV59Xxy+OQKC0W0DRaeWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
	b=fOjcE39Jh9QXZh6O+nXu1g3Alhy2CSbkZRk6XKx89yYZPeMAfzWRDjzRPgyUaEHewvdR
	 aBhVVaFMowmrCciAukcfnUDmz/rb5KOCZd7aDCCO2fGWlpZQIDW3tT5WxFh9RX5Y2ObN/
	 OPkUV4eSl3Zuq98LmV78BlyNOmm4O+D0FVMTK5hHGNWz6uEK3zLmb4x+6e74UHtIWgWQc
	 1aQcqv7V7tBRNFln12xAfwSAjQpbppkpID0/GBFBTqobVg/8Sc6wpTfyZZ8k9k5Bg0cK1
	 XQlUWS4cWRKicJaQQ152SsqAFd6KlFqXjKr+Nq8qqR7SlERNhcgeYOFR4hAWAw+5ShQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MogvpL07;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD518606A323
	for <Devicetree-compiler@vger.kernel.org>; Thu, 17 Dec 2026 22:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD518606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MogvpL07
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so1809433a12.3
        for <Devicetree-compiler@vger.kernel.org>; Thu, 17 Dec 2026 14:54:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548042; cv=none;
        d=google.com; s=arc-20260327;
        b=C8v6MqvTF6zUW3pdzIaLavx7USrkwebNnysC7AcZS+mMbNb25w3GuaR/CVldhqkOLV
         eTtivpjeeIVHsseCJ8sQxUuOb+ToPiHDxK5cj2+u2htU6y4/iuS2omcTy4tocDf50BUL
         0hyE1pxZd++GHeyou7AnimVSNnUYGIEg8we9cWz/C5edFD7UOl4Dw0fTeYwplABsBVPR
         PjO0xTAbao8Yl37rd/SKXMlMnh9n5d6ARlaG+YfYfljQc8au26D2UO2xjt3FxsLtSE0Z
         4yIqgLTKR/5oxTZAFa7bjbgaXY87pkhIcNL7XF3nEaX76WnciVkVJbGIblAGDG+87T4f
         wQJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        fh=uSP1LlPsIi4X4RajLnPjvwGj4MpXD1F6UV91Yu0/3pw=;
        b=bbLlfAE0s+wZrwBI3Csky5XvxIJx3wXGv8ByODrLpVSh6h/RhP8XGRng/zxPm3orBl
         Fz2QGDfd36F4XeN7sRknQAcOQ16ZgrfBcbZLjJLuOc9o4q7ls8Fi9kYQVsJu+rSjyMPj
         kW1zNOg8kLbQ2v7qjeDOGZAbi6gT++tmndGieMZOq6IMyKv94V6uVMR4JIKHx4PByAOg
         VLkBWKPVp0n64lVZEihPj4H2i2JOInzqKEgicbQrdQwqRhoVS1Og7cKaQxiwR8gLvtQT
         G+BuTst++q9z4Dx8PYRI/2Hm/x52BiEIDWvz7lLZ7/ZRLdHhrSdNPDQgduL/OYMgZYvm
         NnRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548042; x=1798152842; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        b=MogvpL07pnwXrKZFsH/KPgrHADCFei7Z6oskC8/TQbdcHBb1XZ1Vn72MHycqr/BgT7
         1GworE+8d/bujoZgzGjAHI0/uwn1WX6CO39yihFZP4JQy1k3S14TKK3VHiLYNZSb6+z5
         PW0HfM1uKF1KY4uq+qjBc5i5wPVGUQPHzGDzE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548042; x=1798152842;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        b=sC+MvA2AiRPtUKNAjyLwpzO9wnSgfjSNZhrtmnC6JGH3O0JaF9DzRSRE044V9BZlxO
         eD1hKzUK7Jcznt5BVa60V3HVVcnnG2GtkRCcoDmP+wt3ANQocBNYaK8Y4kbSkPwXwSrZ
         S2OXxc/pzpQz7gNP3QiMf2rE+oLRV45AmOeQH6G2urJRj4iUB1dv3xnNRpOtP8yXKVaB
         GB5A6nunAlnUv+w1lT0o9qzzAL3ROSNIiV9zFBfNB8LgcQ0ftTX4X+P3bfR1bIDNHTKt
         EV6ct2NNQp0hcfevz3P6uZ/cIK74VZ7q6tCEXSo9rZrBPUoeBhKF+JHiVpLVMPjq3YNi
         xRmQ==
X-Gm-Message-State: AB4q+uGGB7QQwl2/7Q08/6TMQgfc876c030hNX6O++5NcQMggieKksoE
	Jsp+uXLkPmZNzc7ijVjqgtgmWUwjd8y374WVNvWz351DjZUpy9fT+VXVuQCS3Rpa10qtvSFLMC7
	6yEIYoCmPy9ZiRMj6EykemH3QEEUivP4XiibHQ8GD
X-Gm-Gg: AZFdTZdu+DQLSoV8RE/z5nU0YEoKQcNvpVKxU2CIIavh1+V2uddtJ/tI+qwFmb51zDU
	wv9J/qcGL/VnSllD5x4AMtcDKD2mIhHAduzaEknLOv29DYbunhgHZROV8URggazeX09oMkF9xPc
	n9n9WAc+EZsEyowtUFNb5rcbTaLeErF80i89L21Jf9NvU4mXESVMPszgiIDnEWRhKBFXDmgi7L9
	yDgmTaZ4xCH9vpKEmQ8hVa/tj9udJxaW6d6mx52FmzYR/YoysXc+1+iR13p0+n5XReDxNWCZaTE
	nE1zA0M8PG5+WYmrBRzAUrRxIvbMYd8QYT/FCvyaCOcBQvhRgjTnDzggIsBCYXdedcd2Oj5UJn5
	rxzSqXA9ztjsUVKu/VfCXgrn9wgyQVze3HukIwPBXvPm9WyaeldoxaUa9uWLhrp9HdsdHBj8R90
	O171hWa9PrpeoHqDBo
X-Received: by 2002:a05:6402:5d3:b0:6c8:6d97:e61a with SMTP id
 4fb4d7f45d1cf-6cb35865dc3mr1940942a12.8.1797548042178; Thu, 17 Dec 2026
 14:54:02 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 17:54:00 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:23 -0600
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.3.I4a691041bb6d31e5ab2fde8cd4139ca72ee72c5b@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.3.I4a691041bb6d31e5ab2fde8cd4139ca72ee72c5b@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 17:54:00 -0500
X-Gm-Features: Aa3M54rsxst6spubQHi0zkA_Ha-CfT9SmtXXzZI__pBEVzQEfAswRG5sNYCPRpc
Message-ID: <CAFLszTjL_RkAgyWjn0MuCkpERKsz4r_UCwh82aQ4x2WOpMbLmQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 3/5] kbuild: fit: Add opt-in FIT_FACTOR_DTBS
 support using fdtfactor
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
	Alice Ryhl <aliceryhl@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Poimboeuf <jpoimboe@kernel.org>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Manuel Ebner <manuelebnerli@mailbox.org>, Marco Elver <elver@google.com>, 
	Mark Rutland <mark.rutland@arm.com>, Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>, Rong Xu <xur@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org, 
	workflows@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> kbuild: fit: Add opt-in FIT_FACTOR_DTBS support using fdtfactor
>
> When packaging many board DTBs from the same SoC family into a FIT
> image, full per-board `.dtb` blobs duplicate the vast majority of the
> SoC and board-family device tree across every FDT node in `/images`.
> Because each FDT blob in a FIT image is compressed independently,
> standard per-node compression cannot deduplicate those repeated common
> nodes across boards. Factoring the common nodes into a shared base DTB
> and small per-board `.dtbo` overlays yields substantial space savings
> (for example, reducing the 47 LZ4-compressed `sc7180-trogdor` DTBs from
> 1.71 MB to 213 KB, an 87.5% reduction). In addition, some bootloaders
> (such as the Pixel 10 bootloader) specifically require a shared base DTB
> plus per-board `.dtbo` overlays rather than monolithic per-board DTBs.
>
> Add opt-in support for factoring the DTBs inside a compiled FIT image
> into shared base DTBs and per-board overlays using `fdtfactor` (from the
> upstream `dtc` project [1]) when `FIT_FACTOR_DTBS=1` is passed to make:
>
> - When `FIT_FACTOR_DTBS` is set, pass `-@ -L` to `dtc` for the DTBs
>   included in the FIT image so they retain `/__symbols__` and
>   `/__local_fixups__` metadata needed for factoring.
> - Run `$(FDTFACTOR) $(FDTFACTOR_ARGS) -F $@` (with `FDTFACTOR_ARGS`
>   defaulting to `--strip-local-fixups`) at the end of `cmd_fit` when
>   `FIT_FACTOR_DTBS` is set. `fdtfactor` transparently handles both
>   uncompressed and compressed (e.g. `gzip`, `lz4`, `xz`) FDT image nodes
>   inside the FIT.
>
> Because `fdtfactor` is a Python tool that depends on `pylibfdt` (similar
> to `scripts/make_fit.py` itself) and Kbuild does not build `pylibfdt`
> from `scripts/dtc/`, `fdtfactor` (along with a matching `pylibfdt`) is
> an optional external host dependency documented in
> `Documentation/process/changes.rst` and
> `Documentation/kbuild/kbuild.rst`.
>
> [1] https://lore.kernel.org/r/20261101220224.1436242-1-dianders@chromium.org
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  Documentation/kbuild/kbuild.rst   | 14 ++++++++++++++
>  Documentation/process/changes.rst | 10 ++++++++++
>  arch/arm64/Makefile               |  2 +-
>  scripts/Makefile.dtbs             |  8 ++++++++
>  scripts/Makefile.lib              |  7 ++++++-
>  5 files changed, 39 insertions(+), 2 deletions(-)

Reviewed-by: Simon Glass <sjg@chromium.org>
