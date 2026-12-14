Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240C7606A32C
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 09:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CO98ci16;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QStn7WbT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UlIE11Ouyd0+bFtUEfEzrVM0rAkBrPHQUk7fnJJpX4E=; b=CO98ci16ekzEtZzR9JrNvPP5yq
	Nr4igmmUw0qASNDp298PSz6RVQugx88dMCJz+tvuEC38b2RDiacMxuyGq9OaPA8dPOIyrUH4ZcWMb
	pkESF+7M2WxE8wkKfDS9vXxLPM/0EKvDFMygsLvTeZLLSdxxL7yuupHS5CG/uIjGnoieH72g4Oa0x
	a5EBaQjR4fcdoS3RrNQTR1VRAPqrwNQemQg17auNVn/Hfg0QlOOFAvPGOkjwlr1+YLYbFsM1Zpe85
	QiN6nDk+9IUsWeKW4Aiy9Y5d9ggQnfxkc2QaS/XxAigOVXYdPzy1QZM9220ICGgjJrJIAoKyYFMdS
	rwNcr7bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2n7-000000071rw-0nui;
	Mon, 14 Dec 2026 09:56:21 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2n5-000000071ro-0Iv5
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 09:56:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7415841312;
	Mon, 14 Dec 2026 09:56:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 928AF1F00936;
	Mon, 14 Dec 2026 09:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242178;
	bh=IQIuMY5YdEW+r8mAaRCuKtimDPW/xJQe/sphzFfL3Dc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QStn7WbTOZ6dySSr3gI8GPM7Wi/10X96wpgrLzfFfF3JJOGMfj2owl/Pc8e4eqLBp
	 mKCKrkEGz3CHBRTcAjUIS8IO17vSLPd9+te8/z6TogLb878bxIq2SyL3JYpma/HswP
	 PBUo/ZYeMyHeZ4Bz7TKwAkfqv9dsqXJiOAsJi11I9TMeqfbqEDqMHHTVdPQcKh4CyV
	 YgyHXXoV3aZNLjdmgezfPAQNrBjDYrIXP6ak4cGy8U7xpte/9ydCVm58a9buVaSxrI
	 rj17ydeWS2EmfmK8OGU9TVUCBfhHCOaRbpyoi6eqriwB1I8ALMcO4zUgIp1CXVyuSB
	 L8MzI1d/98AcA==
Date: Mon, 14 Dec 2026 10:56:14 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, 
	Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 0/4] Add Cortina Systems CS7542 NAND controller
 support
Message-ID: <20261214-screeching-dolphin-of-peace-1cc9fe@quoll>
References: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 09:34:31AM +0300, Fil Dunsky wrote:
> This series adds programmed I/O support for the CS7542 NAND controller.
> The driver supports a single 8-bit target on either chip select,
> on-host Hamming ECC in the existing Almond+ layout, software ECC and
> raw data. It uses the NAND operation parser to issue complete transfers.
> 
> This revision is for review on top of the two MTD core changes in [1].
> In particular, the controller relies on the MTD owner reference covering
> both device callbacks. The unregister change in that RFC concerns a
> separate error path. Please consider the dependency when reviewing the
> driver. The common API is still under discussion.
> 
> Changes in v15
> - Translate the NOR window through both levels of ranges. NOR and
>   serial flash remain in the binding. Use a single example showing
>   the CPU address translation for NOR chip select zero.
> - Use nand_get_data_buf() to invalidate the cache at detach.
> - Leave binding and unbinding enabled. Stop new operations and retain
>   chip state for existing MTD users without private module references.
> - Add module author information.
> 
> The series was built for ARM and the binding was checked with valid
> and invalid DT examples. On a Securifi Almond+ a RAM kernel found the
> 512 MiB S34ML04G1. Unbinding removed all 16 read-only partitions and
> rebinding restored them. The first 16 KiB of the U-Boot and calibration
> partitions matched the samples taken before unbind.
> 
> These tests used the local board DT and providers. The final RAM run
> also included a separate experimental fw_devlink change to avoid
> redundant proxy links when the NVMEM provider returns. An earlier run
> without it restored the partitions but logged device link errors for
> already bound network devices. Neither the driver nor the binding
> requires that change. No writes or open-file teardown were exercised
> in the board rebind test. Virtual concatenation was disabled.
> 
> OpenAI Codex helped review the v14 feedback, draft the changes and
> this cover letter, check the binding and run the board tests.
> 
> [1] https://lore.kernel.org/all/20261212-mtd-callbacks-v1-0-66268d573fdc@gmail.com/
> Link to v14: https://lore.kernel.org/all/20261209-b4-cs7542-nand-v14-0-4f422ea36109@gmail.com/

You are sending three bigger patchsets every day. I started ignoring
them and will ignore. Just way too much noise.

If you need DT acks, please reduce this ping pong to reasonable amounts
(e.g. by iterating with Sashiko ONLY ONE patchset, not three or five!)

Best regards,
Krzysztof


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
