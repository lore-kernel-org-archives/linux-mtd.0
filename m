Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB7E606A325
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 10:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qRYfV8hs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=I52hilid
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vixpCSXtRvWDcHkNwwY8Wag0L3BzjXt8wNHqs4ArIus=; b=qRYfV8hs+MBs1HjUvUDIRCEw8T
	9pOd7BwMXxmyDR86SaUD3gFXZ9ddZRnB0kT9vnttmbxPr3c39aTVaPNCOF8pHzI+t+9iiQQATPYXL
	XeSMBlCNRPbXt5Prsn/mEpleL8bxsJjJ+BWaJg+xywFW6jc+9HF1zHmCrIyIVKHuuF9U8VA3W3/P0
	758t9XpevhDYeBjrSEghurWFcmbNHLYP7hUSZU9lIBD7UruzJJi7VUeJITnjXGiyERhTKJzbobwLV
	5cpB3sekh+Es6jIeHE0mHjku+BMlwyGvcJos3DhV0V2rBsPgsK2WhdgnUZrM8ZYKH6OOmjc+OH9wb
	f+EuaIyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbRQ-0000000EZUP-31nR;
	Thu, 10 Dec 2026 10:32:00 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbRO-0000000EZTk-0ZMo
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 10:31:59 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 704BC4E418FB
	for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 10:31:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 44F4E604ED;
	Thu, 10 Dec 2026 10:31:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9DF0311ED273A;
	Thu, 10 Dec 2026 11:31:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796898711; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=TAm2lSCQxPdxdJiRcgFtCihtEWJ4qVLqk3xNLFdikxA=;
	b=I52hilid9gCMibSeClFutRW8PoZUU8kdMc8HKxlJDYpkHyyn5p9Q/rVyco/nyeqaXAfXg3
	7YQN9UOzYQ7P0ggW7Fc/g8NTuzV1dMI4Ujqg2i7S6uA1bW3xn2mVJOByCzldhugzMXYpno
	8PPXfTJszgCpDm8gE4uBr3y4i0LNM0SuniYvmpjIdV2viTfxL/9dRvDjC8sz+uJUBnhbgo
	32lSs+bp4ukt/Lz9VJqGvsmJSnSBS3SwzaH4w2wqEIcGFF4wVlYP3NqI6GQtJqFNstTYlj
	SUBmiFxzbnbp8sa5+gFwXxipyMpMZrAVjCBNzPeI7EUfU/1cT1pp9aZEZnpqfQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Pratyush Yadav <pratyush@kernel.org>,  Michael Walle
 <mwalle@kernel.org>,  Takahiro Kuwano <takahiro.kuwano@infineon.com>,
  Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  Nuno =?utf-8?Q?S=C3=A1?= <nuno.sa@analog.com>,
  linux-mtd@lists.infradead.org,  Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>,  gregory.clement@bootlin.com,
  maxime.chevallier@bootlin.com,  thomas.richard@bootlin.com,  Cheng Ming
 Lin <linchengming884@gmail.com>,  stable@vger.kernel.org
Subject: Re: [PATCH v3] mtd: spi-nor: Ignore octal PP bits on < JESD216C
In-Reply-To: <20261210102250.53510-1-paul.cercueil@bootlin.com> (Paul
	Cercueil's message of "Thu, 10 Dec 2026 11:22:50 +0100")
References: <20261210102250.53510-1-paul.cercueil@bootlin.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 10 Dec 2026 11:31:45 +0100
Message-ID: <8733s51l66.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_023158_319649_A52293A0 
X-CRM114-Status: UNSURE (   6.59  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 at 11:22:50 +01, Paul Cercueil <paul.cercueil@bootlin.com> wrote:

> Octal page program support was added in JESD216C. Before that, the bits
> were marked as reserved. Some chips like the Winbond W25Q256JW have some
> of these bits set, which caused octal PP support to be incorrectly
> detected.
>
> Fixes: 68d7115d77a8 ("mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page programs from 4BAIT")
> Cc: stable@vger.kernel.org
> Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
