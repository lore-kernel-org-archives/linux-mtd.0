Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9BD0606A329
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 13:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vZ4fFFo8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlrT/dvR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yoIMQSM0jvzzN4LC11Y+8+n74H2VOdGPtGr29WeZBfw=; b=vZ4fFFo83p7Dw/z3Ouq/DTtgEc
	TVcYxYHIW6i+uxjXdGgn683Z3D2RNbABAR8QO3qYfb1WyXtwUtPGhiZjEGIYneeHGxXPGaROMCrl9
	LyLHX1LDeYz4TQ8CMyqpd9euunTPj+WymYlvFSLcfKKssX9QCTHptK7/qTY5rdL1zYLw8dEDDtpFb
	DZ+EX8A4uro13MkIOHaGjdqSeE1p/AvVQSgvaZSZXXjU4WkGloi5OrxhXmqK3r1a09dI9hkDF+vif
	8OxxqrMs/yAmleCiMImInOLPxYAyjj6JwYS1BD96sc0EptUiZ0pScVcUvy7gQ+rLxkJmMdIIZ2t8C
	mqMd+34Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5f0-00000007Zah-1fFz;
	Mon, 14 Dec 2026 13:00:10 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5ey-00000007Za0-2B0L
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 13:00:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F062B6190A;
	Mon, 14 Dec 2026 13:00:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A50F61F01563;
	Mon, 14 Dec 2026 13:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253207;
	bh=MmCNVd91aVeQEHJVcE1F0Yz0vNbEjzjcALROd3iliSE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QlrT/dvRxCo3cUWTe7rPKy67LpJGOt8TJz2zc7aXvLQ4uHTQBpskQ0a7+QlTywL5C
	 lgmHb+PduJSAXWDue7D6aZtKh+2zBqj04h3bNXmvGAJGtBdT8yMjsG+KBv2ojqi79k
	 956KptoCVlb5oL0qFw1Wv8L7jrnPY1AFfqre8bwiiKQIJe3aZBF/FnCxCX6IcWF1Aa
	 R+INUwSzvlFNwlcjav7gRVvkF++u3z9vSCokFeBvdBliQ7+yJP1JLJt7AaI3SFeoBn
	 3aCoPWntLZ7jMQLSNBlEZx8Dd5kdJBIBcSgHWgOzxa/s5IXKbj63Su5HXv2ZDp/o9G
	 GklHtGyNFUbEg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 9B0D23808236;
	Mon, 14 Dec 2026 13:00:07 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v2] mtd: spi-nor: spansion: remove the duplicate s25fl064k
 entry
From: patchwork-bot+linux-mtd@kernel.org
Message-Id: <179725320639.2900845.13859984478671579546.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 13:00:06 +0000
References: <20261210144816.2448310-1-naresh.solanki.2011@gmail.com>
In-Reply-To: <20261210144816.2448310-1-naresh.solanki.2011@gmail.com>
To: Naresh Solanki <naresh.solanki.2011@gmail.com>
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

This patch was applied to mtd/linux.git (spi-nor/next)
by Michael Walle <mwalle@kernel.org>:

On Thu, 10 Dec 2026 20:18:15 +0530 you wrote:
> The S25FL064K uses the Winbond manufacturer ID and has the same JEDEC
> ID as the W25Q64, ef4017. Its data sheet (Spansion S25FL064K_00,
> revision 03) also shows the same status registers: BP0-2, TB and SEC in
> SR1, CMP in bit 6 of SR2, and it supports Quad Page Program (32h).
> 
> The spansion table is searched before the winbond one, so ef4017 always
> matches s25fl064k, and the w25q64 entry, which has the locking
> information since commit 3b1fba74306b ("mtd: spi-nor: winbond:
> W25Q64JV-Q/N: Fill locking information"), is never used. As s25fl064k
> has no SPI_NOR_HAS_LOCK, the block protection is never cleared, so on a
> W25Q64 that ships fully protected, erases and writes silently fail.
> 
> [...]

Here is the summary with links:
  - [v2] mtd: spi-nor: spansion: remove the duplicate s25fl064k entry
    https://git.kernel.org/mtd/c/30ddb852ec65

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
