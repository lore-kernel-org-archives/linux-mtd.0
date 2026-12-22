Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32605606A69B
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 20:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nuW6kJR+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UbOwyq4d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=310HqDD0NNT6bNAFRkMAPCVi9B644Tvw3FdGeGoaEXU=; b=nuW6kJR+sDUlLn4Byc2d6ssQWl
	QOTtOCExgJ2kklqwwokwnuNXv2YAgPQEmv+QHCkL1F+zVxb18oudFP1ISINk5ZXKUeQ/a12l9PvFf
	uTX6CWB/7nZoKqf4X0/vcwLuFbkrd3Kj4mvo0W8USPzwt37WnVnx6o09BJrX1JsB6RVUMTznYbQGr
	6FFWNKxXVrD2VZ9RRxA5TieYSjhV1D2nEsWr/FTZVEIXdoswNqxg2+RWI9gM9y+TLK6LBjJIe2n+o
	Mm1qd3NcvIYt5wBQCRd5NOdJjStus/gtK9VzlfC3Z6BUM2gDKxmnNCO1ja4YffLeWWcncfyGhW0zj
	D2F07OCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg64R-0000000BQLV-3z9C;
	Tue, 22 Dec 2026 20:02:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg64P-0000000BQLJ-3uS8
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 20:02:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5F0BB409C9;
	Tue, 22 Dec 2026 20:02:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 402BB1F000D9;
	Tue, 22 Dec 2026 20:02:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969769;
	bh=DM6qi0HbfdzswA8fNvgMJ2C2UTuT685H5UtzgNp4KkI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=UbOwyq4dm2H07D5712mHwuAL9Crj+aa7gWnpJWT6Rkmaovgv4RwGaYeiY5Omtir2s
	 FdYmhCVii1LcIvU8Bh1U9T90KEjVZR1O8CzbD0i5zexzVCEnkcMyzdli3FKHZi6DaG
	 wCYwGNu2owSM9hqbxqlD06pjOZn7Ws5NcGmadaHwRoSJ+0TWw3EVXbYVUzMR6Ijwlc
	 vwoGAaTljaLnUS4vH1d9qQ+KcnKVSbLYxSozlE5h/FZC6XTbIjAmht97+h1D+rFKiQ
	 W25zUI456Yu3EJczNCjIgI+eXIkjkPnn6gjKm/6QQVmGPj0mTh1c59XSHmSG8dlbC4
	 PyU8ZjjFIfmvA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32CBB3808236;
	Tue, 22 Dec 2026 20:02:49 +0000 (UTC)
Subject: Re: [GIT PULL] mtd: Changes for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <8733rp75go.fsf@bootlin.com>
References: <8733rp75go.fsf@bootlin.com>
X-PR-Tracked-List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
X-PR-Tracked-Message-Id: <8733rp75go.fsf@bootlin.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git tags/mtd/for-7.5
X-PR-Tracked-Commit-Id: 8ccabc0afba809e8a303da31b24f93a029809a2b
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f513a7313c11351a0115f7e618c75c819ae576b1
Message-Id: <179796976775.1176171.14345317157846714861.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 20:02:47 +0000
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, Michael Walle <michael@walle.cc>, Pratyush Yadav <pratyush@kernel.org>, Takahiro Kuwano <takahiro.kuwano@infineon.com>, linux-mtd@lists.infradead.org, Miquel Raynal <miquel.raynal@bootlin.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pull request you sent on Tue, 22 Dec 2026 15:30:47 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git tags/mtd/for-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f513a7313c11351a0115f7e618c75c819ae576b1

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
