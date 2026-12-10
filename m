Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAF5606A688
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 00:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AtSdZdZe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXf67zAk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NbppXYa39Gbxo6Y7J4XW0aB02OfZKtz4yV592/PDQh4=; b=AtSdZdZec4PD4dIE4HlxO4FLZB
	a95826Bb5kFOZiwi3HOA013Vxx5+JzBoTp4moA2JECghwE/RudFvzKJWqZ13AIBasWhB8JbInyVlT
	Xzb34/XQnb2b3JT3vF3FbJxmRk2KdcGn4i9kJGbI2PTh6Sa3/TA+Y8Gy6sZ+81C+EtrmGHFwpWrUl
	tRchZHhLDJWR56uIagGUN+uhFuqgKK85+QsqEtlwyEpyvgLoFb1BFA4Q1i+Z4kWNPZ9ceOL/y2biT
	WUssRVz28ReBq+imd67RhAcwJyiVuAymcNO3WizlCwRIQoPk/CXJCsPf3Pi620+d+DENVOcKYxWnA
	G8iyFjrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS29-0000000DXK7-0rlN;
	Thu, 10 Dec 2026 00:29:17 +0000
Received: from mail-oa1-x32.google.com ([2001:4860:4864:20::32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS26-0000000DXIi-1XUc
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 00:29:15 +0000
Received: by mail-oa1-x32.google.com with SMTP id 586e51a60fabf-48eee44b908so899301fac.1
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 16:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862552; x=1797467352; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXf7hTGbiPlUHe5KjvVuvvkPzjbvOiDFYsUrpGz5mV4=;
        b=TXf67zAkoUgFVgNvKO8ZfkxVOrCFBKFJ8CQM/4dd8WNLkJNKi7oDCd6CNOMx40QHuQ
         A5KIk9sW/n68iGZtd9vB7GqdMw0l0nhz1+064wsk9vKo2cM+uZrVanqJM9BiP2YSeUS5
         kAr/xIPfzZUm+7kuJa2GoDnT86MAfK+5WBkfKswCmz7hMiYGG7/DOGVt9e+JrvNMOoCO
         Gquz4tOYgx5MrU9kp7vOx16ppbz7PH/RSmsPm6CoJkKo3E0EQ8l5lURWEEYhcjudjtm6
         FoaxURN50XXGPgZBCAFNi9SI8TXYlEWHZosOBerukejvKoQnDXla9mFxSQK+T/+XnvvH
         yZzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862552; x=1797467352;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXf7hTGbiPlUHe5KjvVuvvkPzjbvOiDFYsUrpGz5mV4=;
        b=PZe3+Qp5xnz7Pei2E0WIgGWBHw/NyQ4verWER/sOqGND2gr09wHj2rfzqBXlGfdq8T
         dZ3ZHRmrNp3NbHMfa8rM0X92+Bhd1lw6pTe+NaPBZi9FKVJc+og0m8atL/HhQ37BtPFQ
         qAM5QZXRQv9vDBu6EfRlLcvbjlqJBh0C+BccIM7BaeefFpegHkTXzEf6IW+HQ8wX2WIU
         JD3oT+iTqDNVvm6nsqagwK7ZU5mzCR5aAghdbNIR+b97K2+fg7d8bSHsVdNJ7hkb6XhP
         wNB8COIxCMX0/p54K/A/SQQL89jlvZLAQs7/mq8+YTIMKv048Ms8BcDzIzO5jRSGsV7t
         +hrw==
X-Gm-Message-State: APuU4Z+LW9BQ0xer7xgte469dRVifvxiU0VXNQp0ONxcJJCptbV6cGOm
	sYmOzX9jOngnuEntlt5uCYX/B/cZdgp4FqFHUp7emP8fmbEry4W7ZgWP
X-Gm-Gg: AZFdTZdyHL+IlIxLDSW8LHZMQEnGQgG6kq3eM/qNwcpobCPfut7LlOUxXIGaZFnAvdK
	Kqp9l6ERF8UN50tvVSmtWe5bkNRyDv8j/2FFUL/caoAWzzS7Emgn9BhVz5LJcE8ZDbOv4xCiFII
	FnOUaPiKZYse44z+Bg46ivsWILKsz7MQm+rBucX0jDxw0mscNJpJHlJxI8WmTZnM/+x5XErOFna
	TA1Aa7OBJcec3QNCMyc3BeWlseLTwS7KCX31MlxpwIUMZP81yhS2cAz7mprcQY+Coi0/tddDAjt
	5f0vpE055wKWCbXw5ON2iSllgI0Q+NQaWfcNjh/Q/QbfyUwR/B4RcGvJBQj8Ev4KB1hspHblMPW
	RcwgSCr6RpzbENmbtXt5k2Sq0UNc9q6PP0ZGZgQzJw6ZcVK/oIk9gdFuUTpltwT0j70M7wMi7hL
	pl0uyBvA2qocfwMJ93ZkBaJCPS/9zndvZw+du9/UbOfhBsGKUVrSEZd72VaMIYZJrSPg6nCe9fd
	svPXgkqQUAn8WLUIcRSLmfNRKtv1Smyx56B2sj6iWG8cJmdLi1S9vvwjaihn5QF/gWfVMK8Znul
	Ju75ffq7Axi2QkrV6Z8Pa2uAjHpDXSq82+yHH1gHqn0qxHgCBWPwWuh/V9vyo921SjjuHOgKonb
	p7bmTq8sstfE+zmmpGbBtbsVEDyGvcUqHCOuYYJ+Ie+Pl3dU7vxuCLM0Uw9Q9TqvLS/Oz2SowNc
	LG2/Oc7uXTauebTAs12HrwjBI1TlWv2FeqQXqqRZVb6ur77O7AB9ikK7s=
X-Received: by 2002:a05:6870:812a:b0:46a:dfdc:c77a with SMTP id 586e51a60fabf-4f510c6cf4emr3679795fac.10.1796862552459;
        Wed, 09 Dec 2026 16:29:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f7fb6959a5sm572096fac.1.2026.12.09.16.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:29:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 17:29:04 -0700
Subject: [PATCH v7 1/5] mtd: concat: pass each member only the spare bytes
 of its own pages
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v7-1-8ea7696705cc@gmail.com>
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
X-CRM114-CacheID: sfid-20261209_162914_446493_B69C037B 
X-CRM114-Status: GOOD (  22.90  )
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

A read or write whose spare bytes continue into the next member of a
concatenated device fails with -EINVAL, even though the request fits
the concatenated device. concat_read_oob() and concat_write_oob() pass
all remaining spare bytes to the member holding the start of the
request, and mtd_check_oob_ops() rejects them because they do not fit
in that member's own spare areas. For example, with two NAND partitions
joined by part-concat-next, an OOB-only MEMREAD of 64 spare areas that
starts 32 pages before the end of the first partition fails.

When the request continues on the next member, because its data does
or because it has no data, limit the member to the spare areas of its
pages from the current offset, so that the remaining bytes continue on
the next member. The member where the data ends still receives all
remaining spare bytes and handles them as it would on its own, because
members do not agree on spare bytes past the data: raw NAND transfers
only the spare areas of the data pages, while SPI-NAND continues on the
following pages. As before, it rejects spare bytes that run past its
last page, and so does a member with no spare area left.

Once spare bytes reach a third member, concat_read_oob() would advance
its buffer by the running total rather than by the previous member's
count, and write that member's spare bytes past the end of the caller's
buffer. Advance it by that count, as concat_write_oob() already does.

Fixes: 8593fbc68b0d ("[MTD] Rework the out of band handling completely")
Fixes: 7014568bad55 ("[MTD] [NAND] remove len/ooblen confusion.")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdconcat.c | 35 ++++++++++++++++++++++++++++-------
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/drivers/mtd/mtdconcat.c b/drivers/mtd/mtdconcat.c
index 354cc71cd722..d409b3580a48 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -244,6 +244,31 @@ concat_writev(struct mtd_info *mtd, const struct kvec *vecs,
 	return err;
 }
 
+/*
+ * Limit @devops to the part of the request that @subdev holds from @from.
+ * Spare bytes continue on the next member only with the data, or when
+ * there is no data.
+ */
+static void concat_limit_ops(struct mtd_info *subdev, loff_t from,
+			     struct mtd_oob_ops *devops)
+{
+	u32 pages;
+	u64 avail;
+
+	/* The data ends here: the member handles all remaining spare bytes */
+	if (devops->datbuf && from + devops->len <= subdev->size)
+		return;
+
+	devops->len = min_t(u64, devops->len, subdev->size - from);
+
+	pages = mtd_div_by_ws(subdev->size, subdev) -
+		mtd_div_by_ws(from, subdev);
+	avail = mul_u32_u32(pages, mtd_oobavail(subdev, devops));
+	/* A member with no spare area left rejects the request itself */
+	if (avail)
+		devops->ooblen = min_t(u64, devops->ooblen, avail);
+}
+
 static int
 concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 {
@@ -261,9 +286,7 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 			continue;
 		}
 
-		/* partial read ? */
-		if (from + devops.len > subdev->size)
-			devops.len = subdev->size - from;
+		concat_limit_ops(subdev, from, &devops);
 
 		err = mtd_read_oob(subdev, from, &devops);
 		ops->retlen += devops.retlen;
@@ -293,7 +316,7 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 			devops.ooblen = ops->ooblen - ops->oobretlen;
 			if (!devops.ooblen)
 				return ret;
-			devops.oobbuf += ops->oobretlen;
+			devops.oobbuf += devops.oobretlen;
 		}
 
 		from = 0;
@@ -321,9 +344,7 @@ concat_write_oob(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *ops)
 			continue;
 		}
 
-		/* partial write ? */
-		if (to + devops.len > subdev->size)
-			devops.len = subdev->size - to;
+		concat_limit_ops(subdev, to, &devops);
 
 		err = mtd_write_oob(subdev, to, &devops);
 		ops->retlen += devops.retlen;

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
