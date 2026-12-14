Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32359606A31D
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 11:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UsZcdyvY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2PxQ9ZY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4wZwUER5FC8k6gNjkatMyyhyE1WCZwIozIGMaqt8Nq4=; b=UsZcdyvYcZwIsz7orVWibMNM+9
	9H6n1fDCNwJeAIvXnK/JDjNywW1rv+1eqet9xrNTXBVEBE/T1Ecp9W4ZMjdL9HJiMAHxG43QYvV5R
	rK2s1KO311LA6sjG+r6V9sWdgYlNpXD1JIRNSa1GNQTsZYV2OUIWHGbJJUlaXQ9L+yXmXPjmetQok
	V4frBEc7OVGGkoCghdNiiGPKCUmdO8cwZxnCcsh6P1jbEyNk+BL5t22UUDi7L1QCwpI7x8TIsQ/+e
	3ZkK2dWpFiN7C09buH8Ibsijw27AVLLi8tbrZ3818MbNh2mq8deN6JAZwvEoJRYaTKtCcpJnQvwVv
	F82egyLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Po-00000007NuY-2aQc;
	Mon, 14 Dec 2026 11:40:24 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Pl-00000007Nr8-30xu
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 11:40:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3F2DE43FF1;
	Mon, 14 Dec 2026 11:40:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26CCB1F01564;
	Mon, 14 Dec 2026 11:40:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248421;
	bh=BkpovuJQHW78N/FTF9UiuPRdEkq5lXkmolO3ojxmtxo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=o2PxQ9ZYpkSZL0jmJ2xV7Nn9hEJfaLiIo2ZXQGYcM2yaHgsto2iBpDD5vFcN8c49U
	 B0f/XcExGwT5vhvQVB0Cm5Ez+Slh/XpGeZsy3na77+MF7CHiHwccGOvQ7u15Ti13qC
	 94L063EPNkMurPQBVQeJOr03XhZq2ak6fZE3WDWjHHIeN59fcKf0drJQfUZ0yWwLSC
	 mn2UZnL6TIEfnZfAWULwyQHLSXZZgazg+DApqtR5DR6PTm0oYM9/ECafxpDcA/+4zN
	 xnkjEFL9ZkQCTgSdOhRUtxFRYrFcv1ER2eVa+R12YEnoXTOfsCot2hYof/WXs43ukT
	 eak+5ggohRPuA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C8D13808236;
	Mon, 14 Dec 2026 11:40:21 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v3 0/2] mtd: rawnand: serialize OTP and BBT recovery
 operations
From: patchwork-bot+linux-mtd@kernel.org
Message-Id: <179724841964.2863862.10375854254686179082.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 11:40:19 +0000
References: <20261126-submit-rawnand-operation-locking-v1-v3-0-cd3794332f23@gmail.com>
In-Reply-To: <20261126-submit-rawnand-operation-locking-v1-v3-0-cd3794332f23@gmail.com>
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

This series was applied to mtd/linux.git (nand/next)
by Miquel Raynal <miquel.raynal@bootlin.com>:

On Thu, 26 Nov 2026 13:04:50 -0700 you wrote:
> Route raw NAND OTP callbacks through core wrappers that hold the chip
> and controller locks, and protect marker writes performed by BBT
> failure recovery. Both paths issue NAND commands outside the ordinary
> MTD read/write wrappers, so they need the same serialization and
> suspend handling as normal operations.
> 
> The first patch registers manufacturer OTP operations with the raw NAND
> core, which invokes them under the normal locks. The second uses those
> locks around BBT recovery marker writes.
> 
> [...]

Here is the summary with links:
  - [v3,1/2] mtd: rawnand: serialize OTP operations in the core
    https://git.kernel.org/mtd/c/ed66525b3be8
  - [v3,2/2] mtd: rawnand: serialize bad-block marker writes during BBT recovery
    https://git.kernel.org/mtd/c/4d96721597b2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
