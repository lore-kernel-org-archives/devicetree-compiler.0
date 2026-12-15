Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314360;
	b=E+Mkh4aJkTkMp2C15P3adxhK4agT4ix8JybFhAdstRNS7NREX1J94FZsO2b5woP0+2wH
	 wGxehXp5rHztq9rvfqlNMUEh8dyF6XvXa5HMX8Vy8pSZGqkY++H+r+d8DQjqWeR9GtKCY
	 EHpTGRT+Fe8mYE5X7LVQ0ldRz/ZiOCfPwN3ZwDSH8qlK32F2uNFbBobgTPBf7vEB7MqET
	 3s4Kbu9+WIbovKGEwMtKABhv3AXNlovkVqQ32kkJ62zCMRnrRjFtSN9Ru60aH105Hm7pB
	 NT2vPg0dqJ2MbVfbXkjNpTNOnG1zh2XS6EkLMGIWkfw9baqljHHkHUf5FlX1LhmrmEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314360;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=/cCM1eyyutxjI6N95HBWJRbja821YMCLn3IoMu61Pts=;
	b=iTG4u0RbPzsE+OadSpT7met8zyTdHqYpgABPAa2dgSmmoAk4B/+AH5cyRkGcJTwm9Soa
	 s+J4Cd80GAGBn/4f1v4S1ZekRfU0YDfR6k3PZwkN5GUv6qIztIH32MfQEG1/b6D3DiSte
	 a17uTmmsj77avqlhjQnQwkJl5JzCgZ+56eiIYSn6x72Kr+2UR+llvcAnLdrvo1BJx4kS/
	 LK7jw25Y6fIqGXgyGOQVAr/WtnTf3d9FIU9SMvinkkwBlUMC4lCf87gRPqJHZmEdH5WLL
	 fh1IcQmCB9XGDm3mSUAzPHJiLOTY4puI6YhfuaVLNEgdd+zzSPD5w9ny6z+dqcQixYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibson.dropbear.id.au;
	spf=pass smtp.mailfrom=gandalf.ozlabs.org;
	dkim=pass header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=by6Mz5UE;
	arc=none smtp.remote-ip=150.107.74.76
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD1D606A31D;
	Tue, 15 Dec 2026 05:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibson.dropbear.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gandalf.ozlabs.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=by6Mz5UE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=gibson.dropbear.id.au; s=202612; t=1797314358;
	bh=/cCM1eyyutxjI6N95HBWJRbja821YMCLn3IoMu61Pts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=by6Mz5UExLDeSt+q+gzrm0hukjGXjbErEFsnm0VlWMGCnsQlflE8c7M/OXKUFE/8O
	 /NcCyg3mQn15n6aRAn4zmYbpxozdzjWmjYlnO78Wk05Rz20syV1M5u6WQjstlopz3m
	 K9tkHsQsevMxtteCmL3BbhTaorsbU/NWynhCKuTrLVjQxWXQL+sTzFLN96rzP34FSV
	 eO39Cx3MKgaE0R6th9mn0CaSan2XImryK6KeyOiqqX4lGYSrTgTdL6WclACaIoVVqj
	 qaTvWddyu9Lgp2zy4hQbrmPTtpxpECqNTMxwZM7EIAfE8O/cZTZixZtHgQzeoeVlPZ
	 vxoVEjBSeLpFg==
Received: by gandalf.ozlabs.org (Postfix, from userid 1007)
	id 4jpRFf0lfJz4wJG; Tue, 15 Dec 2026 16:59:18 +1100 (AEDT)
Date: Tue, 15 Dec 2026 16:59:12 +1100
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
Subject: Re: [PATCH v4 03/22] tests: Don't assume the root node is available
 at offset 0
Message-ID: <ayDXJCJk8LzBdwLL@gractus.seuss>
References: <20261126112239.636284-1-herve.codina@bootlin.com>
 <20261126112239.636284-4-herve.codina@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="blODXwCE9zYKAHZd"
Content-Disposition: inline
In-Reply-To: <20261126112239.636284-4-herve.codina@bootlin.com>

--blODXwCE9zYKAHZd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 12:22:20PM +0100, Herve Codina wrote:
> Several tests use offset 0 as the offset of the root node. Either to
> check the offset returned by tested functions or to directly manipulate
> the root node retrieved using fdt_offset_ptr(fdt, 0, ...).
>=20
> The root node is not always at offset 0. Indeed, an FDT_NOP tag can be
> present at offset 0. fdt_root_offset() returns the offset of the root
> node taking care of possible FDT_NOP tags.
>=20
> Use fdt_root_offset() to get the offset of the root node and use this
> value whenever the offset of the root node is expected.
>=20
> Signed-off-by: Herve Codina <herve.codina@bootlin.com>

Reviewed-by: David Gibson <david@gibson.dropbear.id.au>

> ---
>  tests/node_offset_by_compatible.c |  4 +++-
>  tests/node_offset_by_prop_value.c | 11 +++++++----
>  tests/path_offset.c               | 13 +++++++++----
>  tests/root_node.c                 |  9 +++++----
>  4 files changed, 24 insertions(+), 13 deletions(-)
>=20
> diff --git a/tests/node_offset_by_compatible.c b/tests/node_offset_by_com=
patible.c
> index a9e67835..1278a562 100644
> --- a/tests/node_offset_by_compatible.c
> +++ b/tests/node_offset_by_compatible.c
> @@ -39,12 +39,14 @@ static void check_search(void *fdt, const char *compa=
t, ...)
>  int main(int argc, char *argv[])
>  {
>  	void *fdt;
> +	int root_offset;
>  	int subnode1_offset, subnode2_offset;
>  	int subsubnode1_offset, subsubnode2_offset;
> =20
>  	test_init(argc, argv);
>  	fdt =3D load_blob_arg(argc, argv);
> =20
> +	root_offset =3D fdt_root_offset(fdt);
>  	subnode1_offset =3D fdt_path_offset(fdt, "/subnode@1");
>  	subnode2_offset =3D fdt_path_offset(fdt, "/subnode@2");
>  	subsubnode1_offset =3D fdt_path_offset(fdt, "/subnode@1/subsubnode");
> @@ -54,7 +56,7 @@ int main(int argc, char *argv[])
>  	    || (subsubnode1_offset < 0) || (subsubnode2_offset < 0))
>  		FAIL("Can't find required nodes");
> =20
> -	check_search(fdt, "test_tree1", 0, -FDT_ERR_NOTFOUND);
> +	check_search(fdt, "test_tree1", root_offset, -FDT_ERR_NOTFOUND);
>  	check_search(fdt, "subnode1", subnode1_offset, -FDT_ERR_NOTFOUND);
>  	check_search(fdt, "subsubnode1", subsubnode1_offset, -FDT_ERR_NOTFOUND);
>  	check_search(fdt, "subsubnode2", subsubnode2_offset, -FDT_ERR_NOTFOUND);
> diff --git a/tests/node_offset_by_prop_value.c b/tests/node_offset_by_pro=
p_value.c
> index 48ab1d93..329409b9 100644
> --- a/tests/node_offset_by_prop_value.c
> +++ b/tests/node_offset_by_prop_value.c
> @@ -64,12 +64,14 @@ static void check_search_str(void *fdt, const char *p=
ropname,
>  int main(int argc, char *argv[])
>  {
>  	void *fdt;
> +	int root_offset;
>  	int subnode1_offset, subnode2_offset;
>  	int subsubnode1_offset, subsubnode2_offset;
> =20
>  	test_init(argc, argv);
>  	fdt =3D load_blob_arg(argc, argv);
> =20
> +	root_offset =3D fdt_root_offset(fdt);
>  	subnode1_offset =3D fdt_path_offset(fdt, "/subnode@1");
>  	subnode2_offset =3D fdt_path_offset(fdt, "/subnode@2");
>  	subsubnode1_offset =3D fdt_path_offset(fdt, "/subnode@1/subsubnode");
> @@ -79,19 +81,20 @@ int main(int argc, char *argv[])
>  	    || (subsubnode1_offset < 0) || (subsubnode2_offset < 0))
>  		FAIL("Can't find required nodes");
> =20
> -	check_search_cell(fdt, "prop-int", TEST_VALUE_1, 0, subnode1_offset,
> -			  subsubnode1_offset, -FDT_ERR_NOTFOUND);
> +	check_search_cell(fdt, "prop-int", TEST_VALUE_1, root_offset,
> +			  subnode1_offset, subsubnode1_offset, -FDT_ERR_NOTFOUND);
> =20
>  	check_search_cell(fdt, "prop-int", TEST_VALUE_2, subnode2_offset,
>  			  subsubnode2_offset, -FDT_ERR_NOTFOUND);
> =20
> -	check_search_str(fdt, "prop-str", TEST_STRING_1, 0, -FDT_ERR_NOTFOUND);
> +	check_search_str(fdt, "prop-str", TEST_STRING_1, root_offset,
> +			  -FDT_ERR_NOTFOUND);
> =20
>  	check_search_str(fdt, "prop-str", "no such string", -FDT_ERR_NOTFOUND);
> =20
>  	check_search_cell(fdt, "prop-int", TEST_VALUE_1+1, -FDT_ERR_NOTFOUND);
> =20
> -	check_search(fdt, "no-such-prop", NULL, 0, -FDT_ERR_NOTFOUND);
> +	check_search(fdt, "no-such-prop", NULL, root_offset, -FDT_ERR_NOTFOUND);
> =20
>  	PASS();
>  }
> diff --git a/tests/path_offset.c b/tests/path_offset.c
> index ad8db833..62574842 100644
> --- a/tests/path_offset.c
> +++ b/tests/path_offset.c
> @@ -84,11 +84,16 @@ int main(int argc, char *argv[])
>  	void *fdt;
>  	int subnode1_offset, subnode2_offset;
>  	int subsubnode1_offset, subsubnode2_offset, subsubnode2_offset2;
> +	int root_offset;
> =20
>  	test_init(argc, argv);
>  	fdt =3D load_blob_arg(argc, argv);
> =20
> -	check_path_offset(fdt, "/", 0);
> +	root_offset =3D fdt_root_offset(fdt);
> +	if (root_offset < 0)
> +		FAIL("fdt_root_offset() failed: %s", fdt_strerror(root_offset));
> +
> +	check_path_offset(fdt, "/", root_offset);
> =20
>  	subnode1_offset =3D check_subnode(fdt, 0, "subnode@1");
>  	subnode2_offset =3D check_subnode(fdt, 0, "subnode@2");
> @@ -106,8 +111,8 @@ int main(int argc, char *argv[])
> =20
>  	/* Test paths with extraneous separators */
>  	check_path_offset(fdt, "", -FDT_ERR_BADPATH);
> -	check_path_offset(fdt, "//", 0);
> -	check_path_offset(fdt, "///", 0);
> +	check_path_offset(fdt, "//", root_offset);
> +	check_path_offset(fdt, "///", root_offset);
>  	check_path_offset(fdt, "//subnode@1", subnode1_offset);
>  	check_path_offset(fdt, "/subnode@1/", subnode1_offset);
>  	check_path_offset(fdt, "//subnode@1///", subnode1_offset);
> @@ -116,7 +121,7 @@ int main(int argc, char *argv[])
>  	/* Test fdt_path_offset_namelen() */
>  	check_path_offset_namelen(fdt, "/subnode@1", -1, -FDT_ERR_BADPATH);
>  	check_path_offset_namelen(fdt, "/subnode@1", 0, -FDT_ERR_BADPATH);
> -	check_path_offset_namelen(fdt, "/subnode@1", 1, 0);
> +	check_path_offset_namelen(fdt, "/subnode@1", 1, root_offset);
>  	check_path_offset_namelen(fdt, "/subnode@1/subsubnode", 10, subnode1_of=
fset);
>  	check_path_offset_namelen(fdt, "/subnode@1/subsubnode", 11, subnode1_of=
fset);
>  	check_path_offset_namelen(fdt, "/subnode@2TRAILINGGARBAGE", 10, subnode=
2_offset);
> diff --git a/tests/root_node.c b/tests/root_node.c
> index 37e6f059..7c2033af 100644
> --- a/tests/root_node.c
> +++ b/tests/root_node.c
> @@ -19,18 +19,19 @@ int main(int argc, char *argv[])
>  {
>  	void *fdt;
>  	const struct fdt_node_header *nh;
> +	int root_offset;
> =20
>  	test_init(argc, argv);
>  	fdt =3D load_blob_arg(argc, argv);
> =20
> -	nh =3D fdt_offset_ptr(fdt, 0, sizeof(*nh));
> +	root_offset =3D fdt_root_offset(fdt);
> +	if (root_offset < 0)
> +		FAIL("fdt_root_offset() returns %d", root_offset);
> =20
> +	nh =3D fdt_offset_ptr(fdt, root_offset, sizeof(*nh));
>  	if (! nh)
>  		FAIL("NULL retrieving root node");
> =20
> -	if (fdt32_to_cpu(nh->tag) !=3D FDT_BEGIN_NODE)
> -		FAIL("Wrong tag on root node");
> -
>  	if (strlen(nh->name) !=3D 0)
>  		FAIL("Wrong name for root node, \"%s\" instead of empty",
>  		     nh->name);
> --=20
> 2.56.1
>=20
>=20

--=20
David Gibson (he or they)	| I'll have my music baroque, and my code
david AT gibson.dropbear.id.au	| minimalist, thank you, not the other way
				| around.
http://www.ozlabs.org/~dgibson

--blODXwCE9zYKAHZd
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEO+dNsU4E3yXUXRK2zQJF27ox2GcFAmsg1yQACgkQzQJF27ox
2GcRgA/+JWqeT+0Mzwk+g6UrQErgAlpwqSqr851DigY4Ct/pMTXMy4DNgRnLPXgA
kL3A3Zzx+8qWXsAwo6p04rnWnVgPQU/LFT49fDAvbtRNFZapT/AmM2+GJVZmRUXY
WCBg/+/rdijHJGiVcUvXsLaHIImFaYXRNbi+j3sn/JoeqDJdSGT3ajOxXkOyVBt1
pfx9/C5TVtFxcrGBcI0+EQ7MN6oroxR8+11POb2YgGy9Lv/yx5Xz7mUpIO60ibA7
79ukRK0mKAGCwuoBCwXINgsmO2lntKoYhPJJGfAmd9srwr5gLZWFnjc1HdV6Am8C
rRWANdUcjBn7+cfhfHyx4YySgcEYuN7eRzbaGPSOz7CJcnvMvLArlK7/uPVe2lRL
9XTrD6WnKFn0Cuu0jdeEiYmONi6cT2ruePdYzP2fThsPp3ZR4lnqRdwr8FL7K+ab
3ZRyVwUJkFPuPrd7tDlllrO0HT+cQ/xqZVdPH9bpFPif+iRSqtbP7wabR4WFVE7E
3m4jpbIYHS8ppTSRX/0e5wNZh+pscbc5DH638eYHo45+RPLy9OYordk744x0IBNu
d2hDMXfPsoBIDkDG3NJQ2zFrhDJTltN18lZserijGoMbf95zRJUIGe/RQzzaYhAu
ScvXFIUuJ5HpECc692cFNwwyMXTuAV4Ap67gnYd/6aTGE8nNbzs=
=VPyE
-----END PGP SIGNATURE-----

--blODXwCE9zYKAHZd--
