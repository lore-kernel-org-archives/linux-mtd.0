Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE519606A31F
	for <linux-mtd@archiver.kernel.org>; Wed, 23 Dec 2026 11:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nr+xVZAf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ih3TcxPB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y1NvJRrUCmgYdxgv4Z39dGezXK7PGqHuYgZfP4KqgIE=; b=Nr+xVZAfgg3oMQL8ArhmZVFCaT
	qgYZwG4hiq7EHvBGzvC0LZ+4a15zyU33L7d4tUcgtK2kgqaWeH4GZtrgfurI2mUa2V811FZ/MCvAY
	1gEQrXHUHDQ6kCGt5B0oFwCVrmHu8NxID+FVqSUVQ5Lzbp9y0gl8Q4TIUUdnmL4tc3hYgX6OFItGk
	IlPH2selTiyg5fBNrkB+f09tKYarE+0PWUnmlbMC5Q3wfDwF07zic8v2wIC2PzjwNEI7IRUtNL8Ni
	21LgHOq2qBFe3HdCx63TJh7JxoqFOtmvz54FzximOrna899v5tp5Ycq1zpGT9V7MborrIeephl9xP
	6JkugcPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgKjO-0000000D4WC-21BL;
	Wed, 23 Dec 2026 11:42:06 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgKjM-0000000D4Vk-2oGy
	for linux-mtd@lists.infradead.org;
	Wed, 23 Dec 2026 11:42:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 20B1B44885;
	Wed, 23 Dec 2026 11:42:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 556C01F000DA;
	Wed, 23 Dec 2026 11:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026124;
	bh=5K6ZNsPG4YXOabs5yPF3A3xQwbmxBpcicev2Dl86D94=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ih3TcxPBt14yJnsxKMeI4OsT8i/ldUPitAyncveYDyAAurj/5DhDFf7a7F6MhTvHM
	 v1DLCuHpMqOuosFj3/PbsqD58XJuM6z/mO66lSF1FbdFfZuIaOu/89yhJfifmFJXql
	 K0mWf7aqjGmQWwQs7OmgZl60btXTXZKwrLLS8SOnlbZr9S7c0oRTI6X3LCj57ilNxR
	 LJmBwVoYDckvQ6U74DoHz/uqcI9V2/G6I1+cn8zFv+1L9oZwGOncyRCylPw1V26VDp
	 gHurlhhynfSJTOheSf9qZVHTgPyCDGNNJIKXuOOYzaHeso0NGwVFH9z56oMS/+il/s
	 UDvwJk/LxjQJA==
Date: Wed, 23 Dec 2026 12:42:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Santhosh Kumar K <s-k6@ti.com>
Cc: linux-kernel@vger.kernel.org, grmoore@opensource.altera.com, 
	u-kumar1@ti.com, pratyush@kernel.org, marex@denx.de, linux-spi@vger.kernel.org, 
	vigneshr@ti.com, devicetree@vger.kernel.org, srikanth.boyapally@amd.com, 
	linux-mtd@lists.infradead.org, takahiro.kuwano@infineon.com, richard@nod.at, 
	computersforpeace@gmail.com, mwalle@kernel.org, sebin.francis@ti.com, robh@kernel.org, 
	conor+dt@kernel.org, broonie@kernel.org, m-shah@ti.com, miquel.raynal@bootlin.com, 
	praneeth@ti.com, krzk+dt@kernel.org
Subject: Re: [PATCH v12 01/19] spi: dt-bindings: add
 spi-max-post-config-frequency-hz property
Message-ID: <20261223-debonair-fair-dalmatian-0abddd@quoll>
References: <20261222203126.648930-1-s-k6@ti.com>
 <20261222203126.648930-2-s-k6@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222203126.648930-2-s-k6@ti.com>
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 23 Dec 2026 02:01:08 +0530, Santhosh Kumar K wrote:
> Add spi-max-post-config-frequency-hz, a generic property for SPI
> peripherals that operate at two distinct clock rates: a conservative
> rate always reachable without controller configuration, and a higher
> rate achievable only after controller-side configuration.
> 
> spi-max-frequency remains the conservative pre-configuration rate and
> spi-max-post-config-frequency-hz gives the higher post-configuration
> target, which must be greater than it. The property therefore requires
> spi-max-frequency.
> 
> Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
> ---
>  .../devicetree/bindings/spi/spi-peripheral-props.yaml | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
