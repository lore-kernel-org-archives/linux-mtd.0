Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0565F606A680
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 19:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cyxwiuYj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/ED9e8q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Zm61NdM85/vUgMgjc75JujIf9I2RJ4uoYF+nN73GZ2Q=; b=cyxwiuYjlfaLQ7s/IOW9zMJ38S
	W3b5UqUjqTLDxf9uBPlq9mB0+Ob0gFeSJwyJsK9NXpHequw0FhxeOMYysII4r4n+k3cdiuG2TWeC0
	I2PO4y9xzyPWGAj/ZIYBreyJQcFxLsX8wysQwKqjEzO9+B5q/IW2C2owFYctBhlMiEEc6zBh6CfZe
	Mm+69swDUgJ2HjQSbsAGvvQB/ukRbyPhs2tXD26gx4XSf4nQkb4D3hW6Zl6iSkSs5IV7S89/q5pj8
	uITM0jMrgP+BWIfuZ/pHw5OJPJDqtCc0h0EoScoqvPS9v7VAVEPX39TvFPkhpji9OgPznP98gVtnI
	z1fLHxFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNSD-0000000DASd-1iLL;
	Wed, 09 Dec 2026 19:35:53 +0000
Received: from mail-oo1-xc30.google.com ([2607:f8b0:4864:20::c30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNSA-0000000DAQ4-1q9D
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 19:35:51 +0000
Received: by mail-oo1-xc30.google.com with SMTP id 006d021491bc7-70bf1671c21so767838eaf.1
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 11:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844949; x=1797449749; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UBfGFAV1Wjx37+Hz8VDrXwyMQlnmt71FWc5MPy1dOzo=;
        b=P/ED9e8qmPUg/8FUFm7En/2xlAIjo+r881uRE6oSx4OPXnIn7PrTm6yugRs5JgJSDK
         RXV28KbwqO+4agJi10+zFeVnTV7VIDXR32LIyoUqa3iSjRRpqiydnYNn1IMMVGNrK58p
         Y5va/RCjj3O8Qps7YiT733wfeF1qKqr2OEI3IyWgG6ZZI45ZJqQIQmCDB4nqOXhJ/qMb
         P79oj8eGRoM1bB31gT2pC5k4cuyuPL1L9H3ky8likoxnpFELhJ9VMKsvZaaJkO1Z1JZ8
         2PYSI27n3AAmW+eAKz1DV1wl69GtSOmtjspgnMa26YTAaxTJUiHbf8OPrnj33CJEVTjm
         UWuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844949; x=1797449749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UBfGFAV1Wjx37+Hz8VDrXwyMQlnmt71FWc5MPy1dOzo=;
        b=fyWDkLit1sRbhMjpev8lZ1rLChTgwxVSMmz448ala7hPNRmUdzduRL/ylO30iOWPSi
         jniSgthhsVUqoN3TJmOZt57KSyg1yuYkLifKhUhu4A1eXXjDZzeBzY43H6OoHLZdJ9Ay
         5wXhOOsdNvj4tmHYgtAFRACVNLl81Nal57g6eBXt5cvmm/fRfRkBOOI6VIWiIA6fI5J/
         r2yqZ7n77GfU2b1d3YDOxKKfq2pJzafRFSGMwKEdanLiU4V2z5+dpOYwzyuneK30rIXk
         WElI+7dTJEYScpPJ5+U8BWYVS+BQUAjuEwL5+l82uDvO2oLKo4deaOH5uaKulyrqRS/j
         7SDA==
X-Gm-Message-State: APuU4Z/p9B2nFfMkBorivrT8anUlhAyE239JS00Ph0uR/4ZUPy0lF4Xv
	7vOLmEP4YZzfGXr1IerEzoKbNk2pxqVoWAChCRUMjGSXnYN6R47V3SgA
X-Gm-Gg: AZFdTZff9r/u3YzyjWTHcO6e6LUl3nyYQyPk/8SKuzmEDZTd8TH06ZY4MFh3CHZO5oE
	kGFpc/cQxszsG8ZWJUf9q4C4BFUWTGWMidyh4to3lXD5tYsd7gzQEmMWpt4bK7J0yY6LXCFFOGx
	wtTbXRu06d9BQZh7+jgD0n9tHOVrlw+zlodktFaK+A5GgoDHt65RMMSlQuDLA962dnl2fVhgSFk
	36DbBkm+rk2PsrbekaktlOzQEqJOKAGgGPJP9dFtRhRfLcNnhH+lO2JKGUF7Cu516cpN6uNWB5J
	67eJEJYmQ4gf5RarhUOJW2nJH2d7FGmPLkqgdc4Uk2qAocf7bgTkRDEWgv3KIyAAz6g13Kn+qWi
	UwR2mRQhI5lHsYp1M3uQkkyvYDbM5lmSAWHv1HR+NT36HlpKvmfP+p3856h0xeQfdHR1B2SQHk2
	ucMJY67WwiPAeR77G5aVp/DlipYzxzImF376Mi0Od2TeBCUO4P1pmCQM/lfmjDiDKe9b8ud42FA
	3HeDDW50ASF8S9/gcwFIMfB+1ClYGif2lHiLjncWkVLDUxNv5D42EKRwvW2W49Cu0+buXdISfsm
	SsMdtDp8KUTk2nHsqFs8IkhCkH14bw84aUI3w3xOUEYAPzjTKzIxcLS8wo8R+zg/gYtQRYdUDTl
	5Mbl5ybOIq4gqcDmx/joIVza6iRAPz9d+FdRAyOUY0vkfRKu9M2iCimf7SnytPJGekOsCIuzf0T
	oj77HVDi5o/bqFFGVqp240QK4ynWj5ayFgd7H7YCj9Q72j4F9UFEqHRg==
X-Received: by 2002:a05:6820:a788:b0:6f5:4c5c:7a72 with SMTP id 006d021491bc7-71c29b68472mr2033997eaf.35.1796844949165;
        Wed, 09 Dec 2026 11:35:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm3178192a34.6.2026.12.09.11.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:35:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 12:35:39 -0700
Subject: [PATCH v6 3/5] mtdchar: reject OOB requests that run past the end
 of the device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v6-3-1889f63bba04@gmail.com>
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
X-CRM114-CacheID: sfid-20261209_113550_486610_6CA4B2CC 
X-CRM114-Status: GOOD (  16.49  )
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
