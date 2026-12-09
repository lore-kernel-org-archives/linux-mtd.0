Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5A5606A684
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 07:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DW4ZW/zT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VecdttPH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CmDJkSesHhPgW/bKqErmcM6h32FXR4B6VzM3KyBSaRo=; b=DW4ZW/zTDsE5p72vYz/qG1VouC
	wBCaVLR43yDxBrwFRug8mX8xZM1cdocFBO4UbsO41rXOcgj1c4ClFqPgRGQLXVXcUOVV13jEhbSLB
	UWQ1ky9fQ9Uc01VIXIKT5XcRxjA2NKaU1K8ZZlykPx1W2iptksmD78CTq6miQMc8qsbgoVTwpgHnS
	1ddj4gHU4KH/9gmYG4x49CkjeI7kM2gTEF7tN6WOiva21HOhy613KBEUMqOOUit5g9ErZcGSOuR6D
	wqI2dMB7klaxscqIwstzfd0prr1yxTMciFeOQFGm+PQ60l4ycvXshkLF+oDlUcFAn7lOLb+KGAwR7
	gZa5MHcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBmq-0000000B1yq-1N33;
	Wed, 09 Dec 2026 07:08:24 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBmg-0000000B1wh-0fva
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 07:08:20 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-845788309b4so290745a34.1
        for <linux-mtd@lists.infradead.org>; Tue, 08 Dec 2026 23:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800093; x=1797404893; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KDLZTrbx9guE3KoOGP40kj1AtnwjBZIR3jrW88VyD3k=;
        b=VecdttPH5qC5mKvw1VD1ZIXI8lZ0pCOB6jLu5wEw9m2cBlMstP3NFY6i5RcGvNTTjf
         CBNcAxwYOi2AhOYvE2h4nbyTKirBRR6oZY3sDxHDiSbRxVnvKxvRhmWp+jRfRLm5oaxN
         xsgqt+9uhLiTmBmeEUqN437fN5aq9XutBF49Y+nmgqomn23k+2sYe25LNWnNeCNYCjs4
         O2yDHC1q+Cs3d99sh17IjP4Cf70yE3KFAMsQw/fQzE1K7kknI7K/pQw4NF/Ar+3BQIwg
         aswP69oolTi08x0MSif3ARCo4SAxRq7gzYvaMc9CwMmOeCtpBt3B7A4zkxpfgbowSiUF
         /5jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800093; x=1797404893;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KDLZTrbx9guE3KoOGP40kj1AtnwjBZIR3jrW88VyD3k=;
        b=pokVtVB1Ciz+EvfySPtSlnhcUJ4F6ZF8aaCIkhwlB5cQoter3K1Ogb4lp7uwQ4YkAP
         gcaqk+Q39CeR9qzbwAJzp587ahXPN1wTBwfYrATGJq2TEA6/oP++5JyuU/cXeIpUGQfY
         n+8m7eNt9BMh1zXQhyIH+CnlTC48bhqAeyCf/CAGhFMKVIlV5hQgL1B+7ovV/Wgrkyg3
         nIlhJZNlUH2t6jQX9qrcauSY1xAlHW+VvyxPAb5gCluLJT8lHsoJu5TxxlCbqPvitt/3
         +lAdhI6TZRxaGA3Hh/NuXJfxYZJduRRCT1RNSfo03YZdL59aieyVXC5kE7pbo+/x91xV
         LKRA==
X-Gm-Message-State: APuU4Z8uOrt4SKR49glZzK5PViJ0NeQCJq1tT2TXtdweADqTPsxpna9S
	l58to7pzw10rwkZ+8G5JqDTWI8SzGkcY6lZdJj1msBmY0XIYgYnUqYF1yTFamTBH
X-Gm-Gg: AZFdTZePu5Nif5PptrZ0hRLycj0rh6GLCKtml4BhMZtDrU/8s9SPPYDdTGa7CEyKIs7
	Pj+pKy6Ii97JRtAZmEK1vCrKoZ6mGgEx+dKUOu6ZkHbiL5RbHj3nXSztLPtPopgc4O4E5McWdjM
	j20AcuppnzowlHwyBqsMzTY2bsbmKJnDbN/+ePbArsLSEIJRV4J8m2LAeZNm9CxcsOeeQYjhVUD
	MKPG4DQzxpPUSUAv9RFg1EZ/9j/V2WsWGIMh39X8BeeU1h3iJdiU0FsFSWj2Lg0o24dR+Gq5nNy
	S7/QChzjisyh/QtUeslRJSnY35afUp5exPoBUZrD0WUor5DzRp2MgMxiBerK2AKda1mowY5Y0Ba
	jDm6gS8vKHuY9hse0ikcHjGGsE/4CbkMkyKFcpONcJU8CefinDhkEtzubrPv41KKXmXciMkITdU
	q631tCgyd084vvbvzLSHMOhizDBaubQf9AOdKryUIbwocqwHqZcv8Yv+171P/kENLGaygQ7xF1e
	hsI3S41k7gmBpRsAABm6wpDDw3KzLRkTeW3mt9umvSF11t0mIpjf4Bp+ppKBLUfTEmXUHWCDiAj
	VE1jPRb/bLuqY3nr+Ujb71TUjpyiIusUp3ouC1uxOzeD06ns4cLhQLiRzDwJmIywSRpSkV2mYY9
	BaQiAlrTkWofwgNxWA5TyyjW5ya25qVRynS1E6mkrT5OliLGq5SxWG80S3qignK03aSzWKqIitx
	i8TWmuQ4IA1UZ7fO2OX95IwTpwkYH1+bsdmCXGpjw2Ky4ZJEKhwcORHW/mA0eMInGZxZnyJbweN
	Xis
X-Received: by 2002:a05:6830:3102:b0:862:c089:d895 with SMTP id 46e09a7af769-8643bf1ce5amr1371145a34.0.1796800092932;
        Tue, 08 Dec 2026 23:08:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9987f6sm1565149a34.25.2026.12.08.23.08.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:08:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 00:08:03 -0700
Subject: [PATCH v5 1/2] mtdchar: bound OOB reads to the data in
 intermediate chunks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v5-1-bc0f54822071@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_230814_209427_290F2530 
X-CRM114-Status: GOOD (  11.32  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A MEMREAD on SPI-NAND can return the spare areas of some pages twice and
never return those of later pages, while reporting both lengths in full.

MEMREAD limits the data and the spare bytes of each chunk separately,
each to erasesize bytes. spinand_mtd_regular_page_read() walks the pages
with nanddev_io_for_each_page(), which stops only when both the data and
the spare bytes are done, so a chunk whose spare bytes cover more pages
than its data also reads spare areas past its last data page. The next
chunk starts after the data bytes alone and reads those spare areas
again. mtd_io_emulated_slc() iterates the same way for SLC-mode
partitions of MLC NAND.

For example, on a W25N01GV (2048-byte pages, 64 spare bytes, 64 pages
per block), an 8 MiB MEMREAD in MTD_OPS_PLACE_OOB mode with all 256 KiB
of its spare bytes reads the spare areas of pages 0-2047 in its first
call and those of pages 64-2111 in its second. Userspace gets the spare
areas of pages 64-2047 twice and never gets those of pages 2112-4095.
Other raw NAND reads are not affected, because nand_do_read_ops() stops
at the last data page.

Limit the spare bytes of each intermediate chunk to its data pages, as
adjust_oob_length() already does for MEMWRITE. Leave the final chunk
unchanged so that SPI-NAND still returns spare areas past the data when
no data chunk follows.

Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index cbc7114686b9..ad8d5cdb79e7 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -770,6 +770,9 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		if (ops.len == mtd->erasesize)
 			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
 
+		if (ops.len < req.len)
+			adjust_oob_length(mtd, req.start, &ops);
+
 		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
 
 		req.ecc_stats.uncorrectable_errors +=

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
