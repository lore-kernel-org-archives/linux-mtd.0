Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DBBC606A32E
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 08:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CCvvr6IX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSmF4Xyx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HopSXU5OliP6n9IwQEHblOLsrk/yQ31ctH3MkyxHRjc=; b=CCvvr6IXX5eDLk81HWkLit9MSS
	Ah5p25JboW6BTwkhEdxcXvRrzJBCA3QD1k8L7uUw3rgQPvq3pqoQaSSubhPDih68qI2SNSVsAo8ry
	ILmcbLdc8rdg0XAw5jylhpSzQbX2s1Jxt0/YHqO7do7QEZOM92Y0aS5W5pgWZFWh1wmS8KKugyvoB
	izU8pH+gNLwfdiopQNDtysG8muY9YSRDcLubBRj9fc9AWi8oCa2Y23UnDRT11zRZUYTeYnzp2mGZ6
	zp4b7txKJw4H8vNGheg8bJIV9OYsMW2kz02ZWA/H0AwKp1s3Mc5NPcCOwK8wDPXyUbA73PRJlY/1h
	X/tyyo7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Vy-00000006i0B-2q0v;
	Mon, 14 Dec 2026 08:34:34 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Vv-00000006hzB-22Rf
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 08:34:32 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-3869f03af6aso3568641eec.1
        for <linux-mtd@lists.infradead.org>; Mon, 14 Dec 2026 00:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237270; x=1797842070; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mp7KWF8PUgxUuI9ZN53XtzYSSOwNg3hCx6wtT4aWtw0=;
        b=oSmF4XyxKben+a/5N5JvgnDo5OKHQx8VSH2U+R/AlEhbun8E/kaqg1k1rRl48jT4cO
         D1U2Az4b1YW1yF6/auT5j+v6gLLisvnTa6OwZ2Wfn/DZSQr3gWv/JMMF9O+p+ptZi3lX
         mmHgIRpIEQHzOmvnTnJfXagvYOXViC5/vheH7JXqWvw308iCPL0rb8ooNKuMgwKtxevQ
         qooh+31kLsCidnOT9ZcbGpU2gKXWX9IiV2RtUSEbajjThp5WUVeAY7VR/o/FKRaOeyEJ
         2lNmapyRkXxu79/jnUlEVdQJGfVueHEqMuA7jBP3WcVQdTpy6flvYccIOrMuwwLH7ih4
         1oPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237270; x=1797842070;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mp7KWF8PUgxUuI9ZN53XtzYSSOwNg3hCx6wtT4aWtw0=;
        b=AXLiWtIbQj3MP9Ep77zGBaeUR/GQQevOL9hXa79nikx7+vgMdXSkR5IEljZiz+ujEZ
         uJXKjkGYhUADplULgNJgjjf8BTUUNrYnChq+6ByDh6WG32jh+ZL3m5Qv8UmFUju+/s7P
         mhvsHrROjMYFDGMLT78brP/Lz16QYXIbbr2DJWDwM6/zfFi49IskoBa0+onel3oY43rW
         ymGGNUU5CFqO2INrKVG2ReIr8K0hjzTwAenEH/cR+B9OZKV7yvkRvin09kppOWmW2iOe
         fl2RQvRwCl5luvdFiMlZENmXtuFCfbrWVVA898cr5n0Ykx+6oc0yDPS1fe5zplrK9q8g
         HDhw==
X-Forwarded-Encrypted: i=1; AL+hErE5riQ1DUqqpbAV1mpWbngUZKh1+3WnwkNUiGhxTy0AslLA29eCgiHL30wGIbnGTmbY43KnfcxDZag=@lists.infradead.org
X-Gm-Message-State: APuU4Z/vx1GUKbcT1hIr6nssGyv8N6MUc/YPHNexjjAPeuupoa7x9a/q
	MTa4mQX/eP37iYIHOB/6CKbAVQi4j8KaNM1L6q2n68kQpT7py5Rfd7PT
X-Gm-Gg: AZFdTZe6wTDqG77CHiNm3Ow0ayEU8wCG+xw+dRN8J5B0D+95tlEHbx36Oxzu6ThiVM3
	K6mueDJ5c8V/jquBuVnijxYcvcEWZfCRlKT6XrArJ1SIUboPST9D0CQWd03jVX4yUhXYxZuxk0i
	zuwVnVzvjhXhTGCVmm936t5RRVbXMIS108XrZxTJSb7XHc1F3//fJT7L7zD7yYDLxCXPzW0RFDe
	480VjJknjn9ODQku1T0raVqpzYAA211DmkN4Es+/ULkby/sKPhR2WToheMhUCHAwDy8HrJCyQYw
	WwYkjLbZwzh03hq5TkYuKysEi51U2oSsPTQ4wjuJDRGkoTqDPp6Z6OnYPbsFrLzirfPuRooSl8a
	xswQpzTa3Ymz3eiTNDE/kJo0Y+LpL8GPeqo7LNcwUkeH/5dSlnJB0+vqeu7cx3DExh0pEKLhUpC
	LqDxbNyKuKrfWOOmoUZwa2jyLEbTAokroO2uSW2afPKPF4yiCwp5ezM9JG7BplPTvKSSkbymjUs
	9iyU4Xw3bB+XIe9LLqgq6Ix2t6K5FWj6Pn8hV7/KQGycgNLnMZfIbizgDtU0g5P6z/a9xgJQh/l
	JhNVWPDsCV3amOmWxfZcta3gtQ==
X-Received: by 2002:a05:7301:fc0c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389f4879bfdmr5799896eec.6.1797237270204;
        Mon, 14 Dec 2026 00:34:30 -0800 (PST)
Received: from dell.vpn.host.chaitin.net ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm23861925eec.8.2026.12.14.00.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:34:29 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Richard Weinberger <richard@nod.at>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mtd: nand: ecc-bch: Clear ctx.priv when freeing engine configuration
Date: Mon, 14 Dec 2026 16:34:24 +0800
Message-ID: <20261214083424.3846701-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_003431_528478_93D68FEC 
X-CRM114-Status: UNSURE (   8.77  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nand_ecc_sw_bch_init_ctx() assigns engine_conf to nand->ecc.ctx.priv and
frees engine_conf along with its internal buffers on subsequent failures
(such as nand_ecc_sw_bch_init() failure or OOB ECC layout mismatch),
leaving nand->ecc.ctx.priv pointing to freed memory.

Callers such as raw NAND drivers that invoke nand_ecc_sw_bch_cleanup_ctx()
on their error path then see a non-NULL nand->ecc.ctx.priv and trigger a
use-after-free and double-free across engine_conf, bch, req_ctx, and the
scratch buffers:

  BUG: KASAN: slab-use-after-free in nand_ecc_sw_bch_cleanup_ctx
  Read of size 8
  Call Trace:
   nand_ecc_sw_bch_cleanup_ctx

Set nand->ecc.ctx.priv to NULL before freeing engine_conf in both
nand_ecc_sw_bch_init_ctx() and nand_ecc_sw_bch_cleanup_ctx().

Fixes: 9994bb3f36e3 ("mtd: nand: ecc-bch: Create the software BCH engine")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/mtd/nand/ecc-sw-bch.o` (0 warnings).
  Reproduced the KASAN slab-use-after-free and double-free in QEMU by calling
  nand_ecc_sw_bch_cleanup_ctx() after nand_ecc_sw_bch_init_ctx() failed on an
  OOB layout mismatch, and verified 10/10 iterations pass cleanly with this fix.
 drivers/mtd/nand/ecc-sw-bch.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mtd/nand/ecc-sw-bch.c b/drivers/mtd/nand/ecc-sw-bch.c
index 9d382d11e97..5d1ea985144 100644
--- a/drivers/mtd/nand/ecc-sw-bch.c
+++ b/drivers/mtd/nand/ecc-sw-bch.c
@@ -267,6 +267,7 @@ int nand_ecc_sw_bch_init_ctx(struct nand_device *nand)
 	kfree(engine_conf->calc_buf);
 	kfree(engine_conf->code_buf);
 free_engine_conf:
+	nand->ecc.ctx.priv = NULL;
 	kfree(engine_conf);
 
 	return ret;
@@ -282,6 +283,7 @@ void nand_ecc_sw_bch_cleanup_ctx(struct nand_device *nand)
 		nand_ecc_cleanup_req_tweaking(&engine_conf->req_ctx);
 		kfree(engine_conf->calc_buf);
 		kfree(engine_conf->code_buf);
+		nand->ecc.ctx.priv = NULL;
 		kfree(engine_conf);
 	}
 }
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
