Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798607603;
	b=u93lq1HSsqvc2eFKoSW908mB3b/ziYsqtsj7ls26c4CzfH7/qlpt6vUbyOHUtbaPkZ6j
	 ODxtj7z9/Mi+KhtenDw8yUzneXLDm7ciFeKaI5woy9YU1bGDfbAFUdYpY90JK8Dwa4+uA
	 cDa1tEDbSc7YAlb3ayCpo3zwAdxwg8vFyNKcVUof/HzDklq/sAERdKG7evp0gMcYDCNrD
	 HEtVxGRyFnwRJCVvQdOFiX5djVP4/MmvvMhIS82Ilx88mt8hCEfoCmZINr93qAeYEr1AR
	 x/Zu/NadrgCDRAI+oqDI29U7a/YzF2Z0Qrd6ykS8wmh5XP1JXk1vhrnqb05eatKWG8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798607603;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=BSQ15+vxqDjhZo7MhAD8M7U3Jv+7drwNEf8G8gQdfBc=;
	b=HoPQsJt9y+CH+E14h5RCFS/b1y1n0H3FfNjrFuNGdKIG2mFYfJyvrEY+Oi8aDWIMceZd
	 IO/lNpbhSeNASJD6W8e5NH9Ks8nn/swUxZn9zKmbEPNqgYOj1ybWcgFZaVrp7f4S4haU+
	 lrMoDmj7N3gyNXNmHVADCo6N5dUpFw7F8o02r2oGk/tj66NE7wXJ3vYqYDFVXAO244Wtx
	 G3P9MaoBz2QlMVJyatEJjOuB/QWmxGuopQxhZRVN3YSURj8Prww2VtK4oP/99WJQDad58
	 xR3+5l+ma45vjOu+2Sb5LCBNWbNz4ysJgBo3SfcOG+ffU5yc/ia1nEzhq7rLf8942kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibson.dropbear.id.au;
	spf=pass smtp.mailfrom=gandalf.ozlabs.org;
	dkim=pass header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=eSIMS3XF;
	arc=none smtp.remote-ip=150.107.74.76
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2309F606A31F;
	Wed, 30 Dec 2026 05:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2309F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibson.dropbear.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gandalf.ozlabs.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=eSIMS3XF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=gibson.dropbear.id.au; s=202612; t=1798607593;
	bh=BSQ15+vxqDjhZo7MhAD8M7U3Jv+7drwNEf8G8gQdfBc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=eSIMS3XFBPIJo0oaKjkMreQ9vYCiLADl1ZX8uD7qBJuGn88khQ3Q7C+QGXXZ+ze0O
	 R0bkwKZeVEmdHlaY/xZ+IepvGdWD9xhc+TIbQQ9q1SC7dzAmJcieiEpPWfomBtugS0
	 /mdcXgniRvY8usbmldmC4PRD7utDoC7n23l7k0dJwXATxhv/dt0o9zLvR0izXJNNnQ
	 +ofMtc5yfQfRDr6sZTZP1CqahyER7pBGr/fynCvB652QrcvZk2kFBVrz605HTqOw42
	 mdEfAAE0pxKetTg8ki2MSShEsB2WkFx5Le3TZC5QLCuHXQEAeTs32Jlrmt+rmqLzK7
	 W14geP4N+7mXA==
Received: by gandalf.ozlabs.org (Postfix, from userid 1007)
	id 4jzdWY4Hlmz4wH8; Wed, 30 Dec 2026 16:13:13 +1100 (AEDT)
Date: Wed, 30 Dec 2026 16:13:05 +1100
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
Message-ID: <azSSy69m22iZfXIW@gractus.seuss>
References: <20261126112239.636284-1-herve.codina@bootlin.com>
 <20261126112239.636284-2-herve.codina@bootlin.com>
 <ayDVjzC26dZ4Xl2T@gractus.seuss>
 <20261216171328.42fb53ee@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="h1R8XSe+HwSrPUsI"
Content-Disposition: inline
In-Reply-To: <20261216171328.42fb53ee@bootlin.com>

--h1R8XSe+HwSrPUsI
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 05:13:28PM +0100, Herve Codina wrote:
> Hi David,
>=20
> On Tue, 15 Dec 2026 16:52:43 +1100
> David Gibson <david@gibson.dropbear.id.au> wrote:
>=20
> ...
> > > diff --git a/libfdt/fdt_ro.c b/libfdt/fdt_ro.c
> > > index 05903e39..1a4b3aec 100644
> > > --- a/libfdt/fdt_ro.c
> > > +++ b/libfdt/fdt_ro.c
> > > @@ -291,7 +291,7 @@ int fdt_path_offset_namelen(const void *fdt, cons=
t char *path, int namelen)
> > >  		while (*p =3D=3D '/') {
> > >  			p++;
> > >  			if (p =3D=3D end)
> > > -				return offset;
> > > +				goto terminate;
> > >  		}
> > >  		q =3D memchr(p, '/', end - p);
> > >  		if (! q)
> > > @@ -304,7 +304,13 @@ int fdt_path_offset_namelen(const void *fdt, con=
st char *path, int namelen)
> > >  		p =3D q;
> > >  	}
> > > =20
> > > -	return offset;
> > > +terminate:
> > > +	/*
> > > +	 * Return a single canonical offset for the root node: if the path
> > > +	 * resolved to offset 0 but the blob has FDT_NOP tags before the ro=
ot,
> > > +	 * report the real root offset instead.
> > > +	 */
> > > +	return offset ? offset : fdt_root_offset(fdt); =20
> >=20
> > It would be more natural to unconditionally initialise offset to
> > fdt_root_offset() at the top of the function rather than special
> > casing this for path=3D=3D"/".  With this draft it gets handled here for
> > path=3D=3D"/" but for other cases fdt_root_offset() is still called, but
> > hidden within fdt_subnode_offset_namelen() -> fdt_check_node_offset_().
> > Clearer to always do it up front.
>=20
> Yes indeed, it will be changed in the next iteration.

Great.

> ...
>=20
> > > @@ -592,10 +602,17 @@ int fdt_get_path(const void *fdt, int nodeoffse=
t, char *buf, int buflen)
> > >  		return -FDT_ERR_NOSPACE;
> > > =20
> > >  	if (!can_assume(VALID_INPUT)
> > > -	    && ((err =3D fdt_check_node_offset_(fdt, nodeoffset)) < 0))
> > > +	    && ((err =3D fdt_check_node_offset_(fdt, &nodeoffset)) < 0))
> > >  		return err;
> > > =20
> > > -	for (offset =3D 0, depth =3D 0;
> > > +	root_offset =3D fdt_root_offset(fdt);
> > > +	if (root_offset < 0)
> > > +		return root_offset; =20
> >=20
> > I don't think you need to add the temporary and separate check...
> >=20
> > > +
> > > +	if (!nodeoffset)
> > > +		nodeoffset =3D root_offset;
> > > +
> > > +	for (offset =3D root_offset, depth =3D 0; =20
> >=20
> > ... if you set offset =3D fdt_root_offset() here, then...
> >=20
> > >  	     (offset >=3D 0) && (depth >=3D 0) && (offset <=3D nodeoffset);=
 =20
> >=20
> > ... the offset >=3D 0 should catch failures from fdt_root_offset() just
> > like it does for fdt_next_node().
>=20
> Not directly offset =3D fdt_root_offset() in the for (...) but offset =3D=
 root_offset.
>=20
> I don't want to call fdt_root_offset() several times and I need it to:
>   a) start the loop
>   b) Update nodeoffset if the caller has passed nodeoffset =3D=3D 0. Othe=
rwise
>      the check offset <=3D nodeoffset in the for(...) is not correct.
>=20
> With that in mind, a temporary root_offset variable makes sense and so
> checking its validity as soon as possible (i.e. right after the assignmen=
t)
> makes sense too.

Ah, good point.

> >=20
> > >  	     offset =3D fdt_next_node(fdt, offset, &depth)) {
> > >  		while (pdepth > depth) {
> > > @@ -641,13 +658,21 @@ int fdt_supernode_atdepth_offset(const void *fd=
t, int nodeoffset,
> > >  {
> > >  	int offset, depth;
> > >  	int supernodeoffset =3D -FDT_ERR_INTERNAL;
> > > +	int root_offset;
> > > =20
> > >  	FDT_RO_PROBE(fdt);
> > > =20
> > >  	if (supernodedepth < 0)
> > >  		return -FDT_ERR_NOTFOUND;
> > > =20
> > > -	for (offset =3D 0, depth =3D 0;
> > > +	root_offset =3D fdt_root_offset(fdt);
> > > +	if (root_offset < 0)
> > > +		return root_offset;
> > > +
> > > +	if (!nodeoffset)
> > > +		nodeoffset =3D root_offset;
> > > +
> > > +	for (offset =3D root_offset, depth =3D 0; =20
> >=20
> > Same comments as for fdt_get_path()
>=20
> Same reason related to why the root_offset variable is useful and
> why it is checked as soon as possible.
>=20
> >=20
> > >  	     (offset >=3D 0) && (offset <=3D nodeoffset);
> > >  	     offset =3D fdt_next_node(fdt, offset, &depth)) {
> > >  		if (depth =3D=3D supernodedepth)
>=20
> ...
>=20
> > > @@ -690,13 +718,20 @@ int fdt_parent_offset(const void *fdt, int node=
offset)
> > >  {
> > >  #if FDT_PARENT_MAX_DEPTH
> > >  	int supernode[FDT_PARENT_MAX_DEPTH];
> > > -	int offset, depth;
> > > +	int root_offset, offset, depth;
> > >  #endif
> > >  	int nodedepth;
> > > =20
> > >  #if FDT_PARENT_MAX_DEPTH
> > >  	FDT_RO_PROBE(fdt);
> > > =20
> > > +	root_offset =3D fdt_root_offset(fdt);
> > > +	if (root_offset < 0)
> > > +		return root_offset;
> > > +
> > > +	if (!nodeoffset)
> > > +		nodeoffset =3D root_offset;
> > > +
> > >  	/*
> > >  	 * Walk the tree once, remembering the most recent node seen at each
> > >  	 * depth. On reaching the target node, its parent is the last node
> > > @@ -708,7 +743,7 @@ int fdt_parent_offset(const void *fdt, int nodeof=
fset)
> > >  	 * happens when nodeoffset does not name a node. Fall back in that
> > >  	 * case, so that the checks below reject it
> > >  	 */
> > > -	for (offset =3D 0, depth =3D 0;
> > > +	for (offset =3D root_offset, depth =3D 0; =20
> >=20
> > Same comments as for fdt_get_path().
>=20
> Same reason.
>=20
> >=20
> > >  	     offset >=3D 0 && offset <=3D nodeoffset;
> > >  	     offset =3D fdt_next_node(fdt, offset, &depth)) {
>=20
> ...
>=20
> > > @@ -390,6 +390,12 @@ int fdt_add_subnode_namelen(void *fdt, int paren=
toffset,
> > > =20
> > >  	FDT_RW_PROBE(fdt);
> > > =20
> > > +	if (!parentoffset) {
> > > +		parentoffset =3D fdt_root_offset(fdt);
> > > +		if (parentoffset < 0)
> > > +			return parentoffset;
> > > +	}
> > > + =20
> >=20
> > Won't fdt_subnode_offset_namelen() already do the equivalent of this?
>=20
> We need parentoffset later in the function to insert the subnode at the
> correct offset. fdt_subnode_offset_namelen() won't help to get this
> offset.

Ah, right.

>=20
> >=20
> > >  	offset =3D fdt_subnode_offset_namelen(fdt, parentoffset, name, name=
len);
> > >  	if (offset >=3D 0)
> > >  		return -FDT_ERR_EXISTS;
> > > diff --git a/libfdt/libfdt.h b/libfdt/libfdt.h
> > > index c69a18ed..7a1915a5 100644
>=20
> Best regards,
> Herv=E9
>=20

--=20
David Gibson (he or they)	| I'll have my music baroque, and my code
david AT gibson.dropbear.id.au	| minimalist, thank you, not the other way
				| around.
http://www.ozlabs.org/~dgibson

--h1R8XSe+HwSrPUsI
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEO+dNsU4E3yXUXRK2zQJF27ox2GcFAms0ktwACgkQzQJF27ox
2Gdsjw/+JTXyLY3ZINLTMMK5X3Ti2KspodR1U55w5rT8C3S6mM++aIuhqBNI/uon
fF0PRYgdBD0PqnAk05HFyJ6HhP9tty3LqJ1XWSc9koUy0HEYG0JnVX6pSVo2rKLS
Ob7iIZYL6uFGS3zn3p/T8cxTFYsj4srdi0jZ78XZjtspOKjJVCPBtcA+jREr8vy5
MYv5WoYG11Gi5Dj8KpqwRk1fHLRnail6iww603TNy/plBUq/Ms/T2zpZi/qSpvy8
HJ+P4gNwy8o/GkRJK7XhtyH/QQz/ZIxcUNSHYdws/USdlgjMwj2leRW66Eep+UrA
zF1qJf9on0DL4dUzcmQ7MrGMhWBeTDRfVV0Wu+v+qKZt6d6GFqE8tko2U7FgHQYy
Vq8s6WCL5TaTLn9IVrqsp9N5cnMix0Y2VnseyY/qmToS8F0sphlRhSNuyy0Pcv/+
YOkH2b39UVCYV0PcM+L2CBGjr3VnIXUe42qK5v/SOng3+EbXOgG69H1dLeVNYCdb
woRkbz4fFQxa0YzwYZDXUv8FaVzs9oqNQrnQnxcODlAPt84GUi/U2r1YJLaXuear
ZU9FX6rFrf+A6Hcr7C49nqG1+7tpADKr3jH7RrNPWFpEtIiaKHqWuFTej4MTqI+f
7iCCkWnfHkfVxgiodDzH5ph+sYcis9/jACDIABQQ91v35dhS7qY=
=/gTE
-----END PGP SIGNATURE-----

--h1R8XSe+HwSrPUsI--
