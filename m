Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314210;
	b=wX8g8X0QdlxMe1MSqGuFuzhNpXXf4f7lvFDUZyOh3DKzs/tEHhzHbiQ0UzLdZoTn4b/O
	 zy5WldFGZA84EwWC0u0ugwuscbK4gUCOpCq0wt9VrmpBwRXATlzeaheNF0XOslGtEt1f+
	 90fhq/BOD9GDb0UPSnHgVNli3g9S0rm90oaVSWRMF/26GIYaTS0ZMnYxbmTiRC9yogSh3
	 La2h1LQ00K8PaOlx4h+KIu/A5dZSvkUFA5YfnohEZ0NRkOMtHJ8v7jeZmFcJ+SScqRgKs
	 rxRGiBrb37rVw7mwOhf3xxPv/dCPwfZOdSTLIuZR9cc47jVBiJz2/0SvFRbYXFR6xSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314210;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=1GGJy8lPxeK8heOLN/MUxqCGcTdC7KOLklETcsqMspE=;
	b=3GbC3Ayfch1zaVDqs/51nXT0aA5mBCRKU5NLB0W+olocCFw6N4n405DHC9xu+Ur4xEKS
	 jghY8YK0TeHBipQbNzUB+7sBEvyN5AO1BOGKw8Nhj36EbcHQHWZNLbUyIIxTQ5D0QpH2F
	 oS3Ju1jNK/GP+UJ47FzU2C9l7bS9hY9NJKojFUkTxotYgrITSa6Mpid1dHAcn/e6UKB1k
	 0zcuHWTSgOTeA+0V1TJAs6s7BLWPJrIQc0+rPoevxjX4YkWqfBC+a8o+wNfU6GCT8H3UK
	 GE0kcQ/Wvca72Ui9Crl2aXYM/WGiBf3rT5AK5UQRIyHwoEgZ3/8M7ICeLUqt5e42RCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibson.dropbear.id.au;
	spf=pass smtp.mailfrom=gandalf.ozlabs.org;
	dkim=pass header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=cIjTJTzq;
	arc=none smtp.remote-ip=150.107.74.76
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E33F606A31D;
	Tue, 15 Dec 2026 05:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E33F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibson.dropbear.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gandalf.ozlabs.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=cIjTJTzq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=gibson.dropbear.id.au; s=202612; t=1797314207;
	bh=1GGJy8lPxeK8heOLN/MUxqCGcTdC7KOLklETcsqMspE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=cIjTJTzqTcDtgQm3vdT4W8Z+VlKIM7r4RMACdnC7JthBvyWDPgdFnGmCTeiEY74jI
	 lEEfAr7fa4Q2dhsMHQEUgdW3ebkYSTH17QPPnQBmWfR4nSK69a8GbH1mJXaKxW1YZH
	 wByTjKIbkd5Kr5i/2t57XyGshtzzDpkjL7eA4FyCm6FJ6loVJHI0OCv2162PaPtp00
	 ceOdw4i2C6jC4v4hxID43FNEpo83dsmqML2F4cbXs6o5LRtRxFJuKPelvN3LaSvRt7
	 ER81sxY16vO86B+c7UKvICdCt/E7eK/KNs5Qkna+p98sLFuzuBQntWjeLhUK7KbXsk
	 ROA4UL4Sl82kw==
Received: by gandalf.ozlabs.org (Postfix, from userid 1007)
	id 4jpRBl5NbXz4wJG; Tue, 15 Dec 2026 16:56:47 +1100 (AEDT)
Date: Tue, 15 Dec 2026 16:56:39 +1100
From: David Gibson <david@gibson.dropbear.id.au>
To: Herve Codina <herve.codina@bootlin.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Frank Li <Frank.Li@nxp.com>, David Lechner <dlechner@baylibre.com>,
	Ayush Singh <ayush@beagleboard.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	devicetree-compiler@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, devicetree-spec@vger.kernel.org,
	Hui Pu <hui.pu@gehealthcare.com>,
	Ian Ray <ian.ray@gehealthcare.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH v4 02/22] tests: Add a test for fdt_root_offset()
Message-ID: <ayDWirKCgxXvlJNW@gractus.seuss>
References: <20261126112239.636284-1-herve.codina@bootlin.com>
 <20261126112239.636284-3-herve.codina@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="T3zE+98w8eLxAp7Z"
Content-Disposition: inline
In-Reply-To: <20261126112239.636284-3-herve.codina@bootlin.com>

--T3zE+98w8eLxAp7Z
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 12:22:19PM +0100, Herve Codina wrote:
> The fdt_root_offset() function has been recently introduced.
>=20
> Add a specific test for this function.

One nit noted below.  This can be folded into the first patch.

>=20
> Signed-off-by: Herve Codina <herve.codina@bootlin.com>
> ---
>  tests/.gitignore     |  1 +
>  tests/Makefile.tests |  4 ++--
>  tests/meson.build    |  2 ++
>  tests/root_offset.c  | 45 +++++++++++++++++++++++++++++++++++++++++
>  tests/run_tests.sh   |  3 +++
>  tests/treegen.c      | 48 ++++++++++++++++++++++++++++++++++++++++++++
>  6 files changed, 101 insertions(+), 2 deletions(-)
>  create mode 100644 tests/root_offset.c
>=20
> diff --git a/tests/.gitignore b/tests/.gitignore
> index 69693129..914699be 100644
> --- a/tests/.gitignore
> +++ b/tests/.gitignore
> @@ -56,6 +56,7 @@ tmp.*
>  /references
>  /relref_merge
>  /root_node
> +/root_offset
>  /rw_tree1
>  /rw_oom
>  /set_name
> diff --git a/tests/Makefile.tests b/tests/Makefile.tests
> index dfb2fe52..f6b22fbd 100644
> --- a/tests/Makefile.tests
> +++ b/tests/Makefile.tests
> @@ -1,5 +1,5 @@
>  LIB_TESTS_L =3D get_mem_rsv \
> -	root_node find_property subnode_offset path_offset \
> +	root_node root_offset find_property subnode_offset path_offset \
>  	get_name getprop get_prop_offset get_phandle \
>  	get_path supernode_atdepth_offset parent_offset \
>  	node_offset_by_prop_value node_offset_by_phandle \
> @@ -44,7 +44,7 @@ TESTS =3D $(LIB_TESTS) $(DL_LIB_TESTS)
>  TESTS_TREES_L =3D test_tree1.dtb bad_node_char.dtb bad_node_format.dtb \
>  	bad_prop_char.dtb ovf_size_strings.dtb truncated_property.dtb \
>  	truncated_string.dtb truncated_memrsv.dtb unterminated_memrsv.dtb \
> -	two_roots.dtb named_root.dtb bad_proplen.dtb
> +	two_roots.dtb named_root.dtb root_offset_12.dtb bad_proplen.dtb
>  TESTS_TREES =3D $(TESTS_TREES_L:%=3D$(TESTS_PREFIX)%)
> =20
>  TESTS_TARGETS =3D $(TESTS) $(TESTS_TREES)
> diff --git a/tests/meson.build b/tests/meson.build
> index 97fb15a6..3d16ae23 100644
> --- a/tests/meson.build
> +++ b/tests/meson.build
> @@ -17,6 +17,7 @@ treegen_dtb =3D custom_target(
>      'unterminated_memrsv.dtb',
>      'two_roots.dtb',
>      'named_root.dtb',
> +    'root_offset_12.dtb',
>      'bad_proplen.dtb',
>    ]
>  )
> @@ -76,6 +77,7 @@ tests =3D [
>    'references',
>    'relref_merge',
>    'root_node',
> +  'root_offset',
>    'rw_oom',
>    'rw_tree1',
>    'set_name',
> diff --git a/tests/root_offset.c b/tests/root_offset.c
> new file mode 100644
> index 00000000..029f84b6
> --- /dev/null
> +++ b/tests/root_offset.c
> @@ -0,0 +1,45 @@
> +// SPDX-License-Identifier: LGPL-2.1-or-later
> +/*
> + * libfdt - Flat Device Tree manipulation
> + *	Basic testcase for fdt_root_offset()
> + *
> + * Copyright (C) 2026 Bootlin.
> + *
> + * Authors:
> + *   Herve Codina <herve.codina@bootlin.com>
> + */
> +
> +#include <stdlib.h>
> +#include <stdio.h>
> +#include <string.h>
> +#include <stdint.h>
> +
> +#include <libfdt.h>
> +
> +#include "tests.h"
> +#include "testdata.h"
> +
> +int main(int argc, char *argv[])
> +{
> +	int expected_root_offset;
> +	int root_offset;
> +	void *fdt;
> +
> +	if (argc !=3D 3)
> +		CONFIG("Usage: %s <expected root offset> <dtb file>", argv[0]);
> +
> +	test_init(argc, argv);
> +	expected_root_offset =3D strtol(argv[1], NULL, 0);
> +	fdt =3D load_blob(argv[2]);
> +
> +	root_offset =3D fdt_root_offset(fdt);
> +	if (root_offset < 0)
> +		FAIL("fdt_root_offset() fails (%d - %s)",
> +		     root_offset, fdt_strerror(root_offset));
> +
> +	if (root_offset !=3D expected_root_offset)
> +		FAIL("fdt_root_offset() returns %d, expected %d",
> +		     root_offset, expected_root_offset);
> +
> +	PASS();
> +}
> diff --git a/tests/run_tests.sh b/tests/run_tests.sh
> index 1d3e79ac..65ea5894 100755
> --- a/tests/run_tests.sh
> +++ b/tests/run_tests.sh
> @@ -435,6 +435,9 @@ check_tests () {
>  ALL_LAYOUTS=3D"mts mst tms tsm smt stm"
> =20
>  libfdt_tests () {
> +    run_test root_offset 0 test_tree1.dtb
> +    run_test root_offset 12 root_offset_12.dtb
> +
>      tree1_tests test_tree1.dtb
> =20
>      run_dtc_test -I dts -O dtb -o addresses.test.dtb "$SRCDIR/addresses.=
dts"
> diff --git a/tests/treegen.c b/tests/treegen.c
> index 3e7a6f24..c9bf5711 100644
> --- a/tests/treegen.c
> +++ b/tests/treegen.c
> @@ -701,6 +701,53 @@ static struct buf make_named_root(void)
>  	return b;
>  }
> =20
> +/* Tree with the root node at the offset 12 */
> +static struct buf make_root_offset_12(void)
> +{
> +	struct buf b =3D buf_init();
> +	size_t hdr;
> +	size_t p_int, p_sn_int;
> +
> +	hdr =3D emit_fdt_header(&b);
> +	emit_align(&b, 8);
> +
> +	emit_rsvmap_empty(&b, hdr);
> +	emit_rsvmap_empty(&b, hdr);

Why two calls to emit_rsvmap_empty()?

> +	{
> +		size_t ss =3D start_block(&b);
> +
> +		emit_u32(&b, FDT_NOP);
> +		emit_u32(&b, FDT_NOP);
> +		emit_u32(&b, FDT_NOP);
> +
> +		emit_begin_node(&b, "");
> +			p_int =3D emit_prop_u32(&b, 0, 0x1);
> +
> +			emit_begin_node(&b, "subnode");
> +				p_sn_int =3D emit_prop_u32(&b, 0, 0x2);
> +			emit_end_node(&b);
> +		emit_end_node(&b);
> +
> +		finish_struct_block(&b, hdr, ss);
> +	}
> +
> +	{
> +		size_t strs =3D start_block(&b);
> +		size_t s;
> +
> +		s =3D emit_string(&b, "prop-int");
> +		fill_prop_name(&b, strs, p_int, s);
> +		fill_prop_name(&b, strs, p_sn_int, s);
> +
> +		finish_strings_block(&b, hdr, strs);
> +	}
> +
> +	finish_totalsize(&b, hdr);
> +
> +	return b;
> +}
> +
>  static struct buf make_bad_proplen(void)
>  {
>  	struct buf b =3D buf_init();
> @@ -751,6 +798,7 @@ static struct {
>  	TREE(unterminated_memrsv),
>  	TREE(two_roots),
>  	TREE(named_root),
> +	TREE(root_offset_12),
>  	TREE(bad_proplen),
>  };
> =20
> --=20
> 2.56.1
>=20
>=20

--=20
David Gibson (he or they)	| I'll have my music baroque, and my code
david AT gibson.dropbear.id.au	| minimalist, thank you, not the other way
				| around.
http://www.ozlabs.org/~dgibson

--T3zE+98w8eLxAp7Z
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEO+dNsU4E3yXUXRK2zQJF27ox2GcFAmsg1ooACgkQzQJF27ox
2Gfc0RAAivW7UF74utx7V0VnGdm1cVKfvABRlhv2WaB+qPuXdJfPoawFEWmVdl2D
0HY2bz0zcBXOvu2ujLl7xzYNSz+/DertN7cx1wjjf+seK1cJakfp3tcf/qlmpDtx
PI/c+3n/oS68PHCAPrw/GsJ4r+CkFc57uwD5OEco68gs6lg91sxG2ekpzWEiW3f9
7l8PT2cKrPl94YDGwuXsE6F2cwKCxvr6cC8ViqHzKpIcjiP4en7pM3QLQTLvw0Ry
s5lDJ4FE1M0ddm73t/+ralsPYtas1E/80rajCJUqYD2+gLYtffGmsCaSrDFN0rFg
aIoGWTbMxjCyiNHk8vHwpSnN/DlL4xwihHhKY9J7+kZezYYCcv7+HdnDlHVBmky5
VuNKczl3T9L+EpLiG2wpVMpJWWwO1h8gr1CKRB2D7XRpzWbxs9Rg0yltvy62NVDX
C51xLywt4fRjdED2kVmvie4l8iTlnhKZ37yi88JxsjY++Vst9zIhOeMmotqS1Hsh
HLNk38oMXupy2RbLkFnFTwMd1UlKDHhM3UzeJ6ZMmugdYrrJQn31IjpnjsRaPH2h
dA1AgraUu/XcTeLunIzI+F6Tk8yPj7GOr7UDwghgDw39pDt3UQ+eu90Ej4Lr4Ydw
9vfDCZze+gcagrh6lNGcwdci3NRo6XvxJUBUsSj8umprxr5KQKA=
=Vqjv
-----END PGP SIGNATURE-----

--T3zE+98w8eLxAp7Z--
