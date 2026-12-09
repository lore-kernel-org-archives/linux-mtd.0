Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5E0606A684
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 19:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IJ39iJ16;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZvMf/Ug
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zQuQbZIYVMJ1NrTbSHD7GV8SrRKKU0b02vEOSjQIkPk=; b=IJ39iJ16aMZmGYTR3SWM1AQFvC
	1b72YwfV2Mmw7HmdO0+rKkZXnXRrZpS9B9rtICZun7vAcAxk6CGnMiQLXPEFKuSO9Op6X4PrYnj+f
	rrhhu7gq45USApCSTgEkLr04Wlh80s+boDIJaTkZ3/aerEwtWNiIUhjwB5ul2i1/Uk3fItwIidtoA
	KjbgeL8CU0/JCGCvgDcb5Nt07QK23iNepK/ar+u0xjFn/PymZ7W+JFB1o2a4WynTma3P2imHDs1pk
	hOqQ5b9C9gskvhNaNe+0fncms6sYZVp3y4cGI2Mtg4zLp7eQhvGFvCAhDu6XanWt9dJUOwMoTHOGc
	8ekyq9bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNSD-0000000DASo-2CWp;
	Wed, 09 Dec 2026 19:35:53 +0000
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNSB-0000000DAQW-0KuF
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 19:35:52 +0000
Received: by mail-ot1-x32b.google.com with SMTP id 46e09a7af769-8643d995067so581038a34.2
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 11:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844950; x=1797449750; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CJqJvCnV75qjCDqEHFfGQoyIgjTb/qOHmUyefsDGpck=;
        b=qZvMf/UgTd/dE4/Iz1pzcJpe4bMtf8y/jzLzuIMO0f+KGXe89InbeF5+DdYUQIYXJp
         FIPucCWwwQIyCfJkP25xCiS4VvNlsxYY2ob02txhEtMf3saUVChVTpSpl2O7tLkdxOXC
         rA330P9c7b9vXgn/Ix6Bp5fJ4demtjrQMSFEJVKnALzTLrcIqrh2f/XSYovs3cnWNMLa
         FSMUcHLHZMsJxeWff52Vl+8VA5ddzTD7hHkTzvZM4PLCYg68xCxvuunjInlC7CjMuxpg
         PlWov9h0wPhGVF1lobJCLYhOC18bbVB/h2OIwqJeL0AAJxuLY8Z6PSDuKv0Z0byfDzZ/
         gVSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844950; x=1797449750;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CJqJvCnV75qjCDqEHFfGQoyIgjTb/qOHmUyefsDGpck=;
        b=MdOTjVQy5O/jVASh1EJmyE26NOSOb3s/7L9Fo26PsKLsMFMi+fSY5zUEHF7KGH+e4J
         9va/MoOkHGl6qC1WiWv6sUEYEVBdQ9jstZdqdhuxewihLPMah2/UoUB2M00caaSsO6VY
         iZA9ozAHRde6VYwqTKggrOijcEKN3tSwM5CiYNx4/7H4BIZRzkZwemNxIeUE5XPH83XE
         rn6LsJqITp5TrgK9HWQsNmOtpC+8mwGPqtQP5xLzzwdIMeIHHXw9GIg5AcIVb9D7BqUw
         mmAvT2JXhREwLrCxEvOWQItdG+ywQsoLV8MkCUUbmb8lYxywe30d/WxV56e/UsUVKY0p
         ZVow==
X-Gm-Message-State: APuU4Z+LkZKgQeXIj5ttAfffnmyiiCFfk5tzeGIt/EPEZYz8AmqVZ9cK
	E1cm4tLNAEvutyla0vVN5ak3hq3ATZQLUYatNAylNgyf/G5Gpffy31xk
X-Gm-Gg: AZFdTZem1XscCTkpKDR7BQZMKjKKtvPWblV6+OylOM/i69x4l5J1zMdLIiyNmAjbTaG
	zDZlQSnFNMRhY2uhmyvmhUqpsvbirvSrezQ52WagifeI5V8HzrFe5hAstc21DBkmrBzQbfUaPbJ
	bFLv9ytp/NWK9sV1ZkZT85s72SCeos1YvDQbOas+m3k/etxT7zwCZaQkH2AY58wRr8hbBuLzrvq
	5RMeEkkutzlBKd9TYbgkEDzvOprlmMGTWn1U711TPjS9CGVjTXfRqGZm8a5R0Ks18g6LhncElPk
	iFAirAq2UaLV0txApHgZk0D6lMjOFL6ido8SscMlThxzO1FEfSwSNwTcgILV3tUMhoOkdKR/CVV
	cQ3Jjy4kZ25iGtFpyMrY4xXDS4+dth0LYrAe2gcra19xFUBUBHpYf+b3m6C6mkKkH0CHVbRevNc
	9v1lsji0YNywIcLwRNDKXZSd1gajv+40aL5y+k3DNPiIykxvQcn4glQW/ZAytYgdlDi8ykhPdWE
	GYTXc5MIPCdNwC5VH0PryWSXe5jtd2M7kjGXk4ClGPbfQBABrjjDL2s0Y5eUtrccpKQQ6hoNKZg
	BimRdA07wWaG051UJ+7sguxam6K/F5eIdXRvbNc1L995XAU0tXNCsLzef0giDUZT3yCuSHySwS+
	QfdXF3IuR6ustDBBXI7yx2LOFDnQboZhunQ1l/l+jHhe/7llFx5DyItVVHfqyal2X36ommn/pV+
	KL6w6RgS7+IB6hUmSLW5jWILACHfpOpiE5OgrvcMIuqWIpLdMUE719Wg==
X-Received: by 2002:a05:6830:438a:b0:862:c685:84bf with SMTP id 46e09a7af769-8643c11a96cmr3043456a34.4.1796844949896;
        Wed, 09 Dec 2026 11:35:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm3178192a34.6.2026.12.09.11.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:35:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 12:35:40 -0700
Subject: [PATCH v6 4/5] mtdchar: bound OOB reads to the data in
 intermediate chunks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v6-4-1889f63bba04@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_113551_161669_35CDC13E 
X-CRM114-Status: GOOD (  11.87  )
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
