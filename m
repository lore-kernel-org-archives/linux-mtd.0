Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A6A606A31F
	for <linux-mtd@archiver.kernel.org>; Mon, 28 Dec 2026 10:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=igY6cvT+;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=d-robotics.cc header.i=@d-robotics.cc header.a=rsa-sha256 header.s=d-robotics header.b=QZ3SiK3+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Date:References:CC:To:In-Reply-To:From:
	Message-ID:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fouoMO04HPPIrWAQ9ovKk6j6qmpu+Ia1A5E1s79Kjwo=; b=igY6cvT+beVJkbQlQCAsaaONU5
	3wmljVWSTFtqNboZ7/he+/uOZn70wxcJ+R7ksn6pK5P3Ry0a0vZfK33SAIo9N9tKRtsM4tO1KmPPJ
	4T2fwIKnoAC8jhY+I6lBpOzZMPA4FbSsHiE+WdvipBETLzN3pBuQbjmQj5l9hxfPGG3Vd79ggxRS8
	cIqZTN3iH74w3tVDOCDmwdNE3Lh0GVAFGS6YbXy8cBXKOPCttBCeUCMVghh3clfWdzmxmkcLF3g7z
	+zIEB9tocGmdV5e76pXHIiOI7fnrEZWMWXgMZT0UGAekreL71KWlNpFEhbTQ/3AHGa+o77K1gKo9H
	SBiRLdZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7eH-00000001tQq-1lOZ;
	Mon, 28 Dec 2026 10:08:13 +0000
Received: from spam01.horizon.auto ([42.62.85.75])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7eE-00000001tQR-21yA
	for linux-mtd@lists.infradead.org;
	Mon, 28 Dec 2026 10:08:12 +0000
Received: from spam01.horizon.auto ([10.9.15.111])
	by spam01.horizon.auto with ESMTPS id 6BSA7Yf1075722
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-SHA384 bits=256 verify=NO);
	Mon, 28 Dec 2026 18:07:34 +0800 (+08)
	(envelope-from tao.lan@d-robotics.cc)
Received: from localhost (10.9.0.252) by exchange002.hobot.cc (10.9.15.111)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_RSA_WITH_AES_128_CBC_SHA256) id 15.1.2308.27; Mon, 28 Dec 2026
 18:07:32 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH] mtd: spinand: Avoid encoding the plane select bit twice
Message-ID: <179845244632.3623109.5948255416208487766@d-robotics.cc>
From: Tao Lan <tao.lan@d-robotics.cc>
In-Reply-To: <202612070254.6B72saxv089903@spam01.horizon.auto>
To: <sashiko-reviews@lists.linux.dev>, <miquel.raynal@bootlin.com>,
        <linux-mtd@lists.infradead.org>
CC: <richard@nod.at>, <vigneshr@ti.com>, <broonie@kernel.org>,
        <vikrantyadav4802@gmail.com>
X-Original-From: Tao Lan <tao.lan@d-robotics.cc>
References: <20261204074839.3822300-1-tao.lan@d-robotics.cc> <202612070254.6B72saxv089903@spam01.horizon.auto>
Date: Mon, 28 Dec 2026 18:07:26 +0800
Received: from [127.0.0.1] ([183.238.180.139]) by smtp.feishu.cn with ESMTPS; Mon, 28 Dec 2026 18:07:26 +0800
X-Lms-Return-Path: <lba+26b3234df+db6171+bootlin.com+tao.lan@d-robotics.cc>
X-ClientProxiedBy: exchange004.hobot.cc (10.9.15.112) To exchange002.hobot.cc
 (10.9.15.111)
X-DKIM-Results: [10.9.15.111]; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL: spam01.horizon.auto 6BSA7Yf1075722
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-robotics.cc;
	s=d-robotics; t=1798452471;
	bh=3OsY+PGqaw1RzRTU1drBkf16X8buegVFjcpqADkNtCg=;
	h=Subject:From:In-Reply-To:To:CC:References:Date;
	b=QZ3SiK3+LjrNlsieDHBp023OgqNeQmI2KNSLtclYmwuW5y0MUnwYy+msGh1Ux5C1M
	 uvCtULqckKikogNTmibZ2dLOba9VWAPNY7LV+yphPVRq1CtrKFlUEgBI8hZMawQHUr
	 X4SOOHzVuDFHZoRLQnOyOS2fTdAhezZQccylAGQaL7NWu1nolTx3vjtlYrLCm57hPm
	 mptWr1qcNSQvqsGXL6w5plZnI5Gy4WJDEt6J2gCRA5a85Dv3GjPxBiw3PuoZJFaLY6
	 iO6qbZgqHm6La3jLL/Wjf8jVnPBD2CdcLH2PQyjlAIvKs0/1CjswBkOXJIHj93zy3d
	 H5UxAJOshUwTg==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_020810_827936_2AE45CD1 
X-CRM114-Status: UNSURE (   7.20  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MSGID_FROM_MTA_HEADER,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Miquel,

> Should SPINAND_HAS_READ_PLANE_SELECT_BIT and SPINAND_HAS_PROG_PLANE_SELECT_BIT
> also be removed from include/linux/mtd/spinand.h and
> drivers/mtd/nand/spi/macronix.c?

Thanks for the review. I checked the remaining references and agree
that this patch leaves both flags unused.

On the MX35UF4G24AD, programming odd eraseblocks appeared to succeed,
but they read back as erased. Removing the duplicate plane encoding
fixed this on our FPGA with the vendor kernel. I could only test the
program path on hardware, as this part does not set the read flag.

To keep the fix small for stable backports, I propose removing the
unused flags and their entries in the Macronix table in a separate
patch in v2.

Miquel, would you prefer that split or a single patch covering both
the fix and the cleanup?

Thanks,
Tao

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
