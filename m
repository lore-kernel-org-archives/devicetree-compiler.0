Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311188;
	b=tpGXpqa+/DyHs62opAa9spIPJg/r1YfBljwYzZgnSEXKNHbDjKPWvfYtirwXVtsGLTiT
	 GB6Ul+ujWbFmjqfAv2083nFFDcnGLOWubGzVrLnnKhfjBt5VXqrCHd2NcFhQxcbFyZKzf
	 dl9wTTXSXKDp9gCT8TwKdRzJmd+0peuVGcXE7pchf+onxnUMqn/DPcvZ93PwrrNQ7m3Pj
	 Gh6MzxbGE2DGhOrH4fteb4t3VJAlgEbLW/oBBJrgtAB89rzZ2kpYf71rQ6F+POev27Hhi
	 d9YmoinOTZq7DwQjTupCKYrF1Y3siAeuK3+8hXhlGqXdKtKDLbGyikP5+1CdvotuFqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311188;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=srKSReUSGJn+QVBnzQUwl3Iax0UJT+e1cQu91j19OMU=;
	b=FeC8XKZKyZfOyx3aCTa4CkE/aemQSSqAgD7Nnb6lr7H/nBrhZiOUBHVXes9BfFNwNETn
	 nriDxpvm2SAMuwz8h6wR5ER54aQoqw7e5644jc4DKCWJ4uoHDY74xaeR+FQPBIA81gg1K
	 RUZjOk9ShBB4+JheVJNYTywkLOPR+gP2IsrUPrFYCaN+jddKGKuJBFx89nYcgUoklMO1k
	 LLIsCPwdlEl5J+IXDv423Zy8RhbBQ3n8lhlQT4Yzm8YZwfZW3S0glAoBWXCHaw9uOiSTL
	 uaFyHSxQbRzSODFciqV7R5x1ej7QZ+bLwtUefp//APkr0BoJQtkWmG7uRyBoT4V7Dig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibson.dropbear.id.au;
	spf=pass smtp.mailfrom=gandalf.ozlabs.org;
	dkim=pass header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=rYenDVfA;
	arc=none smtp.remote-ip=150.107.74.76
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58DD0606A31D
	for <devicetree-compiler@vger.kernel.org>; Tue, 15 Dec 2026 05:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58DD0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibson.dropbear.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gandalf.ozlabs.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=rYenDVfA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=gibson.dropbear.id.au; s=202612; t=1797311185;
	bh=srKSReUSGJn+QVBnzQUwl3Iax0UJT+e1cQu91j19OMU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=rYenDVfAOIM+4fx/Bca8Eh0Yi4/DMyIPlkiJ/qEDVeZPEZvXLK1wkHQG1TPmmlznM
	 7bwAcJL4eqv9RjycWDJUQfJNA2Qtex4AvS3ExBEx6UijTk1lQb0OgaJqF6YvpzAKau
	 62JOX1KSsP8mjbHMvLTfY8GRSZe8U1iYrZ1aqaF941vgFDwEO7Ji3lGQ2PhOUR2cUE
	 AMB3fQduEhZnUKcaLioJm79ot5wWqw2yboPTO1fkRi2uB5hOQeZoTJeVfsMAFpkgXR
	 /eU1mk2iPuBVujvkrGGM2skvDNohDF+prXMVwrSLimGygPysumfYe+DsQNlRyVnuNm
	 NqMXYKdW9wMsg==
Received: by gandalf.ozlabs.org (Postfix, from userid 1007)
	id 4jpQ4d33Crz4wHH; Tue, 15 Dec 2026 16:06:25 +1100 (AEDT)
Date: Tue, 15 Dec 2026 15:52:59 +1100
From: David Gibson <david@gibson.dropbear.id.au>
To: Simon Glass <sjg@chromium.org>
Cc: Devicetree Compiler <devicetree-compiler@vger.kernel.org>,
	Herve Codina <herve.codina@bootlin.com>
Subject: Re: [PATCH v6 6/6] dtc: Allow a label on the first source layer
Message-ID: <ayDHoV1HWjB-QOqD@gractus.seuss>
References: <20261127201457.1837712-1-sjg@chromium.org>
 <20261127201457.1837712-7-sjg@chromium.org>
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
	protocol="application/pgp-signature"; boundary="w/sRHP7cs5azltVK"
Content-Disposition: inline
In-Reply-To: <20261127201457.1837712-7-sjg@chromium.org>

--w/sRHP7cs5azltVK
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 01:14:49PM -0700, Simon Glass wrote:
> In a plugin, a label on the first source layer, as in
> label: &ref { ... };, gives a syntax error, although a later source
> layer accepts it.
>=20
> Add an optional label, maybe_label, to the grammar rule for this,
> passing the label to merge_first_ref(), which adds it to the
> __overlay__ node, as for a later source layer. Use maybe_label for a
> later source layer too, so its labelled and unlabelled rules become one.
> Outside a plugin, this gives the same 'Label or path ... not found'
> error as &ref { ... }; does.
>=20
> A memreserve can also have a label. With the memreserves rule being
> right-recursive, the parser must decide whether the memreserves have
> ended when it sees the label, before it knows which this is. Make the
> rule left-recursive to avoid this conflict, building the list with
> add_reserve_entry(), and drop chain_reserve_entry() which is no longer
> used. The memreserves stay in the same order, since each one is now
> added to the end of the list, rather than the start.

It's a slight shame to remove the more natural chain_X() with the
(irrelevantly) more expensive add_X().  Oh well, it's worth it.

> The comment about $<flags>-1 names nonterminals which no longer exist.
> Correct it and put it once above the devicetree rule, rather than in
> only some of the actions which rely on it.

Thanks, applied.

>=20
> Add merge-first-labelled.dts to check this, along with
> merge-first-labelled-missing.dts for the error outside a plugin.
>=20
> Suggested-by: David Gibson <david@gibson.dropbear.id.au>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Simon Glass <sjg@chromium.org>
> ---
>=20
> Changes in v6:
> - Add new patch to allow a label on the first source layer
>=20
>  dtc-parser.y                           | 44 +++++++++++---------------
>  dtc.h                                  |  2 --
>  livetree.c                             | 14 +++-----
>  tests/merge-first-labelled-missing.dts |  6 ++++
>  tests/merge-first-labelled.dts         | 10 ++++++
>  tests/run_tests.sh                     | 13 ++++++++
>  6 files changed, 52 insertions(+), 37 deletions(-)
>  create mode 100644 tests/merge-first-labelled-missing.dts
>  create mode 100644 tests/merge-first-labelled.dts
>=20
> diff --git a/dtc-parser.y b/dtc-parser.y
> index 4a6da6d..2ccd4ab 100644
> --- a/dtc-parser.y
> +++ b/dtc-parser.y
> @@ -76,6 +76,7 @@ extern bool treesource_error;
>  %type <prop> propdef
>  %type <proplist> proplist
>  %type <labelref> dt_ref
> +%type <labelref> maybe_label
> =20
>  %type <node> devicetree
>  %type <node> nodedef
> @@ -133,9 +134,9 @@ memreserves:
>  		{
>  			$$ =3D NULL;
>  		}
> -	| memreserve memreserves
> +	| memreserves memreserve
>  		{
> -			$$ =3D chain_reserve_entry($1, $2);
> +			$$ =3D add_reserve_entry($1, $2);
>  		}
>  	;
> =20
> @@ -153,6 +154,19 @@ memreserve:
> =20
>  dt_ref: DT_LABEL_REF | DT_PATH_REF;
> =20
> +maybe_label:
> +	  /* empty */
> +		{
> +			$$ =3D NULL;
> +		}
> +	| DT_LABEL
> +	;
> +
> +/*
> + * The actions which check for a plugin rely on the rule being always:
> + *   headers memreserves devicetree
> + * so $<flags>-1 is what we want (headers)
> + */
>  devicetree:
>  	  '/' nodedef
>  		{
> @@ -162,22 +176,17 @@ devicetree:
>  		{
>  			$$ =3D merge_nodes($1, $3);
>  		}
> -	| dt_ref nodedef
> +	| maybe_label dt_ref nodedef
>  		{
>  			struct source_layer *layer;
> =20
> -			layer =3D build_layer_ref(NULL, $1, &@1, $2);
> -			/*
> -			 * We rely on the rule being always:
> -			 *   versioninfo plugindecl memreserves devicetree
> -			 * so $-1 is what we want (plugindecl)
> -			 */
> +			layer =3D build_layer_ref($1, $2, &@2, $3);
>  			if (!merge_first_ref(&$$, layer,
>  					     $<flags>-1 & DTSF_PLUGIN))
>  				treesource_error =3D true;
>  			free_layer(layer);
>  		}
> -	| devicetree DT_LABEL dt_ref nodedef
> +	| devicetree maybe_label dt_ref nodedef
>  		{
>  			struct source_layer *layer;
> =20
> @@ -187,21 +196,6 @@ devicetree:
>  			free_layer(layer);
>  			$$ =3D $1;
>  		}
> -	| devicetree dt_ref nodedef
> -		{
> -			struct source_layer *layer;
> -
> -			layer =3D build_layer_ref(NULL, $2, &@2, $3);
> -			/*
> -			 * We rely on the rule being always:
> -			 *   versioninfo plugindecl memreserves devicetree
> -			 * so $-1 is what we want (plugindecl)
> -			 */
> -			if (!merge_ref($1, layer, $<flags>-1 & DTSF_PLUGIN))
> -				treesource_error =3D true;
> -			free_layer(layer);
> -			$$ =3D $1;
> -

Nice to get rid of this entire rule.  I'm hoping we can get rid of a
few more with follow ups to this change.

}
>  	| devicetree DT_DEL_NODE dt_ref ';'
>  		{
>  			struct source_layer *layer;
> diff --git a/dtc.h b/dtc.h
> index 97db4dc..1a1006c 100644
> --- a/dtc.h
> +++ b/dtc.h
> @@ -313,8 +313,6 @@ struct reserve_info {
>  };
> =20
>  struct reserve_info *build_reserve_entry(uint64_t start, uint64_t len);
> -struct reserve_info *chain_reserve_entry(struct reserve_info *first,
> -					 struct reserve_info *list);
>  struct reserve_info *add_reserve_entry(struct reserve_info *list,
>  				       struct reserve_info *new);
> =20
> diff --git a/livetree.c b/livetree.c
> index 7ade91e..895eb0f 100644
> --- a/livetree.c
> +++ b/livetree.c
> @@ -421,15 +421,6 @@ struct reserve_info *build_reserve_entry(uint64_t ad=
dress, uint64_t size)
>  	return new;
>  }
> =20
> -struct reserve_info *chain_reserve_entry(struct reserve_info *first,
> -					struct reserve_info *list)
> -{
> -	assert(first->next =3D=3D NULL);
> -
> -	first->next =3D list;
> -	return first;
> -}
> -
>  struct reserve_info *add_reserve_entry(struct reserve_info *list,
>  				      struct reserve_info *new)
>  {
> @@ -546,7 +537,8 @@ static bool is_ref_relative(const char *ref)
>  /*
>   * Make the tree at *dtp from a first source layer which refers to a lab=
el or
>   * path, rather than being the root node. This is only valid in a plugin=
, where
> - * the source layer becomes an overlay fragment.
> + * the source layer becomes an overlay fragment, with any label on its
> + * __overlay__ node.
>   *
>   * Returns true on success, false on an error, which has been reported.
>   */
> @@ -565,6 +557,8 @@ bool merge_first_ref(struct node **dtp, struct source=
_layer *layer,
>  			     layer->ref);
>  		ok =3D false;
>  	}
> +	if (layer->label)
> +		add_label(&layer->node->labels, layer->label);
>  	/* Make a new, empty tree with a fragment@N node for the reference */
>  	*dtp =3D add_orphan_node(name_node(build_node(NULL, NULL, NULL), ""),
>  			       layer->node, layer->ref);
> diff --git a/tests/merge-first-labelled-missing.dts b/tests/merge-first-l=
abelled-missing.dts
> new file mode 100644
> index 0000000..9dce5eb
> --- /dev/null
> +++ b/tests/merge-first-labelled-missing.dts
> @@ -0,0 +1,6 @@
> +/dts-v1/;
> +
> +/* Only a plugin can start with a reference, even with a label */
> +newlabel: &nosuchnode {
> +	prop;
> +};
> diff --git a/tests/merge-first-labelled.dts b/tests/merge-first-labelled.=
dts
> new file mode 100644
> index 0000000..a6450c6
> --- /dev/null
> +++ b/tests/merge-first-labelled.dts
> @@ -0,0 +1,10 @@
> +/dts-v1/;
> +/plugin/;
> +
> +/* The parser must tell a labelled memreserve from a labelled source lay=
er */
> +mem: /memreserve/ 0x1000 0x100;
> +
> +/* A label on the first source layer goes on the __overlay__ node */
> +newlabel: &baselabel {
> +	prop;
> +};
> diff --git a/tests/run_tests.sh b/tests/run_tests.sh
> index 14a35db..72786c4 100755
> --- a/tests/run_tests.sh
> +++ b/tests/run_tests.sh
> @@ -782,6 +782,8 @@ dtc_tests () {
>  	$DTC -I dts -O dtb -o /dev/null "$SRCDIR/merge-first-ref.dts"
>      run_wrap_error_msg_test "merge-first-ref-relative.dts:5.1-14 Label-r=
elative reference label/node not supported in plugin" \
>  	$DTC -I dts -O dtb -o /dev/null "$SRCDIR/merge-first-ref-relative.dts"
> +    run_wrap_error_msg_test "merge-first-labelled-missing.dts:4.11-22 La=
bel or path nosuchnode not found" \
> +	$DTC -I dts -O dtb -o /dev/null "$SRCDIR/merge-first-labelled-missing.d=
ts"
>      run_wrap_error_msg_test "merge-labelled-relative.dts:8.11-31 Label-r=
elative reference baselabel/subnode not supported in plugin" \
>  	$DTC -I dts -O dtb -o /dev/null "$SRCDIR/merge-labelled-relative.dts"
>      run_wrap_error_msg_test "merge-path-relative.dts:8.1-18 Label-relati=
ve reference baselabel/node not supported in plugin" \
> @@ -815,6 +817,12 @@ dtc_tests () {
>      run_fdtget_test "/fragment@2/__overlay__" merge-labelled-base.test.d=
tb \
>  	/__symbols__ newlabel3
> =20
> +    # The same applies to a label on the first source layer
> +    run_dtc_test -@ -I dts -O dtb -o merge-first-labelled.test.dtb \
> +	"$SRCDIR/merge-first-labelled.dts"
> +    run_fdtget_test "/fragment@0/__overlay__" merge-first-labelled.test.=
dtb \
> +	/__symbols__ newlabel
> +
>      # In a plugin, &{label} is the same as &label
>      run_dtc_test -I dts -O dtb -o merge-label-braces.test.dtb \
>  	"$SRCDIR/merge-label-braces.dts"
> @@ -1219,6 +1227,11 @@ fdtoverlay_tests() {
>      run_fdtoverlay_test "/node" "/__symbols__" "newlabel3" "-ts" \
>  	merge-labelled-base-tree.test.dtb merge-labelled-target.test.dtb \
>  	merge-labelled-base.test.dtb
> +    run_dtc_test -@ -I dts -O dtb -o merge-first-labelled.test.dtb \
> +	"$SRCDIR/merge-first-labelled.dts"
> +    run_fdtoverlay_test "/node" "/__symbols__" "newlabel" "-ts" \
> +	merge-labelled-base-tree.test.dtb merge-labelled-target.test.dtb \
> +	merge-first-labelled.test.dtb
> =20
>      # verify that phandles are not overwritten
>      run_dtc_test -@ -I dts -O dtb -o overlay_base_phandle.test.dtb "$SRC=
DIR/overlay_base_phandle.dts"
> --=20
> 2.43.0
>=20
>=20

--=20
David Gibson (he or they)	| I'll have my music baroque, and my code
david AT gibson.dropbear.id.au	| minimalist, thank you, not the other way
				| around.
http://www.ozlabs.org/~dgibson

--w/sRHP7cs5azltVK
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEO+dNsU4E3yXUXRK2zQJF27ox2GcFAmsgx6EACgkQzQJF27ox
2Gc/vQ//dFawdukyyhsrv5Tzp5Ab7gihuDg3HYYqkg/lzXUPLt1ryJNsVsOS47VO
MgdXjFq1es3s4jvgl47I8REvClAQ1Lwg6sMoPnefaXiQCyr0vKw8pLQXTDDyHMI6
ZnknU5SzHwy1tgQwkuTSIEBV8zpveBQIYkJYM5RQXIWmtvJrRG0kksc4R/AahH8l
NpPcu0QDS+j1jTY7Nq2gobRT9RCYxQJJzWH/P6PBowOvtYmPQo2iOSjnsNSh58ZN
0kM7zOPoiovj6Edck9FfkNM1ccqtBAChyHtYA/pOyqRYfuocvgmlvyLFFpx55X+q
dScr9L2yFaH9PMVuzm5s2yTelCFFh/i0wXX74BRlzTNm/zjNxOrYt4R4RrEFzPSr
botMRGFbRNzVuG2j7755N7FI9jG7bEWKqL5rnRwA0HDb0NJFxUel0pe7WZXUiQDJ
7VL2SAMs49GnOKnXrW6eJ2QZJlZ5rr3zoD7GveBQScxflJEDO5YUkIoSshKgXejD
figwWrbISEk7BBYcggA3wLFHg49iViqzdkeCjd3zi45s6KF8rYKmMBrq61gar4ir
VdEjL1Gh5x6ZJtjs9t5ppadgoRsoQugNl2/34JBmRjKfG/6uS/Sy+smnAgjkQspt
5UMmSO4R2pGd0xOpbJhH+dsfFfkHpQLbI1cOriGVlC9H9x4//AY=
=rmMC
-----END PGP SIGNATURE-----

--w/sRHP7cs5azltVK--
