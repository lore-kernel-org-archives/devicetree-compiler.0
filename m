Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798645259;
	b=j7Wn3yQRW2weRpuoZOU8Mq7n1klrq2w5JZd82RZyUGFPnLZwjimlYTIZD3LqCK36+Pi/
	 /Ab6s0QqUlpuIqA24jTxnH2WSBHpgqg1PEZ8+TQsXzuYtsyedjnMKlYqAP/hDik3wIF1R
	 ZI7+xNzt8wD9YRDOYm9YR9IPbS+lwIkqm7wvWj8la1FA8d0p7TGU4vWaO8qZ+DUC3oPZk
	 FIehnTMq7akvUbjLYC2yEdbfqkrp7qp70WkvZUQ+YpcTTnSoT6ACD+SvNpoUM9JsWFVwf
	 up3I9FLMrl5OOKe3gTU+n70uig53PNrl0EvFc4+R5kQDID5bFBFU+sEpk2Mj7g44Caw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=VXSR2X+Vyd6D9ZhP9mgXhUBYJlCwAybjL7o9QyAjDxc=;
	b=Me5R5mY+tEi7xaNQeQt+daB7dJxwANHxcxN3AjEu5Z0eeK4hUmGUQ9oWNoth0EUXBfY4
	 l0NJ+wd6xYuqRhs37lu0X9mHW6VsQrkiscJkL3aO0frxDxtwc8f7+b3oSsTH16wXZ8dsr
	 87fVHVXq2WW1xv2ucqhibTRj0Tn0KVZxox0SjGZ0OaPeYt1RT7YpC8jq5P69XLw6zgmfP
	 bxpktlaUTCcK+gW5klLCSj45z6KwkxM9M10LpD7ph1HL9AozAEnZvEr/9frGqgK8W1tKy
	 Rzzr7Jv+rp+HS+OrW43dhtnOd/gtwgdPk4sM0BL6mRrKXV4GLdWdRVGTe6xVXdRCCrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yqVCV6hA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 101A3606A31F
	for <devicetree-compiler@vger.kernel.org>; Wed, 30 Dec 2026 15:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 101A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yqVCV6hA
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5a7fbba3ecso192716166b.3
        for <devicetree-compiler@vger.kernel.org>; Wed, 30 Dec 2026 07:40:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798645256; cv=none;
        d=google.com; s=arc-20260327;
        b=gkfHyFeYrcu/aO3WivQMeD0ZMHMnH6ThC/y1D/CT3F4DKwTfDdJi8ist7qrA6hhQ60
         O7krsvcCqBpjNvSQDkSnchaNPlZGu89OomP8AmHAXU5E/gQoaS2BuO1F0zmT/zTJWRnd
         wKLlSMUxDdlqLkrdI+Aev0iS/DAe/FHHTCO4D0bDFXp9hJfMv6pa+2PjFoEKRj3R0CiC
         025vyuzOoun5FVz0AEJdBAmSY+B6jEynNiCfve11TWwmSfQdpLFg2dw0qfJbKnGPJ9Wp
         +yUK4cIussQDPYqtsBS8KFjkfDU6GlPRVF1mSPSfNGU0t+Ui2JEVchXNDhERBpoMzLv5
         BoLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=VXSR2X+Vyd6D9ZhP9mgXhUBYJlCwAybjL7o9QyAjDxc=;
        fh=WJI8lIJczBhQxuE5ldt+v9qD5oXHk8BbGNwjbwnRKzM=;
        b=T+S9FHkjb0MO48wfen1DVza+ny4RpC4yXpVvVFPeSO6SIQFAvYUgljp4c3OiSiR04j
         L9Lc1vASxMbMzMN7c/JA9rTWnsIV7Kq9fgFK6U1JNZVR87ulrwEYOfIrwGrqtrKI2ezN
         EmIylwSIUdj8tt3HxnIdBXjAyfRM/cRlvLBzXddnHL18/1dSl+XcF5/ohmmSuzgttPbZ
         aM4BIebXgXPpBdwTVqm4b2/6ea36GJ29MHrQhd5WD8tKuQpXMjjdfS4goiNe3VSSVxoQ
         XJkQGz3rST9kUvyih3APtpGe1W4xEKAOdKT+FfCNEkbJ9fWidj7q9eKg/z0IeGxOTfex
         yueA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645256; x=1799250056; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VXSR2X+Vyd6D9ZhP9mgXhUBYJlCwAybjL7o9QyAjDxc=;
        b=yqVCV6hACeFbIDJoJXx61xEljdM/EtoN+DherZneijNagcoZZxiflJWsuI6Y7BVA2k
         83/L2cjZcqZDuuy2tYf7w+BxgsQF9fEXR637cjRzxILu85rMyfhcYhOo18Ck4rRiv55J
         yg/lRbGEG2Ird3SiabZuoVWB5QDtLgls6zviSJvyZhYWoFVB567xmhegvWST/ih1yqC2
         xqAiOUwyT1hvIzR/1g1aY+Gp0cuFmv4IdaQLfoIcKL6qQiNYvMHqgDWGkdV5VfCBsfNa
         bM2XVaruifyxs9sFfOeis3wqHL5yRi3kXnvd4DDZJWzerotWGUmVz+e8ydYwgQRmNwo3
         8W9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645256; x=1799250056;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VXSR2X+Vyd6D9ZhP9mgXhUBYJlCwAybjL7o9QyAjDxc=;
        b=oAcMtpRGUUvVJ0DRamE6KQdFREF2d1dgubR5TTcnemqP34BJCx5SOtAFYF8c3nZeeS
         baR15k36F2k7HKTqRzdBHzxbNiWcF2zrm7JiRPuEj5TfUmkmqmqtMBWObb1n8KNGn8PE
         CH0rzolZyENeUPAHcK86dkzC8DjXam4gPdtJZZbpOi/BgybC8GqCs6dIOHAKAxSiWCA4
         bDBiqhLIFtHJ4h5fra6xmehiUoTBTlPRimnvxcnp4L2fQBV8NT/MQwunRQEtabCdTReI
         Cp9N8dEcoXJIL9AHAAjAIOqquPHpe7aufcCLIC9eoSiYCAuWsaIkd5fQ38Ay8c3lumQ4
         oqQQ==
X-Gm-Message-State: AB4q+uF0uSyXsoUyLXxaiorKDrB2wgGLj/5vpeiazSM8wwS+JB6B2Fbh
	WqpdNokuj/ZPPsSmbFaf5dLREtfiyvD14WLvezv19pJv4aUYAanXyERX6K34pldsq1cUg3RpN+w
	OY0pUqdGSUTLGO3mHY6FpA/sGNrsddID+rmoj/zcOhQ==
X-Gm-Gg: AZFdTZdRNb5BlrBe4gOukcWnIN7p9wyz31uCGmp9wAjwy4wLPC0JCIDzWUu83Ai0jWW
	sIe23HLXaqkUu/d3aaxKZ61NKVa5flOzJvX3ZwV0LSLxNbXrOfusd1qJOtLfdb5lC3b2ZxMv71Y
	sBye1CTYHjd4xUPpFK/um2RJGty5xjwpEnB7b3K7RCtcGyPD+dSedo8BfvvJa+0KrBtZbZFltoL
	T41+Urkn5vdJ2CZP2X4mXjKKH3tHNjkV1G7rPIjcdyPZqxVMS6/jwkjcR7i74+FfCF5cLqqNoUv
	fFeVRJHGRuEzt4x/PCxc1v1/8BjlKLhZfK2fi/XBm2IIAKzikxnSZ+Ww/A3c1hAGj05uHHL+kb+
	sCSk2mblSwdEV8sw64OLnydaBhbcdsrXTetvVKJIaiXdrieB7wmvgPM1w
X-Received: by 2002:a17:907:3e0b:b0:c59:8939:43e4 with SMTP id
 a640c23a62f3a-c59ea811697mr1590248366b.19.1798645256126; Wed, 30 Dec 2026
 07:40:56 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 30 Dec 2026 15:40:55 +0000
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: suoyu suoyu <suoyusuoyu223@gmail.com>
Date: Wed, 30 Dec 2026 15:40:55 +0000
X-Gm-Features: Aa3M54q6paMEP5xFLs3MSwd5wyYnSDTSlCUnvPpFU6hRB1xX06LhMbx2Ac0zqTA
Message-ID: <CADSKtn80CCQQp0HhpQ06pkV7NEwYORk3toGd9EW_mVjut64ybw@mail.gmail.com>
Subject: [PATCH v2] libfdt: avoid rescanning properties in phandle lookups
To: devicetree-compiler@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: suoyu <suoyusuoyu223@gmail.com>

Looking up both phandle spellings separately and advancing with
fdt_next_node() means a node without a handle can have its property
list walked three times. The property accessors also revalidate
individual tags. This affects both lookup by handle and the maximum
handle search performed when applying overlays.

Split out the tag walk from fdt_next_node(). Track the next unread tag
while looking for both names so that advancing to the next node skips
properties already processed. Keep the first occurrence of each name
and prefer a four-byte phandle even if linux,phandle appeared first.
Continue to validate each property with fdt_next_tag() before reading it.
No index or heap allocation is needed.

On bcm2711-rpi-4-b.dtb (325 nodes), a missing-handle lookup or a max
scan decodes 1,753 FDT_PROP tags instead of 8,346. This counts
successful FDT_PROP returns from fdt_next_tag(), including rechecks.

Exercise both property orders, a wrong-sized standard property and
a shadowed legacy value in the existing get_phandle test.

Codex (GPT-6) identified the existing performance notes, produced
the implementation and exercised it with a C test harness and
the DTC tree1 tests under an emulated Linux guest.

Assisted-by: Codex:GPT-6
Signed-off-by: suoyu <suoyusuoyu223@gmail.com>
---
v2: Resend with shorter diff headers and context to prevent mail
    wrapping. No code or commit message changes.

 libfdt/fdt.c             | 23 +++++++---
 libfdt/fdt_ro.c          | 96 +++++++++++++++++++++++++---------------
 libfdt/libfdt_internal.h |  1 +
 tests/get_phandle.c      | 43 ++++++++++++++++++
 4 files changed, 121 insertions(+), 42 deletions(-)

diff --git a/libfdt/fdt.c b/libfdt/fdt.c
index c7cedfba7815..c3492a72a820 100644
--- a/libfdt/fdt.c
+++ b/libfdt/fdt.c
@@ -277,15 +277,12 @@ int fdt_check_prop_offset_
 	return offset;
 }

-int fdt_next_node(const void *fdt, int offset, int *depth)
+/* Start at a tag boundary and leave the cursor after the node name. */
+int fdt_next_node_(const void *fdt, int *cursor, int *depth)
 {
-	int nextoffset = 0;
+	int offset, nextoffset = *cursor;
 	uint32_t tag;

-	if (offset >= 0)
-		if ((nextoffset = fdt_check_node_offset_(fdt, offset)) < 0)
-			return nextoffset;
-
 	do {
 		offset = nextoffset;
 		tag = fdt_next_tag(fdt, offset, &nextoffset);
@@ -314,9 +311,23 @@ int fdt_next_node
 		}
 	} while (tag != FDT_BEGIN_NODE);

+	*cursor = nextoffset;
 	return offset;
 }

+int fdt_next_node(const void *fdt, int offset, int *depth)
+{
+	int nextoffset = 0;
+
+	if (offset >= 0) {
+		nextoffset = fdt_check_node_offset_(fdt, offset);
+		if (nextoffset < 0)
+			return nextoffset;
+	}
+
+	return fdt_next_node_(fdt, &nextoffset, depth);
+}
+
 int fdt_first_subnode(const void *fdt, int offset)
 {
 	int depth = 0;
diff --git a/libfdt/fdt_ro.c b/libfdt/fdt_ro.c
index 05903e39b9a8..c38331622ef1 100644
--- a/libfdt/fdt_ro.c
+++ b/libfdt/fdt_ro.c
@@ -121,27 +121,67 @@ static int fdt_string_eq_
 	return p && (slen == len) && (memcmp(p, s, len) == 0);
 }

-int fdt_find_max_phandle(const void *fdt, uint32_t *phandle)
+/*
+ * Start just after FDT_BEGIN_NODE. Leave the cursor at the first tag
+ * not consumed, so a tree walk need not rescan the properties.
+ */
+static uint32_t fdt_scan_phandle_(const void *fdt, int *cursor)
 {
-	uint32_t max = 0;
-	int offset = -1;
+	const struct fdt_property *legacy = NULL;
+	bool seen_phandle = false;
+	int next;

-	while (true) {
-		uint32_t value;
-
-		offset = fdt_next_node(fdt, offset, NULL);
-		if (offset < 0) {
-			if (offset == -FDT_ERR_NOTFOUND)
-				break;
+	for (;;) {
+		const struct fdt_property *prop;
+		const char *name;
+		int offset = *cursor, len;
+		uint32_t tag = fdt_next_tag(fdt, offset, &next);

-			return offset;
+		if (tag != FDT_PROP && tag != FDT_NOP)
+			break;
+		*cursor = next;
+		if (tag == FDT_NOP)
+			continue;
+
+		/* fdt_next_tag() has checked the entire property. */
+		prop = fdt_offset_ptr_(fdt, offset);
+		name = fdt_get_string(fdt, fdt32_ld_(&prop->nameoff), &len);
+		if (!name)
+			continue;
+
+		/* As with fdt_getprop(), only the first of each name counts. */
+		if (!seen_phandle && len == sizeof("phandle") - 1 &&
+		    !memcmp(name, "phandle", len)) {
+			if (fdt32_ld_(&prop->len) == sizeof(fdt32_t))
+				return fdt32_ld_((const fdt32_t *)prop->data);
+			seen_phandle = true;
+		} else if (!legacy && len == sizeof("linux,phandle") - 1 &&
+			   !memcmp(name, "linux,phandle", len)) {
+			legacy = prop;
 		}
+		if (seen_phandle && legacy)
+			break;
+	}
+
+	/* A four-byte value needs no realignment even before v16. */
+	if (legacy && fdt32_ld_(&legacy->len) == sizeof(fdt32_t))
+		return fdt32_ld_((const fdt32_t *)legacy->data);
+	return 0;
+}

-		value = fdt_get_phandle(fdt, offset);
+int fdt_find_max_phandle(const void *fdt, uint32_t *phandle)
+{
+	uint32_t max = 0;
+	int cursor = 0, offset;
+
+	while ((offset = fdt_next_node_(fdt, &cursor, NULL)) >= 0) {
+		uint32_t value = fdt_scan_phandle_(fdt, &cursor);

 		if (value > max)
 			max = value;
 	}
+	if (offset != -FDT_ERR_NOTFOUND)
+		return offset;

 	if (phandle)
 		*phandle = max;
@@ -522,18 +562,10 @@ const void *fdt_getprop

 uint32_t fdt_get_phandle(const void *fdt, int nodeoffset)
 {
-	const fdt32_t *php;
-	int len;
+	int cursor = fdt_check_node_offset_(fdt, nodeoffset);

-	/* FIXME: This is a bit sub-optimal, since we potentially scan
-	 * over all the properties twice. */
-	php = fdt_getprop(fdt, nodeoffset, "phandle", &len);
-	if (!php || (len != sizeof(*php))) {
-		php = fdt_getprop(fdt, nodeoffset, "linux,phandle", &len);
-		if (!php || (len != sizeof(*php)))
-			return 0;
-	}
-
-	return fdt32_ld_(php);
+	if (cursor < 0)
+		return 0;
+	return fdt_scan_phandle_(fdt, &cursor);
 }

@@ -761,26 +793,18 @@ int fdt_node_offset_by_prop_value

 int fdt_node_offset_by_phandle(const void *fdt, uint32_t phandle)
 {
-	int offset;
+	int cursor = 0, offset;

 	if ((phandle == 0) || (phandle == ~0U))
 		return -FDT_ERR_BADPHANDLE;

 	FDT_RO_PROBE(fdt);

-	/* FIXME: The algorithm here is pretty horrible: we
-	 * potentially scan each property of a node in
-	 * fdt_get_phandle(), then if that didn't find what
-	 * we want, we scan over them again making our way to the next
-	 * node.  Still it's the easiest to implement approach;
-	 * performance can come later. */
-	for (offset = fdt_next_node(fdt, -1, NULL);
-	     offset >= 0;
-	     offset = fdt_next_node(fdt, offset, NULL)) {
-		if (fdt_get_phandle(fdt, offset) == phandle)
+	while ((offset = fdt_next_node_(fdt, &cursor, NULL)) >= 0) {
+		if (fdt_scan_phandle_(fdt, &cursor) == phandle)
 			return offset;
 	}

-	return offset; /* error from fdt_next_node() */
+	return offset;
 }

diff --git a/libfdt/libfdt_internal.h b/libfdt/libfdt_internal.h
index eefea2a3ccf3..5c8554ba0dfe 100644
--- a/libfdt/libfdt_internal.h
+++ b/libfdt/libfdt_internal.h
@@ -22,4 +22,5 @@ int32_t fdt_ro_probe_

 int fdt_check_node_offset_(const void *fdt, int offset);
 int fdt_check_prop_offset_(const void *fdt, int offset);
+int fdt_next_node_(const void *fdt, int *cursor, int *depth);

diff --git a/tests/get_phandle.c b/tests/get_phandle.c
index 157b522d07f3..069487a6c2cd 100644
--- a/tests/get_phandle.c
+++ b/tests/get_phandle.c
@@ -51,6 +51,48 @@ static void check_phandle_unique
 	}
 }

+#define CHECK(code) do {						\
+	int rc_ = (code);						\
+	if (rc_)							\
+		FAIL(#code ": %s", fdt_strerror(rc_));			\
+} while (0)
+
+/* Conflicting values make the choice of property observable. */
+static void check_phandle_precedence(void)
+{
+	uint64_t fdt[128];
+	uint32_t max;
+	int offset;
+
+	CHECK(fdt_create(fdt, sizeof(fdt)));
+	CHECK(fdt_finish_reservemap(fdt));
+	CHECK(fdt_begin_node(fdt, ""));
+	CHECK(fdt_property_u32(fdt, "linux,phandle", 10));
+	CHECK(fdt_property_u32(fdt, "phandle", 1));
+	CHECK(fdt_begin_node(fdt, "standard-first"));
+	CHECK(fdt_property_u32(fdt, "phandle", 2));
+	CHECK(fdt_property_u32(fdt, "linux,phandle", 20));
+	CHECK(fdt_end_node(fdt));
+	CHECK(fdt_begin_node(fdt, "fallback"));
+	CHECK(fdt_property(fdt, "phandle", NULL, 0));
+	CHECK(fdt_property_u32(fdt, "linux,phandle", 3));
+	CHECK(fdt_end_node(fdt));
+	CHECK(fdt_end_node(fdt));
+	CHECK(fdt_finish(fdt));
+
+	check_phandle(fdt, "/", 1);
+	check_phandle(fdt, "/standard-first", 2);
+	check_phandle(fdt, "/fallback", 3);
+	offset = fdt_path_offset(fdt, "/fallback");
+	if (fdt_node_offset_by_phandle(fdt, 3) != offset)
+		FAIL("Failed to find the fallback phandle");
+	if (fdt_node_offset_by_phandle(fdt, 10) != -FDT_ERR_NOTFOUND)
+		FAIL("Found a shadowed linux,phandle");
+	CHECK(fdt_find_max_phandle(fdt, &max));
+	if (max != 3)
+		FAIL("Maximum phandle is %u instead of 3", max);
+}
+
 int main(int argc, char *argv[])
 {
 	uint32_t max, phandle;
@@ -82,6 +124,7 @@ int main
 		FAIL("failed to generate phandle: %d", err);

 	check_phandle_unique(fdt, phandle);
+	check_phandle_precedence();

 	PASS();
 }
