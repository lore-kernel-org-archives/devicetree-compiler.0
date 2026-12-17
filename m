Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797521295;
	b=VpRgmQ9BLJq58wMnbopQoObwtTD8j/AE23tSRYRQrj+NfbZfInzlTFHMu80jTcYNXJP4
	 QxG0TUvS6VmBqJQ7JfIFSTI1soVjmcmWsaRYxmu67oselZKHAogAKs6j8tXugN1Jjit2J
	 LsITfaifN6eqvsbyiCVZ92YZ8Ve7fQqSE6w32XE2IRD8Q75BdiWi9ACX8g5dVMmGS9WbJ
	 istJ0aysmtJjMnobvFANs0qiu2HwJwsGXxrqjBJ6n6lGOvbQ2yJORa7fHBbHAI8OCBdwj
	 tAfngnZibP9UOgc894auyrenZM6MRAHsDGNr8pO7sbJLB+IfHxFYFCNrCziR/Emd+WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=Ch1rDQiWCAUzNgQbuP8F5vS2DJxDg2OU04nBaxoOebg=;
	b=Jtmh7FPe7i6HmtaW4tU46pwx7UkHv3CEWv43R1hRPHap9bQ0PZpYMHLb6TaYq5zFXLIi
	 Aak/ylP+SyhHvwBJ/dlorUOI4/PpaMj7iz/HQ1oOGQUjzyBERGQ6mBtc43PsfBB2uIvEO
	 aUbZT09f+bqWNFHL4hpgLm+9m/lh64n0CwM6I/5hH9E96OFap3HiHw1PHchrKLnAORGRP
	 HsnFp1WSOZVuVNRrgm4rbZA1zz5fIAL+SmZznlrBDZyowbqltvXyam/7BjxMPmM/Qh1xK
	 Axo2xjL1gE/+bkLgTH6JQgmi01uh3pLNK7MaRjbjXLaifLCp/7/WJZ8amHFHnyVh45A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QqlkJKCD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB2C606A31D
	for <Devicetree-compiler@vger.kernel.org>; Thu, 17 Dec 2026 15:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB2C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QqlkJKCD
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5235be7be9so131090366b.2
        for <Devicetree-compiler@vger.kernel.org>; Thu, 17 Dec 2026 07:28:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797521293; cv=none;
        d=google.com; s=arc-20260327;
        b=OlUOJAlXUZQ5BPy3BKqUKejCm+ZETyELcE9HAy/un3XDRiCv3/4UsMb3oi5Jxf+/dJ
         1hPl130v2UHBfp/DSCRt0UMWHsX/6q1IBoyjGqR49Z4h9saGMKbk8OpLGOIXKWyjFvOm
         pKQYH9cKtHGpb7mmL6yCSRwpBKWzX/O0CKNICLFAgc5X+0xWGcotCbJTwLOdkfRo5Kak
         Urv5Ytsq7POAUr2UFtMH3iUjIrLyLcz3xCBrLt74y50EnSCya7i8JQ/4KRbgaa2LFY4A
         S5ccPp7a4V7IPzuX/VdJ5DfOKw1EBA3NW7H2TXo2hvWHrNjHvuXuWvkK3cj1XBcU2iLU
         BOxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Ch1rDQiWCAUzNgQbuP8F5vS2DJxDg2OU04nBaxoOebg=;
        fh=+lTa2Mn8eBk9a1EVqShtBsAjNAQWqSaKKo+3pzHzQYM=;
        b=Uni+7b+LDTc5PVwMO0C4PlL6h+wvNeHYJc7sLZvcN50TWAeEbRKUCmvZxpQk7ehswZ
         NM5BkdwJb8H/yXJif2EojrGaM0toWJ7EJ9biKWRFo6OUy/OJDGHNhd44hdEk0ftI4Na6
         glm9hFtViYUA6xykvJbfNKCZAqTfRssymj7oVBbxk4Ty0v3LlqIdEYVvR48Ozf1KXgky
         5T0mUxMYC/oiZdypcISehYklmjcb0AEd09DwsDdpIhJ2Qj8L1AhXFJGEmhPxuglp0rCy
         adKoYRLuGlwQrJNf7pfT9yE4IsIyv+q1BieuV2A9e5RB0ycetSWuhzltaJgbtV3lh3Ei
         u85Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797521293; x=1798126093; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ch1rDQiWCAUzNgQbuP8F5vS2DJxDg2OU04nBaxoOebg=;
        b=QqlkJKCDGgZ9dEEWvPRY3AY9S9MvpzXfokP47N2CnaQ1txdn7eAO21KGjOUPhCgfxp
         NPv0qpgWb5U1OCVOVwkwl1zEw3acBFGjWHt/8M5m1N16kyF510O1vMKV+JwVUms5TUKM
         4Z8HzJl4YIS32fgCHAa6y+pEW0XFF0LaPX054=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521293; x=1798126093;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ch1rDQiWCAUzNgQbuP8F5vS2DJxDg2OU04nBaxoOebg=;
        b=rk/4oPK942Mbzyjxvmhn2dBY+6i6GqGvr+mStefW1nXoufZ8n5hAvKcz+ia0gGENPs
         +oVloop6ZjBCRvAJ1i+xsHhJOsfE/7WjqAbc1bDymOeB6DTz4CFcvwdo41s83thwleXZ
         2c3YxPQyQ+5ScWXANPIWj3EQirjRKtwH6fiOmyUfRC116eJeMwtsrwwjXwrJl0ze34DM
         LTlbwhBhYc29VAxEH7CftifD4tyB8BJeTkksksmnAMeJUEAH8VM/d9bsWousPTp7Omzx
         mDxudQgJnt8v8zmTtAV72imetFwzg4kzy8kpHk7zjJQcnYalWoenMl/qZmXmQT3euFuM
         MesQ==
X-Gm-Message-State: AB4q+uFE6AfscxZ+46b/g/xFesqMPdw/FCDAwSkgsar6a/hJJLqWe5TQ
	SP0AMZJPhYUU7YwbogCOIYpWpOrDa4UiFtHpwvGyWovH2yzFXS9CilA4xZ//gxj6LD8+BZ+eBl/
	uS9g+mnl5qhgim1OTjbAM8vSBXny6MU4Odw9BdgAt
X-Gm-Gg: AZFdTZcFORzaQoT9LbKmBM4tmAsC9EkJ2rFYJYgDeUy7OEhb1mgpNUf/0PvfMf8T2cu
	W313TvaQu45f4JxyHC55Kmh4bF/KzM3L6NI97X7sp/+O4yInEwT2YZ7M+2FlIpxDlNyB1dkZRwd
	SphpWbuPoD0K00PHvZaBWTb8p0gjt5KCmhglmYZs8JJEaaG5FTElgFG/khxCo+8mH33IfC0wtsS
	yr5ck1jvHdOz/Mv/qle7ATnW9toiBy8utj8G/sEDyigGpDWpL5Hy2pnVWU7LmniKjYNowMjjaDc
	fuBLtrZhAueFZGVB0DHD7ez91MQx5EjOVhZjfA5QgcUJn2VJY2HjsGv95Btcb8DaiX91U2rRJ6X
	SfMVAaDJfLhQM2qFCHSr5d6m3IrDYNCShWX2O3H7KIBSkTYDEcCYt31G7Ay6Jwbsk3211WnTJWE
	o9zQi2vJtGuq1ZlTos
X-Received: by 2002:a17:907:7b8f:b0:c56:8583:6322 with SMTP id
 a640c23a62f3a-c56a3786fcdmr166444666b.39.1797521293036; Thu, 17 Dec 2026
 07:28:13 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:28:11 -0800
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:06:28 -0800
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261204153756.1926794-2-dianders@chromium.org>
References: <20261204153756.1926794-1-dianders@chromium.org> <20261204153756.1926794-2-dianders@chromium.org>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 07:28:11 -0800
X-Gm-Features: Aa3M54rn3HaNNaLogjks03d_nb2FNVhTod-R8O1qDhIzFpACuYhVe6Y5avw5K3E
Message-ID: <CAFLszTjCecy0G8vtqhYuiWEXpPVxG=+vRiQ5GgZRj49QEFXdPg@mail.gmail.com>
Subject: Re: [PATCH v5 1/8] libfdt: Check NUL byte before memcmp() in fdt_find_string_len_()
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
> libfdt: Check NUL byte before memcmp() in fdt_find_string_len_()
>
> In `fdt_find_string_len_()`, commit c954f9dd8357 ("libfdt: Speed up
> fdt_find_string_len_() with memchr()") bounds `p` by `last = strtab +
> tabsize - (slen + 1)`, so `p[slen]` is always within `strtab`.
>
> Check `p[slen] == '\0'` before `memcmp(p, s, slen) == 0` so that
> candidate `s[0]` matches whose remaining length to `'\0'` is not `slen`
> skip calling `memcmp()`. On a real 855-string (11,259-byte) Qualcomm
> DTB `dt_strings` block, this cuts `memcmp()` calls during table
> construction from ~187k to ~14k (~20% faster overall at `-O2`).
>
> Suggested-by: David Laight <david.laight.linux@gmail.com>
> Assisted-by: Gemini:gemini-pro-prerelease
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  libfdt/fdt.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Simon Glass <sjg@chromium.org>
