Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C9F606A31F
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 08:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=icxJKe7c;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ALHdtdtV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZVKt8s8qz+TG+8M/6GD8cmWm9Yc/y2CzqEqqO4/mVGM=; b=icxJKe7cHWj9gVwnGZwa6qvkK2
	2dUHJ1p18TaIVTN4HK5rfPg1g6uLHWcVkdAKecWskbY4U+Qmug7f3H1vev43liZVxGMei0NJGYFCF
	amg0zYcJYkGL6j6emMHo7WYtnOPjkU9/E4NfrjT8EP5mHyGIk6AvSp7ge9B2hLtlHoyyzupkvqKmU
	pCtEyZmuhjyH1o6y8QWdSPWIMvy+cyf2Kcl6WNH1Td9gw2OjCZrJIQroS2JHWXM1Ld6Vup3mTBdG9
	uuSOcSgxETacxVjV8BTzZ1The/B/R3tvDK4/y9S7spWE73/u1ZmnRLGUbGi6NTbaHsMCRg7oe4H3M
	HL3/XdUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa7yQ-00000003QId-0vrf;
	Sun, 06 Dec 2026 08:51:58 +0000
Received: from out162-62-57-252.mail.qq.com ([162.62.57.252])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa7yN-00000003QIK-0kNU
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 08:51:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796547111; bh=gKnF2j0IEqeJ5+ZATL7wuC8I08qQwsbyRbIKclr+rqc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ALHdtdtVbOYscggWcqIt+FJc0Rnl9zBlVoz4jDfT0PohzTZRGNdAj+hCb+/U6jNzp
	 jgqVVIQ147AIQDw8iFzzL7UjEx3gfa13eALybjs4cNIfTpcyj5X4Tscnkeqg3UewpP
	 RnkMVheLDL3TNarZYMRvwzCqy+acWUDOSIHOiR8E=
Received: from [192.168.4.118] ([180.173.165.54])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id CF03103F; Sun, 06 Dec 2026 16:51:48 +0800
X-QQ-mid: xmsmtpt1796547108tm5pgkr1s
Message-ID: <tencent_D536C04255D259D70B86D4FEE9E8579FB407@qq.com>
X-QQ-XMAILINFO: ODafEzNm5ExjLLzmdmgd7fACFS36m9ynyWHNsGyMS3O5eRUZnqk5atf7Cq/fba
	 DHpV5WOC/3BO1u5oq6wfrBZDC/Zy48fVeFtTuG66AbpE2+uIuJssfuIoDPeTU6THSbNAbWK92uqB
	 7EWv80DshYaxcUvYQ2qGdCDbpCIf4Y8NYG4rr7ITlMURqHPMTCR939Jc7i/LGYXGHhNF0Ul2SRJM
	 yfoMzQhovrc+L879ec4B+k+1+eD5Jd/7oDvLZWhNWdNce40YYise0PMWNRguUmCvGHhuuAkOodXs
	 b6g0iVxbsImIQNZcpZebVIs4Qqtw3IpiL7Qun6MWmjMp0mDD9PwNA7XT8iPFBEbLp+mGzonRIjZD
	 xGDKj6GjdPTqIdDKkBHEpmelr3CG+hUzhY2pV1SopxpY8vEt3mzI1wLJhMtMhzW+WjIaQDvlvnX1
	 KJTJCm3MDSO/RTXnZxG4NhOfGo3aYds9Tg7J9RO3Uq3s3nwtDyneYRyEbD91H3KSsDJsyH24jQhI
	 Hu2R97GOJK/T6Ocr4OH5gJl66GOTs37IJK1AupyK/Fg8+9KAv88izWfcpWINZDA8+EYoMOM4i/In
	 3wJNfHXcVDpa5gKzgESzltWuimSzy9TBJS3NA7qo18HAK+SoLDrJvHKZHxLXJQOt6d2lOJ/OqsHY
	 SC4KR7+nteDcjwVxLjLjKHESNud+9hXTMQHRIXZDuLbDC5m7PzvKPt4j1UFtOH7umGpKhDjzMoZl
	 mEMsgr5oX55H9KJk7WTFx4cKf3aO06qR06GocBrrzfw7Ll9apYcjSKaQrUOQlRCepGF8XY2CQWoA
	 zx7MlRhdcKwgyU4ERD8oFIj22JHqFfhh+mEUXQetWAtBSTy0bZGfkvID7f/vW8JMR8xasaBRYUAt
	 kkEFf4jzxBhGTGAYkMWwUiddRJlWpqrU6Ci8RWVpxMDi9ub9tXhUKrqy8Dartvua0jyEq6U0y2hF
	 sQRftptYeA1ORWL/DCVu9QpEM0YovJwxBZOw2bCEsMKdQ5aBtJQbnJa6Aq73CqdgaOlvHvFSHPx2
	 h1eXcr+rl2eqwBC6vhH+18LUrdPhlg+NOgxoyr6Igv78Tf29ZqUrpwFUnS7CDFes8gu73nLg==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-OQ-MSGID: <b04e751b-49a1-4cf8-9de5-3591aa399fbd@qq.com>
Date: Sun, 6 Dec 2026 16:51:48 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mtd: spinand: foresee: Add support for FS35ND01G-S1Y2
To: sashiko-reviews@lists.linux.dev, Miquel Raynal
 <miquel.raynal@bootlin.com>, linux-mtd@lists.infradead.org
Cc: Richard Weinberger <richard@nod.at>, Vignesh Raghavendra
 <vigneshr@ti.com>, Daniel Palmer <daniel@0x0f.com>
References: <tencent_1C2EB0529BA7F35EC3D29801F15479667909@qq.com>
 <sashiko-outbox-252051@kernel.org>
Content-Language: en-US
From: Pengji Li <wjjsn@qq.com>
In-Reply-To: <sashiko-outbox-252051@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_005155_800781_295E0308 
X-CRM114-Status: UNSURE (   7.54  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-0.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_MUA_MOZILLA,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/6/2026 10:13 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> [Severity: Medium]
> Should fs35nd01g_read_cache_variants include
> SPINAND_PAGE_READ_FROM_CACHE_FAST_1S_1S_1S_OP(0, 1, NULL, 0, 0) before
> SPINAND_PAGE_READ_FROM_CACHE_1S_1S_1S_OP?
> 
> Unlike read_cache_variants in this file and the other SPI-NAND drivers,
> omitting opcode 0x0b forces 1-bit SPI buses to select opcode 0x03 in
> spinand_select_op_variant().
> 
> On controllers such as spi-qpic-snand, qcom_spi_supports_op() accepts
> 0x03 during probe, but qcom_spi_read_page() -> qcom_spi_cmd_mapping()
> only maps 0x0b for 1-bit cache reads and fails page reads with
> -EOPNOTSUPP.
> 

Thanks,I will fix this in v2.

Regards,
Pengji Li



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
