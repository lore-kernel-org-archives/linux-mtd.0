Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3780606A32D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 19:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a9anSMMa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMOiya6y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aeHyTHpDfc5r/mm4wozrIbTyFd2tGj7mkMFucxh/gJs=; b=a9anSMMaVqP/Cc8yuKpRAWZQJ5
	lREBOjT10D681Eq4fARNjOlGT19aWsLMqDiGfA/G6Qc9V3YlulhQb04uAjoPnZ9KKfVDohiCACEq/
	t1PLXaFv4yauW2BOoWHS+LePCNp6VxHLfWcLzPTiEJneeKyhQa0PjTXgaFk5FZtzKUfZNiXktDVgo
	48pX+7k0bB7YaglxJ2kgyiPOaTXsPu6uiov+vnbz1UxOrei8Z8jrry/JlzbNmbEoXv2Pph0jWSw6/
	k6mkYwhOZa0mI9xENrb9gzYpwhM/pMyUU9pfkPJs98RoFZEv1aJhI2pTCe1Kcv5+uNs4+b1iFkEYR
	j20tkC2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNSD-0000000DASv-2hLi;
	Wed, 09 Dec 2026 19:35:53 +0000
Received: from mail-ot1-x335.google.com ([2607:f8b0:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNSB-0000000DAR2-3iHE
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 19:35:53 +0000
Received: by mail-ot1-x335.google.com with SMTP id 46e09a7af769-8633b750a12so698132a34.2
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 11:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844950; x=1797449750; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y4rFJhjIdw2ujg5PiTyMbAJvxBH9NmMVihh1qrKyEhw=;
        b=eMOiya6y6rXuTtctzm0FIwdqt1xmOTnyacgU5R/AY/uozm3qy/Ux/zHhoIQqTKp/SG
         LsteWfG2qOVueNAz/2NugPubEnJg6Yk8Bo8BATYdFBLDmsflmR0VLggu5bWlJOkddh+b
         pk347ybO3CaUZ0dkcgq/9X6RV+hO9EwNboEmBX8yRum6oXRzvk6TZcMEQjh45c/D9c6K
         SgB5QdehNIqAuh7WjZjFhaj5kW/xlSd5OvZLxYmoAsx3jCL+JVj22T4F3fhSKCJDss+X
         KejOuCkS4+cqev7iqTeYG/esxj6l3yV0YVGLuU0zgcEzcbNLNgWdEZRzCwDIeRLOQzzt
         JLLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844950; x=1797449750;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4rFJhjIdw2ujg5PiTyMbAJvxBH9NmMVihh1qrKyEhw=;
        b=bTxMBuH9ugAnBpoRZu/+T0pGC1X4FTr1Sn2t8B+RjhNifZdEHcdKiKxnTBdHeUFbjr
         Qj4kNgXJCwDwaOhhhUhDZeokA4znLU0T5P390w95EHIJTdxzKucA7M4QO3JvGgyai6PJ
         OhudEvCVUjdn1EWwvpZIAIMS2ei8wXxKroHc5BdfqHMTQCSJ13lZ5Lufe5CB7S9Su02r
         +SNiczwD9Ru/XXmWf/hvUezMq6QDpEkYz5YBILnFSFBMhd4zeiUgc+Qt6p3RtdwANfos
         Bg6eD/Z8bgIYdUoldhrcTMXHAnV4M6ItBE1M2BKInlYo/4x63netfeifrQYJ6D7AqkUC
         U99Q==
X-Gm-Message-State: APuU4Z/Evw37+MJFJUDDQ3MTbeyF33vBHzNr/EiENHBb8HioIjfHZJo5
	dizFvFRBjxYAu9tTxkP/1jXL1rIPdJ+tHueB7PKYuVRfgxt3of5kEX1O
X-Gm-Gg: AZFdTZeGnlfct0A0krDGp2qIsFd1RIJMr+HlxUhd5OGphNX3EwG+TtbyodnqqJu7Xvx
	/U917fQUeiL4RgDDMbRAvLkONu2CJVU5tGRBbK2gvvGLzgZTI0rjJ+5dC9hIgb0Wx0VwtomyKFv
	dLsiJozDAE6KdPsU0XxxVpblo072aurcumnapLEN6XvynuS7njxwWBsttIwoWoAMtvr5KUCMaaR
	PKDoGAW4bVh7+3mlXH+u4JoyY7P1L4zLqnTez9PzWvbORZ30j27dMJrzpJzVKYTaQzJseyz5vqX
	Pqvc1GBOtFtLBQ4aRg/UPdei6L5MTuF3YVwGrzGSO5oNVTjVIOMBJqiyvSgLHP7VGNtVux0Ibv0
	XBjjD/vCAGEqgeB9fAi4KinyJZ1qds4E/zTSKAJs4ION6pomoUbH6c/oB2kDSSMTe060/w71qJd
	uaWdBgrHq9tJ1j2t9N5KYwqKwkcCAu5HfW0brAfDm8kh51KStClub75mdROH07cZ55jQjLNT1NB
	8DPVzrQAnPVeSt/KPZwk1M3tA7+JfxZqP44EJNkJvNI/cdwTXlumKvhactWWyG1y081q3Enj7pA
	x4rUmpDNUAgVovTK+GGTzNxj9d3bAoGkTYs1fJSCY7IIyWMRngY/Lk96cvnSE83FHfcYFVrnvFr
	8d12CFxUQr/f9mc8qgdGv5QKASsznR+Rq/6mEy0rnChhL/X02UuO6A742+Z2PVDn1lD/PbYdMlS
	rLNP1xQ2aNZY5AgvsQUN2w+ASCwR4aG+hvld/hAdR9tQfNXef8D34r++IIp67J9bU8ssChtxl9w
	eQ=
X-Received: by 2002:a05:6830:924:b0:862:c172:769c with SMTP id 46e09a7af769-8643c53496cmr3504301a34.29.1796844950627;
        Wed, 09 Dec 2026 11:35:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm3178192a34.6.2026.12.09.11.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:35:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 12:35:41 -0700
Subject: [PATCH v6 5/5] mtdchar: advance OOB-only requests past the pages
 they transfer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v6-5-1889f63bba04@gmail.com>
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
X-CRM114-CacheID: sfid-20261209_113551_946201_A8E5ABB8 
X-CRM114-Status: GOOD (  17.18  )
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

An OOB-only MEMREAD of more than erasesize bytes returns the spare areas
of its first pages again in place of later ones. Where OOB-only writes
can span pages, as on SPI-NAND, an OOB-only MEMWRITE of that size
programs its first pages again and never writes the spare areas of
later pages. Both ioctls report success.

The ioctls split a request into chunks of at most erasesize bytes per
buffer and advance the flash offset by the data bytes each chunk
transfers. An OOB-only request transfers no data, so every chunk starts
at the same page. With 2048-byte pages and 64 spare bytes, both 128 KiB
chunks of a 256 KiB MTD_OPS_RAW request at offset 0 cover pages 0-2047,
and pages 2048-4095 are never accessed.

Advance OOB-only requests by the pages whose spare areas each chunk
transferred, and end every chunk except the last on a page boundary, so
that the next chunk starts at the following page. MEMREAD advances a
private offset, so the start it returns to userspace still counts only
the data bytes. The check before the loop rejects spare bytes in a mode
that has none, so every OOB-only chunk covers at least one spare area.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 37 ++++++++++++++++++++++++++++++++-----
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index c4d4d19adaac..35fff3aa5f84 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -665,6 +665,7 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 			.datbuf = datbuf,
 			.oobbuf = oobbuf,
 		};
+		u32 oob_per_page = mtd_oobavail(mtd, &ops);
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized writes so that
@@ -684,6 +685,14 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		 */
 		adjust_oob_length(mtd, req.start, &ops);
 
+		/*
+		 * An OOB-only write advances by the pages whose OOB it wrote,
+		 * so end one that does not complete the request on a page
+		 * boundary.
+		 */
+		if (!usr_data && ops.ooblen < req.ooblen)
+			ops.ooblen = rounddown(ops.ooblen, oob_per_page);
+
 		if (copy_from_user(datbuf, usr_data, ops.len) ||
 		    copy_from_user(oobbuf, usr_oob, ops.ooblen)) {
 			ret = -EFAULT;
@@ -694,7 +703,10 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		if (ret)
 			break;
 
-		req.start += ops.retlen;
+		if (usr_data)
+			req.start += ops.retlen;
+		else
+			req.start += (u64)(ops.oobretlen / oob_per_page) * mtd->writesize;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 
@@ -718,7 +730,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	size_t datbuf_len, oobbuf_len;
 	size_t orig_len, orig_ooblen;
 	int ret = 0;
-	u64 end;
+	u64 end, from;
 
 	if (copy_from_user(&req, argp, sizeof(req)))
 		return -EFAULT;
@@ -769,6 +781,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		}
 	}
 
+	from = req.start;
 	while (req.len > 0 || (!usr_data && req.ooblen > 0)) {
 		struct mtd_req_stats stats = {};
 		struct mtd_oob_ops ops = {
@@ -779,6 +792,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			.oobbuf = oobbuf,
 			.stats = &stats,
 		};
+		u32 oob_per_page = mtd_oobavail(mtd, &ops);
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized reads so that the
@@ -788,12 +802,20 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		 * multiple mtd_read_oob() calls to be completed.
 		 */
 		if (ops.len == mtd->erasesize)
-			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
+			ops.len -= mtd_mod_by_ws(from + ops.len, mtd);
 
 		if (ops.len < req.len)
-			adjust_oob_length(mtd, req.start, &ops);
+			adjust_oob_length(mtd, from, &ops);
+
+		/*
+		 * An OOB-only read advances by the pages whose OOB it read,
+		 * so end one that does not complete the request on a page
+		 * boundary.
+		 */
+		if (!usr_data && ops.ooblen < req.ooblen)
+			ops.ooblen = rounddown(ops.ooblen, oob_per_page);
 
-		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
+		ret = mtd_read_oob(mtd, (loff_t)from, &ops);
 
 		req.ecc_stats.uncorrectable_errors +=
 			stats.uncorrectable_errors;
@@ -810,6 +832,11 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			break;
 		}
 
+		if (usr_data)
+			from += ops.retlen;
+		else
+			from += (u64)(ops.oobretlen / oob_per_page) * mtd->writesize;
+
 		req.start += ops.retlen;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
