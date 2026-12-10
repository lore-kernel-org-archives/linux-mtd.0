Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810EA606A687
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 00:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wlcyiBoI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f6O91K7G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Zm61NdM85/vUgMgjc75JujIf9I2RJ4uoYF+nN73GZ2Q=; b=wlcyiBoI2Hy7Xf2yRmmyGMmhNa
	3yZgI/kHBD6yI7tmwP/JifRxFgfOgIKcvHw/ruwP7AJyd0xGXh2P9Sk1h/bWInij5BBEX14dJL2fN
	yXuY1NKNwIn5owzG6sLfBdYYtwdlAQWjDQC0erz3kkRvafXveyAaX1FvJ2dEaDuJ6Ykw4smgrOsW1
	xzws1M6DyYDuiX+SjsSxbx4tUMD+YmlOawbL5ZyLeLCKLGLAHpFRJFYzW5IM/rsqEw51FRdYDlIll
	32nZyPhDkWrLd8F97F2Zu7m/wT/VP+OersUU7XE430XBgCY2oyTKoI06rNppqPd68lMdq5LKS8h17
	A4sqRq3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS2B-0000000DXLh-26Ut;
	Thu, 10 Dec 2026 00:29:19 +0000
Received: from mail-oo1-xc32.google.com ([2607:f8b0:4864:20::c32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS27-0000000DXJP-2ywo
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 00:29:17 +0000
Received: by mail-oo1-xc32.google.com with SMTP id 006d021491bc7-71b30ed75a1so857326eaf.0
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 16:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862554; x=1797467354; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UBfGFAV1Wjx37+Hz8VDrXwyMQlnmt71FWc5MPy1dOzo=;
        b=f6O91K7GVyoDCml5gXP9/Kw5/qRLFUalsGR6boNDCIjTmJ32lEtO91wPeTHsb6qMAg
         vRmxZXTuYyD1nSeeGXdzxz6v0mYcV3+8j7R6SqIMYmHvluyRCqeHBps1Pm+1d2xMuEzT
         n7bRpQHT0lRbLtElsi1mqM1wJN1MwFmKrif5/7wtGKHKLcvqoiPkzSGdozAgY3jETX51
         EMcNazOXumMZK1QgSB/SbgmgxBVT0azkNVgO/apSb48EiqPEiiVe8s3ppxtEMvUMv2lv
         3QOVt3yXU73uGOH4oheHCCO5zy1fW3f1iq9R1IQNlcVXmD+t7MznbUF/LMnP2l33uDHX
         pkpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862554; x=1797467354;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UBfGFAV1Wjx37+Hz8VDrXwyMQlnmt71FWc5MPy1dOzo=;
        b=Tj2KCIo/7Ixd0RpEdlJZxavvihVQhDsww71If3uPiSfr9NGzwRZEU9C94sgaa5Skw1
         Xvb5xHbt+ipLGtdQooGu2XuC5brkv/w6S0/LQJJgE8gON6TRiSM4wB/De73NnudFV3ut
         i9m1JH5zAOUan8UansUdMaHVYnaw+JESYVgeS9JLVDmIGsu8um7+3p2lhEDjKGn++zDX
         pwIvst4VjobL+o/J9Syd7Jpwze+oQMj607Ie97JQaakCBponZfVwDI8Ixu3G4EWXm5TK
         q8Qv91F9AMXSVqo4gl2pZzFwMqUbgiWlDfecouPpSMdcpw+7Du1SaspVkeY3cKQic6Mc
         BkAw==
X-Gm-Message-State: APuU4Z/Q5bSsyvZ6hG6mhK4e36PKR259B4GJe1YgsErQtqap1/PFTDFC
	wWefC2Esb6FEuNPd+9YmFxIha6wSiH6vRf+9d+IEmNhf5cj2ITkwuEe0
X-Gm-Gg: AZFdTZcPriICQoCo/A2edNnWkpfWSej5sccQ90MmbyYQpv7LedsvtF2wpXAKEqcVFcD
	5LXfnM6QZ0xzUw6GSyU6NvVj5K25UpWzmf1VnJ4l1Su2bDqagGYxRzmrxSNzfo+54G4xOvwJfYJ
	T0RlGptanYwzMLBt+J5w9U85BpUamXPWqHjq8kWyyADy5FGM7LsHuuDpqqVg9NdP7y9AiixqzuU
	T3ritA7/lyv0c10muVoLNHJpko8gh+8uxEjPmw9g2IMqFj7qKsby2irFPHHo4XAY/J4xumMt5wy
	0AXtyD5qFVHEmyQ4R/BxhgkpPoyVAo/VxwwAookpYzR2I7l02GxepNBR+epuXD6uN3myC1YQGDJ
	NQFtu8SEZpfp+zPcimMh5byHKig4IqcJ9PtNqyp2NsBWHSiW3ZyY9w6tKcy4mvAy7bCQ0qEnhVu
	F+zNgTjFd9x9DNC2tpMXMPsJaNrB9nrJNeAqjVQlDgMbAA8gAP70ihncuZ/TIP3X6sazjy+bez3
	8g4OXZcrB3hI/sT3x9chazpDFiXHi7HM0Km3oLH4EHLZmC8IrF6+u9MwKEpKpOqptHFtf4/n3RJ
	reCPiSJn2KVYccZH6+N6RGbZFleClkTmwrxnIBffMvw8mjzJLJXIKnpAnbiR+GZeXqro2REp1Ae
	iZO6T0MR2D/lz+D/TYl5G2DMBGaIh9KRlHvVn1IZ2Gb+w+/fgmKLrDC+RwyLZdAt7xMrxm9DGgq
	Yjp36f80w9LI2D7tIJC/qMxduySCzdaDNHPOeOVcKf/3oexuHzysms760=
X-Received: by 2002:a05:6820:a70d:10b0:716:c021:56eb with SMTP id 006d021491bc7-71c2973ddb9mr2472089eaf.28.1796862554563;
        Wed, 09 Dec 2026 16:29:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f7fb6959a5sm572096fac.1.2026.12.09.16.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:29:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 17:29:06 -0700
Subject: [PATCH v7 3/5] mtdchar: reject OOB requests that run past the end
 of the device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v7-3-8ea7696705cc@gmail.com>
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
X-CRM114-CacheID: sfid-20261209_162915_757828_C045794E 
X-CRM114-Status: GOOD (  16.13  )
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

A MEMREAD whose spare bytes run past the end of the device can read
part of the request before failing with -EINVAL. An OOB-only MEMREAD or
MEMWRITE of that kind can instead succeed. MEMREAD and MEMWRITE check
the data length of the whole request, but the spare bytes only one
chunk at a time, when each mtd_read_oob() or mtd_write_oob() call
checks its own range from the offset where the chunk starts.

Check the spare bytes of the whole request against the spare areas from
its start to the end of the device before transferring anything, as
mtd_check_oob_ops() does for a single call. A combined MEMWRITE whose
spare bytes run past the end, including any spare bytes in a mode that
has none available, now fails as a single mtd_write_oob() call does,
instead of dropping them.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 283c649af76c..7e1ea2f7584e 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -595,6 +595,19 @@ static void adjust_oob_length(struct mtd_info *mtd, uint64_t start,
 			    (end_page - start_page + 1) * oob_per_page);
 }
 
+/*
+ * Check the spare bytes of a whole request against the spare areas from its
+ * start to the end of the device, as mtd_check_oob_ops() does for one call.
+ */
+static bool mtdchar_oob_fits(struct mtd_info *mtd, u64 start, u64 ooblen,
+			     u8 mode)
+{
+	struct mtd_oob_ops ops = { .mode = mode };
+	u64 pages = mtd_div_by_ws(mtd->size, mtd) - mtd_div_by_ws(start, mtd);
+
+	return ooblen <= pages * mtd_oobavail(mtd, &ops);
+}
+
 static noinline_for_stack int
 mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 {
@@ -624,7 +637,8 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 	req.len &= 0xffffffff;
 	req.ooblen &= 0xffffffff;
 
-	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size)
+	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size ||
+	    !mtdchar_oob_fits(mtd, req.start, req.ooblen, req.mode))
 		return -EINVAL;
 
 	datbuf_len = min_t(size_t, req.len, mtd->erasesize);
@@ -731,7 +745,8 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	req.len &= 0xffffffff;
 	req.ooblen &= 0xffffffff;
 
-	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size) {
+	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size ||
+	    !mtdchar_oob_fits(mtd, req.start, req.ooblen, req.mode)) {
 		ret = -EINVAL;
 		goto out;
 	}

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
