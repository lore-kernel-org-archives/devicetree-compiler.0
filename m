Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398709;
	b=yCe2YWubqgUEz9nuydnH9jdMDyj0wvndgaUmTQ4lANZ1F0v7sDXck4q9J3lk9OnwQAML
	 KpZz+ggYsE3HX/jAgSRZ7iIlamCWplbYIJ1aBaUD2GqpkMfbqB2bdZUp/4J+hwYkZ/420
	 UuqPg5sSb2CuMzrlKINs7vy8gDL3IJboF358UFpMb18Qq9BQrTpQR/rZU17gp7+/R6cqc
	 sHoQgMmQzJc7o/yQDEalBaoBup+gpE56WaH0UI8/SFbG0g9VwPPYLrOcCQZ6uEU+FQFbx
	 EX4tobuHkFmnbWykSlBw3HrQLwcYIwFqpROk9YRhM5CQVLtH2E3Rb8WB7YJiaCSqJIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hNtsEHPacsFklPubnHlffuFrfpvp/TB9VlxSM9mmR04=;
	b=GIFXadHLJ+XLkWiogaoErS97uvZtciUzWbZ23pHSw5Z92NpDK6zGs5LYzRwRKCnvQzCp
	 /hnmdMxPu6eM8tGP/3x+eyxNX9ElICBijkLEta6x0XbWZS8JTs6dKtgitx1w+HtCZg5fp
	 0Ipw5H91gB/ve3GmIzTpaDx06g0F4qL9zn6Fi/6lckXzQrU2yWArQfENjoZ8KCWpdwj2I
	 +uZ8c1FHI6hZt9t2vh9Ne+o8zyUnuQyyljND1nSrD4o2Mxl53eOWFPiL3/qohUGlK5XYY
	 g6/jmT6zWzeEK/BSWRpALFDpCvzVw7gmp+gx81U09/art+2XaL3RvCUUPArNa+MVkIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="PQ/MQ85/";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C2C606A337
	for <Devicetree-compiler@vger.kernel.org>; Fri,  4 Dec 2026 15:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C2C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PQ/MQ85/
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3282db206d3so2259990eec.0
        for <Devicetree-compiler@vger.kernel.org>; Fri, 04 Dec 2026 07:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796398707; x=1797003507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hNtsEHPacsFklPubnHlffuFrfpvp/TB9VlxSM9mmR04=;
        b=PQ/MQ85/iV470UwVH896iWrmReWPd57dgJ47QXEju9tPs7N7HoKOeAzo2aeHMcbh7u
         ABQpGc/jKoNetESIYb0zjwJISgr0gWLjwBxhtVk2ucvMGMyJ2DPILC3VO1v+TaEANqBp
         RnK55yyuT5BAhqBPxOuePLuwK1HN0XOXH1+8U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398707; x=1797003507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hNtsEHPacsFklPubnHlffuFrfpvp/TB9VlxSM9mmR04=;
        b=uGcx7ajKSlBxZmI7lEK73e7I6XtHLRueO6dFvcwQNqsDW/LLcrcylXfG3Fq68HBYNI
         KkH3kJctymj+sTY/20vzmn4ATJRxIbqha4TbfzbpGeM39DPQ5Za96ARrGN8VE4i+1DXF
         Wx5LecyN/gb7PzXnjMoCDVE+YnzVTGklGALVxkv/8pLMFnE3Al+ezKku0lazOCHzsmBr
         txCh4I+t5pbfMGIQq6LuNzH5RE+Zk5fnmW/0dnTU1k8p+carj1u2+44JnPzsCQYGBA/d
         kjzpgIfwLEC0ufxj5yJuPJNyvAX9TrVU7gMSYoAj67br7gkbWXj7KQC7DxiCMDdEcTBA
         WaTQ==
X-Gm-Message-State: APuU4Z9+7TrhMjqJmGK5YXUTgTwFvHVKJgZihRmt9O8rZ9TkXn7Hk+gI
	lkdNjEIgyj6Fr03GXtsIqBJWmAGZ5NefAP6iK5xl2G2hrzgd/fYTU4pB11LpV0aa4ve7fV3v8Bj
	2I44=
X-Gm-Gg: AZFdTZfBqfqloY/h4cwkMvqQw7Z1k7qh1Q8h+E5Hi6EBN8BoF86waVjR2550qXeNM6B
	DB2c1qFs7/ytNzqhjXQ7vELjEnGc/0O59OH6z78NIrb5ol4FSkEsHbd/AiuhY1K7VVADU7Y3JTp
	/Hu8lUpN9N9SoKGIHeHDA1guDrgqTe4VxNfiVQ/Y/he3AfyPW6f3YtCaWW9VL5MhXpJj/L9YXsd
	4+1366IPsxiFQnbW9+UVVg0n4agYy5VCdZKkBOMjuZfQ75lTlxS2T3JVrjCdlFoOAaHZY0/5JrH
	4KYIxh3UrbAsoQ8N6HnDR861uA8RnecJI+ETAUS5s7YEJHr2MhwKnQSKa0COA5iqz5+6YH97jhH
	09Hdq+ew60Y0GFw88gD94K8pZuLlCndwYMpW3HNmgZBGV3MsvX9In3fVO9xcn3ABPsO5tdlrbDr
	nvzWonwDEgWs5XCbORNXhXIxLeuPEz6f9elbLrl9SmSA0pLs/EDzz2JUEhROrY3/RQ2TuqS23zC
	OOmiI2C/F2WRr1Io7pekcMlQn5iBu9gUiBfaVifr8DznOqPJ+mZquCPcOsiPtArrwUDGTRLdfKT
	3lnSsj8x9gd7a/xOhYI/6WMcNilviyWuhjv1MBBBdMgSSZskj9QxHcabjXlJvARWOXoRlSQiMMm
	0k1oBIbwHEK26
X-Received: by 2002:a05:693c:63d4:b0:386:e392:5031 with SMTP id 5a478bee46e88-387520db8fcmr2128240eec.14.1796398707274;
        Fri, 04 Dec 2026 07:38:27 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:fba:375a:d40:ff68])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm9518875eec.8.2026.12.04.07.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:38:26 -0800 (PST)
From: Douglas Anderson <dianders@chromium.org>
To: Devicetree-compiler@vger.kernel.org,
	David Gibson <david@gibson.dropbear.id.au>,
	Simon Glass <sjg@chromium.org>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Devicetree@vger.kernel.org,
	Konrad Dybcio <konradybcio@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Brian Norris <briannorris@chromium.org>,
	David Laight <david.laight.linux@gmail.com>,
	Julius Werner <jwerner@chromium.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Chen-Yu Tsai <wenst@chromium.org>,
	linux-kernel@vger.kernel.org,
	Douglas Anderson <dianders@chromium.org>
Subject: [PATCH v5 1/8] libfdt: Check NUL byte before memcmp() in fdt_find_string_len_()
Date: Fri,  4 Dec 2026 07:36:38 -0800
Message-ID: <20261204153756.1926794-2-dianders@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261204153756.1926794-1-dianders@chromium.org>
References: <20261204153756.1926794-1-dianders@chromium.org>
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In `fdt_find_string_len_()`, commit c954f9dd8357 ("libfdt: Speed up
fdt_find_string_len_() with memchr()") bounds `p` by `last = strtab +
tabsize - (slen + 1)`, so `p[slen]` is always within `strtab`.

Check `p[slen] == '\0'` before `memcmp(p, s, slen) == 0` so that
candidate `s[0]` matches whose remaining length to `'\0'` is not `slen`
skip calling `memcmp()`. On a real 855-string (11,259-byte) Qualcomm
DTB `dt_strings` block, this cuts `memcmp()` calls during table
construction from ~187k to ~14k (~20% faster overall at `-O2`).

Suggested-by: David Laight <david.laight.linux@gmail.com>
Assisted-by: Gemini:gemini-pro-prerelease
Signed-off-by: Douglas Anderson <dianders@chromium.org>
---

Changes in v5:
- New follow-up patch checking p[slen] == '\0' before memcmp() in
  fdt_find_string_len_() (David Laight)

 libfdt/fdt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/libfdt/fdt.c b/libfdt/fdt.c
index c7cedfba7815..403063787873 100644
--- a/libfdt/fdt.c
+++ b/libfdt/fdt.c
@@ -358,7 +358,7 @@ const char *fdt_find_string_len_(const char *strtab, int tabsize, const char *s,
 
 	last = strtab + tabsize - (slen + 1);
 	while (p <= last && (p = memchr(p, s[0], last - p + 1)) != NULL) {
-		if (memcmp(p, s, slen) == 0 && p[slen] == '\0')
+		if (p[slen] == '\0' && memcmp(p, s, slen) == 0)
 			return p;
 		p++;
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

