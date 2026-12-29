Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32D6606A683
	for <linux-mtd@archiver.kernel.org>; Tue, 29 Dec 2026 09:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oSetDO4s;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbCTMupg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0NZ34+OI4c/pRVQi0IMKcrSNgaC1bE6jHz/pouP9YXY=; b=oSetDO4sAVAca839Z5N9phoEsD
	85c/hKeqo1ID+qwa9OSrw2AJUDuFLb9xf+SsUYLPUHOERoNaJJUloDdz3u8uUgmDwycyMx0LrN38d
	t7Oy17YZSFlNtXvVed5aVu1+YUGeCWbRYdPMHQdulU9exI4zAA9F6J+MX4ZFAFVmyHzj0T0YdUduk
	BszFM+JLbh4NpZKczSdh5GlJBStzstGqizMvhgQWSNktETiQqDUytaQhQSzM76c2COWjjA3x2ZAWK
	Pxj2eVLR+M5nX9Whqd7+TMp/3KocZNteJTzvo64jXbu1PGxC3wVOMh0p4SeaGfIqaFRmhph4NrO9L
	VgRJyyvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTUs-00000003ieE-0cyR;
	Tue, 29 Dec 2026 09:27:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTUq-00000003idu-2w1F
	for linux-mtd@lists.infradead.org;
	Tue, 29 Dec 2026 09:27:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D1A256023E;
	Tue, 29 Dec 2026 09:27:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C2CC1F000D9;
	Tue, 29 Dec 2026 09:27:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798536475;
	bh=7TF9s9QYNdMzE78FOaoLmvRg1enIv7M8Q6YhNrOQP4I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TbCTMupgpKCI8L4fpX+UhqnHjUmQFWI0fBbE9kZ73i7B5fXAZQ7Q/8mdwItULkhtA
	 nINL/LvxUrleTmi6hIncAxAaVPcBLcr5XWZQga3ZVL97hpf0yVY4IvxCjycjmOLWAG
	 eju0zkhmYWD3QxuKeD1OTDLKuNclYDeYbOoCPEVPr9mkNOblsGe91NS3A3nSVDzeKA
	 uZMDRmeB6rOb/GzvjoRIUdcAxndcRJULwhYm6IKHMoJ/A6ayq5+VZndmjYBPN4VfkN
	 d3bJvVbZlzXZoB8TioaUNPsdFaKgVVs1aO+en/Oe87K122ONKMBhjh3DGTxdA4EY0p
	 QHGovmCNFOEJg==
Date: Tue, 29 Dec 2026 10:27:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Christopher Griffin <christophergriffin05@gmail.com>
Cc: Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	Vignesh Raghavendra <vigneshr@ti.com>, Richard Weinberger <richard@nod.at>, 
	Rob Herring <robh@kernel.org>, linux-kernel@vger.kernel.org, 
	Manivannan Sadhasivam <mani@kernel.org>, linux-mtd@lists.infradead.org
Subject: Re: [PATCH 2/3] dt-bindings: mtd: partitions: qcom,smem-part: V4
 tables hold 80 entries
Message-ID: <20261229-coyote-of-enjoyable-masquerade-0f12d8@quoll>
References: <20261228-mtd-qcomsmem-80-v1-0-2c7aaee8ff16@gmail.com>
 <20261228-mtd-qcomsmem-80-v1-2-2c7aaee8ff16@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228-mtd-qcomsmem-80-v1-2-2c7aaee8ff16@gmail.com>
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 28 Dec 2026 09:47:30 -0600, Christopher Griffin wrote:
> Version 4 of the partition table is not limited to 48 partitions: the
> downstream NAND driver for the SDX75 accepts up to 80 in a version 4
> table, and the Inseego FX4200, a router with this SoC family, has 56.
> Correct the description.
> 
> Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
> ---
>  Documentation/devicetree/bindings/mtd/partitions/qcom,smem-part.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
