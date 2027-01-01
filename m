Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798773454;
	b=otrHkJn2XNR8I2kv+AbVpUWcbVQstoIQ0jhPyb6cL9Vw0fRbtU9yjZpmQSSmpZd/u73V
	 SE3uRAC6gSxPf/hp9PCkEAIM37m3aA0da0mRODb7e5DiYJ+N5Z+5YtRljzc59UKFuR/ev
	 w3N0EONu4U3X7EUW7j46TlV/ii+N5mjZdBxg84dZi9ZmDDDEQvfCuaPeAvF5gpH7HFa6V
	 OOnCtFenQd/Udkv0YrxEpgPMF2VuD5jAkr2dwB4n1bAuoOelZ3jzjTICn67auCyU0fG+P
	 UiNwsZMqUwxiAoWREm30gte7iipF3GXS31xLho/JEtFzmW9js+d1WjTazbMyXyu7gfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798773454;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=mr1jLzjh9I29ft6VoPIvNQQAWh3gUcPbB4NOKr1VLAI=;
	b=vJ45JSrlce5KuCtq8m+FTUbsJ1fGf9+5N9SRI+EfpcGwH/41N80HMgP0RYwxCUdyxuyP
	 aq2M4t3qqP9MNxy3MNWLL1mEp6OZ+gYQAXX7yUOhMpwTK5Y1olGUvSIeRNKFWyMCW2YkC
	 94eCJKDnO6XKlSNbTL8/TSeiAZjwOLzrJ/z7jXXdq2FnI1vH1Hm4nH+nlLdqWAh93SaE3
	 s21/EXTT9CxsHH+FzXn6DZKnqwZ/i0owtxDFWKp56vzy+FtDbsDKZ31r4uCgXslImHMED
	 pvLC8hLLgf4AWVzD19MNcgFYWAGMA9cbhUosZKulEwruQyT6OQt86XNyXt/yzJbWGHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibson.dropbear.id.au;
	spf=pass smtp.mailfrom=gandalf.ozlabs.org;
	dkim=pass header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=tfp851dw;
	arc=none smtp.remote-ip=150.107.74.76
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9608F606A31F;
	Fri,  1 Jan 2027 03:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9608F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibson.dropbear.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gandalf.ozlabs.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=tfp851dw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=gibson.dropbear.id.au; s=202612; t=1798773451;
	bh=mr1jLzjh9I29ft6VoPIvNQQAWh3gUcPbB4NOKr1VLAI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=tfp851dwYnaFxKPL8g/+rj2bmzdCwDEjQdcaKbWaQ5kgxEAOp1J4PHMHcJa+LZZLs
	 rpBH2wgnEO6Vi1nnvqFs7Vj1S5Ug5VSMuJan2+XZmw1Oh5hvb08LfXfZ6T97pv3g6O
	 pZs1vWVxfPO0hjsaSpnLB+MzOVCAIo9aYTFS4dX9EFgReBYPuEpt9snCrbgnmwkIS3
	 WoXNZIvKt8xvMsfHZUELJ6hc/2wewcgc3jHTNRuxMUAhCbUm2J5gSLZkeK7fuempW3
	 WvqW2Pc83mLRDe5ZKEr5+yc1OPDnXezpWSlkX4wtc6S0CY0H0oQndr49lrt5y8+ifh
	 s+6I8oYpUQnjQ==
Received: by gandalf.ozlabs.org (Postfix, from userid 1007)
	id 4k0ps73sXRz4wCH; Fri, 01 Jan 2027 14:17:31 +1100 (AEDT)
Date: Fri, 1 Jan 2027 14:17:05 +1100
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
Subject: Re: [PATCH v4 11/22] tests: treegen: Move base harness trees to
 treegen_base.c
Message-ID: <azcap4s_tkFn3xdi@gractus.seuss>
References: <20261126112239.636284-1-herve.codina@bootlin.com>
 <20261126112239.636284-12-herve.codina@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="xpAHfq+yZJV0lEUM"
Content-Disposition: inline
In-Reply-To: <20261126112239.636284-12-herve.codina@bootlin.com>

--xpAHfq+yZJV0lEUM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 12:22:28PM +0100, Herve Codina wrote:
> Harnesses have been recently introduced and tree generation primitives
> are accessible from outside treegen.c.
>=20
> Simplify treegen.c by moving the base harness trees to their specific
> file: treegen_base.c.
>=20
> No functional changes.

Again, LGTM, except for the name.

>=20
> Signed-off-by: Herve Codina <herve.codina@bootlin.com>
> ---
>  tests/Makefile.tests |   6 +
>  tests/meson.build    |   5 +-
>  tests/treegen.c      | 573 +------------------------------------------
>  tests/treegen_base.c | 551 +++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 563 insertions(+), 572 deletions(-)
>  create mode 100644 tests/treegen_base.c
>=20
> diff --git a/tests/Makefile.tests b/tests/Makefile.tests
> index f6b22fbd..cc35c66a 100644
> --- a/tests/Makefile.tests
> +++ b/tests/Makefile.tests
> @@ -71,6 +71,12 @@ $(DL_LIB_TESTS): %: %.o $(TESTS_PREFIX)testutils.o uti=
l.o $(LIBFDT_dep)
>  	@$(VECHO) LD [libdl] $@
>  	$(LINK.c) -o $@ $^ $(LIBDL)
> =20
> +TREEGEN_OBJS =3D  $(TESTS_PREFIX)treegen.o \
> +		$(TESTS_PREFIX)treegen_base.o
> +
> +$(TESTS_PREFIX)treegen: $(TREEGEN_OBJS)
> +	$(LINK.c) -o $@ $^
> +
>  $(TESTS_TREES): $(TESTS_PREFIX)treegen
>  	@$(VECHO) TREEGEN
>  	cd $(TESTS_PREFIX); ./treegen . >/dev/null
> diff --git a/tests/meson.build b/tests/meson.build
> index 3d16ae23..1c530b71 100644
> --- a/tests/meson.build
> +++ b/tests/meson.build
> @@ -1,4 +1,7 @@
> -treegen =3D executable('treegen', files('treegen.c'),
> +treegen =3D executable('treegen',
> +                     files('treegen.c',
> +                           'treegen_base.c'
> +                     ),
>                       build_by_default: false,
>                       dependencies: [util_dep])
> =20
> diff --git a/tests/treegen.c b/tests/treegen.c
> index b65f8eb5..20b2de33 100644
> --- a/tests/treegen.c
> +++ b/tests/treegen.c
> @@ -8,18 +8,14 @@
>  #include <assert.h>
>  #include <stdarg.h>
>  #include <stdio.h>
> -#include <stdlib.h>
>  #include <string.h>
> -#include <stdint.h>
>  #include <unistd.h>
>  #include <fcntl.h>
> =20
>  #include <libfdt_env.h>
>  #include <fdt.h>
> =20
> -#include "testdata.h"
>  #include "util.h"
> -
>  #include "treegen.h"
> =20
>  #define CHUNKSIZE	1024
> @@ -251,573 +247,8 @@ size_t emit_prop_strings_(struct buf *b, int nameof=
f, ...)
>  	return off;
>  }
> =20
> -/*
> - * Tree generators
> - *
> - * Each function builds a complete DTB in a buffer.
> - */
> -
> -static struct buf make_test_tree1(void)
> -{
> -	struct buf b =3D buf_init();
> -	size_t hdr;
> -	size_t p_compatible, p_prop_int, p_prop_int64, p_prop_str,
> -	       p_address_cells, p_size_cells;
> -	size_t p_s1_compatible, p_s1_reg, p_s1_prop_int;
> -	size_t p_s1ss_compatible, p_s1ss_placeholder, p_s1ss_prop_int;
> -	size_t p_s2_reg, p_s2_linux_phandle, p_s2_prop_int,
> -	       p_s2_address_cells, p_s2_size_cells;
> -	size_t p_s2ss0_reg, p_s2ss0_phandle, p_s2ss0_compatible,
> -	       p_s2ss0_prop_int;
> -
> -	hdr =3D emit_fdt_header(&b);
> -	emit_align(&b, 8);
> -
> -	{
> -		size_t rsvmap =3D start_block(&b);
> -
> -		emit_rsvmap_entry(&b, TEST_ADDR_1, TEST_SIZE_1);
> -		emit_rsvmap_entry(&b, TEST_ADDR_2, TEST_SIZE_2);
> -		emit_rsvmap_term(&b);
> -		finish_rsvmap(&b, hdr, rsvmap);
> -	}
> -
> -	{
> -		size_t ss =3D start_block(&b);
> -
> -		emit_begin_node(&b, "");
> -		p_compatible =3D emit_prop_str(&b, 0, "test_tree1");
> -		p_prop_int =3D emit_prop_u32(&b, 0, TEST_VALUE_1);
> -		p_prop_int64 =3D emit_prop_u64(&b, 0, TEST_VALUE64_1);
> -		p_prop_str =3D emit_prop_str(&b, 0, TEST_STRING_1);
> -		p_address_cells =3D emit_prop_u32(&b, 0, 1);
> -		p_size_cells =3D emit_prop_u32(&b, 0, 0);
> -
> -		emit_begin_node(&b, "subnode@1");
> -		p_s1_compatible =3D emit_prop_str(&b, 0, "subnode1");
> -		p_s1_reg =3D emit_prop_u32(&b, 0, 1);
> -		p_s1_prop_int =3D emit_prop_u32(&b, 0, TEST_VALUE_1);
> -
> -		emit_begin_node(&b, "subsubnode");
> -		p_s1ss_compatible =3D emit_prop_strings(&b, 0,
> -						     "subsubnode1", "subsubnode");
> -		p_s1ss_placeholder =3D emit_prop_strings(&b, 0,
> -						       "this is a placeholder string",
> -						       "string2");
> -		p_s1ss_prop_int =3D emit_prop_u32(&b, 0, TEST_VALUE_1);
> -		emit_end_node(&b);
> -
> -		emit_begin_node(&b, "ss1");
> -		emit_end_node(&b);
> -
> -		emit_end_node(&b);
> -
> -		emit_begin_node(&b, "subnode@2");
> -		p_s2_reg =3D emit_prop_u32(&b, 0, 2);
> -		p_s2_linux_phandle =3D emit_prop_u32(&b, 0, PHANDLE_1);
> -		p_s2_prop_int =3D emit_prop_u32(&b, 0, TEST_VALUE_2);
> -		p_s2_address_cells =3D emit_prop_u32(&b, 0, 1);
> -		p_s2_size_cells =3D emit_prop_u32(&b, 0, 0);
> -
> -		emit_begin_node(&b, "subsubnode@0");
> -		p_s2ss0_reg =3D emit_prop_u32(&b, 0, 0);
> -		p_s2ss0_phandle =3D emit_prop_u32(&b, 0, PHANDLE_2);
> -		p_s2ss0_compatible =3D emit_prop_strings(&b, 0,
> -						      "subsubnode2", "subsubnode");
> -		p_s2ss0_prop_int =3D emit_prop_u32(&b, 0, TEST_VALUE_2);
> -		emit_end_node(&b);
> -
> -		emit_begin_node(&b, "ss2");
> -		emit_end_node(&b);
> -
> -		emit_end_node(&b);
> -
> -		emit_end_node(&b);
> -		emit_fdt_end(&b);
> -		finish_struct_block(&b, hdr, ss);
> -	}
> -
> -	{
> -		size_t strs =3D start_block(&b);
> -		size_t s;
> -
> -		s =3D emit_string(&b, "compatible");
> -		fill_prop_name(&b, strs, p_compatible, s);
> -		fill_prop_name(&b, strs, p_s1_compatible, s);
> -		fill_prop_name(&b, strs, p_s1ss_compatible, s);
> -		fill_prop_name(&b, strs, p_s2ss0_compatible, s);
> -
> -		s =3D emit_string(&b, "prop-int");
> -		fill_prop_name(&b, strs, p_prop_int, s);
> -		fill_prop_name(&b, strs, p_s1_prop_int, s);
> -		fill_prop_name(&b, strs, p_s1ss_prop_int, s);
> -		fill_prop_name(&b, strs, p_s2_prop_int, s);
> -		fill_prop_name(&b, strs, p_s2ss0_prop_int, s);
> -
> -		fill_prop_name(&b, strs, p_prop_int64,
> -			       emit_string(&b, "prop-int64"));
> -
> -		fill_prop_name(&b, strs, p_prop_str,
> -			       emit_string(&b, "prop-str"));
> -
> -		fill_prop_name(&b, strs, p_s2_linux_phandle,
> -			       emit_string(&b, "linux,phandle"));
> -
> -		fill_prop_name(&b, strs, p_s2ss0_phandle,
> -			       emit_string(&b, "phandle"));
> -
> -		s =3D emit_string(&b, "reg");
> -		fill_prop_name(&b, strs, p_s1_reg, s);
> -		fill_prop_name(&b, strs, p_s2_reg, s);
> -		fill_prop_name(&b, strs, p_s2ss0_reg, s);
> -
> -		fill_prop_name(&b, strs, p_s1ss_placeholder,
> -			       emit_string(&b, "placeholder"));
> -
> -		s =3D emit_string(&b, "#address-cells");
> -		fill_prop_name(&b, strs, p_address_cells, s);
> -		fill_prop_name(&b, strs, p_s2_address_cells, s);
> -
> -		s =3D emit_string(&b, "#size-cells");
> -		fill_prop_name(&b, strs, p_size_cells, s);
> -		fill_prop_name(&b, strs, p_s2_size_cells, s);
> -
> -		finish_strings_block(&b, hdr, strs);
> -	}
> -
> -	finish_totalsize(&b, hdr);
> -
> -	return b;
> -}
> -
> -static struct buf make_truncated_property(void)
> -{
> -	struct buf b =3D buf_init();
> -	size_t hdr;
> -	size_t p;
> -
> -	hdr =3D emit_fdt_header(&b);
> -	emit_align(&b, 8);
> -
> -	emit_rsvmap_empty(&b, hdr);
> -
> -	{
> -		size_t ss =3D start_block(&b);
> -
> -		emit_begin_node(&b, "");
> -		p =3D emit_prop_header(&b, 0, 4);
> -		finish_struct_block(&b, hdr, ss);
> -	}
> -
> -	{
> -		size_t strs =3D start_block(&b);
> -
> -		emit_string(&b, "truncated");
> -		fill_prop_name(&b, strs, p, strs);
> -		finish_strings_block(&b, hdr, strs);
> -	}
> -
> -	finish_totalsize(&b, hdr);
> -
> -	return b;
> -}
> -
> -static struct buf make_bad_node_char(void)
> -{
> -	struct buf b =3D buf_init();
> -	size_t hdr;
> -
> -	hdr =3D emit_fdt_header(&b);
> -	emit_align(&b, 8);
> -
> -	emit_rsvmap_empty(&b, hdr);
> -
> -	{
> -		size_t ss =3D start_block(&b);
> -
> -		emit_begin_node(&b, "");
> -		emit_begin_node(&b, "sub$node");
> -		emit_end_node(&b);
> -		emit_end_node(&b);
> -		emit_fdt_end(&b);
> -		finish_struct_block(&b, hdr, ss);
> -	}
> -
> -	finish_strings_block(&b, hdr, start_block(&b));
> -
> -	finish_totalsize(&b, hdr);
> -
> -	return b;
> -}
> -
> -static struct buf make_bad_node_format(void)
> -{
> -	struct buf b =3D buf_init();
> -	size_t hdr;
> -
> -	hdr =3D emit_fdt_header(&b);
> -	emit_align(&b, 8);
> -
> -	emit_rsvmap_empty(&b, hdr);
> -
> -	{
> -		size_t ss =3D start_block(&b);
> -
> -		emit_begin_node(&b, "");
> -		emit_begin_node(&b, "subnode@1@2");
> -		emit_end_node(&b);
> -		emit_end_node(&b);
> -		emit_fdt_end(&b);
> -		finish_struct_block(&b, hdr, ss);
> -	}
> -
> -	finish_strings_block(&b, hdr, start_block(&b));
> -
> -	finish_totalsize(&b, hdr);
> -
> -	return b;
> -}
> -
> -static struct buf make_bad_prop_char(void)
> -{
> -	struct buf b =3D buf_init();
> -	size_t hdr;
> -	size_t p;
> -
> -	hdr =3D emit_fdt_header(&b);
> -	emit_align(&b, 8);
> -
> -	emit_rsvmap_empty(&b, hdr);
> -
> -	{
> -		size_t ss =3D start_block(&b);
> -
> -		emit_begin_node(&b, "");
> -		p =3D emit_prop_u32(&b, 0, TEST_VALUE_1);
> -		emit_end_node(&b);
> -		emit_fdt_end(&b);
> -		finish_struct_block(&b, hdr, ss);
> -	}
> -
> -	{
> -		size_t strs =3D start_block(&b);
> -
> -		fill_prop_name(&b, strs, p,
> -			       emit_string(&b, "prop$erty"));
> -		finish_strings_block(&b, hdr, strs);
> -	}
> -
> -	finish_totalsize(&b, hdr);
> -
> -	return b;
> -}
> -
> -static struct buf make_ovf_size_strings(void)
> -{
> -	struct buf b =3D buf_init();
> -	size_t hdr;
> -
> -	hdr =3D emit_fdt_header(&b);
> -	emit_align(&b, 8);
> -
> -	emit_rsvmap_empty(&b, hdr);
> -
> -	{
> -		size_t ss =3D start_block(&b);
> -
> -		emit_begin_node(&b, "");
> -		emit_prop_u32(&b, 0x10000000, 0);
> -		emit_end_node(&b);
> -		emit_fdt_end(&b);
> -		finish_struct_block(&b, hdr, ss);
> -	}
> -
> -	{
> -		size_t strs =3D start_block(&b);
> -
> -		emit_string(&b, "x");
> -		finish_strings_block(&b, hdr, strs);
> -	}
> -
> -	((struct fdt_header *)(b.data + hdr))->size_dt_strings =3D
> -		cpu_to_fdt32(0xffffffff);
> -
> -	finish_totalsize(&b, hdr);
> -
> -	return b;
> -}
> -
> -static struct buf make_truncated_string(void)
> -{
> -	struct buf b =3D buf_init();
> -	size_t hdr;
> -	size_t p_good, p_bad;
> -
> -	hdr =3D emit_fdt_header(&b);
> -	emit_align(&b, 8);
> -
> -	emit_rsvmap_empty(&b, hdr);
> -
> -	{
> -		size_t ss =3D start_block(&b);
> -
> -		emit_begin_node(&b, "");
> -		p_good =3D emit_prop_nil(&b, 0);
> -		p_bad =3D emit_prop_nil(&b, 0);
> -		emit_end_node(&b);
> -		emit_fdt_end(&b);
> -		finish_struct_block(&b, hdr, ss);
> -	}
> -
> -	{
> -		size_t strs =3D start_block(&b);
> -
> -		fill_prop_name(&b, strs, p_good, emit_string(&b, "good"));
> -		fill_prop_name(&b, strs, p_bad, emit_bytes(&b, "bad", 3));
> -		finish_strings_block(&b, hdr, strs);
> -	}
> -
> -	finish_totalsize(&b, hdr);
> -
> -	return b;
> -}
> -
> -static struct buf make_truncated_memrsv(void)
> -{
> -	struct buf b =3D buf_init();
> -	size_t hdr;
> -
> -	hdr =3D emit_fdt_header(&b);
> -
> -	{
> -		size_t ss =3D start_block(&b);
> -
> -		emit_begin_node(&b, "");
> -		emit_end_node(&b);
> -		emit_fdt_end(&b);
> -		finish_struct_block(&b, hdr, ss);
> -	}
> -
> -	finish_strings_block(&b, hdr, start_block(&b));
> -
> -	{
> -		size_t rsvmap;
> -
> -		emit_align(&b, 8);
> -		rsvmap =3D start_block(&b);
> -		emit_rsvmap_entry(&b, TEST_ADDR_1, TEST_SIZE_1);
> -		finish_rsvmap(&b, hdr, rsvmap);
> -	}
> -
> -	finish_totalsize(&b, hdr);
> -
> -	return b;
> -}
> -
> -static struct buf make_unterminated_memrsv(void)
> -{
> -	struct buf b =3D buf_init();
> -	size_t hdr;
> -
> -	hdr =3D emit_fdt_header(&b);
> -
> -	{
> -		size_t rsvmap;
> -
> -		emit_align(&b, 8);
> -		rsvmap =3D start_block(&b);
> -		emit_rsvmap_entry(&b, TEST_ADDR_1, TEST_SIZE_1);
> -		finish_rsvmap(&b, hdr, rsvmap);
> -	}
> -
> -	{
> -		size_t ss =3D start_block(&b);
> -
> -		emit_begin_node(&b, "");
> -		emit_end_node(&b);
> -		emit_fdt_end(&b);
> -		finish_struct_block(&b, hdr, ss);
> -	}
> -
> -	finish_strings_block(&b, hdr, start_block(&b));
> -
> -	finish_totalsize(&b, hdr);
> -
> -	return b;
> -}
> -
> -static struct buf make_two_roots(void)
> -{
> -	struct buf b =3D buf_init();
> -	size_t hdr;
> -
> -	hdr =3D emit_fdt_header(&b);
> -	emit_align(&b, 8);
> -
> -	emit_rsvmap_empty(&b, hdr);
> -
> -	{
> -		size_t ss =3D start_block(&b);
> -
> -		emit_begin_node(&b, "");
> -		emit_end_node(&b);
> -		emit_begin_node(&b, "");
> -		emit_end_node(&b);
> -		emit_fdt_end(&b);
> -		finish_struct_block(&b, hdr, ss);
> -	}
> -
> -	finish_strings_block(&b, hdr, start_block(&b));
> -
> -	finish_totalsize(&b, hdr);
> -
> -	return b;
> -}
> -
> -static struct buf make_named_root(void)
> -{
> -	struct buf b =3D buf_init();
> -	size_t hdr;
> -
> -	hdr =3D emit_fdt_header(&b);
> -	emit_align(&b, 8);
> -
> -	emit_rsvmap_empty(&b, hdr);
> -
> -	{
> -		size_t ss =3D start_block(&b);
> -
> -		emit_begin_node(&b, "fake");
> -		emit_end_node(&b);
> -		emit_fdt_end(&b);
> -		finish_struct_block(&b, hdr, ss);
> -	}
> -
> -	finish_strings_block(&b, hdr, start_block(&b));
> -
> -	finish_totalsize(&b, hdr);
> -
> -	return b;
> -}
> -
> -/* Tree with the root node at the offset 12 */
> -static struct buf make_root_offset_12(void)
> -{
> -	struct buf b =3D buf_init();
> -	size_t hdr;
> -	size_t p_int, p_sn_int;
> -
> -	hdr =3D emit_fdt_header(&b);
> -	emit_align(&b, 8);
> -
> -	emit_rsvmap_empty(&b, hdr);
> -	emit_rsvmap_empty(&b, hdr);
> -
> -	{
> -		size_t ss =3D start_block(&b);
> -
> -		emit_u32(&b, FDT_NOP);
> -		emit_u32(&b, FDT_NOP);
> -		emit_u32(&b, FDT_NOP);
> -
> -		emit_begin_node(&b, "");
> -			p_int =3D emit_prop_u32(&b, 0, 0x1);
> -
> -			emit_begin_node(&b, "subnode");
> -				p_sn_int =3D emit_prop_u32(&b, 0, 0x2);
> -			emit_end_node(&b);
> -		emit_end_node(&b);
> -
> -		finish_struct_block(&b, hdr, ss);
> -	}
> -
> -	{
> -		size_t strs =3D start_block(&b);
> -		size_t s;
> -
> -		s =3D emit_string(&b, "prop-int");
> -		fill_prop_name(&b, strs, p_int, s);
> -		fill_prop_name(&b, strs, p_sn_int, s);
> -
> -		finish_strings_block(&b, hdr, strs);
> -	}
> -
> -	finish_totalsize(&b, hdr);
> -
> -	return b;
> -}
> -
> -static struct buf make_bad_proplen(void)
> -{
> -	struct buf b =3D buf_init();
> -	size_t hdr;
> -
> -	hdr =3D emit_fdt_header(&b);
> -	emit_align(&b, 8);
> -
> -	emit_rsvmap_empty(&b, hdr);
> -
> -	{
> -		size_t ss =3D start_block(&b);
> -
> -		emit_begin_node(&b, "");
> -		/* Property with length exceeding the remaining blob size */
> -		emit_u32(&b, FDT_PROP);
> -		emit_u32(&b, 0x80000000);	/* proplen: exceeds blob */
> -		emit_u32(&b, 0);		/* nameoff */
> -		emit_end_node(&b);
> -		emit_fdt_end(&b);
> -		finish_struct_block(&b, hdr, ss);
> -	}
> -
> -	{
> -		size_t strs =3D start_block(&b);
> -
> -		emit_string(&b, "x");
> -		finish_strings_block(&b, hdr, strs);
> -	}
> -
> -	finish_totalsize(&b, hdr);
> -
> -	return b;
> -}
> -
> -/* Tree generator */
> -struct treegen {
> -	struct buf (*generator)(void);
> -	const char *filename;
> -};
> -#define TREE(name)	{ make_##name, #name ".dtb" }
> -
> -/* Tree harness */
> -struct treeharness {
> -	const char *name;
> -	const struct treegen *tab_treegen;
> -	unsigned int nb_treegen;
> -};
> -#define TREEHARNESS(name_, tab_treegen_) \
> -	{ \
> -		.name =3D name_, \
> -		.tab_treegen =3D tab_treegen_, \
> -		.nb_treegen =3D ARRAY_SIZE(tab_treegen_), \
> -	}
> -
> -/* Tree base generators */
> -static const struct treegen treegens[] =3D {
> -	TREE(test_tree1),
> -	TREE(bad_node_char), TREE(bad_node_format), TREE(bad_prop_char),
> -	TREE(ovf_size_strings),
> -	TREE(truncated_property), TREE(truncated_string),
> -	TREE(truncated_memrsv),
> -	TREE(unterminated_memrsv),
> -	TREE(two_roots),
> -	TREE(named_root),
> -	TREE(root_offset_12),
> -	TREE(bad_proplen),
> -};
> -
> -/* Tree base harness */
> -struct treeharness treeharness_base =3D TREEHARNESS("base", treegens);
> +/* Available harnesses */
> +extern struct treeharness treeharness_base;
> =20
>  /* Tree harnesses */
>  static const struct treeharness *tab_treeharness[] =3D {
> diff --git a/tests/treegen_base.c b/tests/treegen_base.c
> new file mode 100644
> index 00000000..726b9741
> --- /dev/null
> +++ b/tests/treegen_base.c
> @@ -0,0 +1,551 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * treegen_base - generate base device tree blobs
> + *
> + */
> +#include "treegen.h"
> +#include "testdata.h"
> +#include "libfdt_env.h"
> +#include "fdt.h"
> +
> +static struct buf make_test_tree1(void)
> +{
> +	struct buf b =3D buf_init();
> +	size_t hdr;
> +	size_t p_compatible, p_prop_int, p_prop_int64, p_prop_str,
> +	       p_address_cells, p_size_cells;
> +	size_t p_s1_compatible, p_s1_reg, p_s1_prop_int;
> +	size_t p_s1ss_compatible, p_s1ss_placeholder, p_s1ss_prop_int;
> +	size_t p_s2_reg, p_s2_linux_phandle, p_s2_prop_int,
> +	       p_s2_address_cells, p_s2_size_cells;
> +	size_t p_s2ss0_reg, p_s2ss0_phandle, p_s2ss0_compatible,
> +	       p_s2ss0_prop_int;
> +
> +	hdr =3D emit_fdt_header(&b);
> +	emit_align(&b, 8);
> +
> +	{
> +		size_t rsvmap =3D start_block(&b);
> +
> +		emit_rsvmap_entry(&b, TEST_ADDR_1, TEST_SIZE_1);
> +		emit_rsvmap_entry(&b, TEST_ADDR_2, TEST_SIZE_2);
> +		emit_rsvmap_term(&b);
> +		finish_rsvmap(&b, hdr, rsvmap);
> +	}
> +
> +	{
> +		size_t ss =3D start_block(&b);
> +
> +		emit_begin_node(&b, "");
> +		p_compatible =3D emit_prop_str(&b, 0, "test_tree1");
> +		p_prop_int =3D emit_prop_u32(&b, 0, TEST_VALUE_1);
> +		p_prop_int64 =3D emit_prop_u64(&b, 0, TEST_VALUE64_1);
> +		p_prop_str =3D emit_prop_str(&b, 0, TEST_STRING_1);
> +		p_address_cells =3D emit_prop_u32(&b, 0, 1);
> +		p_size_cells =3D emit_prop_u32(&b, 0, 0);
> +
> +		emit_begin_node(&b, "subnode@1");
> +		p_s1_compatible =3D emit_prop_str(&b, 0, "subnode1");
> +		p_s1_reg =3D emit_prop_u32(&b, 0, 1);
> +		p_s1_prop_int =3D emit_prop_u32(&b, 0, TEST_VALUE_1);
> +
> +		emit_begin_node(&b, "subsubnode");
> +		p_s1ss_compatible =3D emit_prop_strings(&b, 0,
> +						     "subsubnode1", "subsubnode");
> +		p_s1ss_placeholder =3D emit_prop_strings(&b, 0,
> +						       "this is a placeholder string",
> +						       "string2");
> +		p_s1ss_prop_int =3D emit_prop_u32(&b, 0, TEST_VALUE_1);
> +		emit_end_node(&b);
> +
> +		emit_begin_node(&b, "ss1");
> +		emit_end_node(&b);
> +
> +		emit_end_node(&b);
> +
> +		emit_begin_node(&b, "subnode@2");
> +		p_s2_reg =3D emit_prop_u32(&b, 0, 2);
> +		p_s2_linux_phandle =3D emit_prop_u32(&b, 0, PHANDLE_1);
> +		p_s2_prop_int =3D emit_prop_u32(&b, 0, TEST_VALUE_2);
> +		p_s2_address_cells =3D emit_prop_u32(&b, 0, 1);
> +		p_s2_size_cells =3D emit_prop_u32(&b, 0, 0);
> +
> +		emit_begin_node(&b, "subsubnode@0");
> +		p_s2ss0_reg =3D emit_prop_u32(&b, 0, 0);
> +		p_s2ss0_phandle =3D emit_prop_u32(&b, 0, PHANDLE_2);
> +		p_s2ss0_compatible =3D emit_prop_strings(&b, 0,
> +						      "subsubnode2", "subsubnode");
> +		p_s2ss0_prop_int =3D emit_prop_u32(&b, 0, TEST_VALUE_2);
> +		emit_end_node(&b);
> +
> +		emit_begin_node(&b, "ss2");
> +		emit_end_node(&b);
> +
> +		emit_end_node(&b);
> +
> +		emit_end_node(&b);
> +		emit_fdt_end(&b);
> +		finish_struct_block(&b, hdr, ss);
> +	}
> +
> +	{
> +		size_t strs =3D start_block(&b);
> +		size_t s;
> +
> +		s =3D emit_string(&b, "compatible");
> +		fill_prop_name(&b, strs, p_compatible, s);
> +		fill_prop_name(&b, strs, p_s1_compatible, s);
> +		fill_prop_name(&b, strs, p_s1ss_compatible, s);
> +		fill_prop_name(&b, strs, p_s2ss0_compatible, s);
> +
> +		s =3D emit_string(&b, "prop-int");
> +		fill_prop_name(&b, strs, p_prop_int, s);
> +		fill_prop_name(&b, strs, p_s1_prop_int, s);
> +		fill_prop_name(&b, strs, p_s1ss_prop_int, s);
> +		fill_prop_name(&b, strs, p_s2_prop_int, s);
> +		fill_prop_name(&b, strs, p_s2ss0_prop_int, s);
> +
> +		fill_prop_name(&b, strs, p_prop_int64,
> +			       emit_string(&b, "prop-int64"));
> +
> +		fill_prop_name(&b, strs, p_prop_str,
> +			       emit_string(&b, "prop-str"));
> +
> +		fill_prop_name(&b, strs, p_s2_linux_phandle,
> +			       emit_string(&b, "linux,phandle"));
> +
> +		fill_prop_name(&b, strs, p_s2ss0_phandle,
> +			       emit_string(&b, "phandle"));
> +
> +		s =3D emit_string(&b, "reg");
> +		fill_prop_name(&b, strs, p_s1_reg, s);
> +		fill_prop_name(&b, strs, p_s2_reg, s);
> +		fill_prop_name(&b, strs, p_s2ss0_reg, s);
> +
> +		fill_prop_name(&b, strs, p_s1ss_placeholder,
> +			       emit_string(&b, "placeholder"));
> +
> +		s =3D emit_string(&b, "#address-cells");
> +		fill_prop_name(&b, strs, p_address_cells, s);
> +		fill_prop_name(&b, strs, p_s2_address_cells, s);
> +
> +		s =3D emit_string(&b, "#size-cells");
> +		fill_prop_name(&b, strs, p_size_cells, s);
> +		fill_prop_name(&b, strs, p_s2_size_cells, s);
> +
> +		finish_strings_block(&b, hdr, strs);
> +	}
> +
> +	finish_totalsize(&b, hdr);
> +
> +	return b;
> +}
> +
> +static struct buf make_truncated_property(void)
> +{
> +	struct buf b =3D buf_init();
> +	size_t hdr;
> +	size_t p;
> +
> +	hdr =3D emit_fdt_header(&b);
> +	emit_align(&b, 8);
> +
> +	emit_rsvmap_empty(&b, hdr);
> +
> +	{
> +		size_t ss =3D start_block(&b);
> +
> +		emit_begin_node(&b, "");
> +		p =3D emit_prop_header(&b, 0, 4);
> +		finish_struct_block(&b, hdr, ss);
> +	}
> +
> +	{
> +		size_t strs =3D start_block(&b);
> +
> +		emit_string(&b, "truncated");
> +		fill_prop_name(&b, strs, p, strs);
> +		finish_strings_block(&b, hdr, strs);
> +	}
> +
> +	finish_totalsize(&b, hdr);
> +
> +	return b;
> +}
> +
> +static struct buf make_bad_node_char(void)
> +{
> +	struct buf b =3D buf_init();
> +	size_t hdr;
> +
> +	hdr =3D emit_fdt_header(&b);
> +	emit_align(&b, 8);
> +
> +	emit_rsvmap_empty(&b, hdr);
> +
> +	{
> +		size_t ss =3D start_block(&b);
> +
> +		emit_begin_node(&b, "");
> +		emit_begin_node(&b, "sub$node");
> +		emit_end_node(&b);
> +		emit_end_node(&b);
> +		emit_fdt_end(&b);
> +		finish_struct_block(&b, hdr, ss);
> +	}
> +
> +	finish_strings_block(&b, hdr, start_block(&b));
> +
> +	finish_totalsize(&b, hdr);
> +
> +	return b;
> +}
> +
> +static struct buf make_bad_node_format(void)
> +{
> +	struct buf b =3D buf_init();
> +	size_t hdr;
> +
> +	hdr =3D emit_fdt_header(&b);
> +	emit_align(&b, 8);
> +
> +	emit_rsvmap_empty(&b, hdr);
> +
> +	{
> +		size_t ss =3D start_block(&b);
> +
> +		emit_begin_node(&b, "");
> +		emit_begin_node(&b, "subnode@1@2");
> +		emit_end_node(&b);
> +		emit_end_node(&b);
> +		emit_fdt_end(&b);
> +		finish_struct_block(&b, hdr, ss);
> +	}
> +
> +	finish_strings_block(&b, hdr, start_block(&b));
> +
> +	finish_totalsize(&b, hdr);
> +
> +	return b;
> +}
> +
> +static struct buf make_bad_prop_char(void)
> +{
> +	struct buf b =3D buf_init();
> +	size_t hdr;
> +	size_t p;
> +
> +	hdr =3D emit_fdt_header(&b);
> +	emit_align(&b, 8);
> +
> +	emit_rsvmap_empty(&b, hdr);
> +
> +	{
> +		size_t ss =3D start_block(&b);
> +
> +		emit_begin_node(&b, "");
> +		p =3D emit_prop_u32(&b, 0, TEST_VALUE_1);
> +		emit_end_node(&b);
> +		emit_fdt_end(&b);
> +		finish_struct_block(&b, hdr, ss);
> +	}
> +
> +	{
> +		size_t strs =3D start_block(&b);
> +
> +		fill_prop_name(&b, strs, p,
> +			       emit_string(&b, "prop$erty"));
> +		finish_strings_block(&b, hdr, strs);
> +	}
> +
> +	finish_totalsize(&b, hdr);
> +
> +	return b;
> +}
> +
> +static struct buf make_ovf_size_strings(void)
> +{
> +	struct buf b =3D buf_init();
> +	size_t hdr;
> +
> +	hdr =3D emit_fdt_header(&b);
> +	emit_align(&b, 8);
> +
> +	emit_rsvmap_empty(&b, hdr);
> +
> +	{
> +		size_t ss =3D start_block(&b);
> +
> +		emit_begin_node(&b, "");
> +		emit_prop_u32(&b, 0x10000000, 0);
> +		emit_end_node(&b);
> +		emit_fdt_end(&b);
> +		finish_struct_block(&b, hdr, ss);
> +	}
> +
> +	{
> +		size_t strs =3D start_block(&b);
> +
> +		emit_string(&b, "x");
> +		finish_strings_block(&b, hdr, strs);
> +	}
> +
> +	((struct fdt_header *)(b.data + hdr))->size_dt_strings =3D
> +		cpu_to_fdt32(0xffffffff);
> +
> +	finish_totalsize(&b, hdr);
> +
> +	return b;
> +}
> +
> +static struct buf make_truncated_string(void)
> +{
> +	struct buf b =3D buf_init();
> +	size_t hdr;
> +	size_t p_good, p_bad;
> +
> +	hdr =3D emit_fdt_header(&b);
> +	emit_align(&b, 8);
> +
> +	emit_rsvmap_empty(&b, hdr);
> +
> +	{
> +		size_t ss =3D start_block(&b);
> +
> +		emit_begin_node(&b, "");
> +		p_good =3D emit_prop_nil(&b, 0);
> +		p_bad =3D emit_prop_nil(&b, 0);
> +		emit_end_node(&b);
> +		emit_fdt_end(&b);
> +		finish_struct_block(&b, hdr, ss);
> +	}
> +
> +	{
> +		size_t strs =3D start_block(&b);
> +
> +		fill_prop_name(&b, strs, p_good, emit_string(&b, "good"));
> +		fill_prop_name(&b, strs, p_bad, emit_bytes(&b, "bad", 3));
> +		finish_strings_block(&b, hdr, strs);
> +	}
> +
> +	finish_totalsize(&b, hdr);
> +
> +	return b;
> +}
> +
> +static struct buf make_truncated_memrsv(void)
> +{
> +	struct buf b =3D buf_init();
> +	size_t hdr;
> +
> +	hdr =3D emit_fdt_header(&b);
> +
> +	{
> +		size_t ss =3D start_block(&b);
> +
> +		emit_begin_node(&b, "");
> +		emit_end_node(&b);
> +		emit_fdt_end(&b);
> +		finish_struct_block(&b, hdr, ss);
> +	}
> +
> +	finish_strings_block(&b, hdr, start_block(&b));
> +
> +	{
> +		size_t rsvmap;
> +
> +		emit_align(&b, 8);
> +		rsvmap =3D start_block(&b);
> +		emit_rsvmap_entry(&b, TEST_ADDR_1, TEST_SIZE_1);
> +		finish_rsvmap(&b, hdr, rsvmap);
> +	}
> +
> +	finish_totalsize(&b, hdr);
> +
> +	return b;
> +}
> +
> +static struct buf make_unterminated_memrsv(void)
> +{
> +	struct buf b =3D buf_init();
> +	size_t hdr;
> +
> +	hdr =3D emit_fdt_header(&b);
> +
> +	{
> +		size_t rsvmap;
> +
> +		emit_align(&b, 8);
> +		rsvmap =3D start_block(&b);
> +		emit_rsvmap_entry(&b, TEST_ADDR_1, TEST_SIZE_1);
> +		finish_rsvmap(&b, hdr, rsvmap);
> +	}
> +
> +	{
> +		size_t ss =3D start_block(&b);
> +
> +		emit_begin_node(&b, "");
> +		emit_end_node(&b);
> +		emit_fdt_end(&b);
> +		finish_struct_block(&b, hdr, ss);
> +	}
> +
> +	finish_strings_block(&b, hdr, start_block(&b));
> +
> +	finish_totalsize(&b, hdr);
> +
> +	return b;
> +}
> +
> +static struct buf make_two_roots(void)
> +{
> +	struct buf b =3D buf_init();
> +	size_t hdr;
> +
> +	hdr =3D emit_fdt_header(&b);
> +	emit_align(&b, 8);
> +
> +	emit_rsvmap_empty(&b, hdr);
> +
> +	{
> +		size_t ss =3D start_block(&b);
> +
> +		emit_begin_node(&b, "");
> +		emit_end_node(&b);
> +		emit_begin_node(&b, "");
> +		emit_end_node(&b);
> +		emit_fdt_end(&b);
> +		finish_struct_block(&b, hdr, ss);
> +	}
> +
> +	finish_strings_block(&b, hdr, start_block(&b));
> +
> +	finish_totalsize(&b, hdr);
> +
> +	return b;
> +}
> +
> +static struct buf make_named_root(void)
> +{
> +	struct buf b =3D buf_init();
> +	size_t hdr;
> +
> +	hdr =3D emit_fdt_header(&b);
> +	emit_align(&b, 8);
> +
> +	emit_rsvmap_empty(&b, hdr);
> +
> +	{
> +		size_t ss =3D start_block(&b);
> +
> +		emit_begin_node(&b, "fake");
> +		emit_end_node(&b);
> +		emit_fdt_end(&b);
> +		finish_struct_block(&b, hdr, ss);
> +	}
> +
> +	finish_strings_block(&b, hdr, start_block(&b));
> +
> +	finish_totalsize(&b, hdr);
> +
> +	return b;
> +}
> +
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
> +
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
> +static struct buf make_bad_proplen(void)
> +{
> +	struct buf b =3D buf_init();
> +	size_t hdr;
> +
> +	hdr =3D emit_fdt_header(&b);
> +	emit_align(&b, 8);
> +
> +	emit_rsvmap_empty(&b, hdr);
> +
> +	{
> +		size_t ss =3D start_block(&b);
> +
> +		emit_begin_node(&b, "");
> +		/* Property with length exceeding the remaining blob size */
> +		emit_u32(&b, FDT_PROP);
> +		emit_u32(&b, 0x80000000);	/* proplen: exceeds blob */
> +		emit_u32(&b, 0);		/* nameoff */
> +		emit_end_node(&b);
> +		emit_fdt_end(&b);
> +		finish_struct_block(&b, hdr, ss);
> +	}
> +
> +	{
> +		size_t strs =3D start_block(&b);
> +
> +		emit_string(&b, "x");
> +		finish_strings_block(&b, hdr, strs);
> +	}
> +
> +	finish_totalsize(&b, hdr);
> +
> +	return b;
> +}
> +
> +/* Tree generators */
> +static const struct treegen treegens[] =3D {
> +	TREE(test_tree1),
> +	TREE(bad_node_char), TREE(bad_node_format), TREE(bad_prop_char),
> +	TREE(ovf_size_strings),
> +	TREE(truncated_property), TREE(truncated_string),
> +	TREE(truncated_memrsv),
> +	TREE(unterminated_memrsv),
> +	TREE(two_roots),
> +	TREE(named_root),
> +	TREE(root_offset_12),
> +	TREE(bad_proplen),
> +};
> +
> +/* Harness */
> +struct treeharness treeharness_base =3D TREEHARNESS("base", treegens);
> --=20
> 2.56.1
>=20
>=20

--=20
David Gibson (he or they)	| I'll have my music baroque, and my code
david AT gibson.dropbear.id.au	| minimalist, thank you, not the other way
				| around.
http://www.ozlabs.org/~dgibson

--xpAHfq+yZJV0lEUM
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEO+dNsU4E3yXUXRK2zQJF27ox2GcFAms3GqcACgkQzQJF27ox
2GeWhxAArXef6sX7gJjB6GC2RxookaManFECoSmYqtiCGtjjLofxONEDbOr1cHZ+
pmizjrZL4dkMnCvLTL5K6IPe9uaXu5vHIwBarrvlEkcf83M4VRJJr1f/DH9vKVwQ
osv5RqdX3g2Af96Dfko4ifqHmaOaWhTz40CNkvNQC53/m9YqRyGBljvNZJGnpu0N
iOUqB83+SLisustszvfVxN37+b4ex/m++vKd0x570duoEfho0uam6FJOHAh8Gigl
nwrXOxmVROemgP5th+thOrCLIQyrW/71jLoWN0EnWeDK/5bsp7FxNsc2cPnxgtAl
MYNONXb0IkfqOWtXGI5/sX0rAwsDoDQVRUtLcc3bTTdK9Dv9qUhWXmzhIJ3CgH6v
+34f7R1KW5PwqSWFugTwqpYzNScWPtsIhT9jiUOBUROIznh+eSgZ3YvX2HtcomdJ
cLUp3apn+Y1/qsWYFohWJ/+75MFj9byIT+h3nmMIpZqZiq+CwFFWRKdTyAuD43Jb
wmeODaLrC81ncQLii9Gs2iz1r49Vqy0Pp38xzjyBKRkL60WSIB9vqwk3xR1nObCh
sbsZ54X8vNj2StahxmannjV3yKP1dWY44ZJTADB+t0+e2cDY/NkFDopwK4aZZb7y
AFGsQQ6ypoi8+87IPQrjMrm7MY+YitXtFDoWn2QXtQ0OODImC18=
=P+Tw
-----END PGP SIGNATURE-----

--xpAHfq+yZJV0lEUM--
