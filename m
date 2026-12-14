Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5DA606A32D
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 11:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=plE/bI9A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKS2IY9p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VLsfuwwLt2pxuVQymDFX+oSdjeHLa1HpY0NZi3j2S20=; b=plE/bI9Av20rZPE1bt8nPqJsyU
	GEtDrSygR2sQOG4p3rgQMQtGLUqlwj2swtSkJuhA11NSylMHG5EB34qVy8oaLlYAEk5ZImtC7+N7M
	bi+IAbw/CJDaljq6tA27B8fJ3dQftN2kQMH/jIoql0n1RWsG810ElkTXykuCKSnaTptPJjA8bH6XJ
	AG86Gazy3kytacvmxcruJMmGxArHNeHyI+e44bd1CH0TbuhWgoY4dyfLQXfx/4L98oS2zpKO6Kg9E
	RKKzsoUtU1onh4Aj1RcnEgUdYtFqIHF3hXFK6ephN6g6ObjaZxOzF49JDhRjYVdhOKzLpj+mZcIsa
	xiOJ+XAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Pe-00000007NnS-42Wo;
	Mon, 14 Dec 2026 11:40:14 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Pc-00000007NmZ-2ZhS
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 11:40:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AA248620E0;
	Mon, 14 Dec 2026 11:40:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63AFB1F00936;
	Mon, 14 Dec 2026 11:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248411;
	bh=r9365sr7fx9MxO4uyr9WT8xowl2ogQkekamqCUWKnXY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VKS2IY9pM3t4s4rRPy3ncgSikDNlKAfU1u4d4XwOmS/onz5GjypWvDsb68XaASdS6
	 5pd7v9B2yWy4MrWZZlarHGYWFGxX/MpEJ5rmYxI6YxhTs1GrcJaKgwq0NYurh5e5Td
	 QCuwbNbyBj3w/PDqLjN2uUpBf8JdIZkafE0JrdzPunR/Tc8gYz8LQnn66WssAns5Aq
	 7D+gyWKUC3UzVQBtRx5BUzbDKG5IfwTkMDWYZWKbhfMkGnzYmzZElP0j/nrEixtfPX
	 Dr2rGlz2YoiqUBP1n4VK7KRGu+IdQc9eidBsn8hz7xlpRM47M8V1N7bPoerEJXSkj3
	 SwYSV4H1aP7cQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5999B3808236;
	Mon, 14 Dec 2026 11:40:11 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v2 0/5] mtd: docg3: fix spare-area transfers and ECC
 reporting
From: patchwork-bot+linux-mtd@kernel.org
Message-Id: <179724841015.2863862.155187442890854345.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 11:40:10 +0000
References: <20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com>
In-Reply-To: <20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com>
To: James Hilliard <james.hilliard1@gmail.com>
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

This series was applied to mtd/linux.git (mtd/next)
by Miquel Raynal <miquel.raynal@bootlin.com>:

On Sun, 06 Dec 2026 00:10:33 -0700 you wrote:
> DiskOnChip G3 exposes eight free bytes in its 16-byte spare area. An
> AUTO read can return ECC bytes instead of those free bytes; an OOB-only
> write of all eight free bytes is rejected. A later page write can also
> pick up stale spare bytes instead of the bytes supplied by its caller.
> 
> Use the selected OOB layout for reads and writes. Retire staged bytes
> after programming their page or when issuing an erase for their block
> pair. On full-page reads, correct BCH errors in the buffer containing
> the affected byte. Report the highest bitflip count across all pages read.
> 
> [...]

Here is the summary with links:
  - [v2,1/5] mtd: docg3: check whole-page OOB writes in the selected mode
    https://git.kernel.org/mtd/c/2136066eb6c2
  - [v2,2/5] mtd: docg3: invalidate staged OOB on page write and block erase
    https://git.kernel.org/mtd/c/f04ea8352684
  - [v2,3/5] mtd: docg3: correct BCH errors in the buffer holding the affected byte
    https://git.kernel.org/mtd/c/017b11217b58
  - [v2,4/5] mtd: docg3: return the requested spare bytes in the selected OOB mode
    https://git.kernel.org/mtd/c/f972a5c9e6e4
  - [v2,5/5] mtd: docg3: report the maximum bitflip count across read pages
    https://git.kernel.org/mtd/c/d80191f4b4f6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
