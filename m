Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1652606A31A
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 09:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NrBCaqX7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=RNYFkkeV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/MiPk1HQ98dcBkxrne9qK5H+5+RjE2DTyjjjPNK6stY=; b=NrBCaqX7NFP+pamTq1OIKNLy9k
	3y9Mi0rprqsuQX2SVJ57CxwqckADOnjo2HE7ce62dLpEbo2QVe+aYwiWvXON3DWiO+w1qWlvvfg1P
	VzLH01Wmeu0gTPlJKkXQyg3ifX2jehpdkm31qmoi5XpNU3sM7RToVvbTHbuApH00/wCTELSBenZWb
	CXWcO5ONSHzJ/+Kj+Wx5rwNUXg73TucyfTMGVj0xk+C2sJJD8lsRVykH0XGqKZrNP+fB77noh+jrU
	QzQVVmXS/2xdjRW4noGbLj+e7zfa945k534ZYJI9La2xHKUUG9hvPFfkDmtOn8IQr6wzbJfOq9SsF
	dVAdZnrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJ4w-00000002jNS-2wEp;
	Sat, 12 Dec 2026 09:07:42 +0000
Received: from xmbghk7.mail.qq.com ([43.163.128.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJ4s-00000002jN3-0bTN
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 09:07:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797066452; bh=d5cC/YNJgF37kCbMewJny8uC+f5BGo0rxwCODKoj7VM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RNYFkkeVL8WjOngaiZu/WI7fvgRkefnkX2dbQC9W/BSSOS3BuY8AbyiDmxzKBYbOv
	 eXtlF0OrGKzhiN4STyPuehq/vCdKoIlsOr1azYQQ4ReI3+tcC4Ns0zCgsoraqf/jF9
	 8fyVx+de+XqyEGFPg3NUTyiGbuCdv70/I7utpr6Y=
Received: from [198.18.0.1] ([61.173.158.147])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 1DD83898; Sat, 12 Dec 2026 17:07:29 +0800
X-QQ-mid: xmsmtpt1797066449towdaiglq
Message-ID: <tencent_0169F0D7E53475C009D5A059888B8454B807@qq.com>
X-QQ-XMAILINFO: M0Kf5GqryI/OQGddMOaoHE+atePGlY+pOUPySRMH/f75dK/N20klNkXeWlGEZR
	 H60mBnqKP/DnTlcfGFxaP/6SKR5aySsWYCfmXDvCGMAkCqiGrqOGe0ZrhqlLEqmkKRhtmc0jeY4Q
	 OEewYp2qiKpnVIp9gu9jvEnAC5icbyN/38s/HSnCrxakTjb/gr5MZFZK/WVqAgHAjkbDdQEZsRZ9
	 vwM0S4Q6N19NkmpHM73GITx1GxUeuu9a0/SJtoj/zwup//rjGWSlTcll8LjmxHpKe67hQmTJFVs7
	 RpBYdygxqcBtwXTfDn44BdTt6qFZS5QKCee++OEwXQoy0ZE61L+OhouZ4yPcOSgLMWFZWYkQI4Dl
	 OYaz3BtKWjJKCcsJe1EUYwcMJp638Vfw7wRRtWJI7zeA/NQDzV7QHtMnwOCfOoKEY+kScKKJ+F6E
	 F5ajgB36zPnd7iqliCGOlajSP0gglUQrzsSDnZbczT17cVj4WRdJk4ujmvjyuHRAZhWd/mKWwzx3
	 dG0AHTz5ujbBeudGeceJMDA9vUqDxLPS/0kxK1jjO1DYSD4q+wen+fOm6eevUQTtfL3rIfXfR98p
	 zU8nwNdKrXSQa8QII7ezW+9HWudarXNAm+nq7qhU4IBqsWS8Wet/rd77kR6EUdzU+9pZ72SX3uHt
	 6IvxLLcR/M8oTluSU1k3IIulaowBb6JKzoS++HMGajjGWDfvQf1MVTVU0nB7BL0picGC/GfWKNpQ
	 CM7VPpu1fwnNKuwhhlwOBPUbbWPJlJLWJWAxygFN3cTh6kDLfWti/m2e3q2Vs7yNd/Fu3X4damMH
	 CJ3CJH8v4XHcVdv0bxlqW5gpdx8Rx0rUZ1uOrmMm0hC6571dlNJbspDfE4KaPpZ7yYkIWl5m+La4
	 yFdAJ+VZyP/ZeDxfaKqmWGf4gN9u4DoKl601rc/mKtMJTzC4T4vyGlK/6FAe4wJ917J1wzzCKbUl
	 JYJ8lF8ClYPR+nrplitwMHjH1In26Mq03Si7T31kwsnS2nfzmsi/jTMb6nzDhooSaIpo0PAdHyHB
	 UbBUT1nBl4e5DYS8AUKuhV/0jIfeGlI6Cxe9XtbUuGkmdS0jKxPM3enuSn9zU=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-OQ-MSGID: <6d85677d-293d-4225-ae77-2d5387ecf676@qq.com>
Date: Sat, 12 Dec 2026 17:07:26 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mtd: spinand: foresee: Drop QE bit of FS35ND01G-S1Y2
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-mtd@lists.infradead.org
Cc: Richard Weinberger <richard@nod.at>, Vignesh Raghavendra
 <vigneshr@ti.com>, Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 linux-kernel@vger.kernel.org
References: <20261211103629.353092-1-angelo.compagnucci@gmail.com>
 <20261211103629.353092-2-angelo.compagnucci@gmail.com>
Content-Language: en-US
From: Pengji Li <wjjsn@qq.com>
In-Reply-To: <20261211103629.353092-2-angelo.compagnucci@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_010738_798294_FB8653D8 
X-CRM114-Status: GOOD (  20.24  )
X-Spam-Score: 0.2 (/)
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_MUA_MOZILLA,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/2026 6:36 PM, Angelo Compagnucci wrote:
> The FS35ND01G-S1Y2 has no QE bit. In the datasheet (Rev 1.4,
> figure 3-26b), bit 0 of the configuration register (B0h) is reserved.
> Section 2.1.3 says that the quad commands need a QE bit, but no
> register has one.
> 
> The quad commands are disabled only by WP-E in the protection
> register (A0h), see note 10 of table 4. The core leaves WP-E at 0,
> so the quad commands work with no setup.
> 
> The FS35ND02G-S3Y2, the 2 Gbit part of the same family, was tested in
> quad mode without setting any QE bit: the 6Bh and EBh reads work with
> bit 0 of B0h left clear.
> 
> With SPINAND_HAS_QE_BIT, the core sets the reserved bit when it picks
> a quad op. Drop the flag.
> 
> Link: https://datasheet.lcsc.com/datasheet/pdf/675207bf902e7778b52e6f0f18fb2d89.pdf?productCode=C719495
> Fixes: b239bcea9269 ("mtd: spinand: foresee: Add support for FS35ND01G-S1Y2")
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
>   drivers/mtd/nand/spi/foresee.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/mtd/nand/spi/foresee.c b/drivers/mtd/nand/spi/foresee.c
> index c12591395a300..b06e3b15fd198 100644
> --- a/drivers/mtd/nand/spi/foresee.c
> +++ b/drivers/mtd/nand/spi/foresee.c
> @@ -140,7 +140,7 @@ static const struct spinand_info foresee_spinand_table[] = {
>   		     SPINAND_INFO_OP_VARIANTS(&fs35nd01g_read_cache_variants,
>   					      &write_cache_variants,
>   					      &update_cache_variants),
> -		     SPINAND_HAS_QE_BIT, SPINAND_ECCINFO(NULL, NULL)),
> +		     0, SPINAND_ECCINFO(NULL, NULL)),
>   };
>   
>   static const struct spinand_manufacturer_ops foresee_spinand_manuf_ops = {
Hi Angelo,

Thanks for looking into this.

In section 2.1.3 of the datasheet in the link you provided, it is 
clearly written that "The FS35ND01G-S1Y2 supports Quad SPI operation ... 
Quad SPI instructions require the Quad Enable bit (QE) to be set.", but 
Figure 3-26b marks bit 0 of the configuration register
(B0h) as reserved, and no QE bit is defined elsewhere in the
datasheet.

I did test quad reads (6Bh and EBh) and quad program loads (32h and
34h) on the FS35ND01G-S1Y2 (ID CD EA 11) on a TCL T20 Pro, and all
of them worked correctly.

However, those tests were performed with SPINAND_HAS_QE_BIT set.
While I confirmed that bit 0 of B0h could be set and read back, I did
not verify whether setting it was actually correct for quad
operations.

Given the register definition and the description of WP-E in section
3.8.1, I agree that we should avoid writing to a reserved bit and
drop the flag.

Acked-by: Pengji Li <wjjsn@qq.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
