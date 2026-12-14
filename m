Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967AF606A338
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 11:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PDUxvLBf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jk94+v3Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aswz1PS+QveUCjfUnSGpEjnjXkjLEWARySwAS4p8iuY=; b=PDUxvLBf1DwP2zejrREe4714AY
	LX9rf2WI+j+vt5W0+yy0pbliMnzLRku7lfGpFPi3YZN8tA6fQV5G/0ypWITmmJXSMYt7TF2x3qyhc
	gTtCa02sG4tKPAJZO1w2y/2HCCPc2jJw5+Isa5gWZ74g6jBQnoOxDXuScwQE0urMbCZ3rbTSn5ZQQ
	hItFuf+t09MTG9nrfZomXeCQpFORYft3X86E3CPU54RFPaLgavxsajilRsN/fZKCL02EXCXxhBrG4
	Rx9bLOabpVzi8N4OiI2/XzDIwtMBN8pzFwrC2ouzh0PIEC/5VYEmd0wC6ryXox3TOrj/ni/8LJYuw
	LvpUkAWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Pk-00000007NqW-1KRk;
	Mon, 14 Dec 2026 11:40:20 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Pk-00000007NqB-0D3x
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 11:40:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BB5E543B7A;
	Mon, 14 Dec 2026 11:40:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F60C1F01563;
	Mon, 14 Dec 2026 11:40:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248419;
	bh=WXLwsQJj4E0HE/tgMHs8qFGMle0kfT06P/c1+xNTeHI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Jk94+v3ZYdTh8o8/4bQSYfmRvn0j+/CvixaFf0R1uXC2u5jATnKFrOblKiLhXVMHS
	 cZvnE4IluaB5iVFHE/3C9BmfV27EqhrSZu39LcktQZSzH3HX8Gq6xagwwenc4ilVIi
	 GlqZOvleTr/F9tnqVqJQI37jXwzvmYu+QvdYiKZDu4Tf6O508xd3/tgYHclVgCdowc
	 55aNM+gbNqgkzOsHiqHeIuOV/iZsXjzF7wqsAfhplGNEIP7ZNp6skT48hete92No70
	 zjhiNor4Nf8H3+Uc2AJ6ksaspYASCGDdgA4hK+7t/s0pBBbJPa+sTSfgyo0L7WSl6x
	 VoQwkgKfWxLVg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B3D3808236;
	Mon, 14 Dec 2026 11:40:19 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v2] mtd: nand: spi: fmsh: add FM25S01 support
From: patchwork-bot+linux-mtd@kernel.org
Message-Id: <179724841825.2863862.17164289839243049853.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 11:40:18 +0000
References: <20261201175120.3131416-1-florian.fainelli@broadcom.com>
In-Reply-To: <20261201175120.3131416-1-florian.fainelli@broadcom.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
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

This patch was applied to mtd/linux.git (nand/next)
by Miquel Raynal <miquel.raynal@bootlin.com>:

On Tue,  1 Dec 2026 09:51:20 -0800 you wrote:
> From: David Regan <david.regan@broadcom.com>
> 
> Add support for the FM25S01, identified by device ID 0xa1. It has the
> same manufacturer ID, read/write/update cache variants, 1 Gbit array
> organization and 1 bit/512 bytes ECC requirement as the already
> supported FM25S01A, but has a 128 byte OOB area per page instead of 64
> bytes.
> 
> [...]

Here is the summary with links:
  - [v2] mtd: nand: spi: fmsh: add FM25S01 support
    https://git.kernel.org/mtd/c/390fd2b83044

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
