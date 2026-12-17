Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674BB606A333
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aaQR20WI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ffawZhCY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IEkGTi+OnWo66gf4R49uLPcpxJZk0XvqogO9CZQe5eo=; b=aaQR20WIzR9vlpjt4i+jZGVBVF
	91wmMv6qwZVDlJzBB7zkgQnPbxsRIdzBbF0s1chX5QK2SEJLOOarTavH0x14mfmLKUHni+OQc54hD
	aSNzQnc2bn0RI1Iyye24ZV9hMawiADgheT4JIdB8O4n+cOF6CeyIXdcu2vtg0TCxkbQuUVC3Jh0GE
	DsGOd8IFfmwbT+KLVCivRGEMEOQ8cq4jGusHzZEuFw4/u3VAm/ve8hHIRYKPPYYPsJRNJLaZkXHmD
	DCan8rtRkqgSAamLv950AOAmsf3bpwzAgBLLgUc5iim4Lw3v3oXUQHZ/AdSaE9BQibR79YGaHM8Fe
	7Tq2aX5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9gd-0000000GZuR-00T0;
	Thu, 17 Dec 2026 11:30:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9gb-0000000GZuE-0G0k
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:30:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7FD6B43CD8
	for <linux-mtd@lists.infradead.org>; Thu, 17 Dec 2026 11:30:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 640A31F01568;
	Thu, 17 Dec 2026 11:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507012;
	bh=P+Pkim3plUgK4My7CFFIimzoo+w4OZeEbjDtrlUKzKI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ffawZhCYHV+R6S3ygnSGwk5lF/kTCWpXHJeRaYqkgeHL/vDfsZoBJqUnt19JIM4pY
	 qPG86XVYecd68UbS6RYcWEEN7t29GcwKgFEbs7GRP9Ja4X/VdEXKwo0S5dvmsYpDP2
	 6NTryPqAaNhPTPMZiUu+qXW5ha9+iqfbIuzpMlstKZ07g7D7lNwCdeWlCJzPrMPeaO
	 TZFqkrj4V7CUbMefO8NGWeNEe0QCUTWzjOdeBmYLvBwDO64Mpv38lWlDcFFJH8Q/K/
	 /qCgEsio3xp1NWJdyErSer+aw+zgU2PgYObYOg/NXyVXQaHYIwrShLNJ8PsW1DJGWp
	 7PgAuJk42aLGg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A4D380A97D;
	Thu, 17 Dec 2026 11:30:12 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 00/10] mtd: nand: Fix 10 critical and high bugs across
 NAND
 drivers
From: patchwork-bot+linux-mtd@kernel.org
Message-Id: <179750701099.2333304.13962001842521962376.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 11:30:10 +0000
References: <20261207133948.3527519-1-lee@kernel.org>
In-Reply-To: <20261207133948.3527519-1-lee@kernel.org>
To: Lee Jones <lee@kernel.org>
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

On Mon,  7 Dec 2026 13:38:53 +0000 you wrote:
> These issues were reported by Sashiko.
> 
> This series addresses ten critical and high issues across Ingenic,
> Qualcomm, QPIC, Renesas FLCTL, FSMC, and Nuvoton MA35D1 NAND drivers,
> grouped by driver.  The fixes cover ECC register offsets, return codes,
> and buffer bounds, raw read and bad-block error handling, command
> descriptor validation, DMA completion and unmap paths, and per-chip
> subpage buffer allocation.
> 
> [...]

Here is the summary with links:
  - [01/10] mtd: rawnand: ingenic: Fix BCH_BHERRn register offset in jz4725b_correct()
    https://git.kernel.org/mtd/c/9255803f06a7
  - [02/10] mtd: rawnand: ingenic: Return corrected bitflip count in jz4725b_correct()
    https://git.kernel.org/mtd/c/7b1952f27295
  - [03/10] mtd: rawnand: ingenic: Bound byte offset in jz_nand_correct_data()
    https://git.kernel.org/mtd/c/184cd7ae45c6
  - [04/10] mtd: rawnand: qcom: Pass raw_cw to nandc_set_read_loc() on raw reads
    https://git.kernel.org/mtd/c/7b7ca7f8ac3d
  - [05/10] mtd: rawnand: qcom: Propagate read errors in qcom_nandc_block_bad()
    https://git.kernel.org/mtd/c/b153952dff8d
  - [06/10] mtd: nand: qpic_common: Clear and validate last_cmd_desc before submission
    (no matching commit)
  - [07/10] mtd: rawnand: sh_flctl: Reinitialise dma_complete before DMA submission
    https://git.kernel.org/mtd/c/92f22a448fd6
  - [08/10] mtd: rawnand: sh_flctl: Fix DMA unmap on mapping and prep errors
    https://git.kernel.org/mtd/c/900c4944f5c3
  - [09/10] mtd: rawnand: fsmc: Reinitialise completion and sync DMA on timeout
    (no matching commit)
  - [10/10] mtd: rawnand: nuvoton: Store subpage buffer per NAND chip
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
