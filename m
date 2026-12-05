Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94158606A33B
	for <linux-mtd@archiver.kernel.org>; Sat,  5 Dec 2026 02:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bPO+Xd3x;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3w5cM3V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fnPuElu/htrJ21JsSp2uI9r0MV2uo5y0RitZLcvw5S8=; b=bPO+Xd3xkaAsd16eFTnX3Mb4hH
	x1rxJZoRZeL7mqO0Hw2aELq2ZXeuhh2WF/g6obCecJ5s5VPCmG1QhKzk0pJb0ztAxGYudCfu0wPqZ
	CB0+NCMVMJhKWUosbkEA15E4FkVVhDPP+SvX+wxY4tBPmjq8jiAHwRpiCkfMIH/gv83v3wXyR9sPp
	6o/uaBpsEuQWgaRGYgEB1BBzIj3dPKQvT0YQ0crkwIJPlM0hn4pKAyDRzZWLAFIV0LNk/xWU5ayaj
	uO2RUHJ7tzBoMheUAMEKj1FWznW9UF9+pKh5nLwVI1zd5tq7VMB/2yXAMGya1E/72S/fft4Hr5Obl
	FH5e9AxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZfON-00000001tvt-15SJ;
	Sat, 05 Dec 2026 02:20:51 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZfOF-00000001tvk-3qG8
	for linux-mtd@lists.infradead.org;
	Sat, 05 Dec 2026 02:20:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 024C5600CE;
	Sat,  5 Dec 2026 02:20:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE0F61F00936;
	Sat,  5 Dec 2026 02:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796437242;
	bh=cTubGZU93zHhLdq5eHkqtGCK8S6Hi7zKzY+VXkXeUkU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=d3w5cM3V1hBz3FiWRw64lnezEj/8k+6VjQwUqitETUSRvcLah5wrMzmv14+/OMJYr
	 z/H7DyoyMqOQ3RSRhgf85IH8SMEgP3Fftj8DOir3VUlivDmJbzbfo2urrZ0+3oHT7q
	 gWphZWAKUHLRiRBMnYsjl9fvg0i9f2K/cFZAsWqQ692H9GdYsOoSOrJ0RIL39C4z+1
	 WrOgUFV7ii2PCLw4a+Zycrq4MsY3g+feNbYnQRBxMtJWABsQEDJrQHpTSZBS97G24x
	 E2LUNxP6BkxjyjqNVyyY+XZy6HmPObVo6MUvBGbrFxS9OjtEsSxp1IQdPNXrkfbLFg
	 ZLBmInw0Nzt1g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C5C3809A0C;
	Sat,  5 Dec 2026 02:20:42 +0000 (UTC)
Subject: Re: [GIT PULL] mtd: Fixes for 7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <87pkvg4sym.fsf@bootlin.com>
References: <87pkvg4sym.fsf@bootlin.com>
X-PR-Tracked-List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
X-PR-Tracked-Message-Id: <87pkvg4sym.fsf@bootlin.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git tags/mtd/fixes-for-7.4-rc6
X-PR-Tracked-Commit-Id: 14b6830335eb6d70dec7a235094d66c22d38eb07
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 4c15ca1ae85c171a85383449a7b0ca38a598dcf3
Message-Id: <179643724117.2010650.15741350313332900696.pr-tracker-bot@kernel.org>
Date: Sat, 05 Dec 2026 02:20:41 +0000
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pull request you sent on Fri, 04 Dec 2026 22:49:21 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git tags/mtd/fixes-for-7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/4c15ca1ae85c171a85383449a7b0ca38a598dcf3

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
