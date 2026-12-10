Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7652D606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 00:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cqwS6+XZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emvrO30c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zQuQbZIYVMJ1NrTbSHD7GV8SrRKKU0b02vEOSjQIkPk=; b=cqwS6+XZVAcddGAcfp7kFpmFq+
	0VVK8rVcdIsRst30QzWSEVQvxywoF/KAUHX5saktV/sw2IziiyBUH0DKAXHiYTGiMZyNjJowfQoaX
	PIgv8Jr3Ucl7IfEVYD5BGv8BRvdsKlJKVoX0B0nVEyZemQx6eLhuQw5n1tI1diQCF76OfrJ3rZ0d4
	tw0SyHXfAdzSANhM1wEnH+gmP4N6xr4GDMfBpqxRUFlSpzNNK6V/Tremb8zc2pesDvx/0uvFttvK4
	0hTp9MK4/AYaJJFCyj0mDKulPuurn0HzuPUrOEW6HiJAiu1TBjqs9c0W/4w9dKN7YcaUDXSVu/G/k
	+c400dOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS2D-0000000DXMK-2xNz;
	Thu, 10 Dec 2026 00:29:21 +0000
Received: from mail-oa1-x29.google.com ([2001:4860:4864:20::29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS2A-0000000DXJu-0YaK
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 00:29:19 +0000
Received: by mail-oa1-x29.google.com with SMTP id 586e51a60fabf-48eee44b908so899327fac.1
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 16:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862556; x=1797467356; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CJqJvCnV75qjCDqEHFfGQoyIgjTb/qOHmUyefsDGpck=;
        b=emvrO30cheyoT6QNk3hhBZrOdhldUdjmQKwDyYEf4eI0Ay1kYFkVSAu6YyYtVBZWH/
         KUZFuL7+fJ0lPoajRtQynFTu0Kiq2+vaCjDiTH2eHjtFwY2KBGSjMi3jimGRqSOR+1I/
         6JDLOz5FVIWBun6YAfHBn15FEQZyMnOqf4TCzqxaJuRQ1tZNB6d1ifU0bc096i6TXnWy
         wAt5CKdjrGu7bGpSpfTPf8ACLBMMh/5LosbHLmxoOxUATyjwS12uO10JloOaVbyie1fv
         ZTSp3kMHFaBrs2vfQ+cJqYoNXVWORdfHqwWCsPkzmk+Ol1+rfhedDb57HRhiGTzSj982
         cFYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862556; x=1797467356;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CJqJvCnV75qjCDqEHFfGQoyIgjTb/qOHmUyefsDGpck=;
        b=x7VgC1uZHLjKv4YwFg2vDf6Fjr42nEL/nuz9I+ikqCW25/VR3ELjPyFcQjgccWd2fF
         giXB+Zz9l+pZDVyQHWpM3blNs1CSApMPfX1fDGt90OIncNQf58lUgBJ55VvPn3pWho33
         2vBijco3L/9A9YmTzktSipHJ4Kskv/q7zLcQtttONUd0o8OMHYq2/J8ntYabWMPooL8Z
         KFTTDH5jZn1L2oiVJ44rpbuPXohvyaAApkXhTvYpFMCDoiA8fVOku5ChMXfRx/k6FP1O
         WIM/wSEIIP+uFy26n533fgsmAtVs8Xhk6K0VpgS5pKyla9l2LfpB6s7E4WIuBE2rlfAB
         HhiA==
X-Gm-Message-State: APuU4Z+0hShddx9SyT2wmpixQVshTTAZqhniJosmtztzcnXr1qhDsKh2
	rDtsRch4CY1H85Q6UUYn5+7TMOxcf/Q85FG70vWmSYxUbaBjCnKoNLeS
X-Gm-Gg: AZFdTZflOQpsVHnlTxxHX+wE7L0eGu3sT72qfQcy/iMvDeyjz98uYniwqHEUG+nh1jM
	lwbf2UU5sMN0uy8f623X/glPQmn737JaDTjmXfl1DN4bKfHAMxKsmcjMMvtMF2bJysRNyMCsTcN
	kMDii5TLvHY8FZn3LmyuhS39W7P62ozb3WtyFKeUE76ot8nakwTghSqEHo0J8NZbyS/ptjEb+mm
	mbTRErOarJAiPStzq34Oj838YQUI42dNrodou0eK3pQmedYkJsb88E18gXPA/VqM1ToBg8AiRAv
	7laWrgh1q45axA4aZgsgcpBkVzSCgV2R0tanCfi8zx8aFKqUksL/e6sTvlKyTEC5R7dxUMY0Fcs
	dGZqQlWSdjvGJw4IDPRUtM7tQpzp2DZa/BskK5vHvWk+oYJmLpsR8TIlvWMx9TOm9MnQqIZk8V3
	5PA1n8ePuzATlqSwatfh1LUKL/+tiLbKZz2wH2s1EoLsdo4Uwz4j6vdrpBo5n7SrK56pE75vRUZ
	PUBJZzDOoQ4Nde9q4dchJhj6oMcKN3CejfONcO4jWccQcuU881K8NSGKna71g0UlXZLDfqMjAAW
	RUtlNbcvyq6O31Zs4jzd97e75/4vS/mr/OyiHzajnKrI7MQDzOQysRYQbW+fZV7LwmNp3/iyZq6
	DeV6F4DAjaiuDjyRILYnM6J6wE1Vh8MDe38ohgH1tBd5htOeLU8fctjbkH1bhfAEaOikbnkmmMl
	G/L2oSrvthKxQ0XeYbchcHsyX2Q1bL7v3u5PP0w+/wDRYCP8ERxIfhjjQ=
X-Received: by 2002:a05:6870:2110:b0:494:b8f4:9a22 with SMTP id 586e51a60fabf-4f5118408b3mr3392436fac.28.1796862555697;
        Wed, 09 Dec 2026 16:29:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f7fb6959a5sm572096fac.1.2026.12.09.16.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:29:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 17:29:07 -0700
Subject: [PATCH v7 4/5] mtdchar: bound OOB reads to the data in
 intermediate chunks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v7-4-8ea7696705cc@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_162918_205780_E942407D 
X-CRM114-Status: GOOD (  11.59  )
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
index 7e1ea2f7584e..c4d4d19adaac 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -790,6 +790,9 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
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
