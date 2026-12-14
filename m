Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2998606A31D
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 11:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fs5A/m5Z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HzvDzqZt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d+mZ/5G5voDof+PVLXZ2gXr9/se1UWFDQBOa/xYiztE=; b=fs5A/m5Z2Ja0sGy74/HHJ9h1WW
	x5yn3/XkZDFxgNXfOsytryGyCbVOdnaP15LZQYFZza7dQoAihTNI4xcM9mz5HXkicv+oBqC+F7qRt
	Lo9U8c9ULv1ttye2mieYVGSy6GhIs1JardI2OrHRShR/21PtHIFFf0eLOh6hxeE3QC27VCLR7ImsS
	+tI8RQQgd9jts/7NjRJdpyC1Rc/8QlOlL7YwxBVmoAvPdpO76VY7xK0yKIQP4UxeoYJtOsTAziVBc
	sTGI4kFUgiSF3aNcfDQDNE/In8LNEkffdrmRpZex4gnOec8S+UP5ZPHcMWcgPIW3JcqomyEC8SVbB
	BQ6fG9Sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Pq-00000007Nwq-0gWc;
	Mon, 14 Dec 2026 11:40:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Po-00000007NuJ-2EEO
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 11:40:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 41F2941382;
	Mon, 14 Dec 2026 11:40:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25C311F00936;
	Mon, 14 Dec 2026 11:40:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248424;
	bh=Lb+23yAVQLBTZog+nkwlTAbAYvbovE11Dvl3ElkU8Wo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HzvDzqZtS1wTskMyOIX9IvwOvhH5xE+8iaFRIR18bqMThF4OXsXR6F1IZMPdwMX9k
	 px/rMlh88n4nzM5ReH6NYE3q6dsw6vUbfTedbG+1D42OUjfLRX655oHKZXJsfYfnOV
	 22pnz+OqMxEVTf8xFE1zV4aIuv8AG/PWIKH/f0ctSyVk2edBKtASt3GNk+G53koPs9
	 qNrqCrkB7P+yLPMI+5S0U1NfrwdHdBGcM8rdcEk+Y/OfReR+fTqU49HF5T6DiO5qko
	 6cV0+d5Z2WmiKBiRncO3UJX5iO6xLppykWY3+9iHqNn9cOjwKHV9+MfM4qCrNnM4fK
	 bMCRKR9PMy6tw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C8A53808236;
	Mon, 14 Dec 2026 11:40:24 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v4 0/3] mtd: rawnand: protect DMA engines from vmalloc'd
 buffers
From: patchwork-bot+linux-mtd@kernel.org
Message-Id: <179724842264.2863862.4648855730372311829.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 11:40:22 +0000
References: <20261125115108.4147741-1-leeonion.muyu@gmail.com>
In-Reply-To: <20261125115108.4147741-1-leeonion.muyu@gmail.com>
To: Ping Li <leeonion.muyu@gmail.com>
Cc: linux-mtd@lists.infradead.org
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to mtd/linux.git (nand/next)
by Miquel Raynal <miquel.raynal@bootlin.com>:

On Wed, 25 Nov 2026 19:51:05 +0800 you wrote:
> While discussing a proposal to also allocate the mtdchar read/write
> bounce buffers with kvmalloc() [1], an audit showed that raw NAND
> controllers may DMA the buffers handed by the NAND core without
> declaring NAND_USES_DMA, so nand_base never bounces non-linear-map
> buffers for them (see the use_bounce_buf logic in
> nand_do_read_ops()/nand_do_write_ops()).
> 
> [...]

Here is the summary with links:
  - [v4,1/3] mtd: rawnand: intel: declare NAND_USES_DMA
    https://git.kernel.org/mtd/c/9c6cf2bb11ca
  - [v4,2/3] mtd: rawnand: intel: unmap the DMA buffer in ebu_dma_start()
    https://git.kernel.org/mtd/c/c408988a803b
  - [v4,3/3] mtd: rawnand: r852: declare NAND_USES_DMA
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
