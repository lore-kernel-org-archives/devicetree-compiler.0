Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798632467;
	b=VP9yffV8JTZEhDfJ5ocA7kDpPMW11PIqGfGOasS24oSrAngcYD6HymJ+HEKua/FMAKiZ
	 UYjb4nJFwnL10Sh1JNA37+a/ju0QCct8oatWHPwKrirXftq9n1/vz9l3sBg3DDcSpajnP
	 LkJR/WWfIM36BmaLbqYeW/0RxFW5YHLBQ7T2HpcUzUk04EUEMgMJdESPWDNe+tVJGeUud
	 EYdh2W9zmtfHS/dXEYx82TZ36qYOTc5lX5pQijudXODqkDkSj5qv4dkY2DubTmWy0I6d6
	 XD1Rs8HF69W9ZhTAX8TNNO3RdJbDKUtiuch7PozrtzjCt7mQvhBtGW0X87xsU0+5qPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=9kgpe6Z80U/wBBBD/Oy7w6dEc2MZUSkrjL5EHceKeB0=;
	b=k+7BLGaXNPGzBReni2smWiD51JWYAVErqA9YmVC3zUM5muPmTyz4IqszjenSS6K0vaMV
	 a/LaHXTGhNBdKkD7pr8lXh4NPIWWE4UZWd5ypJwMJhkVhK6X7z533nVtH2b1WrIIaBI7G
	 a1FNIvlZ4p+NHGuh1whng1HQla+f/YGnsSIlaLrS7Rm+in5GSUvVJtlnZ1PJNllthN2UZ
	 3g8EWflFYAVZvWY+pq86sR5qXDjrcxX0bIbx+zIAwFI3oTWk2N51/zkjqIJPuvpoh/zaa
	 6ji4Poh/pyLUvCFHzhDDEwNgdn+Enwt7TUvxG5x+LkgVtfvzIQsVTldbmrqj5o8Ne7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="C7wcj0/S";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8828606A31F
	for <devicetree-compiler@vger.kernel.org>; Wed, 30 Dec 2026 12:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8828606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7wcj0/S
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5a89895a1dso133406166b.2
        for <devicetree-compiler@vger.kernel.org>; Wed, 30 Dec 2026 04:07:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798632465; cv=none;
        d=google.com; s=arc-20260327;
        b=hvCj5r7UQCOzXqwJBDxT3Lrvr0dbEuZfEnwh/RasW9FqE3CLCVzDbNOE9QajSMwCUj
         xpybk5x5ywfx5MkAe0BXL+mDsn0gFP5d2Frc4mz1iFtCk6NYUoMsnxPV5+DXAJyPmFAv
         UWX0y8ajYmaLAz5LZsK3Nt3Lxk2bDIOc2G9QHYQUmVDxHadpz+1eU9yQcGR6xrjdq66h
         IzLW3zpe0a0mveVrKP2/eHdII7bqF1/oP0ID4WbaFgV+py2UIEWoOl08TpIkN/Ev1rAZ
         9mAEeoKxKceBCZAbSbHD80bYp6GHcGXdOwLVGNKo/IkxOYd4UaHViOQ6ncN/IWDZSVvr
         /Vcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=9kgpe6Z80U/wBBBD/Oy7w6dEc2MZUSkrjL5EHceKeB0=;
        fh=WJI8lIJczBhQxuE5ldt+v9qD5oXHk8BbGNwjbwnRKzM=;
        b=OWD+unHFNiJoEYp0YXHxMCJlGQyGnpkT3I6cCpua/thT++obqzoyNPsFMhdXeN+m+z
         5f+X8k7Lym3SPAVuA0R8c1QJ3hKkOWenAFnh6kPHaBMoW+GJy7/nkDkELxqkhcZ2J5uq
         ernBN82I7nHD5QdFGwQRXlBgTNQEv+1syrhZuJdWXxPApXGVTKagg8bkG/FrqzIN4/44
         ScEEj93Krvs/UOaxBKBIhs9JJB12OnoEVqbL99mvzzDyjZO0MyEN/7gm0+4Vglvoitx4
         b/FP5RK6KK2o2sic4gGRXtAP2265cCHxZG0t3sp5qhYutPQ3LyXJ7IwZ88h4B3lGFSxT
         VhAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632465; x=1799237265; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9kgpe6Z80U/wBBBD/Oy7w6dEc2MZUSkrjL5EHceKeB0=;
        b=C7wcj0/S116GG1IuH1MDiDKAJrC3NKn3nQx+pgBgg960Y1wFFmD2dsMnGSkcLGXgaR
         1Zt6x7jIl+WKosx8yUktrK1tH4n6CR6l513DnP4EttRAIfCW6INRPfhYhboZU4R+zJvC
         yg93WT/Iea1nyv6rjDMQie7Jx17s22CzmieMQgn5q2HE1UwfhcvKmIF0RfA3FOHhsdra
         mzHsAkpR9/4UBJsgj5jFuT+07i2WKlbUzKf4GMqS3lASuErq07pkdMdz/IsFcmIIRR12
         AXEQ46fOUlFp54T1qnWZQnAZGgAQV7pjogog5eqf8X0BlmKN97MwHWbxsybWQaIHluco
         ptLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632465; x=1799237265;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9kgpe6Z80U/wBBBD/Oy7w6dEc2MZUSkrjL5EHceKeB0=;
        b=Rhqgy1rxW71YbRq2UUmg99tYZrqkTGlVPwdGxQXBqCVAVVrTtSVktze5lyk4O0WC9o
         zPSCeQHXKwnlnWIGBZmqsm+Vk+tDoZ9GplM7E14MMCeFyYXhCM7loXr0JRNEbSRJBZ0p
         ntktqNo6NrfIVHoTrTzKS7g7Yyxkt3kPZbTyCcuAOWCYhgMizdPTi5Zc4WEsA63R1K8u
         xPrTioI02UpaytWJ1rF9UsYqNop37Bgtdkela1/5l6z8XeiuiNe9fP4DFl96E1nHipE2
         1QV8UasIf01h2+YeHVIh1HiEA/yaWRIhiTsT+IwgIs57/05Uy3K0Gu8OYle7bkyhztXP
         ZhPw==
X-Gm-Message-State: AB4q+uGccjQiMYM9lVTI9/WXpRDAkKjytBekFA/J4ovM4NKP0LGi9koz
	Pn01heX1XQ+PSr80dxGelpBnTMP95OKnvi4taZiWqPmlpcOoKMHzq8fO08fgCGF+ncqAew71K32
	Lpv08AqU2JBYxeH08SpeKoSGVY47wI9kwoT+6e76JzQ==
X-Gm-Gg: AZFdTZfXM+s9lp4IR36C6j9PfWQ9pjWlWZyF7SklAirqNoB2C5Nz4zI8s+cGtQsmfIt
	rqXtFeo0E0+wHbKm/eWhHHqFBmhjzSaAAc5D3pjJqo+/PEJDCQoOEqvi2+veu7DyzKGQqrppGCU
	DxzA/kr0a6HgK2DjL8S/IOBASeusoNztdi64/h34FyuKcvjT2aA01qoltiYzA1h5EmfCsA4Mf8q
	BxQxUX2nvWGeJdX5ohWlgZadro94P/eD7qZIR2LUKCPy6vwei96YcfKVopBkzo6ZsqOh0DfeXTM
	YFG8NqMT+fkGlrAE9v7ShlnTk7RlWJehEogMVeyYtyHsyhv77vD4OlVut7V56ryUR2aChZz26tg
	3lkaLrMUkQ3xOzlhfWYFDaQXr/wGBgWuWPeVnMbvilpTcIgxQyRdbX6oC
X-Received: by 2002:a17:907:859c:b0:c56:9465:ea0d with SMTP id
 a640c23a62f3a-c59ea5fd6f6mr1462694766b.4.1798632465049; Wed, 30 Dec 2026
 04:07:45 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 30 Dec 2026 07:07:43 -0500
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
Date: Wed, 30 Dec 2026 07:07:43 -0500
X-Gm-Features: Aa3M54pNGvVA7ZFJVfEmew8xBy0BRDTjSxEqUuYLDt406oJXqWzejryz33voVRc
Message-ID: <CADSKtn_EfuVthjvJ0sBh-JuLCuRoZY9LC2PhiFiaM=5xDFNFdQ@mail.gmail.com>
Subject: [PATCH] libfdt: avoid rescanning properties in phandle lookups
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
 libfdt/fdt.c             | 23 +++++++---
 libfdt/fdt_ro.c          | 96 +++++++++++++++++++++++++---------------
 libfdt/libfdt_internal.h |  1 +
 tests/get_phandle.c      | 43 ++++++++++++++++++
 4 files changed, 121 insertions(+), 42 deletions(-)

diff --git a/libfdt/fdt.c b/libfdt/fdt.c
index c7cedfba7815b9da2b6714cbee76008446bcb3e5..c3492a72a820e2451bf18b96678d5125aa33ed8a
100644
--- a/libfdt/fdt.c
+++ b/libfdt/fdt.c
@@ -277,15 +277,12 @@ int fdt_check_prop_offset_(const void *fdt, int offset)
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
@@ -314,9 +311,23 @@ int fdt_next_node(const void *fdt, int offset, int *depth)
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
index 05903e39b9a885923e59eac4059e3318afc2922b..c38331622ef10e9d0a7ad8164ce6939595827008
100644
--- a/libfdt/fdt_ro.c
+++ b/libfdt/fdt_ro.c
@@ -121,27 +121,67 @@ static int fdt_string_eq_(const void *fdt, int stroffset,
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
@@ -522,19 +562,11 @@ const void *fdt_getprop(const void *fdt, int nodeoffset,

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

 static const void *fdt_path_getprop_namelen(const void *fdt, const char *path,
@@ -761,27 +793,19 @@ int fdt_node_offset_by_prop_value(const void
*fdt, int startoffset,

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

 int fdt_stringlist_contains(const char *strlist, int listlen, const char *str)
diff --git a/libfdt/libfdt_internal.h b/libfdt/libfdt_internal.h
index eefea2a3ccf37f160a2ee4d218eed684f5a79808..5c8554ba0dfe2d213d6739769647ddbeed9b6022
100644
--- a/libfdt/libfdt_internal.h
+++ b/libfdt/libfdt_internal.h
@@ -22,6 +22,7 @@ int32_t fdt_ro_probe_(const void *fdt);

 int fdt_check_node_offset_(const void *fdt, int offset);
 int fdt_check_prop_offset_(const void *fdt, int offset);
+int fdt_next_node_(const void *fdt, int *cursor, int *depth);

 const char *fdt_find_string_len_(const char *strtab, int tabsize,
const char *s,
 				 int s_len);
diff --git a/tests/get_phandle.c b/tests/get_phandle.c
index 157b522d07f3f136b108bb852c1f110fa571bfe6..069487a6c2cda131b366f3b78696ceddc513528c
100644
--- a/tests/get_phandle.c
+++ b/tests/get_phandle.c
@@ -51,6 +51,48 @@ static void check_phandle_unique(const void *fdt,
uint32_t checkhandle)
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
@@ -82,6 +124,7 @@ int main(int argc, char *argv[])
 		FAIL("failed to generate phandle: %d", err);

 	check_phandle_unique(fdt, phandle);
+	check_phandle_precedence();

 	PASS();
 }
