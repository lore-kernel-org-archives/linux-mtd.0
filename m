Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A68606A33F
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 12:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=upkP3StU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdJ++u8H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gimdhPb59bRuU8+9iz+XvzzpqJMY0i3p+yJfFZ2NTzE=; b=upkP3StUocq4a7X63qLCODMrpZ
	4fQgOleRXdxhBgfs3AP/AzQSY1eY6t6Dg7UCviGwmT49Kh9S/MI3EP4jlqRsprN2VGTwLORGCIO4z
	GPcUUR8hS9L8KycO/hCZI5/a2I+1Z7cEs6JmsGUaoEt12q88w8XCN9i6eWPCdtWjwfJrj+s93P0T0
	K1B4ENVTXSHL0dd4lS4zdf60pUPXCabldQWET5pNRLSz7Z442cs2xXPvLorIC7a1Cs8y+ccQQ5uHn
	ECeckqY+PMtkog28TWEx/liStLCY5Bs0BeqvtL+yR1aeqsM/nQC5JqQXDjWzewPAVxkORmCCARvpF
	Jb/a9scg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5cz-00000007Z7W-1tqe;
	Mon, 14 Dec 2026 12:58:05 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5cw-00000007Z3x-1mj9
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 12:58:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7864460A77;
	Mon, 14 Dec 2026 12:58:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 880141F01567;
	Mon, 14 Dec 2026 12:57:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253081;
	bh=GjcmYeJp9bNlUDnG8/ZekfFAf6ZDpU3TU4YV8o6GKK0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kdJ++u8HkuELN25b7hV7BPODx94gn2lX7ZYucUuiQH9r0F90qqjctcld196nI038u
	 8QLxeikow9InymAIu4VnoxvvEPGAvmb0C8fkxTHO76SWIX8yvseAO1FejfNusP1mQ+
	 7Tm7Oc5VjWUfKKWsN517FgnVFwUFWS4pcsCO1LcPHaoSnc2ZtKKENV2fjEnz6D5XEM
	 2WMP/fV581jfIIcFyjp/7cE40xi26nE2MAGUn4X+KP6Nbq7r0v0AdHi9hF9fNbzvCC
	 jpKS7qysAYeMk3X/S8u5r5KDmHV/Ede4kxr8+Tu+FsNs+99wVltKm0/5MBFs1Muw6I
	 FhOmEnHWH7SVw==
From: Michael Walle <mwalle@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>, 
 Naresh Solanki <naresh.solanki.2011@gmail.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210144816.2448310-1-naresh.solanki.2011@gmail.com>
References: <20261210144816.2448310-1-naresh.solanki.2011@gmail.com>
Subject: Re: [PATCH v2] mtd: spi-nor: spansion: remove the duplicate
 s25fl064k entry
Message-Id: <179725307927.416080.7722413009887930323.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:57:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 10 Dec 2026 20:18:15 +0530, Naresh Solanki wrote:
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

Applied, thanks!

[1/1] mtd: spi-nor: spansion: remove the duplicate s25fl064k entry
      commit: 30ddb852ec652f6017a3a867b288dc1bf195b84c

Best regards,
-- 
Michael Walle <mwalle@kernel.org>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
