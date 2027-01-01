Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798773099;
	b=2rPFSkc8nA5ylwcNHvC/IgyMTvIG0wkQrlUJFgbn1rEy+YSUaOM0yoWJQyBUsv6MpKe9
	 F+0DPuRfG7PGWJAtIWj5wPiaepgQH4HnZX4ZlZzrV0Zi/Jmannosj1t458t4iq1JaSEay
	 ylEPdh0hDBkWwltU2EUrH6S757DIWsxwny3fl3H2X+vf+Co1po3OvfVrOox74baX/aLav
	 pMHXhk4zAcpscCERCXto9SECRie7MLy0y6hvBA23ef0JDCuxpWT03XEwjMgB9YQ1JnmZQ
	 34+p/1Gt92xJzCi/UuQtjG5293RsKiKHINM68F6Id6YEYJelx45O3kE4TRmNeSiZwHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798773099;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=1Rt6r86G6XotOOY91M2nXEB/I/P2ZKwOLPdDlEDKOEg=;
	b=1YSW3QQbzvu1X4hjxN3Qdk7IVsy2cVBpkdQdH/Pg1Wa+rK6XvYErjo9hR/bPID+RvXhS
	 V7u54iKTLjgeH5SyZ3yd5HVO9nJEGjvWgeTVBxtvMQGIfke9UdxnHh4J4lfTThyUV5PQZ
	 QlsbH9T+DeRgqUZ8Me4ENYsCkqlpDuhlI+LJROrCnTspKrkiQuCUBwuEFPEwBAGjFWg5r
	 j5ySmWmJEaF1Tszmxdtx7j+mq4PHwws18Fjm+5NZlYHRheftK9i+c0vEn69R5LNc4adY+
	 VaTuaOGMSzEsBPXjBgAssrW8v/BTQBbyFikbH3BSi/zCPlRdJ5gjNhDdaGSZbqJ+G8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibson.dropbear.id.au;
	spf=pass smtp.mailfrom=gandalf.ozlabs.org;
	dkim=pass header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=wILXH1mP;
	arc=none smtp.remote-ip=150.107.74.76
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD03606A31F;
	Fri,  1 Jan 2027 03:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FD03606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibson.dropbear.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gandalf.ozlabs.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=wILXH1mP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=gibson.dropbear.id.au; s=202612; t=1798773095;
	bh=1Rt6r86G6XotOOY91M2nXEB/I/P2ZKwOLPdDlEDKOEg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=wILXH1mPwogKv6efMA+2iaHFwm8T34EqSGkOkM4EFbntdQxLcw+YIkEFVomH7CUs5
	 f3r0RnCUoGq1HLRfhrLhyVXlrPefDCgFPzRDm2r9p3y4A3fqWhkDAQKbg2GFmcqFNM
	 emJZ6CSCsdXWsdCONttsZ+/0sKZIQBD569F17eF7HswGgWA1Eo88J4nu6FmW1iIL2n
	 oAs4+0cw85T3ak1rw7y9CdjXTLB2XSqWCpLwprNEfP910Atg+CcLnKZ98b4ODPPJUS
	 Vqw81t3jQ95bKys5TZ5biMia5z8B85T2KtB9MuGTW1SRULhFhPN0lr2NUFKqtemHO9
	 bGZ330z2iGEww==
Received: by gandalf.ozlabs.org (Postfix, from userid 1007)
	id 4k0pkH1nHkz4w2b; Fri, 01 Jan 2027 14:11:35 +1100 (AEDT)
Date: Fri, 1 Jan 2027 14:11:29 +1100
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
Subject: Re: [PATCH v4 10/22] tests: treegen: Export tree generation
 primitives
Message-ID: <azcZVs_LUVQ9IWEt@gractus.seuss>
References: <20261126112239.636284-1-herve.codina@bootlin.com>
 <20261126112239.636284-11-herve.codina@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="gGv/CGjdKU01POBL"
Content-Disposition: inline
In-Reply-To: <20261126112239.636284-11-herve.codina@bootlin.com>

--gGv/CGjdKU01POBL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 12:22:27PM +0100, Herve Codina wrote:
> Tree generation primitives are statically defined in treegen.c.
>=20
> In order to allow harnesses and related tree generation to be grouped in
> specific source files, export the generation primitives.
>=20
> No functional changes.

LGTM, excepting the changes that will be necessary to rename "harness".

>=20
> Signed-off-by: Herve Codina <herve.codina@bootlin.com>
> ---
>  tests/treegen.c | 63 +++++++++++++++++--------------------
>  tests/treegen.h | 83 +++++++++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 111 insertions(+), 35 deletions(-)
>  create mode 100644 tests/treegen.h
>=20
> diff --git a/tests/treegen.c b/tests/treegen.c
> index f210a525..b65f8eb5 100644
> --- a/tests/treegen.c
> +++ b/tests/treegen.c
> @@ -20,18 +20,11 @@
>  #include "testdata.h"
>  #include "util.h"
> =20
> -/*
> - * Buffer with write cursor.  Emit helpers write at the cursor, advance =
it, and
> - * return the offset at which data was written.
> - */
> -struct buf {
> -	char *data;
> -	size_t size, cursor;
> -};
> +#include "treegen.h"
> =20
>  #define CHUNKSIZE	1024
> =20
> -static struct buf buf_init(void)
> +struct buf buf_init(void)
>  {
>  	struct buf b =3D { NULL, 0, 0 };
> =20
> @@ -40,7 +33,7 @@ static struct buf buf_init(void)
> =20
>  /* Low-level helpers */
> =20
> -static size_t emit_bytes(struct buf *b, const void *data, int len)
> +size_t emit_bytes(struct buf *b, const void *data, int len)
>  {
>  	size_t off =3D b->cursor;
> =20
> @@ -59,28 +52,28 @@ static size_t emit_bytes(struct buf *b, const void *d=
ata, int len)
>  	return off;
>  }
> =20
> -static size_t emit_u32(struct buf *b, uint32_t val)
> +size_t emit_u32(struct buf *b, uint32_t val)
>  {
>  	fdt32_t beval =3D cpu_to_fdt32(val);
> =20
>  	return emit_bytes(b, &beval, sizeof(beval));
>  }
> =20
> -static size_t emit_u64(struct buf *b, uint64_t val)
> +size_t emit_u64(struct buf *b, uint64_t val)
>  {
>  	fdt64_t beval =3D cpu_to_fdt64(val);
> =20
>  	return emit_bytes(b, &beval, sizeof(beval));
>  }
> =20
> -static size_t emit_string(struct buf *b, const char *str)
> +size_t emit_string(struct buf *b, const char *str)
>  {
>  	return emit_bytes(b, str, strlen(str) + 1);
>  }
> =20
>  #define MAX_ALIGNMENT	8
> =20
> -static size_t emit_align(struct buf *b, size_t alignment)
> +size_t emit_align(struct buf *b, size_t alignment)
>  {
>  	size_t pad =3D ((b->cursor + alignment - 1) & ~(alignment - 1)) - b->cu=
rsor;
>  	static const char zeros[MAX_ALIGNMENT];
> @@ -91,12 +84,12 @@ static size_t emit_align(struct buf *b, size_t alignm=
ent)
>  	return emit_bytes(b, zeros, pad);
>  }
> =20
> -static size_t start_block(struct buf *b)
> +size_t start_block(struct buf *b)
>  {
>  	return b->cursor;
>  }
> =20
> -static void fill_prop_name(struct buf *b, size_t strs, size_t prop, size=
_t stroff)
> +void fill_prop_name(struct buf *b, size_t strs, size_t prop, size_t stro=
ff)
>  {
>  	struct fdt_property *fp =3D (struct fdt_property *)(b->data + prop);
> =20
> @@ -105,8 +98,8 @@ static void fill_prop_name(struct buf *b, size_t strs,=
 size_t prop, size_t strof
> =20
>  /* FDT structure helpers */
> =20
> -static size_t emit_fdt_header_vers(struct buf *b, uint32_t version,
> -				   uint32_t last_comp_version)
> +size_t emit_fdt_header_vers(struct buf *b, uint32_t version,
> +			    uint32_t last_comp_version)
>  {
>  	size_t off =3D emit_u32(b, FDT_MAGIC);
> =20
> @@ -122,19 +115,19 @@ static size_t emit_fdt_header_vers(struct buf *b, u=
int32_t version,
>  	return off;
>  }
> =20
> -static size_t emit_fdt_header(struct buf *b)
> +size_t emit_fdt_header(struct buf *b)
>  {
>  	return emit_fdt_header_vers(b, 0x11, 0x10);
>  }
> =20
> -static void finish_rsvmap(struct buf *b, size_t hdr, size_t rsvmap)
> +void finish_rsvmap(struct buf *b, size_t hdr, size_t rsvmap)
>  {
>  	struct fdt_header *fh =3D (struct fdt_header *)(b->data + hdr);
> =20
>  	fh->off_mem_rsvmap =3D cpu_to_fdt32(rsvmap - hdr);
>  }
> =20
> -static void finish_struct_block(struct buf *b, size_t hdr, size_t start)
> +void finish_struct_block(struct buf *b, size_t hdr, size_t start)
>  {
>  	struct fdt_header *fh =3D (struct fdt_header *)(b->data + hdr);
> =20
> @@ -142,7 +135,7 @@ static void finish_struct_block(struct buf *b, size_t=
 hdr, size_t start)
>  	fh->size_dt_struct =3D cpu_to_fdt32(b->cursor - start);
>  }
> =20
> -static void finish_strings_block(struct buf *b, size_t hdr, size_t start)
> +void finish_strings_block(struct buf *b, size_t hdr, size_t start)
>  {
>  	struct fdt_header *fh =3D (struct fdt_header *)(b->data + hdr);
> =20
> @@ -150,14 +143,14 @@ static void finish_strings_block(struct buf *b, siz=
e_t hdr, size_t start)
>  	fh->size_dt_strings =3D cpu_to_fdt32(b->cursor - start);
>  }
> =20
> -static void finish_totalsize(struct buf *b, size_t hdr)
> +void finish_totalsize(struct buf *b, size_t hdr)
>  {
>  	struct fdt_header *fh =3D (struct fdt_header *)(b->data + hdr);
> =20
>  	fh->totalsize =3D cpu_to_fdt32(b->cursor - hdr);
>  }
> =20
> -static size_t emit_rsvmap_entry(struct buf *b, uint64_t addr, uint64_t s=
ize)
> +size_t emit_rsvmap_entry(struct buf *b, uint64_t addr, uint64_t size)
>  {
>  	size_t off =3D emit_u64(b, addr);
> =20
> @@ -165,12 +158,12 @@ static size_t emit_rsvmap_entry(struct buf *b, uint=
64_t addr, uint64_t size)
>  	return off;
>  }
> =20
> -static size_t emit_rsvmap_term(struct buf *b)
> +size_t emit_rsvmap_term(struct buf *b)
>  {
>  	return emit_rsvmap_entry(b, 0, 0);
>  }
> =20
> -static void emit_rsvmap_empty(struct buf *b, size_t hdr)
> +void emit_rsvmap_empty(struct buf *b, size_t hdr)
>  {
>  	size_t rsvmap =3D start_block(b);
> =20
> @@ -178,7 +171,7 @@ static void emit_rsvmap_empty(struct buf *b, size_t h=
dr)
>  	finish_rsvmap(b, hdr, rsvmap);
>  }
> =20
> -static size_t emit_begin_node(struct buf *b, const char *name)
> +size_t emit_begin_node(struct buf *b, const char *name)
>  {
>  	size_t off =3D emit_u32(b, FDT_BEGIN_NODE);
> =20
> @@ -187,17 +180,17 @@ static size_t emit_begin_node(struct buf *b, const =
char *name)
>  	return off;
>  }
> =20
> -static size_t emit_end_node(struct buf *b)
> +size_t emit_end_node(struct buf *b)
>  {
>  	return emit_u32(b, FDT_END_NODE);
>  }
> =20
> -static size_t emit_fdt_end(struct buf *b)
> +size_t emit_fdt_end(struct buf *b)
>  {
>  	return emit_u32(b, FDT_END);
>  }
> =20
> -static size_t emit_prop_header(struct buf *b, int nameoff, int len)
> +size_t emit_prop_header(struct buf *b, int nameoff, int len)
>  {
>  	size_t off =3D emit_u32(b, FDT_PROP);
> =20
> @@ -206,12 +199,12 @@ static size_t emit_prop_header(struct buf *b, int n=
ameoff, int len)
>  	return off;
>  }
> =20
> -static size_t emit_prop_nil(struct buf *b, int nameoff)
> +size_t emit_prop_nil(struct buf *b, int nameoff)
>  {
>  	return emit_prop_header(b, nameoff, 0);
>  }
> =20
> -static size_t emit_prop_u32(struct buf *b, int nameoff, uint32_t val)
> +size_t emit_prop_u32(struct buf *b, int nameoff, uint32_t val)
>  {
>  	size_t off =3D emit_prop_header(b, nameoff, 4);
> =20
> @@ -219,7 +212,7 @@ static size_t emit_prop_u32(struct buf *b, int nameof=
f, uint32_t val)
>  	return off;
>  }
> =20
> -static size_t emit_prop_u64(struct buf *b, int nameoff, uint64_t val)
> +size_t emit_prop_u64(struct buf *b, int nameoff, uint64_t val)
>  {
>  	size_t off =3D emit_prop_header(b, nameoff, 8);
> =20
> @@ -227,7 +220,7 @@ static size_t emit_prop_u64(struct buf *b, int nameof=
f, uint64_t val)
>  	return off;
>  }
> =20
> -static size_t emit_prop_str(struct buf *b, int nameoff, const char *str)
> +size_t emit_prop_str(struct buf *b, int nameoff, const char *str)
>  {
>  	int len =3D strlen(str) + 1;
>  	size_t off =3D emit_prop_header(b, nameoff, len);
> @@ -240,7 +233,7 @@ static size_t emit_prop_str(struct buf *b, int nameof=
f, const char *str)
>  #define emit_prop_strings(b, nameoff, ...) \
>  	emit_prop_strings_(b, nameoff, __VA_ARGS__, NULL)
> =20
> -static size_t emit_prop_strings_(struct buf *b, int nameoff, ...)
> +size_t emit_prop_strings_(struct buf *b, int nameoff, ...)
>  {
>  	size_t off =3D emit_prop_header(b, nameoff, 0);
>  	size_t start =3D b->cursor;
> diff --git a/tests/treegen.h b/tests/treegen.h
> new file mode 100644
> index 00000000..8512085d
> --- /dev/null
> +++ b/tests/treegen.h
> @@ -0,0 +1,83 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +#ifndef TREEGEN_H
> +#define TREEGEN_H
> +/*
> + * treegen - generate test device tree blobs
> + *
> + */
> +#include <stddef.h>
> +#include <stdint.h>
> +#include "tests.h" /* ARRAY_SIZE() */
> +
> +/*
> + * Buffer with write cursor.  Emit helpers write at the cursor, advance =
it, and
> + * return the offset at which data was written.
> + */
> +struct buf {
> +	char *data;
> +	size_t size, cursor;
> +};
> +
> +struct buf buf_init(void);
> +
> +/* Low-level helpers */
> +size_t emit_bytes(struct buf *b, const void *data, int len);
> +size_t emit_u32(struct buf *b, uint32_t val);
> +size_t emit_u64(struct buf *b, uint64_t val);
> +size_t emit_string(struct buf *b, const char *str);
> +size_t emit_align(struct buf *b, size_t alignment);
> +
> +size_t start_block(struct buf *b);
> +
> +void fill_prop_name(struct buf *b, size_t strs, size_t prop, size_t stro=
ff);
> +
> +/* FDT structure helpers */
> +size_t emit_fdt_header_vers(struct buf *b, uint32_t version,
> +			    uint32_t last_comp_version);
> +size_t emit_fdt_header(struct buf *b);
> +
> +void finish_rsvmap(struct buf *b, size_t hdr, size_t rsvmap);
> +void finish_struct_block(struct buf *b, size_t hdr, size_t start);
> +void finish_strings_block(struct buf *b, size_t hdr, size_t start);
> +void finish_totalsize(struct buf *b, size_t hdr);
> +
> +size_t emit_rsvmap_entry(struct buf *b, uint64_t addr, uint64_t size);
> +size_t emit_rsvmap_term(struct buf *b);
> +void emit_rsvmap_empty(struct buf *b, size_t hdr);
> +
> +size_t emit_begin_node(struct buf *b, const char *name);
> +size_t emit_end_node(struct buf *b);
> +size_t emit_fdt_end(struct buf *b);
> +size_t emit_prop_header(struct buf *b, int nameoff, int len);
> +size_t emit_prop_nil(struct buf *b, int nameoff);
> +size_t emit_prop_u32(struct buf *b, int nameoff, uint32_t val);
> +size_t emit_prop_u64(struct buf *b, int nameoff, uint64_t val);
> +size_t emit_prop_str(struct buf *b, int nameoff, const char *str);
> +
> +#define emit_prop_strings(b, nameoff, ...) \
> +	emit_prop_strings_(b, nameoff, __VA_ARGS__, NULL)
> +
> +size_t emit_prop_strings_(struct buf *b, int nameoff, ...);
> +
> +
> +/* Tree generator */
> +struct treegen {
> +	struct buf (*generator)(void);
> +	const char *filename;
> +};
> +#define TREE(name)	{ make_##name, #name ".dtb" }
> +
> +/* Tree harness */
> +struct treeharness {
> +	const char *name;
> +	const struct treegen *tab_treegen;
> +	unsigned int nb_treegen;
> +};
> +#define TREEHARNESS(name_, tab_treegen_) \
> +	{ \
> +		.name =3D name_, \
> +		.tab_treegen =3D tab_treegen_, \
> +		.nb_treegen =3D ARRAY_SIZE(tab_treegen_), \
> +	}
> +
> +#endif /* TREEGEN_H */
> --=20
> 2.56.1
>=20
>=20

--=20
David Gibson (he or they)	| I'll have my music baroque, and my code
david AT gibson.dropbear.id.au	| minimalist, thank you, not the other way
				| around.
http://www.ozlabs.org/~dgibson

--gGv/CGjdKU01POBL
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEO+dNsU4E3yXUXRK2zQJF27ox2GcFAms3GVYACgkQzQJF27ox
2GfonhAAlpLTp/PHbfYWyYIqsD9Bakxl78SUVkfvBj7h1WOrqiuBkV8xqhLe/0yK
tmyVK947mweMp/LNO4Jz7+RnAO42VpboAPdo+RYT4J3w/zF6aj+zpU2NkTOibGwT
JbrUIIZ02YfJG2ftUYTV6LjqqK34If0UJDCDGKtzrbwG3NXzZlWXy3YUhu6V4wMG
RW3mKuUmvkqdphW9kAf1igjSz9eck7XgJjIYPCpZGarHWzOMgEVFUst8clxEaLqM
s7qud5xTJNUkc9I+WZlMKcB5+P7KxY5fNabYPHx8Xqqoq7I02GrcP4M50/Sq3Wug
RdT+qOpeYXSxaN0qY+Me41kWqHlFysDcreXxESezjS2okbPOReh0+8hFignm8Mxq
rifHQlWMbi2Yt89z/0CyV/0qP8zd7JgXiT6TCfoN9UwDEJ1jdEMLhoDqmknPQiVa
zF84+NJnDnaYG4Rl4wzk2TijdnPw7FaFNU6OQ65v3Zl+QHrZMzJh4AK3++jZxD0o
BTLU1CGkJ0GJk4OCgukt2PcTOhcO27+nLnTx9pOGEc04YYz0ujKXw0+nd0My25OA
rzEQAQXn0n9Ndw3gGIBdbTdE70nLffM8DCOJe4ceaUfLvwiurYAQy2ZgqGZ6CGdA
fOe0C8sUseQTC6joh+g7+u4TKsZXNmkQ9W69A5EnXdVIOCz0DVk=
=FclJ
-----END PGP SIGNATURE-----

--gGv/CGjdKU01POBL--
