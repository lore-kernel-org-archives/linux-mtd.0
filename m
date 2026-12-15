Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 996CE606A31D
	for <linux-mtd@archiver.kernel.org>; Tue, 15 Dec 2026 08:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SRFnboxM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FPOdQaoq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xsUwTj6/hmGFumBxyYSHW/zMVBO/RLB8t/ibbj4BfrM=; b=SRFnboxMZK0yCvyFBxVr/X6q2q
	06lRYWTuFNMfpB1UgTu5RZGkvRaOvEb+9AB+UXE8bamPaC/lrxo//huW2IPFIZcFq77MbDt1cp+hm
	vxT8XL8fsLxwuT+k+sDTGe/iw4ijL+Xw9mjz7o1vcCeDpolCUaaggAqsb4g7XTfLkQOfTtPqYoOQP
	LrCbPrRFDK7HBAIcqH37gPP6Fh7+PofsP0qkH+dc4ErAYDWOaEiHU9AuxYd+Wm6Pc+/ugpNx/+r9E
	ZWHb5NdmwDUjAcmpgnPufmSTiJsEDoCRp9zXKx29K6puYbdRAE76YLQ0t0u6hdY//aE8q2r3LqDSK
	Q9wr/NwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNan-00000009rD4-1TqZ;
	Tue, 15 Dec 2026 08:09:01 +0000
Received: from m16.mail.163.com ([220.197.31.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNaj-00000009rCf-2PIc
	for linux-mtd@lists.infradead.org;
	Tue, 15 Dec 2026 08:08:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=pw
	2wwPwOD+71aWjQnL1RwMGqdDQeTncwNUAOGLLkKac=; b=FPOdQaoqY/BLmsNXQ0
	Bz3fcl1aWTMYDxArJeCAiYgKmy1xItXjXD6ubbKoMc35rwGV9VeGQ1aCf6aiBKK7
	KYoEdqEXnkhxbxcSXV5xiIv64ErPVdfYNgcoPa+I5pNe5i8TL4lwowwjMx+STACa
	vw+Usi7AUHgfcp+/6ET1M9MG8=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wAH5A+T9SBrG_JqOw--.34137S2;
	Tue, 15 Dec 2026 16:08:52 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Richard Weinberger <richard@nod.at>,
	Zhihao Cheng <chengzhihao1@huawei.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] ubifs: cancel write-buffer timers before stopping background thread
Date: Tue, 15 Dec 2026 16:08:50 +0800
Message-ID: <20261215080850.363967-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <710c7f02-46fe-43d3-8725-e3e5d4ac68ec@huawei.com>
References: <710c7f02-46fe-43d3-8725-e3e5d4ac68ec@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wAH5A+T9SBrG_JqOw--.34137S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCw43Aw4xCw17Cw4fJF43Jrb_yoWrKw13pF
	y8try3tF18Gay09Fn5Wa1rC3W5tr4vka43Gr4UJ3WSv3yayF12qayrKr1FvF4UGF4xAa12
	9r4kWwnxAFWUZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jnKsUUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hWF1Wsg9ZUCmAAA3a
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_000858_094773_7CC9582C 
X-CRM114-Status: GOOD (  14.99  )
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

If ubifs_recover_size() fails on a subsequent inode, mount_ubifs()
(out_orphans:) and ubifs_remount_rw() (out:) currently free orphans,
journal state, and LPT structures (which bud_wbuf_callback() updates via
c->bgt) before stopping c->bgt, and free c->jheads in free_wbufs() without
canceling armed write-buffer timers. Likewise, if ubifs_fill_super() fails
after mount_ubifs() succeeds (for example, in ubifs_iget(UBIFS_ROOT_INO)),
ubifs_umount() stops c->bgt but still calls free_wbufs() without canceling
armed write-buffer timers.

Extract ubifs_cancel_wbuf_timers() from ubifs_bg_wbufs_sync()'s
out_timers path and call it before stopping c->bgt at mount_ubifs()'s
out_orphans label, in ubifs_umount(), and at ubifs_remount_rw()'s out
label before freeing recovery/mount structures.

Found by LLM-assisted static analysis. Verified in QEMU with nandsim,
UBIFS authentication, failslab, KASAN, LOCKDEP, and DEBUG_OBJECTS.

Fixes: 1e76592f2c32 ("ubifs: Do not update inode size in-place in authenticated mode")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2:
- Extract ubifs_cancel_wbuf_timers() using wbuf->io_mutex and
  cancel_wbuf_timer_nolock() instead of calling hrtimer_cancel() directly
  (Zhihao Cheng).
- Cancel wbuf timers and stop c->bgt at mount_ubifs() out_orphans:, in
  ubifs_umount() (hit when ubifs_fill_super() fails on root inode after
  mount_ubifs() succeeds), and before tearing down mount state in
  ubifs_remount_rw().
- Fix the Fixes tag to 1e76592f2c32 ("ubifs: Do not update inode size
  in-place in authenticated mode") and add QEMU authentication-mode
  reproducer verification results.

v1: https://lore.kernel.org/r/20261214132501.227820-1-zihengw03@163.com
 fs/ubifs/io.c    | 16 +++++++++++++++-
 fs/ubifs/super.c | 13 ++++++++++---
 fs/ubifs/ubifs.h |  1 +
 3 files changed, 26 insertions(+), 4 deletions(-)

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
index 389727868..ad162cf1f 100644
--- a/fs/ubifs/super.c
+++ b/fs/ubifs/super.c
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
@@ -1618,6 +1623,7 @@ static void ubifs_umount(struct ubifs_info *c)
 	list_del(&c->infos_list);
 	spin_unlock(&ubifs_infos_lock);
 
+	ubifs_cancel_wbuf_timers(c);
 	if (c->bgt)
 		kthread_stop(c->bgt);
 
@@ -1800,13 +1806,14 @@ static int ubifs_remount_rw(struct ubifs_info *c)
 	return err;
 
 out:
-	c->ro_mount = 1;
-	vfree(c->orph_buf);
-	c->orph_buf = NULL;
+	ubifs_cancel_wbuf_timers(c);
 	if (c->bgt) {
 		kthread_stop(c->bgt);
 		c->bgt = NULL;
 	}
+	c->ro_mount = 1;
+	vfree(c->orph_buf);
+	c->orph_buf = NULL;
 	kfree(c->write_reserve_buf);
 	c->write_reserve_buf = NULL;
 	vfree(c->ileb_buf);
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
 

base-commit: 4d95f1aff55cea527f723fd1df8cec0c8eaa7ec7
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
