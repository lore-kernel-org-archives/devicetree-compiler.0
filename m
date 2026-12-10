Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929676;
	b=DtF8BEijAVibBQdHPR5LfkoMDW+jZ6Lj/yVxsuAdViZ5b6BC75iESCkkK/PSUwRQORLj
	 fgHB2xL73YyzpBD95HHsxEVJcWi8gQrnvpJX26E7pFiiRxnq+uJP5iOrpSRkObtDE/EYg
	 kzq/eLJmc6o4KUcqoxQspqDVjDkBiZBM8bKBPpnai3M8IdsSbelttrE950JsDAEwaD3Uc
	 DcVlp4CzJRl2/VMzaJuCkICTpof4nvkFGE0Bmjr1aC8zgDWn+PC73owKusi9XYrc4t9cY
	 jfbMR/kN02ka/hexWqpVYMRTLx4OGmkoYzgYHKnjDWa4Bu2Qt3cijgM8dsNpkNLbqEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929676;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:MIME-Version:
	 Content-Type:X-QQ-SENDSIZE:Feedback-ID:Message-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=XRxhdJmf/CwbUBxqlFkT59kWO2M9CiDCAcv4Q078TKs=;
	b=E9ShddHQ8WquanCjAfLjWp2kH60wfd9MEvPTc2AxWj4i2i6GKdPBA+yAc8iPwhhhMhDO
	 Bi/lmtQ4pbbn+SJmjnRoH++uwGgFNw8p5Z9v2IEhkg8SvtvkFTAcqKg4sfB41Nve3wGoy
	 0+Rrevg1sYLZMaRywqWcU/BsZCSRSsQ541MF+PuAuHEI+Wj9PDDOJ0JlfjFDVWfwtxBsm
	 GaCw17dtosUGL6/j/LxARdNHgjQScBF9/YeP0NomkzxMn7H85igt8i/SNG3n1Cf8jzyKK
	 cM33llPjpxOptT02hv4hXbivSrzFoIrSXq/jjpOSiA/XSSza3/9pk/3EiVLQV4ODsiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=m.fudan.edu.cn;
	spf=pass smtp.mailfrom=m.fudan.edu.cn;
	dkim=pass header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=HiptkbVW;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C975A606A31D
	for <devicetree-compiler@vger.kernel.org>; Thu, 10 Dec 2026 19:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C975A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=HiptkbVW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
	s=sorc2401; t=1796929635;
	bh=XRxhdJmf/CwbUBxqlFkT59kWO2M9CiDCAcv4Q078TKs=;
	h=From:To:Subject:MIME-Version:Message-ID;
	b=HiptkbVWyaKHFo8A7//Ayqfvu9QxWMFO4DiSKggHCmYrNIl3mNC6XxYLw6QvdRY07
	 efpL3O+sbVygmgE3O7I3KnkUym+baIPuvG/rjq2ydboSys5VggbSXbos6Q1pxrVpcG
	 M/UwPAX6CtbkO1i4NfFTYou/VC+wQzob8NK/2oHc=
X-QQ-mid: esmtpgz15t1796929633t7a1af6d8
X-QQ-Originating-IP: Bs5HWd3AVgoXB4e5/EJ8c4lx7CvyFwBPbh7wKq41hxc=
Received: from [127.0.1.1] ( [202.120.234.243])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 03:07:12 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15974318441742218544
From: Zelin Zhu <24300160024@m.fudan.edu.cn>
To: devicetree-compiler@vger.kernel.org
Cc: robh@kernel.org, david@gibson.dropbear.id.au
Subject: [BUG] Out-of-bounds heap read / crash in check_simple_bus_reg() on
 malformed input (checks.c)
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============5147324921053562644=="
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
Message-ID: mis_63509C3C4FA5AD4E2F053F7A@m.fudan.edu.cn
X-QQ-XMAILINFO: NfFl3rkrrf9PrdGcIj24u8z4RJJLreDb8u0zLCwK1cG9ENCDjenWz+07
	eFdBuFiYgqzy8TUtWb+4osvt/DneySpQT+jqUoKsU2frvfH6qCAsaBnUXohkGYYllVQr0O7
	Fq5Di8JufjZxrJYKy/svIZq32bJ0aBLw56O0IkeS98a2EBmfGbRNsHLh1M8rqL18CG60C4n
	kHpNWlcqAJbcRXpZJbxYnrCZUXyngKKXs4K1wuRA4zo5XTTXnPQmtnnfoGW5VqfL+UrAX5x
	4NLn7k7uZ1Whtlv4CA2bETpe2PJtLqyGy+zbP/bwWRZw/I0Xc2Wm5j6hWMKOa9jqQABVZbg
	zrpA0WlWYQK8KKNpLdXlq3IFqAIEl+udv0ox6B/uRfvdwmAfrc/dOkxdfZJ5xTJBl21qzJv
	4MnTDXWWOAV7ibXOa1mK1KT0JN1HITcplHeUaJiUbJQ0KCpmMr0GmJ2UJwc2+PGDA8lpMpZ
	6uI8//WbSjU7VdnctLac8A06qil7xokWDYiDvYrWHoLehgJdc8ujY5hBnQgIBZnY3nitKo5
	10wBFjAJFSgI5yqwCJ7044lUpjhRZXLpK2ivgm1/Nbs5YM+E5jhthyfZTe5Q/479qKf/nhy
	OzaesEQAO3/SuKPsDX933owBQ0jCS63OSXWmev6fKwuyFXpK1TxaO0i5dnbrzwyj9eaUSOy
	s0S/E5uTJy4aEr1LbM1Un+xY/JV0G6k24y5UXJ7H/LD5T0CJpNj1IMEhWeN91SG8qbddLxQ
	BDlURXsyRqOXe2oBTWSyq1gmELijcgvAHAgQdWj1QNVT7nyH8dCDA+kZ3TEkXKgMOmIjmJ/
	/dy1hhe/tG6LHayU2WECdtqXNFgx/FDIPRIFNHTM3I2jqhdcQ/x9yHl9cWHQ1G99E0EC6WZ
	dHW3sZKV2UK+H+PYDV2d/8oMZM/1RoX9F/rPfvlcWIX7IYy/v2ijA4ndUpOffNT6MG7O0Vr
	+kGmZblqPBjQPvQojNhj+bBF++zqnPQeRETCPzkhh9rQ7DMziiLVoewP/6X/qIc20QJpSWe
	TpxCF6wY+CzZDv6qbbzdSg+Y9/v9sXOV424fYp5kUTTeJdYmwTw7E1jQZjU4LOftmjMbb1U
	rGDTLfVi8yNuc08wnHTsPHBw0lZN2GFFS3scEaFmq5F82QVZGSh1/E=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

--===============5147324921053562644==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi maintainers,

(Resending in pure text/plain as mlmmj rejected the previous message
due to an HTML part added by the webmail client.)

We found an out-of-bounds heap read (and crash on malformed input) in
check_simple_bus_reg() in checks.c.

Summary
-------
check_simple_bus_reg() reads node_addr_cells(node->parent) 32-bit cells
from `reg` or `ranges` without checking prop->val.len, causing an
out-of-bounds heap read (AddressSanitizer: heap-buffer-overflow) and
SIGSEGV on malformed .dts or .dtb inputs.

There are two independent reachable trigger paths:

1. `reg` branch via `entrylen` truncation in check_reg_format():
   When #address-cells is large (e.g., 0x40000000 with default
   #size-cells =3D 1), `(addr_cells + size_cells) * sizeof(cell_t)`
   truncates when assigned to `int entrylen` (wrapping to 4). A 4-byte
   `reg` property therefore passes reg_format, and check_simple_bus_reg()
   then reads 0x40000000 cells past the end of prop->val.val.

2. `ranges` branch via missing `&ranges_format` prerequisite:
   WARNING(simple_bus_reg, ...) omits `&ranges_format`, so
   check_simple_bus_reg() still runs on malformed `ranges` properties,
   advancing `cells` by node_addr_cells(node) and reading
   node_addr_cells(node->parent) cells past prop->val.val.

Because both .dts parsing (data_grow_for()) and .dtb parsing
(flat_read_data() -> data_grow_for()) allocate property buffers on the
heap, out-of-bounds reads on either input path can crash dtc or leak up
to 8 bytes of adjacent heap data into the "simple-bus unit address
format error, expected ..." warning.

Affected Versions
-----------------
- Upstream dgibson/dtc master (tested on commit d6c3792, DTC 1.8.1-gd6c37926)
- Distro dtc 1.6.1-1 (Ubuntu 22.04)
- Also present in Linux kernel scripts/dtc/checks.c

Minimal Reproducers
-------------------
1. Minimal 6-line .dts (`reg` branch - native SIGSEGV & ASan OOB):
   Save as poc_reg_min.dts and run:
     dtc -I dts -O dtb -o /dev/null poc_reg_min.dts

   /dts-v1/;
   / {
       compatible =3D "simple-bus";
       #address-cells =3D <0x40000000>;
       dev@0 {
           reg =3D <0x0>;
       };
   };

   - Upstream master (ASan+UBSan): heap-buffer-overflow (READ of size 4)
     at checks.c:1018 (0 bytes to the right of 4-byte region).
   - Uninstrumented builds (-O2 and Ubuntu 1.6.1-1): SIGSEGV (rc=3D139).

2. Minimal .dts (`ranges` branch):
   Save as poc.dts and run:
     dtc -I dts -O dtb -o /dev/null poc.dts

   /dts-v1/;
   / {
       #address-cells =3D <2>;
       #size-cells =3D <1>;
       soc {
           compatible =3D "simple-bus";
           #address-cells =3D <2>;
           #size-cells =3D <1>;
           ranges;
           child@0 {
               #address-cells =3D <2>;
               #size-cells =3D <1>;
               ranges =3D <0x0 0x0>;
           };
       };
   };

   - Upstream master (ASan+UBSan): heap-buffer-overflow (READ of size 4)
     at checks.c:1018 (0 bytes to the right of 8-byte region).
   - Setting soc's #address-cells =3D <0x40000000> also triggers native
     SIGSEGV (rc=3D139) on uninstrumented builds.

ASan Stack Trace (master d6c3792, poc.dts)
------------------------------------------
=3D=3D269024=3D=3DERROR: AddressSanitizer: heap-buffer-overflow on address 0x=
502000000498
READ of size 4 at 0x502000000498 thread T0
    #0 in check_simple_bus_reg checks.c:1018
    #1 in check_nodes_props checks.c:142
    #2 in check_nodes_props checks.c:145
    #3 in check_nodes_props checks.c:145
    #4 in run_check checks.c:182
    #5 in process_checks checks.c:2070
    #6 in main dtc.c:318

Proposed Fix
------------
Please see the attached patch
0001-checks-fix-heap-buffer-overflow-in-check_simple_bus_.patch, which:
1. Adds explicit overflow-safe bounds checks on prop->val.len inside
   check_simple_bus_reg() for both `reg` and `ranges` (primary fix).
2. Adds &ranges_format as a prerequisite to WARNING(simple_bus_reg, ...).
3. Guards against negative cell counts and INT_MAX / sizeof(cell_t)
   overflow before computing `entrylen` in check_reg_format() and
   check_ranges_format().

With this patch applied, all reproducers exit cleanly (rc=3D0, no ASan
errors) and the upstream test suite (`make check`) passes 2133/2133
testcases with 0 failures.

Please keep us in CC as we are not subscribed to the list.

Best regards,
Zelin Zhu

--===============5147324921053562644==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="0001-checks-fix-heap-buffer-overflow-in-check_simple_bus_.patch"
MIME-Version: 1.0

From: Zelin Zhu <24300160024@m.fudan.edu.cn>
Subject: [PATCH] checks: fix OOB read in check_simple_bus_reg() and entrylen =
overflow

check_simple_bus_reg() reads `node_addr_cells(node->parent)` cells from
`reg` or `ranges` without verifying that `prop->val.len` is large enough.
Two independent paths allow reaching this out-of-bounds heap read:

1. In `check_reg_format()` and `check_ranges_format()`, computing
   `entrylen =3D (...) * sizeof(cell_t)` and storing it in `int`
   truncates/wraps when `#address-cells` or `#size-cells` is large
   (e.g., `#address-cells =3D <0x40000000>`, `#size-cells =3D <1>` wraps
   `entrylen` to 4), allowing a 4-byte `reg` to pass `reg_format` and
   causing `check_simple_bus_reg()` to read past the end of `prop->val.val`.
2. `WARNING(simple_bus_reg, ...)` omits `&ranges_format` from its
   prerequisites, so `check_simple_bus_reg()` still runs on malformed
   `ranges` properties, advancing `cells` by `node_addr_cells(node)` and
   reading `node_addr_cells(node->parent)` cells past the buffer end.

Fix all three issues:
- Validate `ncells >=3D size` for `reg` and overflow-safe
  `skip <=3D ncells && size <=3D ncells - skip` for `ranges` directly inside
  `check_simple_bus_reg()` (primary bounds fix).
- Add `&ranges_format` as a prerequisite to `WARNING(simple_bus_reg, ...)`
  (defensive gating).
- Check for negative cell counts and `INT_MAX / sizeof(cell_t)` overflow
  before computing `entrylen` in `check_reg_format()` and
  `check_ranges_format()`.

Co-developed-by: Yuhao Sun <24307130149@m.fudan.edu.cn>
Signed-off-by: Yuhao Sun <24307130149@m.fudan.edu.cn>
Signed-off-by: Zelin Zhu <24300160024@m.fudan.edu.cn>
---
diff --git a/checks.c b/checks.c
index 322f085..5feba44 100644
--- a/checks.c
+++ b/checks.c
@@ -3,6 +3,7 @@
  * (C) Copyright David Gibson <dwg@au1.ibm.com>, IBM Corporation.  2007.
  */
 #include <ctype.h>
+#include <limits.h>
=20
 #include "dtc.h"
 #include "srcpos.h"
@@ -785,6 +786,13 @@ static void check_reg_format(struct check *c, struct dt_=
info *dti,
=20
 	addr_cells =3D node_addr_cells(node->parent);
 	size_cells =3D node_size_cells(node->parent);
+	if (addr_cells < 0 || size_cells < 0 ||
+	    (uint64_t)addr_cells + (uint64_t)size_cells > INT_MAX / sizeof(cell_t))=
 {
+		FAIL_PROP(c, dti, node, prop,
+			  "invalid #address-cells (%d) or #size-cells (%d)",
+			  addr_cells, size_cells);
+		return;
+	}
 	entrylen =3D (addr_cells + size_cells) * sizeof(cell_t);
=20
 	if (!is_multiple_of(prop->val.len, entrylen))
@@ -815,7 +823,6 @@ static void check_ranges_format(struct check *c, struct d=
t_info *dti,
 	p_size_cells =3D node_size_cells(node->parent);
 	c_addr_cells =3D node_addr_cells(node);
 	c_size_cells =3D node_size_cells(node);
-	entrylen =3D (p_addr_cells + c_addr_cells + c_size_cells) * sizeof(cell_t);
=20
 	if (prop->val.len =3D=3D 0) {
 		if (p_addr_cells !=3D c_addr_cells)
@@ -828,11 +835,24 @@ static void check_ranges_format(struct check *c, struct=
 dt_info *dti,
 				  "#size-cells (%d) differs from %s (%d)",
 				  ranges, c_size_cells, node->parent->fullpath,
 				  p_size_cells);
-	} else if (!is_multiple_of(prop->val.len, entrylen)) {
-		FAIL_PROP(c, dti, node, prop, "\"%s\" property has invalid length (%d byte=
s) "
-			  "(parent #address-cells =3D=3D %d, child #address-cells =3D=3D %d, "
-			  "#size-cells =3D=3D %d)", ranges, prop->val.len,
-			  p_addr_cells, c_addr_cells, c_size_cells);
+	} else {
+		if (p_addr_cells < 0 || c_addr_cells < 0 || c_size_cells < 0 ||
+		    (uint64_t)p_addr_cells + (uint64_t)c_addr_cells +
+		    (uint64_t)c_size_cells > INT_MAX / sizeof(cell_t)) {
+			FAIL_PROP(c, dti, node, prop,
+				  "\"%s\" has invalid #address-cells/#size-cells "
+				  "(parent #address-cells =3D=3D %d, child #address-cells =3D=3D %d, "
+				  "#size-cells =3D=3D %d)", ranges,
+				  p_addr_cells, c_addr_cells, c_size_cells);
+			return;
+		}
+		entrylen =3D (p_addr_cells + c_addr_cells + c_size_cells) * sizeof(cell_t);
+		if (!is_multiple_of(prop->val.len, entrylen)) {
+			FAIL_PROP(c, dti, node, prop, "\"%s\" property has invalid length (%d byt=
es) "
+				  "(parent #address-cells =3D=3D %d, child #address-cells =3D=3D %d, "
+				  "#size-cells =3D=3D %d)", ranges, prop->val.len,
+				  p_addr_cells, c_addr_cells, c_size_cells);
+		}
 	}
 }
 WARNING(ranges_format, check_ranges_format, "ranges", &addr_size_cells);
@@ -991,20 +1011,28 @@ static void check_simple_bus_reg(struct check *c, stru=
ct dt_info *dti, struct no
 	const char *unitname =3D get_unitname(node);
 	char unit_addr[17];
 	unsigned int size;
+	size_t ncells, skip;
 	uint64_t reg =3D 0;
 	cell_t *cells =3D NULL;
=20
 	if (!node->parent || (node->parent->bus !=3D &simple_bus))
 		return;
=20
+	size =3D node_addr_cells(node->parent);
 	prop =3D get_property(node, "reg");
-	if (prop)
-		cells =3D (cell_t *)prop->val.val;
-	else {
+	if (prop) {
+		ncells =3D (prop->val.len > 0) ? ((size_t)prop->val.len / sizeof(cell_t)) =
: 0;
+		if (ncells >=3D size)
+			cells =3D (cell_t *)prop->val.val;
+	} else {
 		prop =3D get_property(node, "ranges");
-		if (prop && prop->val.len)
-			/* skip of child address */
-			cells =3D ((cell_t *)prop->val.val) + node_addr_cells(node);
+		if (prop && prop->val.len > 0) {
+			ncells =3D (size_t)prop->val.len / sizeof(cell_t);
+			skip =3D (size_t)node_addr_cells(node);
+			if (skip <=3D ncells && size <=3D ncells - skip)
+				/* skip of child address */
+				cells =3D ((cell_t *)prop->val.val) + skip;
+		}
 	}
=20
 	if (!cells) {
@@ -1013,7 +1041,6 @@ static void check_simple_bus_reg(struct check *c, struc=
t dt_info *dti, struct no
 		return;
 	}
=20
-	size =3D node_addr_cells(node->parent);
 	while (size--)
 		reg =3D (reg << 32) | fdt32_to_cpu(*(cells++));
=20
@@ -1022,7 +1049,7 @@ static void check_simple_bus_reg(struct check *c, struc=
t dt_info *dti, struct no
 		FAIL(c, dti, node, "simple-bus unit address format error, expected \"%s\"",
 		     unit_addr);
 }
-WARNING(simple_bus_reg, check_simple_bus_reg, NULL, &reg_format, &simple_bus=
_bridge);
+WARNING(simple_bus_reg, check_simple_bus_reg, NULL, &reg_format, &ranges_for=
mat, &simple_bus_bridge);
=20
 static const struct bus_type i2c_bus =3D {
 	.name =3D "i2c-bus",

--===============5147324921053562644==--
