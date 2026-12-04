Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A60606A69B
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 23:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tdxUSf1p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rq6XbNUX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k7+dLMt1nabmQFVtktGbgskxhKcxbsnBNIAmcyKQtm0=; b=tdxUSf1pSUvOw6eyy+0XNoOx4D
	899Kn9FAHuv6efnR/IV4f2KpbxE9UDiuIqkdYSGenJIBs6C8hMBN10mI4CXSvvs8X2LCYMPI6gzy4
	OVxmgvjAsuwkpxlyg4uFHRCLoWxrnpJvvwveV5EhyKkMcxb+uKUi7VeTDRsAzGjIHZmfJQpHqkTLi
	oA2t6BBmzAc+HTID6z4HzJ2lfYBDNciusUxl6+DZGotssFpKCpQXgyeO+OK7ZEkxhUVkkQ+JFd6zK
	D0DF9WkJhiDk+yEz3coLyiQa9/RMj54gSdJnaoEEAojgAmx/25Uj6rnK55bAxZwwrbuas7VK3R6/i
	HWh1NCyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcIL-00000001ilJ-3PqP;
	Fri, 04 Dec 2026 23:02:25 +0000
Received: from mail-oo1-xc34.google.com ([2607:f8b0:4864:20::c34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcI4-00000001igr-2BRw
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 23:02:18 +0000
Received: by mail-oo1-xc34.google.com with SMTP id 006d021491bc7-702fd86d674so1093396eaf.2
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 15:02:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425327; x=1797030127; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RaXylWZbrycwKfPGoUxBWVdsDyK6S8TzuTewVZtXNuM=;
        b=Rq6XbNUXHJW05dWIEEBLRghYWnXKUl4hETn0vFtekhCWY1SFlEPba6Q5Cu4r1oI6B0
         hKU9LAREUhgZvNd6eroct6TnEQwSvLRK1PFYnqxR+pyDDYKcXeGB5kIyOcnmRA53JiQ8
         x9GxTWe7EZEXNy1Qlfm0VfPnR9IT2iANoR8SvblkNiAOsq22kZDvpdzBBRfLoDgABb3J
         oLR90WIvzkSPI/BULzW9wN2sT+hXIHFIaOpTqHN2Ix26Mft2UagiRAvRBgHE/EbC96B8
         lnbDT3DtjH73zrBs4NCxpBbuFFFe38bDAWEh9y/euYxCp5nLIrhZCJ09D2Fif8NUkk3z
         vtnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425327; x=1797030127;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RaXylWZbrycwKfPGoUxBWVdsDyK6S8TzuTewVZtXNuM=;
        b=tKzxKFPbVRg+JTwps2BAsJ9ebewQufMR1TnE7ithU8NpIwxTd961DgPWgYzZwk2NxV
         nRq2nOQUT/ryqPDFoozuSwP7RmWERns7oqsg7vt0ytA+Wev4ughLZTED6lUNGH52QutZ
         FedDW0tvSyicqonL6EcCwUuiuXD0YA/RUHGkhqjSOuXws9TtxWYXqTqhjho+89gE+WgA
         yOH8GppCuD50YDX9G4oXiCtGtVevBoU6rxJj645VIZ41Ja9Wd6snYRlTXv9mZv4K8vXz
         7v+01T2/CFidTDW50tIluB3+8e2W37oNHORrGMpUM1+vpoLD8s70GEOFA0FO4/3SZdbH
         PlOg==
X-Gm-Message-State: APuU4Z8nnQznKlJCgMjas1pMIhTgbn+lETLHAm9snor5tqqLa7ltTj3b
	gh+FBpXox0BNQIImDD4zdv7oz/zzKvE7QfDqKjN3Mr+h4KJVFHpG9uaU
X-Gm-Gg: AZFdTZcnqBLxtbNan6Rw0XAM7c5Pd6TP/cetehiVjfra5JJowfiyyWK5Yd2N6xoZqiV
	B4+kdt1hThR5vM3o+Xx2Yq5a6XxI628XBIY0t45IlO0P84Hmc5chwoBnw59p6Dmo993p8yWBrpj
	0TL66YPdRhbIKx+/4t3RoDU+FcYFl3Qrd4sISE6bCxq8wQe4x4kNY3KN4d7HmTvyJRWTh3oNXta
	/1dx50XPYGpN/6usN9K6RHrCQHiL36RVBtYpwYjottje9pRhKDZekhsGIDmmOb7dFNhIU2rKVVj
	6Dp7DSUZSV+OvnTW0Wr5OP4ECIaAN7k8F5EOKfCk1Tcf9YGB15rFn4rLU0xS/hTRuLXvRZbHk+F
	MLh98qn77zlKskv+qrgmX3owSOgWcS/cMM+XGXDm0kw7xjpYYSUmSVcQgGI/Ux4BrMLUNAbJN6x
	csT8Vaf66a33rfNxKOVrwuvezkKYiLywhvukAv+Vo7mD5JkvVFgiqOlGCLBeCRwdlMEkOYmwky/
	eaEqCBsB3L+j9u8sULoZwkiMvurwkYXcrKdIAw8ZLuQLq7osZEWE6mqzGUraOTzTjfBihkFVJyC
	MzhCQaMDpOTduw/8LS1nPC5D1S7grsXqudfHOG+DR3ye/qoml4QF7gNGxlGP/BGFh388Bx0IRBQ
	Im5l54XbU8e1AfjO92Xg73OReg5ZkytrSQJQcWX/3ckl1I3osRLssFQDR4LLlwGKYwtdiz5G00J
	oRSKqop8OdXdR14QAHPLVR7gAdR7c7hu0HcdYHzctzl5kJ4ImkWsfU3A==
X-Received: by 2002:a05:6820:162a:b0:6e7:9606:6c07 with SMTP id 006d021491bc7-71bf21bdd10mr3007075eaf.74.1796425327300;
        Fri, 04 Dec 2026 15:02:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3651726eaf.3.2026.12.04.15.02.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:02:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 16:01:58 -0700
Subject: [PATCH v3 1/4] mtdchar: calculate OOB capacity from the starting
 column
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-submit-mtdchar-page-chunking-v1-v3-1-2f36958a6e8d@gmail.com>
References: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
In-Reply-To: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_150208_575413_BDE9CEEA 
X-CRM114-Status: GOOD (  11.92  )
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

adjust_oob_length() needs the number of pages covered by an operation,
not their absolute indices. Calculate that count from the initial page
column and the data length instead of subtracting absolute page numbers.

Use a u64 product for the resulting OOB capacity before limiting the
requested OOB length. This keeps the calculation independent of the
absolute flash offset and avoids narrowing the capacity before the
comparison.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index cbc7114686b9..87ff071afc97 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -576,18 +576,17 @@ static int mtdchar_blkpg_ioctl(struct mtd_info *mtd,
 static void adjust_oob_length(struct mtd_info *mtd, uint64_t start,
 			      struct mtd_oob_ops *ops)
 {
-	uint32_t start_page, end_page;
+	u64 pages;
 	u32 oob_per_page;
 
 	if (ops->len == 0 || ops->ooblen == 0)
 		return;
 
-	start_page = mtd_div_by_ws(start, mtd);
-	end_page = mtd_div_by_ws(start + ops->len - 1, mtd);
+	pages = mtd_div_by_ws(mtd_mod_by_ws(start, mtd) + (u64)ops->len - 1,
+			      mtd) + 1;
 	oob_per_page = mtd_oobavail(mtd, ops);
 
-	ops->ooblen = min_t(size_t, ops->ooblen,
-			    (end_page - start_page + 1) * oob_per_page);
+	ops->ooblen = min_t(u64, ops->ooblen, pages * oob_per_page);
 }
 
 static noinline_for_stack int

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
