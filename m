Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313972;
	b=eIwic0JEgHUZWYFPPfumuN1G8SaCT5U24ofkSkPIVNRQXasXmFmFspMPLCdgrijB4ZZp
	 /729NvT+QvRdxtnlBZBIYiJz7JEIsq3TND6t0866SoPGLKtJQD+R47QKYmzWBeAgJDpZT
	 S0XVF5I2slXsd1Inm0SjVV1PNdFT//oDSgaDSjIk0Rx/YEaw/zWiA/foKlzOY9lIO04kR
	 8gKhY/4V5vixrPB0AnuvYpxgNV/IkVB7/tqwJHwTO9n7+eqgog3kceP+KTA0Daw0YupuQ
	 vtf4i3FyVIG4BQ/5eVQYCHsaJUPVTbYa2JqHLDM0wtAGcNc96Eec5whUCugp0nfFZEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313972;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Wrxbg2bhyy9IpNBsu+VaLey0szvuIjcMqBL0zgkI6yY=;
	b=oSRJ0CZ7NHLeLG7Olje8mrOf47itW6+xVoVhWYC23BJRslvi89ztX9zOrLEol/jBs0PY
	 qeFMB0u7RLRHhgEKp39AvF4Qr6yTDPHVaGkbsf7XfUxE7M+P4Nmb8pn6vTLIJJsWs1VsL
	 I+tEUTbrTg5AhYKtsPv1LukxGPdapkPMWefZRw6ST5sCXgBK5P1PYJh4YxdcUn7LwXKGV
	 iuCMYVlB/JTMgJkX0bDUG6eMs/WFvSi0Mql4RE6M+aqO7nprLo59H1Cl0MCLJRI2QZrqG
	 ry4oYah0xe2xLymhWXWO9EsPC2FE8KSPCHRgdWuQAbQHu/iDt0gFpfv9X8tVqpFsfRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibson.dropbear.id.au;
	spf=pass smtp.mailfrom=gandalf.ozlabs.org;
	dkim=pass header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=FoTicRL8;
	arc=none smtp.remote-ip=150.107.74.76
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B0B606A31D;
	Tue, 15 Dec 2026 05:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibson.dropbear.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gandalf.ozlabs.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=FoTicRL8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=gibson.dropbear.id.au; s=202612; t=1797313968;
	bh=Wrxbg2bhyy9IpNBsu+VaLey0szvuIjcMqBL0zgkI6yY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=FoTicRL8ECvkguqacNsMRosvEtBBMhsT2qzQX33zSwrAUi5DtXb88gDMEamkXdKw4
	 exTAsGrQme3aV7vNxMjyo8ZGhane7IJqpxWrqeODQZgMMFBi+kr9MySzKzEFz3615p
	 HhwfLO+MD1dsgYChI2L26fg6TfEt17XM3xA70zsPZD4Y5XBy27xA4u0IPK8/JqlNyI
	 5XJYfSYFBKxnRYL7rbRPrVMv9NjVdVSlZ/WsaDeni1yFvo2y3aOWpKo9/HWIJOhoq+
	 9qesZ/0VvhAGlvIXtwMVZD8zAW1/9ZXRF/38/b7W4oxRuPn6XogTxrrSekHuC+TvvJ
	 k0ql37dbg0l2A==
Received: by gandalf.ozlabs.org (Postfix, from userid 1007)
	id 4jpR685XCWz4wJg; Tue, 15 Dec 2026 16:52:48 +1100 (AEDT)
Date: Tue, 15 Dec 2026 16:52:43 +1100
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
Subject: Re: [PATCH v4 01/22] libfdt: Don't assume the root node is available
 at offset 0
Message-ID: <ayDVjzC26dZ4Xl2T@gractus.seuss>
References: <20261126112239.636284-1-herve.codina@bootlin.com>
 <20261126112239.636284-2-herve.codina@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="aSMSmz9VCbgZ6A8o"
Content-Disposition: inline
In-Reply-To: <20261126112239.636284-2-herve.codina@bootlin.com>

--aSMSmz9VCbgZ6A8o
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 12:22:18PM +0100, Herve Codina wrote:
> In several places, libfdt assumes that the root offset (i.e. the first
> FDT_BEGIN_NODE tag) is present at offset 0 of the structure block.
>=20
> This assumption is not correct. An FDT_NOP tag can be present at offset
> 0 and this is a legitimate case. Indeed, the device-tree specification
> [0] defines the FDT_NOP tag as follows:
>=20
>    The FDT_NOP token will be ignored by any program parsing the device
>    tree. This token has no extra data; so it is followed immediately by
>    the next token, which can be any valid token. A property or node
>    definition in the tree can be overwritten with FDT_NOP tokens to
>    remove it from the tree without needing to move other sections of
>    the tree=E2=80=99s representation in the devicetree blob.
>=20
> Nothing specifies a location for this tag, so it has to be simply
> ignored. Having this tag at offset 0 doesn't make an exception; the tag
> has to be ignored.
>=20
> Introduce fdt_root_offset() in order to get the offset of the root node
> (first FDT_BEGIN_NODE tag) available in an FDT blob taking care of
> FDT_NOP tags.
>=20
> Use this function to get the root node offset instead of looking for
> this node at offset 0.
>=20
> [0] https://github.com/devicetree-org/devicetree-specification/blob/main/=
source/chapter5-flattened-format.rst?plain=3D1#L317
>=20
> Signed-off-by: Herve Codina <herve.codina@bootlin.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>

Mostly looks good, but a few minor things to fix.

> ---
>  libfdt/fdt.c             | 43 ++++++++++++++++++++++---
>  libfdt/fdt_ro.c          | 69 ++++++++++++++++++++++++++++++----------
>  libfdt/fdt_rw.c          |  8 ++++-
>  libfdt/libfdt.h          | 15 ++++++++-
>  libfdt/libfdt_internal.h |  2 +-
>  libfdt/version.lds       |  1 +
>  6 files changed, 113 insertions(+), 25 deletions(-)
>=20
> diff --git a/libfdt/fdt.c b/libfdt/fdt.c
> index c7cedfba..a5ec7f95 100644
> --- a/libfdt/fdt.c
> +++ b/libfdt/fdt.c
> @@ -253,16 +253,49 @@ uint32_t fdt_next_tag(const void *fdt, int startoff=
set, int *nextoffset)
>  	return tag;
>  }
> =20
> -int fdt_check_node_offset_(const void *fdt, int offset)
> +int fdt_root_offset(const void *fdt)
>  {
> +	int nextoffset =3D 0;
> +	int offset;
> +	uint32_t tag;
> +
> +	do {
> +		offset =3D nextoffset;
> +		tag =3D fdt_next_tag(fdt, offset, &nextoffset);
> +		switch (tag) {
> +		case FDT_END_NODE:
> +		case FDT_PROP:
> +			return -FDT_ERR_BADSTRUCTURE;
> +
> +		case FDT_BEGIN_NODE:
> +			return offset;
> +
> +		default:
> +			break;
> +		}
> +	} while (tag !=3D FDT_END);
> +
> +	return (nextoffset < 0) ? nextoffset : -FDT_ERR_BADSTRUCTURE;
> +}
> +
> +int fdt_check_node_offset_(const void *fdt, int *offset)
> +{
> +	int nextoffset;
> +
>  	if (!can_assume(VALID_INPUT)
> -	    && ((offset < 0) || (offset % FDT_TAGSIZE)))
> +	    && ((*offset < 0) || (*offset % FDT_TAGSIZE)))
>  		return -FDT_ERR_BADOFFSET;
> =20
> -	if (fdt_next_tag(fdt, offset, &offset) !=3D FDT_BEGIN_NODE)
> +	if (*offset =3D=3D 0) {
> +		*offset =3D fdt_root_offset(fdt);
> +		if (*offset < 0)
> +			return *offset;
> +	}
> +
> +	if (fdt_next_tag(fdt, *offset, &nextoffset) !=3D FDT_BEGIN_NODE)
>  		return -FDT_ERR_BADOFFSET;
> =20
> -	return offset;
> +	return nextoffset;
>  }
> =20
>  int fdt_check_prop_offset_(const void *fdt, int offset)
> @@ -283,7 +316,7 @@ int fdt_next_node(const void *fdt, int offset, int *d=
epth)
>  	uint32_t tag;
> =20
>  	if (offset >=3D 0)
> -		if ((nextoffset =3D fdt_check_node_offset_(fdt, offset)) < 0)
> +		if ((nextoffset =3D fdt_check_node_offset_(fdt, &offset)) < 0)
>  			return nextoffset;
> =20
>  	do {
> diff --git a/libfdt/fdt_ro.c b/libfdt/fdt_ro.c
> index 05903e39..1a4b3aec 100644
> --- a/libfdt/fdt_ro.c
> +++ b/libfdt/fdt_ro.c
> @@ -291,7 +291,7 @@ int fdt_path_offset_namelen(const void *fdt, const ch=
ar *path, int namelen)
>  		while (*p =3D=3D '/') {
>  			p++;
>  			if (p =3D=3D end)
> -				return offset;
> +				goto terminate;
>  		}
>  		q =3D memchr(p, '/', end - p);
>  		if (! q)
> @@ -304,7 +304,13 @@ int fdt_path_offset_namelen(const void *fdt, const c=
har *path, int namelen)
>  		p =3D q;
>  	}
> =20
> -	return offset;
> +terminate:
> +	/*
> +	 * Return a single canonical offset for the root node: if the path
> +	 * resolved to offset 0 but the blob has FDT_NOP tags before the root,
> +	 * report the real root offset instead.
> +	 */
> +	return offset ? offset : fdt_root_offset(fdt);

It would be more natural to unconditionally initialise offset to
fdt_root_offset() at the top of the function rather than special
casing this for path=3D=3D"/".  With this draft it gets handled here for
path=3D=3D"/" but for other cases fdt_root_offset() is still called, but
hidden within fdt_subnode_offset_namelen() -> fdt_check_node_offset_().
Clearer to always do it up front.

>  }
> =20
>  int fdt_path_offset(const void *fdt, const char *path)
> @@ -314,14 +320,17 @@ int fdt_path_offset(const void *fdt, const char *pa=
th)
> =20
>  const char *fdt_get_name(const void *fdt, int nodeoffset, int *len)
>  {
> -	const struct fdt_node_header *nh =3D fdt_offset_ptr_(fdt, nodeoffset);
> +	const struct fdt_node_header *nh;
>  	const char *nameptr;
>  	int err;
> =20
> -	if (!can_assume(VALID_DTB) && (((err =3D fdt_ro_probe_(fdt)) < 0)
> -	    || ((err =3D fdt_check_node_offset_(fdt, nodeoffset)) < 0)))
> -			goto fail;
> +	if (!can_assume(VALID_DTB) && (err =3D fdt_ro_probe_(fdt)) < 0)
> +		goto fail;
> +
> +	if ((err =3D fdt_check_node_offset_(fdt, &nodeoffset)) < 0)
> +		goto fail;
> =20
> +	nh =3D fdt_offset_ptr_(fdt, nodeoffset);
>  	nameptr =3D nh->name;
> =20
>  	if (!can_assume(LATEST) && fdt_version(fdt) < 0x10) {
> @@ -354,7 +363,7 @@ int fdt_first_property_offset(const void *fdt, int no=
deoffset)
>  {
>  	int offset;
> =20
> -	if ((offset =3D fdt_check_node_offset_(fdt, nodeoffset)) < 0)
> +	if ((offset =3D fdt_check_node_offset_(fdt, &nodeoffset)) < 0)
>  		return offset;
> =20
>  	return nextprop_(fdt, offset);
> @@ -584,6 +593,7 @@ int fdt_get_path(const void *fdt, int nodeoffset, cha=
r *buf, int buflen)
>  {
>  	int pdepth =3D 0, p =3D 0;
>  	int offset, depth, namelen, err;
> +	int root_offset;
>  	const char *name;
> =20
>  	FDT_RO_PROBE(fdt);
> @@ -592,10 +602,17 @@ int fdt_get_path(const void *fdt, int nodeoffset, c=
har *buf, int buflen)
>  		return -FDT_ERR_NOSPACE;
> =20
>  	if (!can_assume(VALID_INPUT)
> -	    && ((err =3D fdt_check_node_offset_(fdt, nodeoffset)) < 0))
> +	    && ((err =3D fdt_check_node_offset_(fdt, &nodeoffset)) < 0))
>  		return err;
> =20
> -	for (offset =3D 0, depth =3D 0;
> +	root_offset =3D fdt_root_offset(fdt);
> +	if (root_offset < 0)
> +		return root_offset;

I don't think you need to add the temporary and separate check...

> +
> +	if (!nodeoffset)
> +		nodeoffset =3D root_offset;
> +
> +	for (offset =3D root_offset, depth =3D 0;

=2E.. if you set offset =3D fdt_root_offset() here, then...

>  	     (offset >=3D 0) && (depth >=3D 0) && (offset <=3D nodeoffset);

=2E.. the offset >=3D 0 should catch failures from fdt_root_offset() just
like it does for fdt_next_node().

>  	     offset =3D fdt_next_node(fdt, offset, &depth)) {
>  		while (pdepth > depth) {
> @@ -641,13 +658,21 @@ int fdt_supernode_atdepth_offset(const void *fdt, i=
nt nodeoffset,
>  {
>  	int offset, depth;
>  	int supernodeoffset =3D -FDT_ERR_INTERNAL;
> +	int root_offset;
> =20
>  	FDT_RO_PROBE(fdt);
> =20
>  	if (supernodedepth < 0)
>  		return -FDT_ERR_NOTFOUND;
> =20
> -	for (offset =3D 0, depth =3D 0;
> +	root_offset =3D fdt_root_offset(fdt);
> +	if (root_offset < 0)
> +		return root_offset;
> +
> +	if (!nodeoffset)
> +		nodeoffset =3D root_offset;
> +
> +	for (offset =3D root_offset, depth =3D 0;

Same comments as for fdt_get_path()

>  	     (offset >=3D 0) && (offset <=3D nodeoffset);
>  	     offset =3D fdt_next_node(fdt, offset, &depth)) {
>  		if (depth =3D=3D supernodedepth)
> @@ -677,12 +702,15 @@ int fdt_supernode_atdepth_offset(const void *fdt, i=
nt nodeoffset,
>  int fdt_node_depth(const void *fdt, int nodeoffset)
>  {
>  	int nodedepth;
> -	int err;
> +	int offset;
> +
> +	offset =3D fdt_supernode_atdepth_offset(fdt, nodeoffset, 0, &nodedepth);
> +	if (offset < 0)
> +		return offset;
> +
> +	if (!can_assume(LIBFDT_FLAWLESS) && offset !=3D fdt_root_offset(fdt))
> +		return -FDT_ERR_INTERNAL;
> =20
> -	err =3D fdt_supernode_atdepth_offset(fdt, nodeoffset, 0, &nodedepth);
> -	if (err)
> -		return (can_assume(LIBFDT_FLAWLESS) || err < 0) ? err :
> -			-FDT_ERR_INTERNAL;
>  	return nodedepth;
>  }
> =20
> @@ -690,13 +718,20 @@ int fdt_parent_offset(const void *fdt, int nodeoffs=
et)
>  {
>  #if FDT_PARENT_MAX_DEPTH
>  	int supernode[FDT_PARENT_MAX_DEPTH];
> -	int offset, depth;
> +	int root_offset, offset, depth;
>  #endif
>  	int nodedepth;
> =20
>  #if FDT_PARENT_MAX_DEPTH
>  	FDT_RO_PROBE(fdt);
> =20
> +	root_offset =3D fdt_root_offset(fdt);
> +	if (root_offset < 0)
> +		return root_offset;
> +
> +	if (!nodeoffset)
> +		nodeoffset =3D root_offset;
> +
>  	/*
>  	 * Walk the tree once, remembering the most recent node seen at each
>  	 * depth. On reaching the target node, its parent is the last node
> @@ -708,7 +743,7 @@ int fdt_parent_offset(const void *fdt, int nodeoffset)
>  	 * happens when nodeoffset does not name a node. Fall back in that
>  	 * case, so that the checks below reject it
>  	 */
> -	for (offset =3D 0, depth =3D 0;
> +	for (offset =3D root_offset, depth =3D 0;

Same comments as for fdt_get_path().

>  	     offset >=3D 0 && offset <=3D nodeoffset;
>  	     offset =3D fdt_next_node(fdt, offset, &depth)) {
>  		if (depth < 0)
> diff --git a/libfdt/fdt_rw.c b/libfdt/fdt_rw.c
> index 1f2c56f4..ee1e94e6 100644
> --- a/libfdt/fdt_rw.c
> +++ b/libfdt/fdt_rw.c
> @@ -226,7 +226,7 @@ static int fdt_add_property_(void *fdt, int nodeoffse=
t, const char *name,
>  	int err;
>  	int allocated;
> =20
> -	if ((nextoffset =3D fdt_check_node_offset_(fdt, nodeoffset)) < 0)
> +	if ((nextoffset =3D fdt_check_node_offset_(fdt, &nodeoffset)) < 0)
>  		return nextoffset;
> =20
>  	namestroff =3D fdt_find_add_string_(fdt, name, namelen, &allocated);
> @@ -390,6 +390,12 @@ int fdt_add_subnode_namelen(void *fdt, int parentoff=
set,
> =20
>  	FDT_RW_PROBE(fdt);
> =20
> +	if (!parentoffset) {
> +		parentoffset =3D fdt_root_offset(fdt);
> +		if (parentoffset < 0)
> +			return parentoffset;
> +	}
> +

Won't fdt_subnode_offset_namelen() already do the equivalent of this?

>  	offset =3D fdt_subnode_offset_namelen(fdt, parentoffset, name, namelen);
>  	if (offset >=3D 0)
>  		return -FDT_ERR_EXISTS;
> diff --git a/libfdt/libfdt.h b/libfdt/libfdt.h
> index c69a18ed..7a1915a5 100644
> --- a/libfdt/libfdt.h
> +++ b/libfdt/libfdt.h
> @@ -503,6 +503,19 @@ int fdt_num_mem_rsv(const void *fdt);
>   */
>  int fdt_get_mem_rsv(const void *fdt, int n, uint64_t *address, uint64_t =
*size);
> =20
> +/**
> + * fdt_root_offset - Get the offset of the root node
> + * @fdt: pointer to the device tree blob
> + *
> + * The root node can be located after the offset 0. Indeed FDT_NOP tags =
can be
> + * present at offset 0. fdt_root_offset() takes care of those possible F=
DT_NOP
> + * tags.
> + *
> + * returns: offset of the root node or negative libfdt error value other=
wise
> + */
> +int fdt_root_offset(const void *fdt);
> +
> +
>  /**
>   * fdt_subnode_offset_namelen - find a subnode based on substring
>   * @fdt: pointer to the device tree blob
> @@ -1025,7 +1038,7 @@ int fdt_get_path(const void *fdt, int nodeoffset, c=
har *buf, int buflen);
>   * at a specific depth from the root (where the root itself has depth
>   * 0, its immediate subnodes depth 1 and so forth).  So
>   *	fdt_supernode_atdepth_offset(fdt, nodeoffset, 0, NULL);
> - * will always return 0, the offset of the root node.  If the node at
> + * will always return the offset of the root node.  If the node at
>   * nodeoffset has depth D, then:
>   *	fdt_supernode_atdepth_offset(fdt, nodeoffset, D, NULL);
>   * will return nodeoffset itself.
> diff --git a/libfdt/libfdt_internal.h b/libfdt/libfdt_internal.h
> index eefea2a3..8df9ffba 100644
> --- a/libfdt/libfdt_internal.h
> +++ b/libfdt/libfdt_internal.h
> @@ -20,7 +20,7 @@ int32_t fdt_ro_probe_(const void *fdt);
>  		}							\
>  	}
> =20
> -int fdt_check_node_offset_(const void *fdt, int offset);
> +int fdt_check_node_offset_(const void *fdt, int *offset);
>  int fdt_check_prop_offset_(const void *fdt, int offset);
> =20
>  const char *fdt_find_string_len_(const char *strtab, int tabsize, const =
char *s,
> diff --git a/libfdt/version.lds b/libfdt/version.lds
> index cbfef546..d0b71669 100644
> --- a/libfdt/version.lds
> +++ b/libfdt/version.lds
> @@ -7,6 +7,7 @@ LIBFDT_1.2 {
>  		fdt_string;
>  		fdt_num_mem_rsv;
>  		fdt_get_mem_rsv;
> +		fdt_root_offset;
>  		fdt_subnode_offset_namelen;
>  		fdt_subnode_offset;
>  		fdt_path_offset_namelen;
> --=20
> 2.56.1
>=20
>=20

--=20
David Gibson (he or they)	| I'll have my music baroque, and my code
david AT gibson.dropbear.id.au	| minimalist, thank you, not the other way
				| around.
http://www.ozlabs.org/~dgibson

--aSMSmz9VCbgZ6A8o
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEO+dNsU4E3yXUXRK2zQJF27ox2GcFAmsg1Y8ACgkQzQJF27ox
2GdMSA//X5A+rqAeB09Xdbk2DokBWhZOpJpf+hPN+bHalYV9uX1NwUWDO0gKeF9h
cpV11Do5c5546O3/THbP8FIOKH/Y0Whp+ok1gJoINWX9Q66WQHUhpV++I++QWI7p
B406qvENFbSMUlkUPzgRipdv8kTZnwMNXK0c1sigVvWJazlDNfgv2rjo+MJlOnG5
9mW++tUWqc4tilOSDJsswsvAN7gH7RZVYhfpSGEShFjwHkvr30JbZrsLw0sH6K29
v5gIqPK+WWUPHX4MumJfCSFi4E7ijTW4b4BsWT+e8YBRE9M1ur9EF8SMubRZG5Or
xmw/SiJG6f8V8APoD3vy3fmqclmL/DrxctrVbEOpYEf+zp5ubBRQOPhRHCp8Q7Xl
Gn9IZQLoRWLtoWHstMdMDaZYQmUFQXgMvdFwdnRY7/SMu1epHWn/RjJpj1mUyIaN
CoyNJjfSg/aIlvQ8TWuA9aCQsUwDjhPj5uCjIp8AyzzPAh/UWoxaZwQUcDL2mL/I
oWfhGvIOTLS6zgeW81WfO4uy/zrzkeZ9yGTeayn80xRj+JHMd5WKKX1hgL0caaii
fJnsZkT9uZMvVjvDBdF5+dEi4obnAnuTZXc9bmAyt5jz49QWvlvLCo5zoU8g7qVE
EVofvppow4BAOdo59AjajtS7GLGzKkL6unjGS+3ktV4xV5qAqXk=
=fLac
-----END PGP SIGNATURE-----

--aSMSmz9VCbgZ6A8o--
