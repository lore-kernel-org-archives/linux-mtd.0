Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9C5606A31D
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 13:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L+P/7/kK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIqu3KPV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LO8Ma4V9H/wtpJrZuxd/pPJLtrU+RSWrGOc0F9+PMOI=; b=L+P/7/kKtBn0pVzwsn2a7H7CA8
	/tjP0L000Fe+wX206gou/GNurtPPgA5JzHDBYw+GqQpS0BJ2liqxYMYXJfL90HuAi1S2UNMnv7Cym
	/PT4EWorojq9Gj5cr5HLZAgqRIX+5B68/0B75+1Pp2JDRGJwaEZuSXtqa7ZMar5tmLfU/s/9dgHcw
	YT7O6XmMAct7o3zXCcrfZd30XEVQ/ppVXUu9Jl7HdLjUt7HGrXfW4vFQLe/Lb4AKndNTxhG9YpX/s
	JBfivsHZlZMVz3NV6aDQb6YqOxPjfUfQezdQRieAOWRpuldmeHAXgL7zLaxYUl22tJJSkfxed7mNY
	vulV7SvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5ez-00000007Za1-0SdO;
	Mon, 14 Dec 2026 13:00:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5ex-00000007ZZu-2Mte
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 13:00:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B03B5618C6;
	Mon, 14 Dec 2026 13:00:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634841F00936;
	Mon, 14 Dec 2026 13:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253206;
	bh=1nLbyqRAWIUjvKooWz3w6lWqxhqOgi/i116UFwQmxSY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lIqu3KPVxBquc3oIPYmZF6bLrgzktt/xcsH+MHxGy/87aOa2hle1owlEq4tkgSHFs
	 qHIvl5T28hT0rbfoSO/+eS0axFoKyTbkK3TEAzsjziS5porbupLiP5Aup4vkeePCYY
	 Qx1wW4lB9oPbZeGYI1FGGyBBt3vP66qWyNF2+yU3h4kWYiS/x1yhiR1gA24YZIi8fY
	 b+pYUPitGRhUEKlKANvz61ECWCjk/CSnQ5I3MOLZ5yl0QD/r0cNekh8i5ZYCr2p9mj
	 crFM/JOV5tPSShKWKESu2tPGDfFXIYy2rx9wPQBwKSQduulwuj/pCzZUhfw/YVOBqW
	 wsCq6WYz7DrHA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C9B3808236;
	Mon, 14 Dec 2026 13:00:06 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v3] mtd: spi-nor: Ignore octal PP bits on < JESD216C
From: patchwork-bot+linux-mtd@kernel.org
Message-Id: <179725320486.2900845.4681984001916771301.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 13:00:04 +0000
References: <20261210102250.53510-1-paul.cercueil@bootlin.com>
In-Reply-To: <20261210102250.53510-1-paul.cercueil@bootlin.com>
To: Paul Cercueil <paul.cercueil@bootlin.com>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to mtd/linux.git (spi-nor/next)
by Michael Walle <mwalle@kernel.org>:

On Thu, 10 Dec 2026 11:22:50 +0100 you wrote:
> Octal page program support was added in JESD216C. Before that, the bits
> were marked as reserved. Some chips like the Winbond W25Q256JW have some
> of these bits set, which caused octal PP support to be incorrectly
> detected.
> 
> Fixes: 68d7115d77a8 ("mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page programs from 4BAIT")
> Cc: stable@vger.kernel.org
> Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
> 
> [...]

Here is the summary with links:
  - [v3] mtd: spi-nor: Ignore octal PP bits on < JESD216C
    https://git.kernel.org/mtd/c/d5cc31c0bd01

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
