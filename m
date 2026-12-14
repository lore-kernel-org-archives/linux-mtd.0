Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0768606A338
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 12:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E6L5W+P9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flslUZUk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W3OTtKPcxV7+6NUxJdoJiq1tYRH2Z9ZlOTOVpipU1wE=; b=E6L5W+P9vqDPmIc7rVxpw/Egvv
	grCYmvb2jBlYlrx/FWs+EGgTnnBNiKdntZ7iiNM/P+HbOdNooMz/UxqV63Pl1G4t54A1FmK+ia3bw
	B5G74BKXrIuw/rMFaCLCvILoW96t1QaXWjq3DVFQy8S7ouYs8a7Kf10mrQ7/Rtq4CTcaAjsEvP7o+
	mlYpm9/juFLLTnYmkDwJcYe7MXfsUDReGJhJHULjmuQuaATDdAgQx9v/iof7Zi2dJ7M9RgfSHwfcB
	zF6lwpkYPgIoq77O4wPqEKEu8QQrM8dbJQL6QapFT8Pm1wmBIRkms885gWfTh8CZ/BoHIRDS3M4RY
	kIkxF6iQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5cv-00000007Z3M-0GR9;
	Mon, 14 Dec 2026 12:58:01 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5ct-00000007Z2I-32H7
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 12:57:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2D07040500;
	Mon, 14 Dec 2026 12:57:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A7D91F01563;
	Mon, 14 Dec 2026 12:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253079;
	bh=ot3Q9OWoNf7Lp9d3ScKKVxcQh6euJXhXSGic1uIsHbE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=flslUZUkLPV/0DAVtM3k38Oe2D0iyAmZQKLjv4ZOn12UkzRtOnkwibpZqU3fbbjIc
	 VIJQD5dfpn7D7GoTYmmkNRTja1UMitU8R9pxCnRBtl/RZAX7CPYmgpWOql4E6lJP9b
	 pfcEkpkJpNs71bCTq5WSGhfc6MlKCGxxXnymm5Kc5ccdHSm9+8J7IS0pGYOo80uQoQ
	 fTm7pLhUxQXPMq/o2cdhQmVyq3tDrVVcEqrEqooQ21bgbzOlnS29q7vcdzEpyaEro/
	 Lt8SkVtkLBliHMkaEBH9VELCOOyTfXiCPchCt0EUKp1Im7oeL6qmbrmJRfOn3K7CkM
	 gI6kG3ECVEdBw==
From: Michael Walle <mwalle@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Paul Cercueil <paul.cercueil@bootlin.com>
Cc: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 linux-mtd@lists.infradead.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 gregory.clement@bootlin.com, maxime.chevallier@bootlin.com, 
 thomas.richard@bootlin.com, Cheng Ming Lin <linchengming884@gmail.com>, 
 stable@vger.kernel.org
In-Reply-To: <20261210102250.53510-1-paul.cercueil@bootlin.com>
References: <20261210102250.53510-1-paul.cercueil@bootlin.com>
Subject: Re: [PATCH v3] mtd: spi-nor: Ignore octal PP bits on < JESD216C
Message-Id: <179725307602.416080.14257915741221486773.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:57:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 10 Dec 2026 11:22:50 +0100, Paul Cercueil wrote:
> Octal page program support was added in JESD216C. Before that, the bits
> were marked as reserved. Some chips like the Winbond W25Q256JW have some
> of these bits set, which caused octal PP support to be incorrectly
> detected.

Applied, thanks!

[1/1] mtd: spi-nor: Ignore octal PP bits on < JESD216C
      commit: d5cc31c0bd01091cb4cb75b7951138086a35fbfc

Best regards,
-- 
Michael Walle <mwalle@kernel.org>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
