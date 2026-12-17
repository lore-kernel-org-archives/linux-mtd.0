Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76125606A31D
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eY3WjUHI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMXZ8PEh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NPajrSdzFjTAkvfxbRzPAbvdpXsosKqMzDQUvWRm6I8=; b=eY3WjUHIBsZZ5fDowDZEayjIVL
	5ns/LoVoDqzMsye8+joQIKj1A6zdCHb3SOMyB+Y/u5MoLa68zh5ch6EIlLAJpD+JZh+p8+NQW9LcH
	U039OG7IkyqyKHffSqw/kmN8VHvyZncz4khtdHXBipN0Y1YP+OqAwc3IS1L34fo/Z6ANEVgAGxaFY
	cVQdYaSUTMANw12AS7feEsw3yIDAJG+anCSPSSlfY9+VhspjD9O8skB4gYmHLbgaGAjVSzoUqNcgf
	4JWajAevc/db2VTCWKo4kPlA9JqiwV8PQmbqX/TQI+8YeOLKECihYZq9GMLIsIrYW7zgRErXtSUsW
	2X+yGUTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9gj-0000000GZwz-0qwJ;
	Thu, 17 Dec 2026 11:30:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9gd-0000000GZum-48aU
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:30:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6FA5961D0A;
	Thu, 17 Dec 2026 11:30:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 261D51F00936;
	Thu, 17 Dec 2026 11:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507015;
	bh=LYgBfvb6lVVO+Z0o4TXpBezf/0bkLpkbTgwdg2nI/X4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mMXZ8PEhna2TPTIUpVLuiF1MEGwSx6Sxe01X1k+giVnGydh9JLEC2dbHF+Ryvf5Ya
	 qgrjvQA1PcSZeI/KJQws9q00OApA99NbXddFjRKe6NGjhgg9tlMF0qg2d2/vakqpFw
	 qjHlO1CaT8S/KtZiFy+DbPOxzLsQUl4bhv2a+/Ek00fza1vGZ0cNrIGuVJoJDhjOys
	 DJ747rY0YChpSf/sZ4yYD8kzQKtm59GdiBVidY8s5wbMNceIqRAkX8lCR+B4QylXCy
	 leAyaadg1cPi5vLCflq5J2sEWRfkj4Cbx5TmCN2iM5N2W5vls2Chsqe9XhPuojO3+a
	 336zVNj3L5E1g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C97C380A97D;
	Thu, 17 Dec 2026 11:30:15 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v4 0/4] mtd: rawnand: cadence: Misc fixes
From: patchwork-bot+linux-mtd@kernel.org
Message-Id: <179750701389.2333304.3501788923301773574.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 11:30:13 +0000
References: <20261210-perso-upstreaming-rawnand-fixes-v4-0-242fb5974d29@bootlin.com>
In-Reply-To: <20261210-perso-upstreaming-rawnand-fixes-v4-0-242fb5974d29@bootlin.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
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

This series was applied to mtd/linux.git (nand/next)
by Miquel Raynal <miquel.raynal@bootlin.com>:

On Thu, 10 Dec 2026 12:37:20 +0100 you wrote:
> Small series fixing a report dating from September on the Cadence
> controller.
> 
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
> Changes in v4:
> - Fix the resizing logic.
> - Make sure we do not copy stale OOB data.
> - Serialize the resize to avoid a possible UAF.
> - Link to v3: https://lore.kernel.org/r/20261209-perso-upstreaming-rawnand-fixes-v3-0-84d26960c071@bootlin.com
> 
> [...]

Here is the summary with links:
  - [v4,1/4] mtd: rawnand: cadence: Fix DMA device dereference when DMA is disabled
    https://git.kernel.org/mtd/c/968644bc0520
  - [v4,2/4] mtd: rawnand: cadence: Only copy the delivered OOB bytes
    https://git.kernel.org/mtd/c/7cdb978f3428
  - [v4,3/4] mtd: rawnand: cadence: Size the bounce buffer correctly
    https://git.kernel.org/mtd/c/8c9e6137b848
  - [v4,4/4] mtd: rawnand: cadence: Serialize the bounce buffer resize
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
