Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0870D606A31D
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 12:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3fvz6E9f;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTO4/Pd6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RZBnYbPtS6frjlpr4SLXBxDjdPjonNHeewV0BUdG9R0=; b=3fvz6E9f/WK3TMirjjRZQx9ppF
	Wm0FgrW9UC/ajMR5Yu8/B08Luqxj/cKLYFysb4yuWOs1elRQMl0D0+lBwAoDTFFHH5OoGZOiS5AJx
	9iMq7+KBoC4/8g13e7Su9/GC/j/5ZKiO8YdaOgiBRJV82GCO2LZKXl4JZr9+4MT4fKs6P5Z6uhp1G
	q31lkCoSCvnTAwJC/M2EeK9tPgNxtbzzMTjJPwUp4lYgbwq6FISnNsLrInCyY5rJZC798ko3Wevlr
	h4VfciVdg7v0EsQq9qV63cGJ3UbKIECjN6IvDE91VMj/E/BGtEY+Gr2mNNhL+eDWaMMgqflOxZkqU
	aK7vWQMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5d2-00000007ZAZ-2VBR;
	Mon, 14 Dec 2026 12:58:08 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5cy-00000007Z6O-39XI
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 12:58:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2DD936190A;
	Mon, 14 Dec 2026 12:58:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A875D1F01567;
	Mon, 14 Dec 2026 12:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253083;
	bh=Ndgh+nwc72O8/nZupiPmLP3V3cGQDH2o73Dgj+yDs1w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ZTO4/Pd6YOhCq1MJ0OQNxPyPFeQEogH23C758gvQNHkW+GxRTcSLw35hRpisHytdf
	 B6Ra3bJsHYGqb5LiVGcmPlM/yd8nEC722yDXSF0qXOt9VPD17ScEQ1nSgysGtJjPLn
	 5cau6ofjPdphy/rfkNTNZCazNXpUcgCP9z17jO68xU8c4Sw8rmDl7i+2kYzYRbt+t6
	 2hgPW8ImP4r0N/hcVqAbps8PIveGAk+m8sVRx5TCvPxTwnmXgOlil1pUv4Ks44MfNj
	 sBJ+bh/87ktmvzHcGP4WbwXgLAYuVhVrslnwIqC4oZH452Q/oTN7dl1XqQcGJS+mHj
	 GbxoQYtzK4ixA==
From: Michael Walle <mwalle@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Cheng Ming Lin <linchengming884@gmail.com>, 
 Cheng Ming Lin <chengminglin@mxic.com.tw>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261119-macronix-upstreaming-spi-nor-rww-guard-v1-0-da72ad9c2d4e@bootlin.com>
References: <20261119-macronix-upstreaming-spi-nor-rww-guard-v1-0-da72ad9c2d4e@bootlin.com>
Subject: Re: [PATCH 0/4] mtd: spi-nor: Fix RWW locking scheme
Message-Id: <179725308140.416080.9009078747719244232.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:58:01 +0100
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


On Thu, 19 Nov 2026 23:13:50 +0100, Miquel Raynal wrote:
> The RWW feature allows to read while a write is in flight, but its wait
> logic was built on wait_event conditions that acquire a mutex. That is
> not allowed, and breaks the wait semantics. The series reworks the
> locking so the wait conditions only observe the bank state and the lock
> is taken afterwards.
> 
> Link: https://sashiko.dev/#/patchset/20260811083111.403453-1-runyu.xiao%40seu.edu.cn
> 
> [...]

Applied, thanks!

[1/4] mtd: spi-nor: Return early in the non-RWW lock paths
      commit: bccfd0157ca243d8fc92413869a35ba517f83e3d
[2/4] mtd: spi-nor: Factorize out the bank mask derivation
      commit: 0200fbcb46516ec5a434fb0bc9e19575a4d7d0c1
[3/4] mtd: spi-nor: Keep RWW wait conditions lockless
      commit: eb31f9ec69436a2eb3c53a57f2104fa1c7994357
[4/4] mtd: spi-nor: Prevent KCSAN warnings in the RWW path
      commit: ded8be76c0fa9ec26ffa03e8da27c0f60f0c8c1a

Best regards,
-- 
Michael Walle <mwalle@kernel.org>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
