Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB02606A31F
	for <linux-mtd@archiver.kernel.org>; Wed, 30 Dec 2026 12:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oyANKBWP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Cc:
	Subject:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EtQd6DmXP8xQhtxrB3GiU9Xc3/edBNnIb5hcFcIDM7E=; b=oyANKBWPI1ddToopAIIkVwWDTe
	H9JKVz5rwdS4Kgi7NgfT7f0jxWJHWP74tvjodWBB/MnkbAeAxLd3zAroNVro3ElooJv00wI0jP/UR
	2h613tp3ytPjwLNCxVYCdQ2+xty2ryCtAYCDnaNpDSkCxrERYbJgL8xxZfW5Z88BAEhrMf4acY/ZD
	sy7+iTFQe2A/yce2YPXp4InWosfzcEA2pVPRRQNUViV/2J0hkXJoHGgwXc4O0o0Xaot/NecHjX2/t
	hP8JUIUZPKwK2e57gtnOngHrMcVd4dm5RrX4f42gVZRc6WCGCOkTdAa5jk2AINELaqTKKhjGGLBCx
	1To5x3ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitA9-00000005eGC-0NqT;
	Wed, 30 Dec 2026 12:52:17 +0000
Received: from 0001.3ffe.de ([159.69.201.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitA5-00000005eCl-46n8
	for linux-mtd@lists.infradead.org;
	Wed, 30 Dec 2026 12:52:15 +0000
Received: from localhost (unknown [IPv6:2a02:810b:4320:1000:4685:ff:fe12:5967])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.3ffe.de (Postfix) with ESMTPSA id 0BC572D5;
	Wed, 30 Dec 2026 13:52:01 +0100 (CET)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Wed, 30 Dec 2026 13:52:00 +0100
Message-Id: <DNY2XRI6M0YX.1LUJZW21W9QAF@kernel.org>
Subject: Re: [PATCH] mtd: spi-nor: do not read the status register on resume
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Miquel Raynal"
 <miquel.raynal@bootlin.com>, "Pratyush Yadav" <pratyush@kernel.org>,
 "Richard Weinberger" <richard@nod.at>, "Vignesh Raghavendra"
 <vigneshr@ti.com>, <linux-mtd@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <regressions@lists.linux.dev>,
 <stable@vger.kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: <krokosik@pm.me>, "Mika Westerberg" <westeri@kernel.org>
X-Mailer: aerc 0.20.0
References: <20261229-spi-nor-resume-sr-v1-1-0811129592c8@pm.me>
In-Reply-To: <20261229-spi-nor-resume-sr-v1-1-0811129592c8@pm.me>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_045214_203726_95337815 
X-CRM114-Status: GOOD (  43.01  )
X-Spam-Score: -0.7 (/)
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 29, 2026 at 11:48 AM CET, Wiktor Krokosz via B4 Relay wrote:
> From: Wiktor Krokosz <krokosik@pm.me>
>
> Commit b7b63475903c ("mtd: spi-nor: Create a local SR cache") added a
> read of the status register to spi_nor_init(). The value goes into a
> cache that is used only by debugfs. The commit message says that the
> cache is initialized once during early init. However, spi_nor_resume()
> also calls spi_nor_init(), so the flash is now read on every resume.

Please not that this is not the only access to the flash in that
code path depending on configuration and flash. So I'm not sure
about this patch being correct in all cases.

> On a Surface Pro 8 (Tiger Lake, intel-spi 8086:a0a4, Winbond w25q256jw),
> this read can delay resume by 5 seconds. If a UEFI variable is written
> while the system is running, the SPI controller stays busy until the
> next reboot. The read then waits for the full INTEL_SPI_TIMEOUT, and
> user space stays frozen during that time.


There is a related issue [1]. I wonder if they have the same root
cause.

[1] https://lore.kernel.org/r/CAKBaGX3-KW1T0xXXewziRBKPEKuZv3Vb2Jxs=CMfs-M-x9ZvDw@mail.gmail.com/

-michael

> These are the times with pm_print_times enabled.
>
> Before a UEFI variable is written:
>   mtd mtd0: PM: mtd_cls_resume [mtd] returned 0 after 42 usecs
>
> On each resume after it is written:
>   mtd mtd0: PM: mtd_cls_resume [mtd] returned 0 after 5000068 usecs
>
> To reproduce the problem:
>
>   efibootmgr --bootnext XXXX && efibootmgr --delete-bootnext
>   systemctl suspend
>
> It is probably a firmware bug that the controller stays busy. Even so,
> the kernel does not need to read this register on resume. Fill the cache
> in spi_nor_scan() instead, so that the read happens only at probe. The
> cache is still updated when the locking bits are changed.
>
> Claude Code was used to find the cause and to write this patch.
>
> Fixes: b7b63475903c ("mtd: spi-nor: Create a local SR cache")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wiktor Krokosz <krokosik@pm.me>
> ---
> I found this on 7.3.1 with the linux-surface patches, which do not
> change anything in drivers/mtd. I tested the fix on the same kernel.
> After a UEFI variable was written, mtd_cls_resume took 1 usec in both of
> the resumes that I tested, and the screen responded immediately.
>
> The controller was still busy during that test. Reading 4 KiB from
> /dev/mtd0ro took 3 ms before the variable was written. After the two
> resumes, the same read failed with ETIMEDOUT after 5 seconds.
>
> This version is rebased on spi-nor/next. I compiled it there with W=1
> but have not run it.
>
> I have not bisected this. In 6.19.8, the resume code does not read the
> status register of this flash chip.
>
> I used Claude Code to track down the cause from the system logs and the
> kernel source, and to write the patch and this text. I ran the tests on
> the laptop myself.
> ---
>  drivers/mtd/spi-nor/core.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
> index 91e140f47..0a7015a50 100644
> --- a/drivers/mtd/spi-nor/core.c
> +++ b/drivers/mtd/spi-nor/core.c
> @@ -3169,7 +3169,6 @@ static int spi_nor_init(struct spi_nor *nor)
>  	 * protection bits are volatile. The latter is indicated by
>  	 * SNOR_F_SWP_IS_VOLATILE.
>  	 */
> -	spi_nor_cache_sr_lock_bits(nor, NULL);
>  	if (IS_ENABLED(CONFIG_MTD_SPI_NOR_SWP_DISABLE) ||
>  	    (IS_ENABLED(CONFIG_MTD_SPI_NOR_SWP_DISABLE_ON_VOLATILE) &&
>  	     params->flags & SNOR_F_SWP_IS_VOLATILE)) {
> @@ -3532,6 +3531,12 @@ int spi_nor_scan(struct spi_nor *nor, const char *name,
>  	if (ret)
>  		return ret;
>  
> +	/*
> +	 * Only debugfs uses this cache, so fill it once here. spi_nor_init() also
> +	 * runs on resume, where a busy controller stalls the read for 5 seconds.
> +	 */
> +	spi_nor_cache_sr_lock_bits(nor, NULL);
> +
>  	/* Send all the required SPI flash commands to initialize device */
>  	ret = spi_nor_init(nor);
>  	if (ret)
>
> ---
> base-commit: ded8be76c0fa9ec26ffa03e8da27c0f60f0c8c1a
> change-id: 20261229-spi-nor-resume-sr-40441f2e9661
>
> Best regards,
> --  
> Wiktor Krokosz <krokosik@pm.me>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
