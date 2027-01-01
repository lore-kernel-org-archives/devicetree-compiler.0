Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798773099;
	b=yjxTRkEVOGxDH/C/i4N3X+5szattZ1GIRmb3fp7+dt8AvdHGaV6X/fguMP1Ua6HI/+RP
	 zOvhWTaASOSGe4ihkjBiaWlsPz6zhJhdm+73UPMc6E2KNCnVzDGxvdLcWK/d2JMWq7IeT
	 lvT+a8j0X46N4L4zeXWXNdzlQc794O5f864iJkQfQzKfLKsM2jNcFVBRovusJO12mcR+0
	 RcKE3M7orHKl0wxh8MA8Z3eebICRvm+HfLj1R07AwmpMliDT4q+xe1H0w/GNEqyrAJri6
	 Omnec8AvzEhQ1yNdJMTykZN6nehhZ7AHo8eY3UCRHf4iYWNAebV2AoheTIw/dS6Cu4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798773099;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Gf7okUz5syyTYt0O8Cz+xGlOrwF+N0G2fIMkoBUe0ow=;
	b=gEtjrBELkLYwClzrfNV9ch1eec24qx9JktubWWHOyB862wfpHksJciIfm0iV/+qneYOg
	 FJqqOa4uMb1vuv7Bd/4nA5ieNX25ChTqP0b38QEttBUCGdkkWR2ee6ac715Oyz9GIPoW3
	 NdrlpyLcc+LZga01CtG0tzX+W8l/8w8HzyJtF8mroChSoyngqefx9zlTFfcdMeLpPaz2l
	 DR+NjsCEALs6E08daHTzi6c8HGMLh2RHDycE6uvk3w1gAjqI9L1lBlrJCAAnvWHVZ2OaI
	 lFRxrPrgMUXADeryRc3+QmCehxuuw26myAnMLgQtT8sJAFFPbI0Iymbjp9ekZq7p1gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibson.dropbear.id.au;
	spf=pass smtp.mailfrom=gandalf.ozlabs.org;
	dkim=pass header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b="Ec/6gZFJ";
	arc=none smtp.remote-ip=150.107.74.76
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20CD5606A683;
	Fri,  1 Jan 2027 03:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20CD5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibson.dropbear.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gandalf.ozlabs.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=Ec/6gZFJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=gibson.dropbear.id.au; s=202612; t=1798773095;
	bh=Gf7okUz5syyTYt0O8Cz+xGlOrwF+N0G2fIMkoBUe0ow=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Ec/6gZFJ46VuseHVE7Lu0h+i1Con6sw535LH0HF2EhqP6f6xNlH44uosRlatiRKMA
	 daM7z76TcGj1RsLrxufhuc+zkvt+z0eFLYGxM5EhNcz53Cwe3vqdh6PKwFzkRPJOTD
	 yIGyUhZ/BsaAWdC+qlTWeKgOgQL3ecGNTF5j61ZaIT9FSUXlWv1ZLxxolFw9cwvplI
	 hY2rjdQfCoZVhW0SnCKV0PcccwL4AA24NLN13j/k8DHzqISpbBZfAua2JTf79WHqHe
	 e7RTkNq3eBbwRPQu+YVJcJunEAP1HIfeRLInrQHHEs43oLTQUsphiF5fv1/cAh/rfQ
	 rw6UiuNgjKATw==
Received: by gandalf.ozlabs.org (Postfix, from userid 1007)
	id 4k0pkH1g8rz4wCH; Fri, 01 Jan 2027 14:11:35 +1100 (AEDT)
Date: Fri, 1 Jan 2027 14:09:41 +1100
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
Subject: Re: [PATCH v4 08/22] tests: treegen: Introduce tree harness
Message-ID: <azcY7-1Ggm_zIkV5@gractus.seuss>
References: <20261126112239.636284-1-herve.codina@bootlin.com>
 <20261126112239.636284-9-herve.codina@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="qjI/SFk65leigxGr"
Content-Disposition: inline
In-Reply-To: <20261126112239.636284-9-herve.codina@bootlin.com>

--qjI/SFk65leigxGr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 12:22:25PM +0100, Herve Codina wrote:
> Tree harnesses allow grouping tree generation.
>=20
> Harnesses and related tree generation can be moved to specific source
> files exporting only the harness to main().
>=20
> treegen.c will be split in that direction, and the introduced harness is
> a needed feature for this split.
>=20
> Apart from some display in main(), no functional changes.

Grouping the generated trees seems fine to me, and the code looks
good... except that "harness" is definitely not the right name for
this.  Simply "group" would be better, though I'm open to other
suggestions.

>=20
> Signed-off-by: Herve Codina <herve.codina@bootlin.com>
> ---
>  tests/treegen.c | 68 +++++++++++++++++++++++++++++++++++--------------
>  1 file changed, 49 insertions(+), 19 deletions(-)
>=20
> diff --git a/tests/treegen.c b/tests/treegen.c
> index 2321a6c3..f210a525 100644
> --- a/tests/treegen.c
> +++ b/tests/treegen.c
> @@ -789,13 +789,28 @@ static struct buf make_bad_proplen(void)
>  	return b;
>  }
> =20
> -/* Tree table and main */
> -
> -static struct {
> +/* Tree generator */
> +struct treegen {
>  	struct buf (*generator)(void);
>  	const char *filename;
> -} trees[] =3D {
> +};
>  #define TREE(name)	{ make_##name, #name ".dtb" }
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
> +/* Tree base generators */
> +static const struct treegen treegens[] =3D {
>  	TREE(test_tree1),
>  	TREE(bad_node_char), TREE(bad_node_format), TREE(bad_prop_char),
>  	TREE(ovf_size_strings),
> @@ -808,9 +823,17 @@ static struct {
>  	TREE(bad_proplen),
>  };
> =20
> +/* Tree base harness */
> +struct treeharness treeharness_base =3D TREEHARNESS("base", treegens);
> +
> +/* Tree harnesses */
> +static const struct treeharness *tab_treeharness[] =3D {
> +	&treeharness_base,
> +};
> +
>  int main(int argc, char *argv[])
>  {
> -	unsigned int i;
> +	unsigned int i, j;
> =20
>  	if (argc !=3D 2) {
>  		fprintf(stderr, "Usage: %s <output-dir>\n", argv[0]);
> @@ -822,24 +845,31 @@ int main(int argc, char *argv[])
>  		return 1;
>  	}
> =20
> -	for (i =3D 0; i < ARRAY_SIZE(trees); i++) {
> -		struct buf b =3D trees[i].generator();
> -		const char *filename =3D trees[i].filename;
> -		int fd;
> -		ssize_t ret;
> +	for (i =3D 0; i < ARRAY_SIZE(tab_treeharness); i++) {
> +		const struct treeharness *treeharness =3D tab_treeharness[i];
> +
> +		printf("Harness \"%s\"\n", treeharness->name);
> +
> +		for (j =3D 0; j < treeharness->nb_treegen; j++) {
> +			const struct treegen *treegen =3D &treeharness->tab_treegen[j];
> +			struct buf b =3D treegen->generator();
> +			const char *filename =3D treegen->filename;
> +			int fd;
> +			ssize_t ret;
> =20
> -		printf("Tree \"%s\", %zu bytes\n", filename, b.cursor);
> +			printf("  Tree \"%s\", %zu bytes\n", filename, b.cursor);
> =20
> -		fd =3D open(filename, O_WRONLY | O_CREAT | O_TRUNC, 0666);
> -		if (fd < 0)
> -			perror("open()");
> +			fd =3D open(filename, O_WRONLY | O_CREAT | O_TRUNC, 0666);
> +			if (fd < 0)
> +				perror("open()");
> =20
> -		ret =3D write(fd, b.data, b.cursor);
> -		if (ret < 0 || (size_t)ret !=3D b.cursor)
> -			perror("write()");
> +			ret =3D write(fd, b.data, b.cursor);
> +			if (ret < 0 || (size_t)ret !=3D b.cursor)
> +				perror("write()");
> =20
> -		close(fd);
> -		free(b.data);
> +			close(fd);
> +			free(b.data);
> +		}
>  	}
> =20
>  	return 0;
> --=20
> 2.56.1
>=20
>=20

--=20
David Gibson (he or they)	| I'll have my music baroque, and my code
david AT gibson.dropbear.id.au	| minimalist, thank you, not the other way
				| around.
http://www.ozlabs.org/~dgibson

--qjI/SFk65leigxGr
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEO+dNsU4E3yXUXRK2zQJF27ox2GcFAms3GPAACgkQzQJF27ox
2GdeBw/9H64Ft7DBkRSuQHH5Ti6LKemtPi3/BEmBon4ILWJZBPezwqIi6dN7xOq+
P8i03aj7w/XdeIVjEo6TfdUkWn91tMKVPY5oE5gXdD3o4BXS8t/ddN2nlGnL9BYR
pVhEfvUyRXWXJaaEqAxzgPeuLiQ438BVEHQ7hMuKNtX7qAJJNknscPQPGX+rcTzL
aygUULzUh1LaXEdh45PI1lbzszTrBNiLfrg7ZyEoxfv7brHmjG54FIH7w3I9KSw4
Nx8Zfm4p+JQ5QtphWEHyX8Dg95LFggMWiGbe+4mms7GGwFzHGcBwInBZNUtFsAHQ
wVWgOGdX2Rvjjdw55/fx3JN36P6IxqZcgtO/w1VpfEiBvfLSR7ueBZTYWkhzoPD0
kZsDESGpmghHYsJN1VWaMac8KjJSSvCGl/jGpKqTFNzwY5q1Rgjjy4C6vkZNXmdA
yz92FNKOZcd+Is1GPL/pUG3Mg3jysLGD9aEMGbJzex7aieLQ/cDbBVcrmEk5UPS4
45MhGJ605jNDGxLgnCcA8D836zP52e/j3GI6iggRlwcKLRoVL0apkP3zd111vi4z
uIlRX3LLJSF5EldjQkYWL3INcHHwKl4IWJ1uFHYMoOx+SUeU0L+B/5+WaWqVLuJ7
VU15JAkB1lXe8JLhxlXrlJrDlk0oGEejXD/i5JlERyq/IREQLd8=
=VmIb
-----END PGP SIGNATURE-----

--qjI/SFk65leigxGr--
