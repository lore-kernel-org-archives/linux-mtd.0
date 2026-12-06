Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED2B60A260B
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 09:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DMRljWPg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdSdgm4u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EAdp5jkdKXoZVPfSVPOjwOHOBBx8FjOJdpLum1o4hgs=; b=DMRljWPgxLKmhrQG7a0rA+IsoX
	QhbiAngMc91Z5bJ+mexc9HUvGkcPmWvWSfenQ/r5GFwLBIL8ydfOs+qN7Ug2FmbKLGJjYxk52gKVT
	MWvcQ++lC1iBXKHueocG6sQYFa7I24yGNLmZvXmz6hPNU8Y7Dk1ezpOUR3l+jD1Ei3xKmBMjYuv/r
	zpWLNvKpXxk9Zkbguk3qd3fuRQLdBCaxauSlfBWG2/2SEF9p4x7gOSonmMgQaAVQ3eUJLHqZKaTtM
	V7IHKEGGP6f60EpaqaH8q2TMOiasklnjTsvQlhZV8DWEpWK8UmNJXE36mbNDESulZuGciPifo6KJ7
	Ou7z5SUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91b-00000003Rm0-3KzW;
	Sun, 06 Dec 2026 09:59:19 +0000
Received: from mail-oo1-xc2e.google.com ([2607:f8b0:4864:20::c2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91Y-00000003Rjs-0OwD
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 09:59:17 +0000
Received: by mail-oo1-xc2e.google.com with SMTP id 006d021491bc7-6b1afdf5196so1037773eaf.2
        for <linux-mtd@lists.infradead.org>; Sun, 06 Dec 2026 01:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551155; x=1797155955; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=30hVvmRFUNcFgv0hB6lLdojXbpG7TYTwdKd+hDIQqVY=;
        b=qdSdgm4uy+3UC3bqBSOtK0mPNxkM7llW2KRbg2S9pNjw+wLzCV3lvXM5/nuJ2G8VgN
         ABsJGN26a38tuLiJ5wdeNuHWC1Fb47YqafgNA7eGlWThOJY9TtGjt50woguZ1zWgPOYE
         Gpkwbf3mCF9wMZmYb7VEqAmIvGka/m4vEYSJIpon8PcoYpt8W8jkimDRqK6E10jeuY9Q
         nZGzvLZb+08WDqrvxq/OTMBWuwuh8bwTE6EP/0u9u2y/45tmgR6bIP/O1OPUGe8YgfkL
         TZyGlRmCm91TJAUpohgoxLP/a88V5ExwfYasI0oFxbpG3jQRXYF6+ZvX3JGFS58CIHCY
         roKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551155; x=1797155955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=30hVvmRFUNcFgv0hB6lLdojXbpG7TYTwdKd+hDIQqVY=;
        b=0cwwehDsrKIBQxjzHEYYRE1ohNr7xDLcTegOyXzrJWNk9/f7DVChTlnR4D23TvcEDj
         uUtJJZZEWr7wNNvX87AY0BpFpxS7k2h+hZjDedAb5rOg8uGJghp+d3JzzXJFdKSF+eH/
         7wXA6taJWihjf4FD2IP3/TQZFHqKJtxM8knpf+lRvvmkXyh1T92dTWxjfxPwSr9ibAif
         W6HDdWv2XUfJ22dbh+RDb6wLOlnKaHa4rMH0rgZJP0wW6a0Artxbu5ot3ZnuTkrRAch9
         Z/lH6M4Ppv0nh4nEkQJCPvgcWrTZy3DWerV7NEzK5xm3GnRb7R5EXt0LZWyMUkbjxzjw
         Z9Mg==
X-Gm-Message-State: APuU4Z9u4pAmyk96pbqSewSGi7rKuPnS5Qm3kree3sAHtwpLBbnCkoPQ
	HdN8MzG0SBUUR4KweMsO6AQW+dDJowrtG+dfdz860WFBXlpKJ03fzD3w
X-Gm-Gg: AZFdTZd7EYC1vQtc0AFplEa12vwBzXXJUsQhetrb2THvRdicOgdUSUeQEmeBR6LhCbU
	C3dUuT9dGT1euO7Gzvp2NadwoABzUkGfUxVsuxa6kTUkVeQBevKz2u24bpHJ/RkZ71QO/S19thk
	ykiqsSgECR9Goo+9ouAxAz952/E49PRv0D/cePuY8wQKWCZ4PJeRSd5mcS71G4jQZobOTqweUak
	mgYV2uV083V+BMhD2fCPRtUkQZAK3YUlPH5mEOT44par/FSqDSlHthIc8a1ywXYgkNEpcbasgFD
	OcgXJ44M5QpjU8FDVnICOhUl2cy84BBK3YdJzWpLjTyqIS43ua18IVr30QguiRv20y30aA+Kr9c
	qW9WCU5U6TzH6Tzqf911D6nYLjvcn1diNI3pjJ7+sEEopjK+I9R3U1DGxLt7Opi66XqS5u3d6We
	PGyKP4hf7fpxzxzp0UcDS5hT9XI5Mt+G8wUQUNus1lPJSHJVK+gUpnhqZjE5ggapsTdFOLr/eak
	FBkQgMpO8k/IZZxar7mCRfWaTu3HGL8Z1c7yD06o4MnQ7njZ/+QuxKv4KdUpXrYydNAT5ppQGHv
	CjKimDe+okBGqB2kcVvKYMLEPw5YL8aecu+gWlvzdwB3zXYQmxSqlPcv2qoglz+SSl1LZeKwkvq
	VShtUK5Fzym55EAXCsZMaUriM6kiy5Ud3jMpFa2zH11N/nExy5TQIL385CZOte06qYi4y035q6R
	irhEGqI0ezpBHEDmTcNgOpIHLZZbYihjSuaGQ4U70RT53V4bh1Lx2ZuY4=
X-Received: by 2002:a05:6820:a74b:20b0:703:27e0:354 with SMTP id 006d021491bc7-71bf21c4cbamr3938722eaf.66.1796551155018;
        Sun, 06 Dec 2026 01:59:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:48 -0700
Subject: [PATCH v4 3/9] mtd: concat: keep both streams of an OOB read
 within each member
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-3-5b23c7487d38@gmail.com>
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
In-Reply-To: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_015916_269380_65C7A393 
X-CRM114-Status: GOOD (  26.11  )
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

A read spanning two members can fail on the first device because it
receives OOB bytes meant for the second. Finishing the main data can
also end the read early, even when spare bytes remain in the same
member: raw NAND and OneNAND stop a combined read on its last data
page.

Limit combined reads to the pages covered by their data and read any
remaining spare areas from the following pages. Only the first page
uses the caller's OOB offset. Preserve the counts on a short member
read instead of skipping to the next member, and accumulate each
member's ECC statistics before the next call resets them.

Fixes: 8593fbc68b0d ("[MTD] Rework the out of band handling completely")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdconcat.c | 110 +++++++++++++++++++++++++++---------------------
 1 file changed, 63 insertions(+), 47 deletions(-)

diff --git a/drivers/mtd/mtdconcat.c b/drivers/mtd/mtdconcat.c
index 51690d5a30ff..4dec8cc067cc 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -20,6 +20,8 @@
 
 #include <asm/div64.h>
 
+#include "mtdcore.h"
+
 /*
  * how to calculate the size required for the above structure,
  * including the pointer array subdev points to:
@@ -260,61 +262,75 @@ static struct mtd_info *concat_oob_device(struct mtd_info *mtd, u64 *start)
 	return NULL;
 }
 
-static int
-concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
+static int concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 {
-	struct mtd_concat *concat = CONCAT(mtd);
-	struct mtd_oob_ops devops = *ops;
-	int i, err, ret = 0;
+	struct mtd_oob_ops part = *ops;
+	int ret = 0;
 
 	ops->retlen = ops->oobretlen = 0;
-
-	for (i = 0; i < concat->num_subdev; i++) {
-		struct mtd_info *subdev = concat->subdev[i];
-
-		if (from >= subdev->size) {
-			from -= subdev->size;
-			continue;
-		}
-
-		/* partial read ? */
-		if (from + devops.len > subdev->size)
-			devops.len = subdev->size - from;
-
-		err = mtd_read_oob(subdev, from, &devops);
-		ops->retlen += devops.retlen;
-		ops->oobretlen += devops.oobretlen;
-
-		/* Save information about bitflips! */
-		if (unlikely(err)) {
-			if (mtd_is_eccerr(err)) {
-				mtd->ecc_stats.failed++;
-				ret = err;
-			} else if (mtd_is_bitflip(err)) {
-				mtd->ecc_stats.corrected++;
-				/* Do not overwrite -EBADMSG !! */
-				if (!ret)
-					ret = err;
-			} else
-				return err;
+	while (ops->retlen < ops->len || ops->oobretlen < ops->ooblen) {
+		struct mtd_req_stats stats = {};
+		struct mtd_oob_span span;
+		struct mtd_info *subdev;
+		u64 pos = from;
+		int err;
+
+		subdev = concat_oob_device(mtd, &pos);
+		if (!subdev)
+			return -EINVAL;
+		span = mtd_oob_span(subdev, pos);
+		if (!span.len)
+			return -EINVAL;
+		part.ooblen = ops->ooblen - ops->oobretlen;
+		part.len = ops->len - ops->retlen;
+		if (part.ooblen && part.ooboffs) {
+			/* Only the first page starts partway into its spare area. */
+			u32 col = mtd_oob_page_offset(span.mtd, span.start);
+
+			span.len = min_t(u64, span.len, span.mtd->writesize - col);
+		} else if (part.ooblen && part.len && part.len < span.len) {
+			/* A data-driven reader stops at the last data page. */
+			u32 col = mtd_oob_page_offset(span.mtd, span.start + part.len);
+
+			span.len = min_t(u64, span.len, (u64)part.len +
+					 (col ? span.mtd->writesize - col : 0));
 		}
-
-		if (devops.datbuf) {
-			devops.len = ops->len - ops->retlen;
-			if (!devops.len)
-				return ret;
-			devops.datbuf += devops.retlen;
+		part.len = min_t(u64, part.len, span.len);
+		part.ooblen = mtd_oob_span_len(&span, &part);
+		if (!part.len && !part.ooblen)
+			return -EINVAL;
+		part.datbuf = part.len ? ops->datbuf + ops->retlen : NULL;
+		part.oobbuf = part.ooblen ? ops->oobbuf + ops->oobretlen : NULL;
+		part.stats = ops->stats ? &stats : NULL;
+
+		err = mtd_read_oob(subdev, pos, &part);
+		ops->retlen += part.retlen;
+		ops->oobretlen += part.oobretlen;
+		if (ops->stats) {
+			ops->stats->uncorrectable_errors += stats.uncorrectable_errors;
+			ops->stats->corrected_bitflips += stats.corrected_bitflips;
+			ops->stats->max_bitflips = max(ops->stats->max_bitflips,
+						       stats.max_bitflips);
 		}
-		if (devops.oobbuf) {
-			devops.ooblen = ops->ooblen - ops->oobretlen;
-			if (!devops.ooblen)
-				return ret;
-			devops.oobbuf += ops->oobretlen;
+		if (mtd_is_eccerr(err)) {
+			mtd->ecc_stats.failed++;
+			ret = err;
+		} else if (mtd_is_bitflip(err)) {
+			mtd->ecc_stats.corrected++;
+			if (!ret)
+				ret = err;
+		} else if (err) {
+			return err;
 		}
 
-		from = 0;
+		/* A short member read did not reach the following member. */
+		if (part.retlen != part.len || part.oobretlen != part.ooblen)
+			break;
+		from += span.len;
+		part.ooboffs = 0;
 	}
-	return -EINVAL;
+
+	return ret;
 }
 
 static int

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
