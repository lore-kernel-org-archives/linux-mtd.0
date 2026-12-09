Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2372606A338
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 08:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m8QRkwzN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTsdNFwv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:References:To:From:Cc:Subject:Message-Id:Date:Mime-Version:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5tBntH6W9emT4YSuwzBp2MeGjxMfgcCMI7BCXdeJloo=; b=m8QRkwzNDEtB0UQdGgZZrNuNuR
	XELwQ9/+dL9glkQ+Tj7ylRWgCh2IV+Qn33zOnioGSuMR8Wqfw1OQsCZ6D+mlM/8PyYFVt0HzI0E2W
	YYkrxEQBC1cy1W3OMegmByzk5WjyiIj1Y4fgcdUeufqkFRf6sMTRTJ/tEjAMnj7R7kebGXkOUt4sl
	PfZ80C45MyDJ/3RGNsx6fGKvJqqC1WKBOwkb8UASMei4qNs2WJ0c3Ajy4GAsM8O7pO6oGGAMgSmrL
	0Vq/eWAxPHIT9AklbnsH22BseZD60EORjUs9BiR35xq31Y9K5qt7RaGfqlPvO/bLAejrTuVfoUGvF
	FnKStDQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDDe-0000000BGiX-2SWm;
	Wed, 09 Dec 2026 08:40:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDDd-0000000BGfg-10rm
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 08:40:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 70C7561CB2;
	Wed,  9 Dec 2026 08:40:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9B1551F0092B;
	Wed,  9 Dec 2026 08:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796805608;
	bh=EmiPWyc0uf7Y2h4S6EZkR9mOREugyAUTwhGc6I/Pk7Q=;
	h=Date:Subject:Cc:From:To:References:In-Reply-To;
	b=eTsdNFwvJM+PRyVYRGqnGPfyiFeHG4cQ/0dqhVwF8FTFp0ySWoXOxjRQmaQcC23iG
	 rb5KyWWvqyryA0krp/3nc3Crx6ZgsSBTXhDdxroCa9x0GEfxOCYdq5fgYyBbUADcCj
	 OWl7kyk53o1anUR65fIDSbXh/MvVnFd9IoayBsIMCxF8k82nvOxXUqIe+EIMeih+pt
	 4elkzmxDUSrORkTetq8mKU+6DkxFjtzjdfE/NQLqTXbWfmjNj1uv6pFVn6WCfG9bkN
	 cpWmT42oHx40BsjzB0eQ7fOa0c9ERtOc3NoOOCtbbNYWPX46/pzcF2JuyfOOG12a6l
	 zImsp0kwyBgXA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Wed, 09 Dec 2026 09:40:03 +0100
Message-Id: <DNG2FF2ZHP5I.52HUJ443ZV14@kernel.org>
Subject: Re: [PATCH v2 1/2] mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page
 programs from 4BAIT
Cc: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, "Pratyush Yadav"
 <pratyush@kernel.org>, "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,
 "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard Weinberger"
 <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Alvin Zhou"
 <alvinzhou@mxic.com.tw>, <linux-mtd@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <regressions@lists.linux.dev>
From: "Michael Walle" <mwalle@kernel.org>
To: "Cheng Ming Lin" <linchengming884@gmail.com>
X-Mailer: aerc 0.20.0
References: <20260914-mtd-spi-nor-new-issi-chip-v2-0-3cd4d7e434b2@analog.com> <20260914-mtd-spi-nor-new-issi-chip-v2-1-3cd4d7e434b2@analog.com> <20261209014028.233661-1-chengminglin@mxic.com.tw>
In-Reply-To: <20261209014028.233661-1-chengminglin@mxic.com.tw>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============7503223762898903378=="
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7503223762898903378==
Content-Type: multipart/signed;
 boundary=860b015cc0861f006f68ab07281639f37a05fc677e8bcbf9375db7f3cc9d;
 micalg=pgp-sha384; protocol="application/pgp-signature"

--860b015cc0861f006f68ab07281639f37a05fc677e8bcbf9375db7f3cc9d
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hi Cheng,

On Wed Dec 9, 2026 at 2:40 AM CET, Cheng Ming Lin wrote:
> On v7.4-rc6, writes to a MX25U51245G are lost without any error, and
> I tracked it down to this patch, now commit 68d7115d77a8.

Thanks!

> Setup: Zynq-7000 board, the flash on an octal-capable spi-mem
> controller with spi-tx-bus-width =3D <8> and spi-rx-bus-width =3D <8>.
>
> The MX25U51245G (c2 25 3a) is a quad flash. Its SFDP is rev 1.6
> (JESD216B, BFPT of 16 DWORDs) and its 4BAIT DWORD1 reads 0xffff8f7f.
> Bits 31:20 are all set because they are reserved in JESD216B, so
> bits 23 and 24 now look like 1-1-8 and 1-8-8 page program support.

Unfortunaltely, JEDEC missed the chance to make mandate that the
reserved bits have a useful default and just left it open :(

> Does gating on the BFPT revision look right to you, or would you
> prefer another way? I can send a patch once we agree on the approach.

There is also the param header version for the 4BAIT table. Would
that work, too? Unfortunately, I don't have access to an older
JESD216B. But I guess, it should have been updated.

-michael

>
> #regzbot introduced: 68d7115d77a8
>
> Thanks,
> Cheng Ming Lin


--860b015cc0861f006f68ab07281639f37a05fc677e8bcbf9375db7f3cc9d
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCaxkT5BIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/jZtAF/RVCHSH41lKLbCv7qWnVO/qWSZHQUgeMk
nezPfvfCnmt7AsE0bQakTju9c4eWd4ZXAXwK9lwl4As0AGHe6SbFypQOrSquClcb
2a5Wvl8boF9cQVXoWNh7MYcETgccV2LyVuc=
=KZUl
-----END PGP SIGNATURE-----

--860b015cc0861f006f68ab07281639f37a05fc677e8bcbf9375db7f3cc9d--


--===============7503223762898903378==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/

--===============7503223762898903378==--

