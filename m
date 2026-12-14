Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72E3606A32C
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 11:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vVKNrbXs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ge53HOCT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xJIrr+j/8Yg9WEwzyfaSuj6hIFKq6N1jd7uECMn8qxc=; b=vVKNrbXsfLLerBxJTnU0TBVsQ6
	Rbr0I2kp5tbh0TPM4ZDe90E18HUQG2Y2qE5+Huu5oduh7+f8N3lMNfAZN+jwOKqNGi7ox2yFodqdz
	cE48z+Tm9b19mQ99vc2bHlVr+f/xnNJQZy58TK/XPpX5U4Ql9sdf3qhs5cyzvBjjlRc0LyE5OkNvu
	UHlUzif5fNm93m5iQ4lgcDTKvWihN5kneTz6Q/ZC4ee9RjexPdu4nO6ySGKf8ERG40/phqk5QXleX
	zNP2Qyd9jAd+jz/qQ66TwsHUZ0Ezy30iFlGLjEVpq+HjUPdhZmY28ONEAZoqHdM1Mf6K3CnnlBRIa
	XiFaIlyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Pb-00000007NmY-3fTh;
	Mon, 14 Dec 2026 11:40:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Pb-00000007NmL-05Bw
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 11:40:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6355B4326F;
	Mon, 14 Dec 2026 11:40:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 470AB1F01563;
	Mon, 14 Dec 2026 11:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248410;
	bh=DXBLjxzPxjct8vpLzv8u0zuXfZ1zU9wa+NFEWksMQ2E=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Ge53HOCTXb5IhoP83AgJK/KoGfZqn178Jp8VhaTtqTv7x2QIE++VcoZlxwU6zcXZS
	 pQyRGrJ8Bi+oV7vUMR8g2Z9SAqUV9RxUgc8GXxOx7/O2vjZh9soxlZ8b5FUcu0qjjk
	 jSvmNo4qhpNva9XSfuY2Zpa+X396eK9Ye2HSXnwEu7TK5fKRkpfZOBtiNSGMTVRQ8V
	 rnEvyV1fAd7Ao+PV2Z7ZZW4uf1v0bqSyvh8+NwzNtw1ks8AZzPkSCXmn9g4WErbSsD
	 saWsRXt+JDCUZUHsKZOmFtQZpugLkWjDePXAwaXjm0SrE4KGUDwOFNgKtCzXOmLoy/
	 nrxNa1UMSFbbQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1EFBC3808236;
	Mon, 14 Dec 2026 11:40:10 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 0/5] mtd: docg3: fix spare-area transfers and ECC
 reporting
From: patchwork-bot+linux-mtd@kernel.org
Message-Id: <179724840868.2863862.16227623056419345953.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 11:40:08 +0000
References: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
In-Reply-To: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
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

On Fri, 04 Dec 2026 22:49:26 -0700 you wrote:
> DiskOnChip G3 exposes eight free bytes in its 16-byte spare area. An
> AUTO read can return ECC bytes instead of those free bytes; an OOB-only
> write of all eight free bytes is rejected. A later page write can also
> pick up stale spare bytes instead of the bytes supplied by its caller.
> 
> Use the selected OOB layout for reads and writes. Retire staged bytes
> after a successful program of their page or erase of their block pair.
> On full-page reads, correct BCH errors in the buffer containing the
> affected byte. Report the highest bitflip count across all pages read.
> 
> [...]

Here is the summary with links:
  - [1/5] mtd: docg3: check whole-page OOB writes in the selected mode
    (no matching commit)
  - [2/5] mtd: docg3: invalidate staged OOB on page write and block erase
    (no matching commit)
  - [3/5] mtd: docg3: correct BCH errors in the buffer holding the affected byte
    https://git.kernel.org/mtd/c/017b11217b58
  - [4/5] mtd: docg3: return the requested spare bytes in the selected OOB mode
    https://git.kernel.org/mtd/c/f972a5c9e6e4
  - [5/5] mtd: docg3: report the maximum bitflip count across read pages
    https://git.kernel.org/mtd/c/d80191f4b4f6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
