Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797210894;
	b=OBhJphKG8rNIQCQNG7ikMxBMSXsQK7HcsdAXdQwfebYYNoarDmEO8IPnznyT6/eogLjL
	 yz1LrrXL2+SPJ6O+xub3iOAPKwXujzKFPSlHenyZ4gkhCkyKfBjL3nexCOo8MGtU7codS
	 z+DbXEKE7ipjprzs6iFpfN2hM2lXKxhbEupWeZgOsO+zuG6Z2R40pzPUD1Tml0uRuJHmR
	 gCW3jgzKTHkDFJFdsDrUif8GLHj6VLkVvdb+EJUR7ddSBzdyt8Lxv8erazHNhCwaRO+Tn
	 aShXJwL6jqpP9gCpHDBvEcdF6CzAzoRoVt5Bt+HWg/9c3f/OYTjuMHcWB0CpMg6Yprw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210894;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=xxenaWuyZjeD15YVv+rgBpCmpBTWid69WJ9RYdlQors=;
	b=J146ZqgCifD9w5E6sgdA3cr2YPfKS8dcaFmWuKmrtRNm4RDWoc/uVVZnJ+fPWTXXhku7
	 EWX0LiysQOGvN9WOf7K1V/ueYD7AMy0tsuPBh5tEihVO3Up5f7rDDAzrD0aNggtPAKffD
	 G+2T4qxlnvHUWfbRFyM+iEUrzCE1scIFiQmEVzADP1QTC198U2O9v+nzuwTtQlk33mSZc
	 M/zQw1bEkfNiEEkT5oQvD9fDnE5AghDh8dqgxOxVCY3DDVtVAy3Rvp/gnIuUlfN3qT+ft
	 cM4NhECrOt4F1bzAyViM3VFY/7uiqlmuWBFYVOcJ0wBK4HtVIpeIfE40oAUJUXU4nbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibson.dropbear.id.au;
	spf=pass smtp.mailfrom=gandalf.ozlabs.org;
	dkim=pass header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=0QpoVPh5;
	arc=none smtp.remote-ip=150.107.74.76
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF55606A327
	for <devicetree-compiler@vger.kernel.org>; Mon, 14 Dec 2026 01:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CF55606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibson.dropbear.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gandalf.ozlabs.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=0QpoVPh5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=gibson.dropbear.id.au; s=202612; t=1797210883;
	bh=xxenaWuyZjeD15YVv+rgBpCmpBTWid69WJ9RYdlQors=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=0QpoVPh52MHPQ1HByrVB2mD4f9EacOlf+X3Lbvwh4ErKWIRdD5Icp2t1yIZRz+dVM
	 mL/kDRYMLC/vOFncxPHt1rrgDlnb1vbC+XOOR2JW1FBomvaWFGhTXdR6ENeS8L6F00
	 Mt57I849pT0h6juMUoDYiV7MhPISJtkFRlLmoT/2SHcGTxOFLY6BWR6pOXz9cDjyUe
	 Aj4lBUlw4FtBTXNaUhcMJNiULJBNIoPWLrD76Q11CgT8I/JgOT2lbyvx5c8YfYz3ZO
	 LXKEcTsSwS2Iv2uNj0dLrrwENwyknE+gCwt7HY48YWZYkGlCw0VHv93910SYfcg8mu
	 3bDy4oNuy9mBw==
Received: by gandalf.ozlabs.org (Postfix, from userid 1007)
	id 4jnhzl6T7Nz4wCB; Mon, 14 Dec 2026 12:14:43 +1100 (AEDT)
Date: Mon, 14 Dec 2026 12:14:26 +1100
From: David Gibson <david@gibson.dropbear.id.au>
To: Zelin Zhu <24300160024@m.fudan.edu.cn>
Cc: devicetree-compiler@vger.kernel.org, robh@kernel.org
Subject: Re: [BUG] Out-of-bounds heap read / crash in check_simple_bus_reg()
 on malformed input (checks.c)
Message-ID: <ax9C5IJcO0DUgCu_@gractus.seuss>
References: <mis_63509C3C4FA5AD4E2F053F7A@m.fudan.edu.cn>
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="9poApwqfK8EvBksT"
Content-Disposition: inline
In-Reply-To: <mis_63509C3C4FA5AD4E2F053F7A@m.fudan.edu.cn>

--9poApwqfK8EvBksT
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 07:07:56PM +0000, Zelin Zhu wrote:
> Hi maintainers,
>=20
> (Resending in pure text/plain as mlmmj rejected the previous message
> due to an HTML part added by the webmail client.)
>=20
> We found an out-of-bounds heap read (and crash on malformed input) in
> check_simple_bus_reg() in checks.c.
>=20
> Summary
> -------
> check_simple_bus_reg() reads node_addr_cells(node->parent) 32-bit cells
> from `reg` or `ranges` without checking prop->val.len, causing an
> out-of-bounds heap read (AddressSanitizer: heap-buffer-overflow) and
> SIGSEGV on malformed .dts or .dtb inputs.
>=20
> There are two independent reachable trigger paths:
>=20
> 1. `reg` branch via `entrylen` truncation in check_reg_format():
>    When #address-cells is large (e.g., 0x40000000 with default
>    #size-cells =3D 1), `(addr_cells + size_cells) * sizeof(cell_t)`
>    truncates when assigned to `int entrylen` (wrapping to 4). A 4-byte
>    `reg` property therefore passes reg_format, and check_simple_bus_reg()
>    then reads 0x40000000 cells past the end of prop->val.val.
>=20
> 2. `ranges` branch via missing `&ranges_format` prerequisite:
>    WARNING(simple_bus_reg, ...) omits `&ranges_format`, so
>    check_simple_bus_reg() still runs on malformed `ranges` properties,
>    advancing `cells` by node_addr_cells(node) and reading
>    node_addr_cells(node->parent) cells past prop->val.val.
>=20
> Because both .dts parsing (data_grow_for()) and .dtb parsing
> (flat_read_data() -> data_grow_for()) allocate property buffers on the
> heap, out-of-bounds reads on either input path can crash dtc or leak up
> to 8 bytes of adjacent heap data into the "simple-bus unit address
> format error, expected ..." warning.
>=20
> Affected Versions
> -----------------
> - Upstream dgibson/dtc master (tested on commit d6c3792, DTC 1.8.1-gd6c37=
926)
> - Distro dtc 1.6.1-1 (Ubuntu 22.04)
> - Also present in Linux kernel scripts/dtc/checks.c
>=20
> Minimal Reproducers
> -------------------
> 1. Minimal 6-line .dts (`reg` branch - native SIGSEGV & ASan OOB):
>    Save as poc_reg_min.dts and run:
>      dtc -I dts -O dtb -o /dev/null poc_reg_min.dts
>=20
>    /dts-v1/;
>    / {
>        compatible =3D "simple-bus";
>        #address-cells =3D <0x40000000>;
>        dev@0 {
>            reg =3D <0x0>;
>        };
>    };
>=20
>    - Upstream master (ASan+UBSan): heap-buffer-overflow (READ of size 4)
>      at checks.c:1018 (0 bytes to the right of 4-byte region).
>    - Uninstrumented builds (-O2 and Ubuntu 1.6.1-1): SIGSEGV (rc=3D139).
>=20
> 2. Minimal .dts (`ranges` branch):
>    Save as poc.dts and run:
>      dtc -I dts -O dtb -o /dev/null poc.dts
>=20
>    /dts-v1/;
>    / {
>        #address-cells =3D <2>;
>        #size-cells =3D <1>;
>        soc {
>            compatible =3D "simple-bus";
>            #address-cells =3D <2>;
>            #size-cells =3D <1>;
>            ranges;
>            child@0 {
>                #address-cells =3D <2>;
>                #size-cells =3D <1>;
>                ranges =3D <0x0 0x0>;
>            };
>        };
>    };
>=20
>    - Upstream master (ASan+UBSan): heap-buffer-overflow (READ of size 4)
>      at checks.c:1018 (0 bytes to the right of 8-byte region).
>    - Setting soc's #address-cells =3D <0x40000000> also triggers native
>      SIGSEGV (rc=3D139) on uninstrumented builds.
>=20
> ASan Stack Trace (master d6c3792, poc.dts)
> ------------------------------------------
> =3D=3D269024=3D=3DERROR: AddressSanitizer: heap-buffer-overflow on addres=
s 0x502000000498
> READ of size 4 at 0x502000000498 thread T0
>     #0 in check_simple_bus_reg checks.c:1018
>     #1 in check_nodes_props checks.c:142
>     #2 in check_nodes_props checks.c:145
>     #3 in check_nodes_props checks.c:145
>     #4 in run_check checks.c:182
>     #5 in process_checks checks.c:2070
>     #6 in main dtc.c:318

The bug is real but the proposed fix is not correct.  Specifically to
avoid having to repeatedly reverify basic constraints like this, the
checks subsystem allows checks to specify prerequisite checks which
should pre-validate things they rely on.

In this case check_simple_bus_reg specifies 'reg_format' as a
prequisite check, which is supposed to validate the basic format of
'reg.

Bug #1) It should also specify 'ranges_format' as a prerequisite.

Because we're crashing, 'reg_format' is apparently not doing its job
here.  It looks like that's because the ludicrously large
#address-cells in this example is causing an integer overflow.

However, that's still not the root cause.  'reg_format' in turn has
'addr_size_cells' as a prerequisite.  That's not adequately validating
the #address-cells and #size-cells values.

Bug #2) fixup_addr_size_cells() should actually validate the values.

It doesn't look like the devicetree specification gives a specific
limit on these values.  Clearly anything where (#address-cells +
#size-cells)*4 exceeds 2^31 can't work with a flattened tree, however.
More practically, I don't think I've ever seen values above 3 used
here in practice, and IEEE1275 only requires implementations to work
with values <=3D 4.

So, I think we should restrict #address-cells and #size-cells to 4 or
less.  (Rob, that might make a good addition for future devicetree
spec versions).

> Proposed Fix
> ------------
> Please see the attached patch
> 0001-checks-fix-heap-buffer-overflow-in-check_simple_bus_.patch, which:
> 1. Adds explicit overflow-safe bounds checks on prop->val.len inside
>    check_simple_bus_reg() for both `reg` and `ranges` (primary fix).
> 2. Adds &ranges_format as a prerequisite to WARNING(simple_bus_reg, ...).
> 3. Guards against negative cell counts and INT_MAX / sizeof(cell_t)
>    overflow before computing `entrylen` in check_reg_format() and
>    check_ranges_format().
>=20
> With this patch applied, all reproducers exit cleanly (rc=3D0, no ASan
> errors) and the upstream test suite (`make check`) passes 2133/2133
> testcases with 0 failures.
>=20
> Please keep us in CC as we are not subscribed to the list.
>=20
> Best regards,
> Zelin Zhu

> From: Zelin Zhu <24300160024@m.fudan.edu.cn>
> Subject: [PATCH] checks: fix OOB read in check_simple_bus_reg() and entry=
len overflow
>=20
> check_simple_bus_reg() reads `node_addr_cells(node->parent)` cells from
> `reg` or `ranges` without verifying that `prop->val.len` is large enough.
> Two independent paths allow reaching this out-of-bounds heap read:
>=20
> 1. In `check_reg_format()` and `check_ranges_format()`, computing
>    `entrylen =3D (...) * sizeof(cell_t)` and storing it in `int`
>    truncates/wraps when `#address-cells` or `#size-cells` is large
>    (e.g., `#address-cells =3D <0x40000000>`, `#size-cells =3D <1>` wraps
>    `entrylen` to 4), allowing a 4-byte `reg` to pass `reg_format` and
>    causing `check_simple_bus_reg()` to read past the end of `prop->val.va=
l`.
> 2. `WARNING(simple_bus_reg, ...)` omits `&ranges_format` from its
>    prerequisites, so `check_simple_bus_reg()` still runs on malformed
>    `ranges` properties, advancing `cells` by `node_addr_cells(node)` and
>    reading `node_addr_cells(node->parent)` cells past the buffer end.
>=20
> Fix all three issues:
> - Validate `ncells >=3D size` for `reg` and overflow-safe
>   `skip <=3D ncells && size <=3D ncells - skip` for `ranges` directly ins=
ide
>   `check_simple_bus_reg()` (primary bounds fix).
> - Add `&ranges_format` as a prerequisite to `WARNING(simple_bus_reg, ...)`
>   (defensive gating).
> - Check for negative cell counts and `INT_MAX / sizeof(cell_t)` overflow
>   before computing `entrylen` in `check_reg_format()` and
>   `check_ranges_format()`.
>=20
> Co-developed-by: Yuhao Sun <24307130149@m.fudan.edu.cn>
> Signed-off-by: Yuhao Sun <24307130149@m.fudan.edu.cn>
> Signed-off-by: Zelin Zhu <24300160024@m.fudan.edu.cn>
> ---
> diff --git a/checks.c b/checks.c
> index 322f085..5feba44 100644
> --- a/checks.c
> +++ b/checks.c
> @@ -3,6 +3,7 @@
>   * (C) Copyright David Gibson <dwg@au1.ibm.com>, IBM Corporation.  2007.
>   */
>  #include <ctype.h>
> +#include <limits.h>
> =20
>  #include "dtc.h"
>  #include "srcpos.h"
> @@ -785,6 +786,13 @@ static void check_reg_format(struct check *c, struct=
 dt_info *dti,
> =20
>  	addr_cells =3D node_addr_cells(node->parent);
>  	size_cells =3D node_size_cells(node->parent);
> +	if (addr_cells < 0 || size_cells < 0 ||
> +	    (uint64_t)addr_cells + (uint64_t)size_cells > INT_MAX / sizeof(cell=
_t)) {
> +		FAIL_PROP(c, dti, node, prop,
> +			  "invalid #address-cells (%d) or #size-cells (%d)",
> +			  addr_cells, size_cells);
> +		return;
> +	}
>  	entrylen =3D (addr_cells + size_cells) * sizeof(cell_t);
> =20
>  	if (!is_multiple_of(prop->val.len, entrylen))
> @@ -815,7 +823,6 @@ static void check_ranges_format(struct check *c, stru=
ct dt_info *dti,
>  	p_size_cells =3D node_size_cells(node->parent);
>  	c_addr_cells =3D node_addr_cells(node);
>  	c_size_cells =3D node_size_cells(node);
> -	entrylen =3D (p_addr_cells + c_addr_cells + c_size_cells) * sizeof(cell=
_t);
> =20
>  	if (prop->val.len =3D=3D 0) {
>  		if (p_addr_cells !=3D c_addr_cells)
> @@ -828,11 +835,24 @@ static void check_ranges_format(struct check *c, st=
ruct dt_info *dti,
>  				  "#size-cells (%d) differs from %s (%d)",
>  				  ranges, c_size_cells, node->parent->fullpath,
>  				  p_size_cells);
> -	} else if (!is_multiple_of(prop->val.len, entrylen)) {
> -		FAIL_PROP(c, dti, node, prop, "\"%s\" property has invalid length (%d =
bytes) "
> -			  "(parent #address-cells =3D=3D %d, child #address-cells =3D=3D %d, "
> -			  "#size-cells =3D=3D %d)", ranges, prop->val.len,
> -			  p_addr_cells, c_addr_cells, c_size_cells);
> +	} else {
> +		if (p_addr_cells < 0 || c_addr_cells < 0 || c_size_cells < 0 ||
> +		    (uint64_t)p_addr_cells + (uint64_t)c_addr_cells +
> +		    (uint64_t)c_size_cells > INT_MAX / sizeof(cell_t)) {
> +			FAIL_PROP(c, dti, node, prop,
> +				  "\"%s\" has invalid #address-cells/#size-cells "
> +				  "(parent #address-cells =3D=3D %d, child #address-cells =3D=3D %d,=
 "
> +				  "#size-cells =3D=3D %d)", ranges,
> +				  p_addr_cells, c_addr_cells, c_size_cells);
> +			return;
> +		}
> +		entrylen =3D (p_addr_cells + c_addr_cells + c_size_cells) * sizeof(cel=
l_t);
> +		if (!is_multiple_of(prop->val.len, entrylen)) {
> +			FAIL_PROP(c, dti, node, prop, "\"%s\" property has invalid length (%d=
 bytes) "
> +				  "(parent #address-cells =3D=3D %d, child #address-cells =3D=3D %d,=
 "
> +				  "#size-cells =3D=3D %d)", ranges, prop->val.len,
> +				  p_addr_cells, c_addr_cells, c_size_cells);
> +		}
>  	}
>  }
>  WARNING(ranges_format, check_ranges_format, "ranges", &addr_size_cells);
> @@ -991,20 +1011,28 @@ static void check_simple_bus_reg(struct check *c, =
struct dt_info *dti, struct no
>  	const char *unitname =3D get_unitname(node);
>  	char unit_addr[17];
>  	unsigned int size;
> +	size_t ncells, skip;
>  	uint64_t reg =3D 0;
>  	cell_t *cells =3D NULL;
> =20
>  	if (!node->parent || (node->parent->bus !=3D &simple_bus))
>  		return;
> =20
> +	size =3D node_addr_cells(node->parent);
>  	prop =3D get_property(node, "reg");
> -	if (prop)
> -		cells =3D (cell_t *)prop->val.val;
> -	else {
> +	if (prop) {
> +		ncells =3D (prop->val.len > 0) ? ((size_t)prop->val.len / sizeof(cell_=
t)) : 0;
> +		if (ncells >=3D size)
> +			cells =3D (cell_t *)prop->val.val;
> +	} else {
>  		prop =3D get_property(node, "ranges");
> -		if (prop && prop->val.len)
> -			/* skip of child address */
> -			cells =3D ((cell_t *)prop->val.val) + node_addr_cells(node);
> +		if (prop && prop->val.len > 0) {
> +			ncells =3D (size_t)prop->val.len / sizeof(cell_t);
> +			skip =3D (size_t)node_addr_cells(node);
> +			if (skip <=3D ncells && size <=3D ncells - skip)
> +				/* skip of child address */
> +				cells =3D ((cell_t *)prop->val.val) + skip;
> +		}
>  	}
> =20
>  	if (!cells) {
> @@ -1013,7 +1041,6 @@ static void check_simple_bus_reg(struct check *c, s=
truct dt_info *dti, struct no
>  		return;
>  	}
> =20
> -	size =3D node_addr_cells(node->parent);
>  	while (size--)
>  		reg =3D (reg << 32) | fdt32_to_cpu(*(cells++));
> =20
> @@ -1022,7 +1049,7 @@ static void check_simple_bus_reg(struct check *c, s=
truct dt_info *dti, struct no
>  		FAIL(c, dti, node, "simple-bus unit address format error, expected \"%=
s\"",
>  		     unit_addr);
>  }
> -WARNING(simple_bus_reg, check_simple_bus_reg, NULL, &reg_format, &simple=
_bus_bridge);
> +WARNING(simple_bus_reg, check_simple_bus_reg, NULL, &reg_format, &ranges=
_format, &simple_bus_bridge);
> =20
>  static const struct bus_type i2c_bus =3D {
>  	.name =3D "i2c-bus",


--=20
David Gibson (he or they)	| I'll have my music baroque, and my code
david AT gibson.dropbear.id.au	| minimalist, thank you, not the other way
				| around.
http://www.ozlabs.org/~dgibson

--9poApwqfK8EvBksT
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEO+dNsU4E3yXUXRK2zQJF27ox2GcFAmsfQuQACgkQzQJF27ox
2Gf3vBAAippcFs7gNTTqHpOheB8k3DXLjPaDoChbESoAtuR9Bpj3yE9+150fFfru
c0PG78ZyYbiMiOKz4STt6LYRrGsYp3WVVcM6jgs2rjCHtOo2uD6xOuAzlpd0WP//
blX1o/TStYPs4Ql+tj+IGr4XdBPnYKKpYRpY+xzLbYWxrE2zUh7vCGSbQ08jFAHM
jKy/5YtFj3FRnBd8GFzhje2CdstJNZ0yj6gNOHz17M/VN5ClZQ4LoGqpFRLWXyMw
zeOKJkydvkS/H1V5u0BpT2erBWKErQuGoZLHKH+7X7DByQ/gjc1K4GyUbRk8UB2N
BdxjJHD/VY4QnxCjT4iu19slfmJpfykBHx7OLLO6NQXCLR5a7m6VlGsfnVaIYom4
sw1UCX68HsiwxYMMoza3p69iGg21kal0gOU5r66U5HE0iL58w+y452FXeEISBOws
mzGYcANRIO3JpCI/YClZIPCmlMsrVCYf1+EtQfe7Lh5tESWsh3lnyQo7LndCs8Eo
SXi9DPeWHqKOFJV3NlkdfdO3XhKZmSkb7gdYVf62IPbLy3VQof4Z5UgyVBXK5xN3
bR0wKdtWCsAo5JOxX7ZiYgSFj77mPwMs7bI6eBMagQSYgiBtAiGmoVDjUAhftMHn
VlfpCh7K5DIGbGDyGRy+aOawb9Jp/WPrBifJy/qsFIK0CzswlTg=
=72qY
-----END PGP SIGNATURE-----

--9poApwqfK8EvBksT--
