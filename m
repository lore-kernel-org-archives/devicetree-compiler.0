Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631607;
	b=ek6xcYnmbuyR3Jkp+w91GQ6hLjAOHz7x3uyKFZNGFlPQK9jDQaKRD0v9Le0ONiFsvixi
	 UE62CXGBpfqtMzg0KHitsAxSF98hZkuaj3ENdVQAbpkBg5kpMnvyb7k05GBSYEffY99i0
	 BqpSmUak7E7UtcbNXYpoL/ryoheilkBfRisSF/vwvXqK9DN2BdOPkbWTEAw3fm601a4YH
	 4yEIPHj4MCpJ6oIK8cq+5wj0GmRXWWxpBiZGGW9oXyKR1NqDn4do9CXgw90cUiZ4bdwRN
	 nOqTDC5yz1chganxTJhaXlOjhUK1WC/dYveT6FhJavTmTAn9Og2co7/D4vkyzrPstoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631607;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Y6T3KWwULxXuAHPI8NAmfuUjCrNjxbhvAzyprLPWzV4=;
	b=0mag4FVyO7YO3KWV2Bz78a99aSpxZcgxF+yy1ZddkuEBw0gBZkKJIxgnl+JZcSqLdOLu
	 5DtuS022JHkuIvAj5lrlhhLUGr5iOVQwaFL+AxRNcgmFiuXahdIMpcSgTIwyfEQuuCHpf
	 eOqtAqsGMWlUbgj/PhE94tXeOIkxW52yvLZVFVjUzhVQ4dI0L7ML/sBWOUnOXbEc3YLuq
	 aZvZywizRlRCA58zqhHLOIhw4kc2ujaTpSivZHP3LrDqNvJlzwZXVT4m6GE4FAvVoeQQi
	 9WLqINBxt1/SC5K1BHROcAZrbEegAUKaeH/srTOTThwsqXqsBACYgD0E5QxqAr0nEIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibson.dropbear.id.au;
	spf=pass smtp.mailfrom=gandalf.ozlabs.org;
	dkim=pass header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=oOsgdLkK;
	arc=none smtp.remote-ip=150.107.74.76
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E86606A322
	for <devicetree-compiler@vger.kernel.org>; Mon,  7 Dec 2026 08:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E86606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibson.dropbear.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gandalf.ozlabs.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=oOsgdLkK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=gibson.dropbear.id.au; s=202612; t=1796631597;
	bh=Y6T3KWwULxXuAHPI8NAmfuUjCrNjxbhvAzyprLPWzV4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=oOsgdLkK3exBw3Rt/3DbQoUp9eQN6Xa/RrOLqqGJwme13uoKXvjUQs3z4qVd9nGbu
	 AtRE4buuEoXnU2TOwSGGMXD8TdCm+shVs0upbSTYykxxCkr3BOlS1j8WLqot4fqpnW
	 R4QD+fmZLdDb7WvvPksWmmCu04R+bBQA+9jt/ALgCqu7r9/MaqXIO2OH6poVFElL1/
	 IBsRYKcHtCFZzDOEVAb/1R4G9RIvdBCvzg5cRF+4iOJMF1mUrSkneKwDOrwIh4nX0M
	 o0094FH8aoLbYge7/g+WppI7FwJGBS8XsW7VluXtqj9ieM+TJWft66AcIjJIA5OHxC
	 ODivHLr4IsVCg==
Received: by gandalf.ozlabs.org (Postfix, from userid 1007)
	id 4jjZld5nYsz4w1V; Mon, 07 Dec 2026 19:19:57 +1100 (AEDT)
Date: Mon, 7 Dec 2026 15:28:03 +1100
From: David Gibson <david@gibson.dropbear.id.au>
To: Simon Glass <sjg@chromium.org>
Cc: Devicetree Compiler <devicetree-compiler@vger.kernel.org>,
	Herve Codina <herve.codina@bootlin.com>
Subject: Re: [PATCH v6 2/6] dtc: Move first-reference handling out of the
 grammar
Message-ID: <axY10jt2JalosB4r@gractus.seuss>
References: <20261127201457.1837712-1-sjg@chromium.org>
 <20261127201457.1837712-3-sjg@chromium.org>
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
	protocol="application/pgp-signature"; boundary="2fILmEOLvBc/BORt"
Content-Disposition: inline
In-Reply-To: <20261127201457.1837712-3-sjg@chromium.org>

--2fILmEOLvBc/BORt
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 01:14:45PM -0700, Simon Glass wrote:
> In a plugin, the first source layer can refer to a label or path instead
> of being the root node. The grammar action for this holds its merge
> logic, which makes an overlay fragment in a new tree.
>=20
> Move it into a new merge_first_ref(), passing it a struct source_layer
> for the reference and node. This is the last user of is_ref_relative()
> in the grammar, so make that function static.
>=20
> The output does not change.
>=20
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Simon Glass <sjg@chromium.org>
> Reviewed-by: David Gibson <david@gibson.dropbear.id.au>

Applied as a reasonable interim step, although it has a couple of
minor warts:

> ---
>=20
> (no changes since v5)
>=20
> Changes in v5:
> - Use the term 'source layer' rather than 'fragment'
>=20
> Changes in v4:
> - Free the fragment after merging it
>=20
> Changes in v2:
> - Return true on success from merge_first_ref()
> - Use dt_ref instead of fragment_ref
>=20
>  dtc-parser.y | 15 +++++++--------
>  dtc.h        |  3 ++-
>  livetree.c   | 31 ++++++++++++++++++++++++++++++-
>  3 files changed, 39 insertions(+), 10 deletions(-)
>=20
> diff --git a/dtc-parser.y b/dtc-parser.y
> index 98b68b1..4a6da6d 100644
> --- a/dtc-parser.y
> +++ b/dtc-parser.y
> @@ -164,19 +164,18 @@ devicetree:
>  		}
>  	| dt_ref nodedef
>  		{
> +			struct source_layer *layer;
> +
> +			layer =3D build_layer_ref(NULL, $1, &@1, $2);
>  			/*
>  			 * We rely on the rule being always:
>  			 *   versioninfo plugindecl memreserves devicetree
>  			 * so $-1 is what we want (plugindecl)
>  			 */
> -			if (!($<flags>-1 & DTSF_PLUGIN))
> -				ERROR(&@2, "Label or path %s not found", $1);
> -			else if (is_ref_relative($1))
> -				ERROR(&@2, "Label-relative reference %s not supported in plugin", $1=
);
> -			$$ =3D add_orphan_node(
> -					name_node(build_node(NULL, NULL, NULL),
> -						  ""),
> -					$2, $1);
> +			if (!merge_first_ref(&$$, layer,
> +					     $<flags>-1 & DTSF_PLUGIN))
> +				treesource_error =3D true;
> +			free_layer(layer);
>  		}
>  	| devicetree DT_LABEL dt_ref nodedef
>  		{
> diff --git a/dtc.h b/dtc.h
> index eaf247f..97db4dc 100644
> --- a/dtc.h
> +++ b/dtc.h
> @@ -351,6 +351,8 @@ struct source_layer *build_layer_delete_node(char *re=
f,
>  struct source_layer *build_layer_omit_if_no_ref(char *ref,
>  						struct srcpos *ref_srcpos);
>  void free_layer(struct source_layer *layer);
> +bool merge_first_ref(struct node **dtp, struct source_layer *layer,
> +		     bool plugin);
>  bool merge_ref(struct node *dt, struct source_layer *layer, bool plugin);
>  bool merge_delete_node(struct node *dt, struct source_layer *layer);
>  bool merge_omit_if_no_ref(struct node *dt, struct source_layer *layer);
> @@ -370,7 +372,6 @@ struct dt_info {
>  struct dt_info *build_dt_info(unsigned int dtsflags,
>  			      struct reserve_info *reservelist,
>  			      struct node *tree, uint32_t boot_cpuid_phys);
> -bool is_ref_relative(const char *ref);
>  void sort_tree(struct dt_info *dti);
>  void generate_labels_from_tree(struct dt_info *dti, const char *name);
>  void generate_label_tree(struct dt_info *dti, const char *name, bool all=
ocph);
> diff --git a/livetree.c b/livetree.c
> index 76bfa39..96f4cf2 100644
> --- a/livetree.c
> +++ b/livetree.c
> @@ -538,11 +538,40 @@ struct dt_info *build_dt_info(unsigned int dtsflags,
>  }
> =20
>  /* Check whether a reference is relative to a label, e.g. &{label/node} =
*/
> -bool is_ref_relative(const char *ref)
> +static bool is_ref_relative(const char *ref)
>  {
>  	return ref[0] !=3D '/' && strchr(&ref[1], '/');
>  }
> =20
> +/*
> + * Make the tree at *dtp from a first source layer which refers to a lab=
el or
> + * path, rather than being the root node. This is only valid in a plugin=
, where
> + * the source layer becomes an overlay fragment.
> + *
> + * Returns true on success, false on an error, which has been reported.
> + */
> +bool merge_first_ref(struct node **dtp, struct source_layer *layer,
> +		     bool plugin)
> +{

I hope we can share more of this with the normal merge_ref() in future.

> +	bool ok =3D true;
> +
> +	if (!plugin) {
> +		srcpos_error(layer->node->srcpos, "Error",
> +			     "Label or path %s not found", layer->ref);

This error message is borderline misleading.

> +		ok =3D false;
> +	} else if (is_ref_relative(layer->ref)) {
> +		srcpos_error(layer->node->srcpos, "Error",
> +			     "Label-relative reference %s not supported in plugin",
> +			     layer->ref);
> +		ok =3D false;
> +	}
> +	/* Make a new, empty tree with a fragment@N node for the reference */
> +	*dtp =3D add_orphan_node(name_node(build_node(NULL, NULL, NULL), ""),
> +			       layer->node, layer->ref);
> +
> +	return ok;
> +}
> +
>  /*
>   * Merge a source layer which refers to a label or path into the node it=
 refers
>   * to, adding any label in the source layer to that node.
> --=20
> 2.43.0
>=20
>=20

--=20
David Gibson (he or they)	| I'll have my music baroque, and my code
david AT gibson.dropbear.id.au	| minimalist, thank you, not the other way
				| around.
http://www.ozlabs.org/~dgibson

--2fILmEOLvBc/BORt
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEO+dNsU4E3yXUXRK2zQJF27ox2GcFAmsWNdIACgkQzQJF27ox
2GdE/hAAoeQmBVrekow43AVzJNy1P/8956VWlojMsPHlLqc1VKvmiFUxTXyGnril
DnnJJCsruJ1FicBe7nJKfb0S6n4gCV2IoKbd8cMCD5AUWlB3WRufVZmvqEQT3Sga
i3Bq7lG0NbttkAwyGDsLXggdRx4XlF5IJ8uQg0VxlVyftNN/MLQ+CZvAgZ62uJP2
fogh/v2N3jVvxrfQvBwlpmWnH/MikeyVZP1cifm/p7B4WJFu9f3HBoIelbmqvcA8
VSeVN9rgw+XnAZGRVXbsqWKOV4NPkipuD29Rjv+/v1WAseG9m5OhL067aDSdznwM
hIH5rAu3Scp291CcKrXQKFS0urcoN4vIbL9tEwiOuBTx7zm8x3pcmwxc1C+kzEaa
kIDoe4qoXJOX6vOSlpWDlVp9n1LCx3bFGnV3jA733YlBDAAhEaw5PWFDs4IFZv30
IjsoMuuTlS790ojEH1VNqiNdxRAbEyS1OfSisboquujUMdqliRl4lilcBxBihAkP
YCFbGq84sjeOlT1kmouEKp7GL2+Ok1usd9rsOuvG08CdluAQlXTwUVbiA9JFIbMd
Y8hnyCNr1z8xFAzArFbePEJZMbOvBkGXSdu7t1UlH7Rtna8zryVZbsy85gsxgVT6
1/843Va4HGLFlZzRcZM52mF2LIgWypb2VFnn2TEAP+BO3HJ67N8=
=Bvt0
-----END PGP SIGNATURE-----

--2fILmEOLvBc/BORt--
