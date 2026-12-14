Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8E4606A33B
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 12:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qQ8RZr80;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNezu4Rv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CQLPzS7S3V0r7bfaC2NYvRQe7ijVQz3FVaSnaT8aNJI=; b=qQ8RZr80iVvd+1LeHcR2jBYavC
	ADtri4cf+WPVLlBki8mCHkKMk9GQhHhj9dsacIlnUFORORg0F6eCRXkDbFVFBKFo95VyqEWWEzRLH
	Nx7n2isI0SgMPEXjYnzlIncu/wH9/Nu5tBUec0Fu3T8hXdrQzSLs1e2zkMU1WzLNSNqVZwPXitPcT
	F334E2e71AT5cGaPcPu4D+MNNU4CEG+6hm01wkD5l6/z1ZYik6gm4i7nM2XIKZDYSy7NZlaofjpAd
	j9HIJ6zBuAhvdlssT5WEpkxM2tkhhfj5ql2DnLtpVArD1Pd6HJ8xab04hlSOWSB0SRrjzhZCO/+Ps
	4lAmmgVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5cr-00000007Z1a-2yLB;
	Mon, 14 Dec 2026 12:57:57 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5cq-00000007Z16-25hZ
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 12:57:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DCA0F4531B;
	Mon, 14 Dec 2026 12:57:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCFAA1F00936;
	Mon, 14 Dec 2026 12:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253075;
	bh=qm9BoV3m+czJ74c2uhBeIu+tG78a4hu9pvDyIqu2Lrg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mNezu4RvprN/qhl0v5JIf0ax/bHzV8ez9a9bUEX7//SBIvWI9WhtvN8gv1i+h0O3E
	 x/+bNsxGTy9SI2wt2zteMRqa0+GxaCkSio4uCB8n7deappU0D4LVdWCeAnFIAhUaQ2
	 iMsQOY85UV1j2+s/fb+4OrBPFtAbIoFC3UyWsojQg0OOoSGbgjRLVBFYaKTN8k0V8v
	 6/sWtURlY4E9iBtLkptI7ji7Gn8pVhPF/R19n0vurCgmsLNoCUrQc6IEijkuTkYECJ
	 03FApt4sYUTKTSDSYcQtVUdnVxO2I8gFNn6RINBJn2NZycGhG4nilioFlHs/Z6AH7r
	 u/nKymbk8FjBg==
From: Michael Walle <mwalle@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261204-winbond-upstreaming-fix-sr2-einval-v1-1-ab136bfb2129@bootlin.com>
References: <20261204-winbond-upstreaming-fix-sr2-einval-v1-1-ab136bfb2129@bootlin.com>
Subject: Re: [PATCH] mtd: spi-nor: Report missing SR2 support as
 -EOPNOTSUPP
Message-Id: <179725307349.416080.10083342072046289190.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:57:53 +0100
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


On Fri, 04 Dec 2026 12:08:13 +0100, Miquel Raynal wrote:
> Commit 63489002d397 ("mtd: spi-nor: Refactor Read Status/Write Status
> support") made spi_nor_read_sr2() return -EINVAL when opcodes.read_sr2
> is unset. This does not only happen with flashes lacking SR2, but also
> when the controller cannot issue the read opcode.
> 
> The OTP NVMEM registration path treats -EOPNOTSUPP as "OTP unsupported"
> and ignores it, but not -EINVAL. Probe may therefore fail on Intel SPI
> platforms with chips featuring an OTP region.
> 
> [...]

Applied, thanks!

[1/1] mtd: spi-nor: Report missing SR2 support as -EOPNOTSUPP
      commit: 6c54594c3f8e9513be8f30efdb46a1dfc0c775d0

Best regards,
-- 
Michael Walle <mwalle@kernel.org>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
