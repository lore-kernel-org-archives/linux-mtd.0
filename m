Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A35606A696
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 14:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TbCgfB1J;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiOznXrC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h4bIm73DW3JjMuYMq3Q0l9ZCXGL3VdCnkmCzfY8PNGw=; b=TbCgfB1JByAni6ChgnZYsvJU6D
	X4vmaKVjtTLx4d0HlarenfQvC1j8rE/yCbVMTV0MrblFFI4P3UGxKRksTbLu1Tl6ldDxqbQ9avCv4
	hSsTIzjmRP1hupwRNhM7sduwBNt6lFzOXi157i1ukcUEghWXSI7r1cZFlR+GLnhYc8zPDrI50jpWx
	7tX20fBnGe7NsEON2Y+PWeLhPb3WpyZo0oZPDSHQOuNG/hu7PdPUn1O1JinTDsr8SmK0ZRT7b7CdS
	aa6cm47VvucYXMlPklxQZ9NRKGnxWVxddvy/s/BMX8ZMEAFzU+E9uhZ51gWZD4dUJt6qzgKDb8Yhx
	swNNo6OA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavpF-00000009Avm-2Vxj;
	Tue, 08 Dec 2026 14:05:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavpC-00000009Ave-2WK6
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 14:05:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 49F334560F;
	Tue,  8 Dec 2026 14:05:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59D3A1F0092B;
	Tue,  8 Dec 2026 14:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796738746;
	bh=kXqgeVc0Mn+DzOoFlRj42dA6CTqnPfAophhWVSmzRpE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QiOznXrCjk87qLmMgBSj3fw6n8JnLkuM/zuC8oiPly/1REytJ3U3rkUyb4CItgW75
	 iqc/swMplMFvqEX0NHrY3LIV8XqtECxqI4C/Ang6yeYI15YCawSManzwGJd8REpICu
	 81YYn+d3moAz0P0/L8OMutku225KkQLjEBEynK5WAafddR/x+/oylD00f+lNRdeLaA
	 67hT7rXyIZQG25tSOcO59ApWvMRV6WL9P5VP2WpZ+2Rc6/Svzp8rP7UUhylWJoiAZ6
	 7rDUmw/my4LAplOMtMVu71EMn4L7FWCM3v0pfyFsrDVrwSoj4EQ4+7LE592kXJd2i0
	 S4S6cLTp96bAQ==
Date: Tue, 8 Dec 2026 14:05:41 +0000
From: Lee Jones <lee@kernel.org>
To: Paul Cercueil <paul@crapouillou.net>
Cc: Harvey Hunt <harveyhuntnexus@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org, linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 01/10] mtd: rawnand: ingenic: Fix BCH_BHERRn register
 offset in jz4725b_correct()
Message-ID: <20261208140541.GV12361@kernel.org>
References: <20261207133948.3527519-1-lee@kernel.org>
 <20261207133948.3527519-2-lee@kernel.org>
 <b83e68eb65e18e29afa80fc69d964ecbd3dcdd35.camel@crapouillou.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <b83e68eb65e18e29afa80fc69d964ecbd3dcdd35.camel@crapouillou.net>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026, Paul Cercueil wrote:

> Hi Lee,
> =

> Le lundi 07 d=E9cembre 2026 =E0 13:38 +0000, Lee Jones a =E9crit=A0:
> > Each 32-bit BCH_BHERRn register holds two 13-bit bitflip indices, so
> > the even-iteration branch in jz4725b_correct() reads one register per
> > two errors.=A0 Using BCH_BHERR0 + (i * 4) advances by 8 bytes per
> > register
> > instead of 4, reading the wrong BCH_BHERRn and adjacent interrupt
> > registers for i >=3D 2 and corrupting NAND data.
> > =

> > Index the error register at BCH_BHERR0 + (i / 2) * 4.
> > =

> > Fixes: 3e6ac2ad90b3 ("mtd: rawnand: ingenic: Add support for the
> > JZ4725B")
> > Closes:
> > https://sashiko.dev/#/bug/linux-b26b7ca0-2e90-4e2c-8a1d-90642d1ffb85
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> =

> I just checked with the manual and that's a valid fix.
> =

> Reviewed-by: Paul Cercueil <paul@crapouillou.net>

Thank you for the effort, Paul.  Much appreciated.

-- =

Lee Jones

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
