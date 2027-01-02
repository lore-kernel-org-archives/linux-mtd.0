Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDA2606A31F
	for <linux-mtd@archiver.kernel.org>; Sat,  2 Jan 2027 06:13:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1GxQIq+1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJ0gXx1D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nVR9Bb/SpmqNTqaafQp3rBkE/rD00ca4PTFpP0T2GT4=; b=1GxQIq+1KA4l5ro8Cnqy/LqTpd
	mDA0LxWBciYphGLxG9k08Zx3xpaMCaLrluClUS9VMVUpnGGLmkht3st6d7yaQn3RaVLNHUptyA/xa
	Qg0YwVaDs8/plGLThXMe84lUp9vFplJw7UHtJ30ahDHYVWdhABFjijDzErM47WcfEW7b/P+CseDyq
	Jtc2x1mBmCzHNg7LAw+ogwju8dkEizp4QJ7Pt43ls+OmyM9o/Qlx4q1VDvJVEoB1oHDQNzv1jQHM3
	IQaBcXWsPHTdJ6Nbliy8fZA2iyGS+Juje0pGA+hr9HDFBGiErNNCJy04b/z5WB6+e7RyNVgZnvRb3
	i0/0Zh8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsMW-00000002A5h-1s5a;
	Sat, 02 Jan 2027 06:13:08 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsMT-00000002A47-2hfG
	for linux-mtd@lists.infradead.org;
	Sat, 02 Jan 2027 06:13:07 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f7244a79e1so14975395ad.1
        for <linux-mtd@lists.infradead.org>; Fri, 01 Jan 2027 22:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870385; x=1799475185; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7/slYCs9RYv8E57W5e3XtfuyUQqMg14ugJrsIvlFvoA=;
        b=nJ0gXx1DVld7jkl04bjMYKlWmLfx3ZVGTPlEsAecQfmQJGFOaqyO0P6DePOIHknUQk
         e+lf80K508qnyNAV25Klh7nNspGaNvhMBD3pnw9FbV/qxNTwATBqXn3Pf01SQcLb5Kjr
         sAf4BFdksFMGAEpYGJKdATt6y0zPuZuoS4e+zXJZ4ipFoOdS8c4OLSrMt1cTl6zoUOUh
         EsiAvlgel1R4S7VwckARxNr5duweXqEgXx81wlHu3EfbGgPMu0Tl0QBEqw7XspECExUP
         P4S4s3b+bt77Dcl0BFbS0JI91+1RZ31F4mcxQ4R5Sok2AisEr/9iFnXfBWZ+EhiE+fHD
         jOZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870385; x=1799475185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7/slYCs9RYv8E57W5e3XtfuyUQqMg14ugJrsIvlFvoA=;
        b=z6TOypL1H3JBv/qRZJWm2rNR/Hf6mpH3oFv1OMP/mqED5QXdyTvaIoJyXmrnlnZiM9
         vkkuuaD4SYrA6V6EsVpW5lqEe+II5xfq4CsvpsYCvpl8UBjsbsSsDhIoElD80FHaghbu
         IFpS2WSd2YFc2RUfCLA9Ee3rg89RwJKbompzQWb4fuEpFHN4oZRGU1WVL0F8PsJfirou
         B2yos2ELkQpAEBy+ed3kDcpHS7pszfGGcXoQRCzZnQOdGvPWxcSZtJ9EU2vFgiEd8o/5
         WpFzw1SLNgfg5EyeMlcg4GVXgo/Mz2yGaMJ9TpVrs+yhQMGUdhgCnAZ71qdJGXoA8a08
         6QlA==
X-Forwarded-Encrypted: i=1; AL+hErEPi31Zz0djUCzHwGdLedbHipd5CvQ2PT2LURfbPicQgEB0e5HY1+6KQQhfqkKbSPmQ5jBJNNJaqRY=@lists.infradead.org
X-Gm-Message-State: AB4q+uHM6XOlHCWvz7lv6DDy8pl+KTozZocxDqEokAQnbOTytkMlJm7W
	eSmo9tciwCkNcq2MD7j4++0VT/ld5SOQ5gz7iCvdsjhui+kAwLBYQ9Oz
X-Gm-Gg: AZFdTZfuGoNQMPKFktEcVitWyAuyAAmWdqW6oK0GKkmNNGdtoKTj2JT5C4RAI9Mfl7y
	+dSiDzHf5aijxvxSAqroCT+4YqjgxtcssOuV4ek2oPPGT4NHRQ1wJz1zTPRwQi8007qb++AEMtc
	/y7fBQUnIZchWwHn2Drc5Rryd53TcluJ3HbKQ7WAwzCj7RoGF2FKBrFgmQXYAyTEOQf/1BC2Ply
	u3Aw+1YKNWX9fG0qasJBI4YpwDM799Ci8hxPxwzyfrv+64Lep5I21IqXGVzKAalsFv8p25YrLwv
	mXn3tt06CsY+Z6xNULsVlZ/RMY3ZGhbVCGkDbkwqkCvnZfSZBJTSygpRWkYgJY0HhTC0OWDMnLD
	TCka3bkDdugPR82Y4AZqqgR/8qK93SyYNnFBw/Lug/1vupmquz0oHjSH8rzKgBpcDof5TYupPP/
	k4YuXJ6pgflIpMYrwkAJEY2O1R5c8/pJH7Cki2kAieUPceXKVTVQfHRsA37I0pTy8ksd39P1M2i
	5tWU2hrwauIyamcybUQNFguxtrUrb1yk2soVQwOEpMjhk8qRZ8HpOUrSqYzXtMGP++VsklOdDmV
	oSeUaJzX9tzfu5cIypBhzknHLwty5o3ganBkASjF91/DPPp82A09YbWam1iBN6EaZ5Q7lc/8hgu
	PSAQc8qRv39KHY2LAWS2TbRGeDRCkCdAHgiPLySUpH6QKfgytng==
X-Received: by 2002:a17:903:98d:b0:2f5:9ff9:5c40 with SMTP id d9443c01a7336-2f7720c8cabmr452233275ad.1.1798870384553;
        Fri, 01 Jan 2027 22:13:04 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net ([49.216.105.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm29886352b3a.22.2027.01.01.22.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:13:04 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH 4/9] ubifs: don't un-map old log LEBs
Date: Sat,  2 Jan 2027 14:11:59 +0800
Message-ID: <20270102061205.4041-5-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102061205.4041-1-zwwe1f@gmail.com>
References: <20270102061205.4041-1-zwwe1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_221305_745601_97CC128B 
X-CRM114-Status: GOOD (  37.43  )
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

When a commit is finished, UBIFS un-maps the log LEBs that it does not
need any more, and UBI erases them in the background. If the power is
cut shortly after such an erase has started, only some bits of the PEB
have changed. The UBI headers are short, so the ECC can often still
correct them. The data are many more bits, and there the ECC gives up.
When UBI attaches the device again, it finds good headers and maps the
LEB again, but now the LEB contains garbage.

The replay reads the log LEBs one by one, until one of them is empty or
has old nodes. Garbage is an error, unless it is only in the last write.
So the mount fails, and usually so does every later one:

  ubi0 error: ubi_io_read: error -74 (ECC error) while reading 129024 bytes from PEB 31:2048, read 129024 bytes
  UBIFS error (ubi0:0 pid 339): ubifs_check_node: bad node at LEB 3:2048
  UBIFS error (ubi0:0 pid 339): ubifs_scan: LEB 3 scanning failed

This may happen late. If there are more than two log LEBs, the replay
does not get to the garbage before the log head is in the LEB in front
of it. Until then the file system mounts and works. A few commits later
it does not mount any more, even after a clean un-mount.

Don't un-map the old log LEBs. The old nodes do no harm: the replay
stops there, because they are older than the commit start node. Instead,
write the first node of a log LEB with ubifs_leb_change(), which
replaces the old data atomically. UBI does not erase the old PEB before
the new data are on the flash, so it does not matter any more what an
interrupted erase leaves of it.

Mapping the LEB again after the un-map, as ubifs_add_bud_to_log() does
it for the buds, is not enough. It works for the buds, because nobody
reads them before the log refers to them. But the replay reads the next
log LEB anyway, and the power may be cut before the LEB is mapped.

Now UBI erases the old PEB in the middle of the commit, and not after
it. If the power is cut in this erase, the commit is not finished. Then
the next mount has to recover, and it writes the heads of the index and
of the LPT to new PEBs. Without a power cut the number of writes and
erases stays the same. The replay reads one more LEB, the one with the
old nodes.

Artem Bityutskiy described this case in 2014 [1]. I use Claude Code. It
found this in a test which cuts the power of a simulated NAND, and wrote
this patch.

Link: https://lore.kernel.org/r/1415791229.22887.206.camel@sauron.fi.intel.com [1]
Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ubifs/commit.c |  5 ++---
 fs/ubifs/io.c     |  9 ++++++++-
 fs/ubifs/log.c    | 48 ++++++++++++++---------------------------------
 fs/ubifs/replay.c |  4 ++--
 fs/ubifs/ubifs.h  |  2 +-
 5 files changed, 27 insertions(+), 41 deletions(-)

diff --git a/fs/ubifs/commit.c b/fs/ubifs/commit.c
index 5b3a840098..2bbee4b0b4 100644
--- a/fs/ubifs/commit.c
+++ b/fs/ubifs/commit.c
@@ -107,7 +107,7 @@ static int nothing_to_commit(struct ubifs_info *c)
  */
 static int do_commit(struct ubifs_info *c)
 {
-	int err, new_ltail_lnum, old_ltail_lnum, i;
+	int err, new_ltail_lnum, i;
 	struct ubifs_zbranch zroot;
 	struct ubifs_lp_stats lst;
 
@@ -198,12 +198,11 @@ static int do_commit(struct ubifs_info *c)
 	else
 		c->mst_node->flags &= ~cpu_to_le32(UBIFS_MST_NO_ORPHS);
 
-	old_ltail_lnum = c->ltail_lnum;
 	err = ubifs_log_end_commit(c, new_ltail_lnum);
 	if (err)
 		goto out;
 
-	err = ubifs_log_post_commit(c, old_ltail_lnum);
+	err = ubifs_log_post_commit(c);
 	if (err)
 		goto out;
 	err = ubifs_gc_end_commit(c);
diff --git a/fs/ubifs/io.c b/fs/ubifs/io.c
index 6c6d682427..8a52ca53e4 100644
--- a/fs/ubifs/io.c
+++ b/fs/ubifs/io.c
@@ -948,6 +948,10 @@ int ubifs_wbuf_write_nolock(struct ubifs_wbuf *wbuf, void *buf, int len)
  * to be aligned to the minimal I/O unit size. This function automatically
  * appends padding node and padding bytes if needed. Returns zero in case of
  * success and a negative error code in case of failure.
+ *
+ * If the node goes to the beginning of the LEB, it replaces everything the LEB
+ * contained. This is done atomically: after an unclean reboot the LEB contains
+ * either the old data or the new node.
  */
 int ubifs_write_node_hmac(struct ubifs_info *c, void *buf, int len, int lnum,
 			  int offs, int hmac_offs)
@@ -969,7 +973,10 @@ int ubifs_write_node_hmac(struct ubifs_info *c, void *buf, int len, int lnum,
 	if (err)
 		return err;
 
-	err = ubifs_leb_write(c, lnum, buf, offs, buf_len);
+	if (offs)
+		err = ubifs_leb_write(c, lnum, buf, offs, buf_len);
+	else
+		err = ubifs_leb_change(c, lnum, buf, buf_len);
 	if (err)
 		ubifs_dump_node(c, buf, len);
 
diff --git a/fs/ubifs/log.c b/fs/ubifs/log.c
index 0215392b9c..bcc531e708 100644
--- a/fs/ubifs/log.c
+++ b/fs/ubifs/log.c
@@ -237,13 +237,6 @@ int ubifs_add_bud_to_log(struct ubifs_info *c, int jhead, int lnum, int offs)
 		c->lhead_offs = 0;
 	}
 
-	if (c->lhead_offs == 0) {
-		/* Must ensure next log LEB has been unmapped */
-		err = ubifs_leb_unmap(c, c->lhead_lnum);
-		if (err)
-			goto out_unlock;
-	}
-
 	if (bud->start == 0) {
 		/*
 		 * Before writing the LEB reference which refers an empty LEB
@@ -348,10 +341,9 @@ static void remove_buds(struct ubifs_info *c)
  * The commit operation starts with writing "commit start" node to the log and
  * reference nodes for all journal heads which will define new journal after
  * the commit has been finished. The commit start and reference nodes are
- * written in one go to the nearest empty log LEB (hence, when commit is
- * finished UBIFS may safely unmap all the previous log LEBs). This function
- * returns zero in case of success and a negative error code in case of
- * failure.
+ * written in one go to the next log LEB (hence, when commit is finished, UBIFS
+ * does not need all the previous log LEBs any more). This function returns zero
+ * in case of success and a negative error code in case of failure.
  */
 int ubifs_log_start_commit(struct ubifs_info *c, int *ltail_lnum)
 {
@@ -424,14 +416,10 @@ int ubifs_log_start_commit(struct ubifs_info *c, int *ltail_lnum)
 		c->lhead_offs = 0;
 	}
 
-	/* Must ensure next LEB has been unmapped */
-	err = ubifs_leb_unmap(c, c->lhead_lnum);
-	if (err)
-		goto out;
-
+	/* The next LEB may contain old log data, replace them atomically */
 	len = ALIGN(len, c->min_io_size);
 	dbg_log("writing commit start at LEB %d:0, len %d", c->lhead_lnum, len);
-	err = ubifs_leb_write(c, c->lhead_lnum, cs, 0, len);
+	err = ubifs_leb_change(c, c->lhead_lnum, cs, len);
 	if (err)
 		goto out;
 
@@ -502,22 +490,23 @@ int ubifs_log_end_commit(struct ubifs_info *c, int ltail_lnum)
 /**
  * ubifs_log_post_commit - things to do after commit is completed.
  * @c: UBIFS file-system description object
- * @old_ltail_lnum: old log tail LEB number
  *
  * Release buds only after commit is completed, because they must be unchanged
  * if recovery is needed.
  *
- * Unmap log LEBs only after commit is completed, because they may be needed for
- * recovery.
+ * Note, the log LEBs which are not needed any more are not un-mapped. If the
+ * power was cut while UBI erases such a LEB, UBI could map it again, but with
+ * corrupted data. The replay reads the log until it finds old data, so it would
+ * fail. Instead, the old data stay there until 'ubifs_log_start_commit()' or
+ * 'ubifs_add_bud_to_log()' atomically replace them.
  *
  * This function returns %0 on success and a negative error code on failure.
  */
-int ubifs_log_post_commit(struct ubifs_info *c, int old_ltail_lnum)
+int ubifs_log_post_commit(struct ubifs_info *c)
 {
-	int lnum, err = 0;
-
 	while (!list_empty(&c->old_buds)) {
 		struct ubifs_bud *bud;
+		int err;
 
 		bud = list_entry(c->old_buds.next, struct ubifs_bud, list);
 		err = ubifs_return_leb(c, bud->lnum);
@@ -527,17 +516,8 @@ int ubifs_log_post_commit(struct ubifs_info *c, int old_ltail_lnum)
 		kfree(bud->log_hash);
 		kfree(bud);
 	}
-	mutex_lock(&c->log_mutex);
-	for (lnum = old_ltail_lnum; lnum != c->ltail_lnum;
-	     lnum = ubifs_next_log_lnum(c, lnum)) {
-		dbg_log("unmap log LEB %d", lnum);
-		err = ubifs_leb_unmap(c, lnum);
-		if (err)
-			goto out;
-	}
-out:
-	mutex_unlock(&c->log_mutex);
-	return err;
+
+	return 0;
 }
 
 /**
diff --git a/fs/ubifs/replay.c b/fs/ubifs/replay.c
index 263045e05c..38b8a40487 100644
--- a/fs/ubifs/replay.c
+++ b/fs/ubifs/replay.c
@@ -1046,8 +1046,8 @@ static int replay_log_leb(struct ubifs_info *c, int lnum, int offs, void *sbuf)
 		/*
 		 * This means that we reached end of log and now
 		 * look to the older log data, which was already
-		 * committed but the eraseblock was not erased (UBIFS
-		 * only un-maps it). So this basically means we have to
+		 * committed. UBIFS does not erase it before it needs
+		 * the LEB again. So this basically means we have to
 		 * exit with "end of log" code.
 		 */
 		err = 1;
diff --git a/fs/ubifs/ubifs.h b/fs/ubifs/ubifs.h
index a6e1cabe0c..b32ef20063 100644
--- a/fs/ubifs/ubifs.h
+++ b/fs/ubifs/ubifs.h
@@ -1786,7 +1786,7 @@ struct ubifs_bud *ubifs_search_bud(struct ubifs_info *c, int lnum);
 struct ubifs_wbuf *ubifs_get_wbuf(struct ubifs_info *c, int lnum);
 int ubifs_log_start_commit(struct ubifs_info *c, int *ltail_lnum);
 int ubifs_log_end_commit(struct ubifs_info *c, int new_ltail_lnum);
-int ubifs_log_post_commit(struct ubifs_info *c, int old_ltail_lnum);
+int ubifs_log_post_commit(struct ubifs_info *c);
 int ubifs_consolidate_log(struct ubifs_info *c);
 
 /* journal.c */
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
