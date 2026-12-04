Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398718;
	b=Go6Xlq2dv5GNWcXm7e7b0idsQFhV2S55egwFo6VJKn5oBPlK/GyWQnJzdY3Eh+Aoh14R
	 KXvdViWryZ5JqEe4GeL1n6ChwYd7hX6YIFCKUKp8ayHXD4OwIFQiPBYHzns3Gls66R6kq
	 Lz9OzRXeNN98f6qnZqYi2YOxAK9p/scl1cMPSxXxWUtwiUgmnxTO8PVFzEyZLrmEjcfyK
	 Fr5h1oZXPspbwR8TilxpY6JpHM7BfNqOiTzyMQ/Ip2WEFbEHe/Eqj4K+w+7AOK1GNZzFX
	 dv4kp2NNCVD0A9O7qhHka8FB9HpLxdKMu6JR4ESy11dHxorabtHsS8mzK8gQruo+EgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MxofkkNnQ00zjxFzf7Kuf/mEe6hxv2E7ue38tUZw0O8=;
	b=fiZ8+eBetk/Hb7FbJ9V2vEVteOwCkRZgVEbhYzgaxMr8IEHaxxYBXo3qgDQqhW91uBe6
	 XrlWbe46q8OhmN2bUMybaS92t9xhmqUYJMBqAOtvpzMHb1DeD738T9lFS3ZaW2js7u8Np
	 Zdq+M9Rf7PNOOVuEMqK+XeVI3oYwdgn0BjnI2J2+ZvuzoosZpxX/I+To40PwuOT0osBam
	 HST1Mr5GPvVcZ/yEHbY5oXPP4OzPl6gRCVrqF2UM9/pSkeHccys+5ecFyOSYsQRS0VB37
	 Vz/WDsxMzB7TwhYlVnDkavaybQqUEgx0i1DAoL/Qo12D4gQ8YZo8NrYbArO/61W9GSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BtxQ50Zs;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C83606A693
	for <Devicetree-compiler@vger.kernel.org>; Fri,  4 Dec 2026 15:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C83606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BtxQ50Zs
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386d1859e1cso1067022eec.0
        for <Devicetree-compiler@vger.kernel.org>; Fri, 04 Dec 2026 07:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796398717; x=1797003517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MxofkkNnQ00zjxFzf7Kuf/mEe6hxv2E7ue38tUZw0O8=;
        b=BtxQ50ZsyCs0B9v8FEj16WMaKOL/T+8gx+PofT8bbPvTvHWBdE8irCQbqYqA+ZqeCI
         dsIPv/0hUrpWq0AIly8YnHgeOIZrvikrcKeZTbpXIvvqa/rzn+pdv93oMSX9QQhjjHOq
         ze1+JPLvDg7G+F6uauKPoBndyJeZLVz/JUwys=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398717; x=1797003517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MxofkkNnQ00zjxFzf7Kuf/mEe6hxv2E7ue38tUZw0O8=;
        b=y45AImA0XUZpX1HYFi+Y0cHY9jLUVcuBCimO7CtwIAi2Aa3BSpM+ET9w78IBwJuq1Z
         fwHpOi8hni7pAF6QniZAfuSxgYXhTCMs8KKHcncCPf7Op9FvwM7oYKZ/uAe3+9mvMh1S
         zeP2HzBhda1Wz+dknkNR0XENr6yzvHhk8QTED9tM7Nrk1N00raq9C/6LjK2r3SMLqY4/
         TlC7C9XC2ah0WU8P0SQA8n83PgBstcOEuqH91A4kFaygPwE68M0E03GGcGemg9z8O+sr
         CarBLIzNa48MEv1tpR6CJ6JNEnL9RjKIUTRgZ4buiVyda1dTnKNBJjv68L+bwlXI4bH0
         4pPw==
X-Gm-Message-State: AB4q+uEMdSVyg4Fx7eh+hRlDKvYBQxvxdcPYq9mpGn/H/X4CDkvW0uuj
	OLpFKUEE4R9QGJolmgdCDmPhrgnUw3VpzCqh7t+4X933jHiCPzxBez0y5P/7i4JqNKg+9nBUBCp
	uYcw=
X-Gm-Gg: AZFdTZd2fAWy9R7lYLwJVCf6P1mFxlk9+zvsvtCMzhTFtme15GJiHozn6Hnk+3SUPVp
	7X6S0noCP0ldl17zdRwrljBveOIbQ993+KOp1v/QRvUGwt4Y3Vd2TbJpcSN+7RjlFuR2NJ9TXzg
	jwoaGSsHVeNnmXKeZdiM8U+WOQyen+ofyNvtwgj9MW1S0Uy2jFOFMu/OfCA1QU/lSIaSes7YTT/
	1j7S8Bn4fsZABlHyIpSkfMNCTKYP8OBmzgji7QX8WAKbVxh3PRusyK4tv3OjKkUTChhtgckxP+k
	+dV9XiCciCS5cnToy3eMRO5DQeVaxJ4MIoEPZqTO/BLmgtoZFMjvJWks5rfHnX0gn6G9ZNs6oKR
	1PM60E2RvqGQmE1rV9gRKkGlx+mxd7WdfK1SxzrCAvCs7Ol+8oMXGfmnYdza+zdyxZpRSBBp3Nz
	gUIdQrhgm9suHw4j0zjAFFdPcV6REAhr6D6dxt6B8FNEXlN3cmGKRAL+cm6yCt+rfDFLjz4iefd
	Rzo07NoESw5ZWo/QnadJqnbiYwhzZizVENUlOomSGn27IZ6E80gv4AQNOP5SSoMxkvdTmrmlvP/
	ko4kBlZmmWRQtT1RISKjy4iSxSKTGsJYf5d6sQUd2k3EhFzsrg0RHTLD7iIfyvaUYzacGvDSHB/
	ptqFJ2Q4xTyVO
X-Received: by 2002:a05:693c:8202:b0:387:44b1:3b3a with SMTP id 5a478bee46e88-3875219a78amr2279789eec.14.1796398717227;
        Fri, 04 Dec 2026 07:38:37 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:fba:375a:d40:ff68])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm9518875eec.8.2026.12.04.07.38.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:38:36 -0800 (PST)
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
Subject: [PATCH v5 5/8] fdtfactor: Add -S/--strip-local-fixups option
Date: Fri,  4 Dec 2026 07:36:42 -0800
Message-ID: <20261204153756.1926794-6-dianders@chromium.org>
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

By default, `fdtfactor` preserves `/__local_fixups__` on `base.dtb` so
that when `fdt_overlay_apply()` merges a `.dtbo` overlay, the
reconstructed device tree retains full `/__local_fixups__` information
(for instance, if an OS kernel wants to know which property cells
contain phandles at runtime).

When `-L` was passed to `dtc` solely to help `fdtfactor` locate phandle
cells at build time and `/__local_fixups__` is not needed at runtime,
retaining `/__local_fixups__` in `base.dtb` wastes space.

Add `-S` / `--strip-local-fixups` to omit `/__local_fixups__` from
`base.dtb` (and therefore from the merged device trees produced by
`fdt_overlay_apply()`). On a set of 47 Qualcomm SC7180 Trogdor
Chromebook board DTBs, `fdtfactor` without `-S` reduces total
uncompressed size from 7.69 MB to 932 KB (88.2% savings), while
`fdtfactor -S` reduces it to 634 KB (91.8% savings, saving an additional
298 KB by omitting `/__local_fixups__` from `base.dtb`).

Add a test case in `tests/run_tests.sh` verifying that `fdtfactor -S`
followed by `fdtoverlay` reproduces DTBs compiled with `-@` (without
`-L`) via `dtbs_equal_unordered`.

Reviewed-by: Simon Glass <sjg@chromium.org>
Reviewed-by: David Gibson <david@gibson.dropbear.id.au>
Assisted-by: Gemini:gemini-pro-prerelease
Signed-off-by: Douglas Anderson <dianders@chromium.org>
---

(no changes since v4)

Changes in v4:
- Use 4-space indentation instead of mixed tabs and spaces in
  tests/run_tests.sh, and update context for -o/--output (David Gibson)

Changes in v3:
- Include both non--S (932 KB) and -S (634 KB) Trogdor size numbers in
  the commit message to show the savings of -S itself (Simon Glass)
- Pass -S to the negative test verifying that inputs lacking
  /__local_fixups__ are still rejected when -S is used, and move the
  non--S rejection test to the base fdtfactor patch (Simon Glass)

Changes in v2:
- Split -S/--strip-local-fixups into a separate opt-in patch (David
  Gibson)

 README.md          |  9 +++++++++
 fdtfactor          | 21 ++++++++++++++++++---
 tests/run_tests.sh | 19 +++++++++++++++++++
 3 files changed, 46 insertions(+), 3 deletions(-)

diff --git a/README.md b/README.md
index 9a8be74d47fe..198384cd8456 100644
--- a/README.md
+++ b/README.md
@@ -228,6 +228,15 @@ Options:
 * `-o`, `--output`: Output directory for generated `.dtbo` files and
   `--output-base-dtb` (default: alongside each input `.dtb` for `.dtbo` files,
   current directory for `--output-base-dtb`).
+* `-S`, `--strip-local-fixups`: Omit `/__local_fixups__` from the generated
+  `base.dtb` and final reconstructed device trees. By default, `fdtfactor`
+  preserves `/__local_fixups__` on `base.dtb` so that when `fdt_overlay_apply()`
+  merges a `.dtbo` overlay, the reconstructed device tree retains full
+  `/__local_fixups__` information (e.g., for an OS kernel that wants to
+  know which property cells contain phandles at runtime). When `-L` was
+  passed to `dtc` solely to help `fdtfactor` locate phandles at build time
+  and `/__local_fixups__` is not needed at runtime, passing `-S` strips it
+  from `base.dtb` to save space.
 * `-s`, `--stats`: Print size savings summary.
 
 ### TODO
diff --git a/fdtfactor b/fdtfactor
index dfbee0aea2d6..a083a8c380a0 100755
--- a/fdtfactor
+++ b/fdtfactor
@@ -675,11 +675,13 @@ def _build_board_dtbo(dtb, base_nodes, base_dtb_symbols,
     return bytes(dtbo_root.flatten().as_bytearray())
 
 
-def create_base_dtb_and_overlays(dtbs):
+def create_base_dtb_and_overlays(dtbs, strip_local_fixups=False):
     """Compute the base DTB and per-board DTBO blobs from parsed DTBs.
 
     Args:
         dtbs: Sequence of `ParsedDtb` instances (at least two).
+        strip_local_fixups: If True, omit `/__local_fixups__` from the
+            generated `base.dtb`.
 
     Returns:
         Tuple of `(base_dtb_blob, dtbo_blobs)` where `base_dtb_blob` is the
@@ -694,7 +696,9 @@ def create_base_dtb_and_overlays(dtbs):
     base_dtb_blob = _serialize_base_dtb(
         base_nodes, base_dtb_symbols,
         dtbs[0].mem_rsv, dtbs[0].boot_cpuid_phys,
-        emit_local_fixups=any(d.has_local_fixups for d in dtbs),
+        emit_local_fixups=(
+            not strip_local_fixups and any(d.has_local_fixups for d in dtbs)
+        ),
     )
     dtbo_blobs = [
         _build_board_dtbo(
@@ -757,6 +761,14 @@ def parse_args(argv=None):
             'current directory for --output-base-dtb)'
         ),
     )
+    parser.add_argument(
+        '-S', '--strip-local-fixups',
+        action='store_true',
+        help=(
+            'Omit /__local_fixups__ from the generated base .dtb and '
+            'reconstructed device trees'
+        ),
+    )
     parser.add_argument(
         '-s', '--stats',
         action='store_true',
@@ -841,7 +853,10 @@ def factor_dtb_files(args):
         seen_paths.add(abs_out)
         dtbo_paths.append(out_path)
 
-    base_dtb_blob, dtbo_blobs = create_base_dtb_and_overlays(dtbs)
+    base_dtb_blob, dtbo_blobs = create_base_dtb_and_overlays(
+        dtbs,
+        strip_local_fixups=args.strip_local_fixups,
+    )
 
     if args.output:
         os.makedirs(args.output, exist_ok=True)
diff --git a/tests/run_tests.sh b/tests/run_tests.sh
index 6e36ff1719f8..646a0ed7095f 100755
--- a/tests/run_tests.sh
+++ b/tests/run_tests.sh
@@ -1372,6 +1372,25 @@ fdtfactor_tests () {
     done
     run_wrap_error_test $PYTHON $FDTFACTOR -o fdtfactor_legacy.test.dir \
         fdtfactor_board1.nolf.test.dtb fdtfactor_board2.test.dtb
+
+    # Strip local fixups (-S): verify that merged DTBs match DTBs compiled
+    # with -@ (without -L), and that inputs lacking /__local_fixups__ are
+    # still rejected even when -S is passed.
+    run_wrap_error_test $PYTHON $FDTFACTOR -S -o fdtfactor_strip.test.dir \
+        fdtfactor_board1.nolf.test.dtb fdtfactor_board2.test.dtb
+    rm -rf fdtfactor_strip.test.dir
+    run_wrap_test $PYTHON $FDTFACTOR -S --output-base-dtb base_strip.test.dtb \
+        -o fdtfactor_strip.test.dir \
+        fdtfactor_board1.test.dtb fdtfactor_board2.test.dtb \
+        fdtfactor_board3.test.dtb
+    for i in 1 2 3; do
+        run_wrap_test $FDTOVERLAY \
+            -i fdtfactor_strip.test.dir/base_strip.test.dtb \
+            -o fdtfactor_strip.test.dir/merged${i}.test.dtb \
+            fdtfactor_strip.test.dir/fdtfactor_board${i}.test.dtbo
+        run_test dtbs_equal_unordered fdtfactor_board${i}.nolf.test.dtb \
+            fdtfactor_strip.test.dir/merged${i}.test.dtb
+    done
 }
 
 while getopts "vt:me" ARG ; do
-- 
2.56.1.987.g2ec0ab4260-goog

