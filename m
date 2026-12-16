Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C411606A32D
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 15:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4tvmmfw3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sIfKeJ21
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uIFv1JU7E1z2CJ+isyMHYWkkmEop99TnbPNufzpFlJc=; b=4tvmmfw3UjyTxEc54lQBypkk5I
	U70uAr8xn57Zkd+KR9kIewd9U/1bTMtwZz0xF7bRx63uwGc+AvWrXWAMFXBK0EVbodcSuJDD9ATFf
	vC4OmFIyzz+kBAAMRa/ycP3ZG0mKtXCQVjScsLEZmE+MAVs/dzNkzxww1wPsVNX38pV/v2kG5TOMd
	GWnOxeu/yteVBORGjUORBeX6/wobAY4vNgdqnnHtoQRmMhojuee4sgXnJxGWOienfEftZYYgJ50aJ
	Qy1eiPH0hepuayyw4qv5tGB17iTHAPzaNna23Aehd4Er58dIsBvZ/JxY4V8Jtx8I4gMznF9TJoMZB
	kkQq5dgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqhf-0000000E9qP-3FlL;
	Wed, 16 Dec 2026 15:14:03 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqhc-0000000E9pJ-2Mtj
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 15:14:02 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C6BA74E419E4;
	Wed, 16 Dec 2026 15:13:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 93BB860887;
	Wed, 16 Dec 2026 15:13:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5A3E9103C1F43;
	Wed, 16 Dec 2026 16:13:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797434037; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=IKG26T3IoSsDn38VcRiy9uRuGEvPkkYMxdqAFN7zZa8=;
	b=sIfKeJ21r2wa+w/BEj/KM7mA+iAC0qvvAA4ZfTcarBE1HrnLpQiFW5ZibI4fmQs3YPF1f6
	KXVtPk1eYGgc1ub+nrxhIbg3bglQGiJGjYudzxkoMGLe0JKtn6zaPFlhnmePNq1iulUFOh
	PrimHg6jQ5tnjl0YhSVvgsOdeZhPsN8tKEEH3dEDchLoIsVu26sJtyZ6H+W+swUTy2jgSZ
	KJz3F1Or2n6Pdy/awpYMTSmyDTLV+Grgje8y0IHfjr02AjLReAz4N0BK4vzqGmaBusQGn/
	yiFx/p4mYezOeOoF1HIpE7PV8/R8uXJkS5WY1Y3yyQAmnU8GcaVsxAFSibO3xw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Teng Wu <gigadevice2025@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  Tudor Ambarus <tudor.ambarus@linaro.org>,
  teng.wu@gigadevice.com
Subject: Re: [PATCH 2/3] mtd: spinand: gigadevice: add continuous read op
 variants for GD5F1GM9
In-Reply-To: <ayD9ts3u/ake83gl@gigadevice> (Teng Wu's message of "Tue, 15 Dec
	2026 16:43:34 +0800")
References: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>
	<ayD9ts3u/ake83gl@gigadevice>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 16:13:55 +0100
Message-ID: <87a4m58dho.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_071401_318116_F35C04BC 
X-CRM114-Status: UNSURE (   4.62  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> -		     SPINAND_INFO_OP_VARIANTS(&read_cache_variants_1gq5,
> -					      &write_cache_variants,
> -					      &update_cache_variants),
> +		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
> +							&write_cache_variants,
> +							&update_cache_variants,
> +							&cont_read_cache_variants_gm9),
>  		     SPINAND_HAS_QE_BIT,
>  		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
>  				     gd5fxgm9_ecc_get_status),
> -			SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
> +		     SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),

^^^^^^^^^^^^^^^^^^^^^

>  	SPINAND_INFO("GD5F1GM9RExxG",
>  		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x81, 0x01),
>  		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
>  		     NAND_ECCREQ(8, 512),
> -		     SPINAND_INFO_OP_VARIANTS(&read_cache_variants_1gq5,
> -					      &write_cache_variants,
> -					      &update_cache_variants),
> +		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
> +							&write_cache_variants,
> +							&update_cache_variants,
> +							&cont_read_cache_variants_gm9),
>  		     SPINAND_HAS_QE_BIT,
>  		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
>  				     gd5fxgm9_ecc_get_status),
> -			SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
> +		     SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),

Spurious spacing fix here an above. I believe these were introduced in
your earlier patch, no?

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
