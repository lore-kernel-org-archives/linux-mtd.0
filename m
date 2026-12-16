Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74AD6606A31D
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 07:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P9H1U6I3;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QIwhw/Is
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l7I1hcqhrBolAiygZWqaJRUHWfPqO4Pd2m0STUPe8ks=; b=P9H1U6I3JpydbYggYZ/XyP3haM
	xI2YNjhosSSVEut45bb0KZgUoMlKkkkIDnU+SUY+K8ZsuBhCss5mkJ4vQqt6lMCBQ1Qnlfw6o57V1
	w8NHtsjOKSeOjJfXSl+gvC+fTD1du/PGom7X+CaqeLFpSzMqYcHn6VDvrKJIHIFvH4MDoGFrw/qP0
	w6Zk/16wPm+2Jo7ej8JjElWEHHDfDm7sC+sz5m/y8bWH3U7Ul1DKcCoX7ranaF1ccj8iK8P+h9t/M
	KgbHihRn5d0O8CADKO6sDcVMUBCIhBfr7hsw4RgC4kH5QCRBxIdMuynLIRd8FNuzoA2uYXTVFrwWL
	yzIDbC6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjTz-0000000CpYq-1UL7;
	Wed, 16 Dec 2026 07:31:27 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjTv-0000000CpXl-0ZsL
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 07:31:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=V+
	PnyGNnahFYk+q/UYs83NVmcqMWjcFcO/QmI0IYouA=; b=QIwhw/IsYkFigu+ic4
	13kUQDQvIUBERLJzsD0yMr7ln6xiwdUU38pxjIzUXxFtou5KDV6IIoHEVQuAhlUY
	6P+bh1B70cczoBlfYKnVT6E9byCwcaHibQq2QBlFZocRGNe2u2za97Vb5qFYehr3
	b4ZImTkWzmaPbUy6G1iPuUgt8=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3n5Q+PiJr6+LpQA--.25869S2;
	Wed, 16 Dec 2026 15:31:11 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Richard Weinberger <richard@nod.at>,
	Zhihao Cheng <chengzhihao1@huawei.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] ubifs: cancel write-buffer timers before stopping background thread
Date: Wed, 16 Dec 2026 15:31:10 +0800
Message-ID: <20261216073110.406894-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <8cc7ddeb-806c-4f05-b9fe-944bf76ac8dc@huawei.com>
References: <8cc7ddeb-806c-4f05-b9fe-944bf76ac8dc@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3n5Q+PiJr6+LpQA--.25869S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Ar15CF1UWw1DJw48GF18Grg_yoWxKr1fpF
	W2yry3JF48Gay29Fn5W3Z5ua4Fqr4kG3W3Cr48J3WfA39Iyr12qay5Kr1FvF47KFZ7Ca12
	9r18WwnrWF4UZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jehFxUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gADU2siPkCSMgAA3p
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_233124_184877_CC3CD362 
X-CRM114-Status: GOOD (  16.73  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During an authenticated read/write recovery mount or remount,
mount_ubifs() and ubifs_remount_rw() call ubifs_recover_size(c, false)
after ubifs_rcvry_gc_commit(). Writing updated inode nodes to the journal
arms the BASEHD write-buffer hrtimer, whose callback wakes c->bgt.

If ubifs_recover_size() fails on a subsequent inode, or if
ubifs_fill_super() later fails (for example, in ubifs_iget(UBIFS_ROOT_INO))
and falls through to ubifs_umount(), the cleanup paths currently free
orphans, journal state, and LPT structures (which bud_wbuf_callback()
updates via c->bgt) before stopping c->bgt, and free c->jheads in
free_wbufs() without canceling armed write-buffer timers.

Extract ubifs_cancel_wbuf_timers() from ubifs_bg_wbufs_sync()'s
out_timers path and call it before stopping c->bgt at mount_ubifs()'s
out_orphans label, in ubifs_umount(), in ubifs_put_super() (removing the
redundant open-coded hrtimer_cancel() loop), and at ubifs_remount_rw()'s
out label before freeing recovery/mount structures. In addition, move
c->bgt creation after ubifs_mount_orphans() in mount_ubifs() and drop
the now-unused out_wbufs label and kthread_stop() at out_master:.

Found by LLM-assisted static analysis. Verified in QEMU with nandsim,
UBIFS authentication, failslab, KASAN, LOCKDEP, and DEBUG_OBJECTS.

Fixes: 1e76592f2c32 ("ubifs: Do not update inode size in-place in authenticated mode")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v2 -> v3:
- Move c->bgt initialization in mount_ubifs() between ubifs_mount_orphans()
  and if (!c->ro_mount) and remove kthread_stop(c->bgt) from out_master:
  (Zhihao Cheng).
- Keep c->ro_mount = 1 in its original position at out: in
  ubifs_remount_rw() (Zhihao Cheng).
- Call ubifs_cancel_wbuf_timers(c) before kthread_stop(c->bgt) in
  ubifs_put_super() and drop the redundant else hrtimer_cancel() loop
  (Sashiko AI review, Zhihao Cheng).

v1 -> v2:
- Extract ubifs_cancel_wbuf_timers() using wbuf->io_mutex and
  cancel_wbuf_timer_nolock() instead of calling hrtimer_cancel() directly
  (Zhihao Cheng).
- Cancel wbuf timers and stop c->bgt at mount_ubifs() out_orphans:, in
  ubifs_umount(), and before tearing down mount state in ubifs_remount_rw().
- Fix the Fixes tag to 1e76592f2c32 and add QEMU authentication-mode
  reproducer verification results.

v2: https://lore.kernel.org/r/20261215080850.363967-1-zihengw03@163.com
v1: https://lore.kernel.org/r/20261214132501.227820-1-zihengw03@163.com
 fs/ubifs/io.c    | 16 +++++++++++++++-
 fs/ubifs/super.c | 45 +++++++++++++++++++++++----------------------
 fs/ubifs/ubifs.h |  1 +
 3 files changed, 39 insertions(+), 23 deletions(-)

diff --git a/fs/ubifs/io.c b/fs/ubifs/io.c
index 6c6d68242..3d1c4c0d6 100644
--- a/fs/ubifs/io.c
+++ b/fs/ubifs/io.c
@@ -706,6 +706,21 @@ int ubifs_bg_wbufs_sync(struct ubifs_info *c)
 
 out_timers:
 	/* Cancel all timers to prevent repeated errors */
+	ubifs_cancel_wbuf_timers(c);
+	return err;
+}
+
+/**
+ * ubifs_cancel_wbuf_timers - cancel write-buffer timers for all journal heads.
+ * @c: UBIFS file-system description object
+ */
+void ubifs_cancel_wbuf_timers(struct ubifs_info *c)
+{
+	int i;
+
+	if (!c->jheads)
+		return;
+
 	for (i = 0; i < c->jhead_cnt; i++) {
 		struct ubifs_wbuf *wbuf = &c->jheads[i].wbuf;
 
@@ -713,7 +728,6 @@ int ubifs_bg_wbufs_sync(struct ubifs_info *c)
 		cancel_wbuf_timer_nolock(wbuf);
 		mutex_unlock(&wbuf->io_mutex);
 	}
-	return err;
 }
 
 /**
diff --git a/fs/ubifs/super.c b/fs/ubifs/super.c
index 389727868..373feaf8d 100644
--- a/fs/ubifs/super.c
+++ b/fs/ubifs/super.c
@@ -1317,19 +1317,6 @@ static int mount_ubifs(struct ubifs_info *c)
 	if (err)
 		goto out_cbuf;
 
-	sprintf(c->bgt_name, BGT_NAME_PATTERN, c->vi.ubi_num, c->vi.vol_id);
-	if (!c->ro_mount) {
-		/* Create background thread */
-		c->bgt = kthread_run(ubifs_bg_thread, c, "%s", c->bgt_name);
-		if (IS_ERR(c->bgt)) {
-			err = PTR_ERR(c->bgt);
-			c->bgt = NULL;
-			ubifs_err(c, "cannot spawn \"%s\", error %d",
-				  c->bgt_name, err);
-			goto out_wbufs;
-		}
-	}
-
 	err = ubifs_read_master(c);
 	if (err)
 		goto out_master;
@@ -1403,6 +1390,19 @@ static int mount_ubifs(struct ubifs_info *c)
 	if (err)
 		goto out_orphans;
 
+	sprintf(c->bgt_name, BGT_NAME_PATTERN, c->vi.ubi_num, c->vi.vol_id);
+	if (!c->ro_mount) {
+		/* Create background thread */
+		c->bgt = kthread_run(ubifs_bg_thread, c, "%s", c->bgt_name);
+		if (IS_ERR(c->bgt)) {
+			err = PTR_ERR(c->bgt);
+			c->bgt = NULL;
+			ubifs_err(c, "cannot spawn \"%s\", error %d",
+				  c->bgt_name, err);
+			goto out_orphans;
+		}
+	}
+
 	if (!c->ro_mount) {
 		int lnum;
 
@@ -1570,6 +1570,11 @@ static int mount_ubifs(struct ubifs_info *c)
 	list_del(&c->infos_list);
 	spin_unlock(&ubifs_infos_lock);
 out_orphans:
+	ubifs_cancel_wbuf_timers(c);
+	if (c->bgt) {
+		kthread_stop(c->bgt);
+		c->bgt = NULL;
+	}
 	free_orphans(c);
 out_journal:
 	destroy_journal(c);
@@ -1578,9 +1583,6 @@ static int mount_ubifs(struct ubifs_info *c)
 out_master:
 	kfree(c->mst_node);
 	kfree(c->rcvrd_mst_node);
-	if (c->bgt)
-		kthread_stop(c->bgt);
-out_wbufs:
 	free_wbufs(c);
 out_cbuf:
 	kfree(c->cbuf);
@@ -1618,6 +1620,7 @@ static void ubifs_umount(struct ubifs_info *c)
 	list_del(&c->infos_list);
 	spin_unlock(&ubifs_infos_lock);
 
+	ubifs_cancel_wbuf_timers(c);
 	if (c->bgt)
 		kthread_stop(c->bgt);
 
@@ -1801,12 +1804,13 @@ static int ubifs_remount_rw(struct ubifs_info *c)
 
 out:
 	c->ro_mount = 1;
-	vfree(c->orph_buf);
-	c->orph_buf = NULL;
+	ubifs_cancel_wbuf_timers(c);
 	if (c->bgt) {
 		kthread_stop(c->bgt);
 		c->bgt = NULL;
 	}
+	vfree(c->orph_buf);
+	c->orph_buf = NULL;
 	kfree(c->write_reserve_buf);
 	c->write_reserve_buf = NULL;
 	vfree(c->ileb_buf);
@@ -1896,6 +1900,7 @@ static void ubifs_put_super(struct super_block *sb)
 		 * First of all kill the background thread to make sure it does
 		 * not interfere with un-mounting and freeing resources.
 		 */
+		ubifs_cancel_wbuf_timers(c);
 		if (c->bgt) {
 			kthread_stop(c->bgt);
 			c->bgt = NULL;
@@ -1932,10 +1937,6 @@ static void ubifs_put_super(struct super_block *sb)
 				 */
 				ubifs_err(c, "failed to write master node, error %d",
 					  err);
-		} else {
-			for (i = 0; i < c->jhead_cnt; i++)
-				/* Make sure write-buffer timers are canceled */
-				hrtimer_cancel(&c->jheads[i].wbuf.timer);
 		}
 	}
 
diff --git a/fs/ubifs/ubifs.h b/fs/ubifs/ubifs.h
index b85b45a05..e55d37cec 100644
--- a/fs/ubifs/ubifs.h
+++ b/fs/ubifs/ubifs.h
@@ -1760,6 +1760,7 @@ int ubifs_io_init(struct ubifs_info *c);
 void ubifs_pad(const struct ubifs_info *c, void *buf, int pad);
 int ubifs_wbuf_sync_nolock(struct ubifs_wbuf *wbuf);
 int ubifs_bg_wbufs_sync(struct ubifs_info *c);
+void ubifs_cancel_wbuf_timers(struct ubifs_info *c);
 void ubifs_wbuf_add_ino_nolock(struct ubifs_wbuf *wbuf, ino_t inum);
 int ubifs_sync_wbufs_by_inode(struct ubifs_info *c, struct inode *inode);
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
