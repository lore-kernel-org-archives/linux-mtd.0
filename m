Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A01606A331
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l7B3vTuq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fnDfSTv3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LDK5Vn85Y65WIuO9B8PgfXzNPPKuHQIHqfCd/BhKGpE=; b=l7B3vTuqbT6x1tVnwyzvq3Fll5
	htWZjAM+ejfmoPszwskiKPq+y8Z6m9P0ZS41xdmZRbt+yiYCuYImas7ycZZNie1aOE3Wp4M0yPhKd
	Tv1Pp1JGmEIh7OlJinPEU4wOotapkssYS6M8ehmdK5WLqrIwEURXLt/LI7hhcg+Dr2p+U/q7a6pwk
	EsD9JjS7BKCtg1m9xDHDPG5jTWQs/ogMX8qaqIKdRKvM9XssVNvs0FdB3ue6VqjN90FZLvWkukh2L
	xnFwDFyXHdppAul48RsRfMruVPxfM1xeHnOJxekR3lKFjTfQ44379KTR0aj7QKg0LR7zJrSQbYfgu
	4eBilLdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9ge-0000000GZuv-0PMM;
	Thu, 17 Dec 2026 11:30:16 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9gd-0000000GZuQ-06Tp
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:30:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3259961D0A;
	Thu, 17 Dec 2026 11:30:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE6651F00936;
	Thu, 17 Dec 2026 11:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507013;
	bh=KxXj+c6YBzW+VKgSrkuQkiBV5xxhMcVU5rEekKrpDoM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=fnDfSTv360s/liQIUd3rJ35AjFHv4NrZdgs6RI5L0+S+2YLnNdGz/dH7tA+CQUy4/
	 nPH+WoAprf80nYRSvL1dRk+8DZpY4h4kENVjiWZ7hoKJHKwgjv1YO9dhHBUzUyhmyJ
	 0tZvMEZk6lKNeMIT1vb9WQCVz/s+nn0r5yJ4iN5ZMNVbhipwVRiy6BwUtOvaTRvf+c
	 FxSFDkkTenqmH3e1YF0y06rAjFYRJoAnU1yW24mueh5NDNIxDZWMb8dzd1BWVPquxy
	 K0u7iIYvAp5jQo6skmD7Zk9uzs5zTcLuDs5LjpzJg0kR5m6xKyFaFhMJrgfINXsUxw
	 ztgvVOXY44VNw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BD0380A97D;
	Thu, 17 Dec 2026 11:30:13 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
From: patchwork-bot+linux-mtd@kernel.org
Message-Id: <179750701239.2333304.1944807716782969079.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 11:30:12 +0000
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
In-Reply-To: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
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

On Fri, 04 Dec 2026 23:53:32 -0700 you wrote:
> A spare-only read that ends partway through its last page can copy more
> bytes than requested. Separately, OneNAND uses low bits of the main
> data address to select spare bytes, so a read or write can start at the
> wrong position within the spare area.
> 
> Limit the last read to the bytes still requested. Take the spare
> offset from the OOB request and have the bad-block marker writer pass
> its offset there as well.
> 
> [...]

Here is the summary with links:
  - [1/2] mtd: onenand: limit the last spare-area read to the remaining bytes
    https://git.kernel.org/mtd/c/82541522deff
  - [2/2] mtd: onenand: take the spare-area column from the OOB request
    https://git.kernel.org/mtd/c/73a3ccd8df81

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
