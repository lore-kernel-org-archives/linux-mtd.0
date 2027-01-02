Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C774A606A31F
	for <linux-mtd@archiver.kernel.org>; Sat,  2 Jan 2027 06:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AmbFWfuy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJGxpvjn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nH/RddzGdtD3DvoB2E+YIsCZbeGSjzIhi++pn3qC/fE=; b=AmbFWfuy5LYRECjv66XZF215pn
	cMQvXKfnaspyegmgVoh5HYQMXln0l2aXeFUMCTN8fEkmI8vPvvc99CgzZh+gmRQGWDnVW9tZaufVf
	1I+UPDBC6PnTHFNs8c7VVgywkFUeBREE4T2Q2JPbeOclCWY3caxZze1Y2HR0qgMK9Eoz+18ullkaJ
	ogn2LxfBVmXFJrxmBrHKgzIzZFaNcz01KzqXH/ybDRoLhHILR4rvF24P4tWl9n+BPyReeOGL/Z6BS
	cJMQXNUum0aFgnOJuCO/FPw8TlVRdSL/+yKla/AaYKPbg9l+zzSXUbt4nHDf0dtvj3lDlD5KUkc2z
	ekdWNsfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsMa-00000002A89-3F2W;
	Sat, 02 Jan 2027 06:13:12 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsMX-00000002A6P-2QR2
	for linux-mtd@lists.infradead.org;
	Sat, 02 Jan 2027 06:13:11 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-89d3a4c9fe6so728402b3a.1
        for <linux-mtd@lists.infradead.org>; Fri, 01 Jan 2027 22:13:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870389; x=1799475189; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PYAQc0iutv1YmPW/5J2f8MaeedS1BfZ6k0Uy98vnTBY=;
        b=SJGxpvjnzzRiQdJSKEZTsUGxx6C3DktWoqo0WQjANIT74oAM2qGmAAIXM+V+RQVBrY
         94iLABZa26NdjxMuYvNpDkIx3rzyjiQdnDkXozvubKEdaZBW2oMb+XeDIDO+h/reX2Na
         Mn3qgRXqrUIZQgdlBuI4st3ibc4fWISwOZhd/VnRox47lBdsYbxB0n4BQk1FzOq1DKtJ
         reK8fO2+fjLLNLJgMUZOjnNygqBIr++ylWqmdYzmheKaj8rmduW8/smzYOlOj1tOr+0k
         t9cXLPQnq95YLalREJbGeKuonBN+EDxzsGEI5Pk0YRTJFfhg5UAcGE0QRmoHkgTZUubZ
         5Krg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870389; x=1799475189;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PYAQc0iutv1YmPW/5J2f8MaeedS1BfZ6k0Uy98vnTBY=;
        b=XMNQ4Jp/N5x2rwmJjCKjbf4kUt+SljVrPyssaurQcptTqejqFEP4muG9omSUslSrqp
         D7PN5tUHH+/qoqf7tOYBZosGmkIvKTLlRS++6Z20QoHBzMmMhWvhd2Uxksdc4rmgxPzV
         06rlkGPdk4QvcKh9fa9bh2E5FGZb/BqCj6zPzCerfzLYRopy+H9+sZPVleq2A3QrSl9f
         yTAM+IsAaC60fG74DQyBK+slanuQIU039BzqOrJ9SeqG727wnwuKKOMuZgE4+VqanlHk
         o1hKF93N/3olUTqtl7vHF2buvHhJd6WPvklTVvJ3l/orH5dl32fbRC1h97QaWGwwHQQ+
         vPJw==
X-Forwarded-Encrypted: i=1; AL+hErF5hrAh8EyCPOA+MLq8Fl9xTtttO1Y5dHqYkSL/iUzcbY9Fj5m8Cibs1YS0kzHJIw7OczcmdMzxC+Q=@lists.infradead.org
X-Gm-Message-State: AB4q+uHqmNyULnvkLhr75BgDHhW+5tAlOiy75YX3k6kngSPipM7g70dc
	8Tn6TSht7hi6Kpxk9gPCwE0SaUlAJD5YZBmb6FXfoMPjX9KEeB87Q4iMR3uAiQ==
X-Gm-Gg: AZFdTZdOHA0VDCdEoLahyEfawDcXcUC3IeSNPof7BuRtKwX6DQnvJ6K4OevoADH1jNr
	x5n3GQE2FfLC2mqgFvMcy+9nvaV/T7an9UhewYovavHYu85+Kff91vtFpW1mGnHbY5ji56VC/ZP
	DkkkjQD99/VuwncdSZoq078PUypTYR58rs1D9JJU0BF9iGI7L+ojk8OkapnOttqp3Q+24T2ZRVN
	0vDgMFisSSUCj9HsSSsWaQk2QY3gQjyiqUgNctwQjRL8tcrRp10TM8Ut8+ibNXksqmItIC39LVN
	v9T53ANjwDYaedub1NGLh80smDwsIFUxti0urqp5lHFD9/+Ib1AWbhb6Zqs8EvMgVlmyFoNYAoe
	7wL/0iyO3G+J3FzT9yKE4U60TQI7AcpdgxyfgtSmCFNBQYCfBeG6t4qc4LTW2eb3kY4c8Nj1Jwv
	MKcMcmDY6/8H/KqMSWazqAmNGkNrFXiZuq+0+ec62nr6bwP4z0HMhS6SOsSuF1xWyBGiTobxr5T
	2OmXi2Ry3EGXnEEUFOBdkTCyacT0LLDzt6iRRwm2T/HrWGGZZJRmDkhLpQns3L3Oo5FrjNs252C
	QbbTxHJy0y75TAcDJh7PiLfmVxJNkFN/pAz2sBCCmir8H7EyezbkZXN/r09u597GBiN9artob8E
	bdLZ1EpQGudpuouVfz6DpodWqMBXU
X-Received: by 2002:a05:6a00:816:b0:8f2:7d65:66fd with SMTP id d2e1a72fcca58-8f27d656b95mr44558592b3a.0.1798870388523;
        Fri, 01 Jan 2027 22:13:08 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net ([49.216.105.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm29886352b3a.22.2027.01.01.22.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:13:08 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH 5/9] ubifs: don't un-map old orphan LEBs
Date: Sat,  2 Jan 2027 14:12:00 +0800
Message-ID: <20270102061205.4041-6-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102061205.4041-1-zwwe1f@gmail.com>
References: <20270102061205.4041-1-zwwe1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_221310_181533_F3995699 
X-CRM114-Status: GOOD (  26.60  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The orphan area has the same problem as the log. UBIFS un-maps the LEBs
of this area when it mounts a file system that was cleanly un-mounted,
and it un-maps the unused ones after it has consolidated the orphans. If
the power is cut shortly after UBI has started to erase one of them, UBI
may map the LEB again, but with garbage in it.

This is not noticed at once, because the new orphans go to the first LEB
of the area. But after the next unclean reboot kill_orphans() reads the
area until it finds old orphan nodes. If it finds garbage instead, the
mount fails, and so does every later one:

  UBIFS error (ubi0:0 pid 945): ubifs_scan: garbage
  UBIFS error (ubi0:0 pid 945): ubifs_recover_leb: LEB 9 scanning failed

Don't un-map the old orphan LEBs. The old nodes do no harm:
kill_orphans() knows from their commit numbers that they are out of
date. And ubifs_write_node() replaces them atomically when it writes to
the beginning of the LEB.

If the orphans of one commit need two nodes, and the power is cut before
the second one is written, kill_orphans() takes the old nodes behind the
first one as valid. This is harmless as well. It only deletes inodes
which have no links, and inode numbers are never used again.

I use Claude Code. It found this in a test which cuts the power of a
simulated NAND, and wrote this patch.

Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ubifs/orphan.c | 59 ++++++++++++-----------------------------------
 fs/ubifs/super.c  |  4 +---
 fs/ubifs/ubifs.h  |  2 +-
 3 files changed, 17 insertions(+), 48 deletions(-)

diff --git a/fs/ubifs/orphan.c b/fs/ubifs/orphan.c
index 04e6fa266f..ac2f70ee2b 100644
--- a/fs/ubifs/orphan.c
+++ b/fs/ubifs/orphan.c
@@ -255,24 +255,10 @@ static int tot_avail_orphs(struct ubifs_info *c)
  */
 static int do_write_orph_node(struct ubifs_info *c, int len, int atomic)
 {
-	int err = 0;
-
-	if (atomic) {
-		ubifs_assert(c, c->ohead_offs == 0);
-		ubifs_prepare_node(c, c->orph_buf, len, 1);
-		len = ALIGN(len, c->min_io_size);
-		err = ubifs_leb_change(c, c->ohead_lnum, c->orph_buf, len);
-	} else {
-		if (c->ohead_offs == 0) {
-			/* Ensure LEB has been unmapped */
-			err = ubifs_leb_unmap(c, c->ohead_lnum);
-			if (err)
-				return err;
-		}
-		err = ubifs_write_node(c, c->orph_buf, len, c->ohead_lnum,
-				       c->ohead_offs);
-	}
-	return err;
+	/* The first node of a LEB atomically replaces old orphan nodes */
+	ubifs_assert(c, !atomic || c->ohead_offs == 0);
+	return ubifs_write_node(c, c->orph_buf, len, c->ohead_lnum,
+				c->ohead_offs);
 }
 
 /**
@@ -356,16 +342,6 @@ static int write_orph_nodes(struct ubifs_info *c, int atomic)
 		if (err)
 			return err;
 	}
-	if (atomic) {
-		int lnum;
-
-		/* Unmap any unused LEBs after consolidation */
-		for (lnum = c->ohead_lnum + 1; lnum <= c->orph_last; lnum++) {
-			err = ubifs_leb_unmap(c, lnum);
-			if (err)
-				return err;
-		}
-	}
 	return 0;
 }
 
@@ -492,25 +468,21 @@ int ubifs_orphan_end_commit(struct ubifs_info *c)
 }
 
 /**
- * ubifs_clear_orphans - erase all LEBs used for orphans.
+ * ubifs_clear_orphans - forget the orphans which are recorded on the media.
  * @c: UBIFS file-system description object
  *
  * If recovery is not required, then the orphans from the previous session
- * are not needed. This function locates the LEBs used to record
- * orphans, and un-maps them.
+ * are not needed. This function makes sure that new orphan nodes replace them.
+ *
+ * Note, the LEBs are not un-mapped. If the power was cut while UBI erases one
+ * of them, UBI could map it again, but with corrupted data, and then
+ * 'kill_orphans()' would fail. The old orphan nodes, on the other hand, are
+ * harmless: 'kill_orphans()' knows that they are out of date.
  */
-int ubifs_clear_orphans(struct ubifs_info *c)
+void ubifs_clear_orphans(struct ubifs_info *c)
 {
-	int lnum, err;
-
-	for (lnum = c->orph_first; lnum <= c->orph_last; lnum++) {
-		err = ubifs_leb_unmap(c, lnum);
-		if (err)
-			return err;
-	}
 	c->ohead_lnum = c->orph_first;
 	c->ohead_offs = 0;
-	return 0;
 }
 
 /**
@@ -658,9 +630,8 @@ static int kill_orphans(struct ubifs_info *c)
 	}
 	/*
 	 * Orph nodes always start at c->orph_first and are written to each
-	 * successive LEB in turn. Generally unused LEBs will have been unmapped
-	 * but may contain out of date orphan nodes if the unmap didn't go
-	 * through. In addition, the last orphan node written for each commit is
+	 * successive LEB in turn. Unused LEBs may contain out of date orphan
+	 * nodes. In addition, the last orphan node written for each commit is
 	 * marked (top bit of orph->cmt_no is set to 1). It is possible that
 	 * there are orphan nodes from the next commit (i.e. the commit did not
 	 * complete successfully). In that case, no orphans will have been lost
@@ -727,7 +698,7 @@ int ubifs_mount_orphans(struct ubifs_info *c, int unclean, int read_only)
 	if (unclean)
 		err = kill_orphans(c);
 	else if (!read_only)
-		err = ubifs_clear_orphans(c);
+		ubifs_clear_orphans(c);
 
 	return err;
 }
diff --git a/fs/ubifs/super.c b/fs/ubifs/super.c
index 3897278681..252c18d484 100644
--- a/fs/ubifs/super.c
+++ b/fs/ubifs/super.c
@@ -1695,9 +1695,7 @@ static int ubifs_remount_rw(struct ubifs_info *c)
 	} else {
 		/* A readonly mount is not allowed to have orphans */
 		ubifs_assert(c, c->tot_orphans == 0);
-		err = ubifs_clear_orphans(c);
-		if (err)
-			goto out;
+		ubifs_clear_orphans(c);
 	}
 
 	if (!(c->mst_node->flags & cpu_to_le32(UBIFS_MST_DIRTY))) {
diff --git a/fs/ubifs/ubifs.h b/fs/ubifs/ubifs.h
index b32ef20063..fb8262883d 100644
--- a/fs/ubifs/ubifs.h
+++ b/fs/ubifs/ubifs.h
@@ -1953,7 +1953,7 @@ void ubifs_delete_orphan(struct ubifs_info *c, ino_t inum);
 int ubifs_orphan_start_commit(struct ubifs_info *c);
 int ubifs_orphan_end_commit(struct ubifs_info *c);
 int ubifs_mount_orphans(struct ubifs_info *c, int unclean, int read_only);
-int ubifs_clear_orphans(struct ubifs_info *c);
+void ubifs_clear_orphans(struct ubifs_info *c);
 
 /* lpt.c */
 int ubifs_calc_lpt_geom(struct ubifs_info *c);
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
