Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 669A6606A31D
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 13:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K0IrFrXI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=osUHypt3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5UANVlsk91Sj+/LWSOdRZWruqiQp70HkLKzPx3EV7MM=; b=K0IrFrXI7VE/95rv/+s3jS1dA2
	kP55GLDCBBLihggg9yXlv9ockEKr0mJ9czo2nL/7kneLZedSsB9W5hNNgG+F7xIFud68G/KM0ldMW
	3mVCCCX5Ol0tH7ztjTT9KrMYZiiv5/nWZtneZctXUbx6L6T0U0Rgb91bRZX3atCqBPQuEdNLFuwcA
	EZHPsnvlSlRN3t0BvOaOvW4EP8OxGggeH8YKrK4l4ayp1sKVAgS1UZINOfoW8KfWywk+k9+OAafeZ
	JyaL/erh2MogSMhD/CgjDvfoLkccMQmPOHAE1SwsVC1X7wlEvqDfylRTA5jHo/bJj+4740ukJBlg1
	QnMYEUuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd63J-00000007fOm-0JM4;
	Mon, 14 Dec 2026 13:25:17 +0000
Received: from m16.mail.163.com ([117.135.210.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd63G-00000007fMR-1RfC
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 13:25:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Hu
	SkbgaGGuLrnwoX77wOxVJLw2zZfALDCD4+D06TpnQ=; b=osUHypt3hzGGPVjRYO
	aiks87FuMh6mKUGh8CgUEO4fdeJPe12w47unTk9Xjq60skKpaSJ53AxAAHZhTyLn
	lTn0DuuOKQYx8KZgZP6M7KWa7HWfozOphIM7fwYAZmpx9K+KtByjRx6QZ7T6j1tf
	feT53grkgV2m4VrIWXvoAaxJE=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3v9Uu7h9rRjowPw--.24070S2;
	Mon, 14 Dec 2026 21:25:02 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ubifs: stop background thread and timers before freeing mount resources
Date: Mon, 14 Dec 2026 21:25:01 +0800
Message-ID: <20261214132501.227820-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3v9Uu7h9rRjowPw--.24070S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZrW3JFWUGw1fWrWfZFW3trb_yoW5Xr1xpF
	WrKryfKr1kGa4I9Fn5XF4kZFWrtw4kCa45urWUCw1fZw4akr12qFWj9FyFgr4UGFWfGa12
	9w48W3sxGr4UZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jZ9N-UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Q9puWsf7i8LkAAA3c
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_052514_851806_D71FC81C 
X-CRM114-Status: GOOD (  10.88  )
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

In mount_ubifs(), the background thread c->bgt is started before
ubifs_read_master(), LPT setup, journal replay, and recovery. On a failure
after kthread_run(), the error path currently frees orphans, destroys the
journal, frees LPT structures, and frees c->mst_node and c->rcvrd_mst_node
before calling kthread_stop(c->bgt), while free_wbufs() also frees
c->jheads without canceling write-buffer hrtimers.

During a read/write recovery mount (such as ubifs_recover_size()),
non-synchronous journal writes can arm write-buffer timers whose callback
wakes c->bgt. Stopping c->bgt and freeing c->jheads without first
canceling those timers leaves both c->bgt and wbuf_timer_callback_nolock()
able to access freed mount state.

Add a ubifs_stop_bgt() helper above mount_ubifs()'s kernel-doc comment
to cancel write-buffer timers and stop c->bgt, invoke it at out_orphans,
out_journal, out_lpt, and out_master, and cancel wbuf timers inside
free_wbufs() before freeing c->jheads.

Compile-tested only on x86_64.

Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 fs/ubifs/super.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/fs/ubifs/super.c b/fs/ubifs/super.c
index 38972786817e..7e12b3105971 100644
--- a/fs/ubifs/super.c
+++ b/fs/ubifs/super.c
@@ -875,6 +875,7 @@ static void free_wbufs(struct ubifs_info *c)
 
 	if (c->jheads) {
 		for (i = 0; i < c->jhead_cnt; i++) {
+			hrtimer_cancel(&c->jheads[i].wbuf.timer);
 			kfree(c->jheads[i].wbuf.buf);
 			kfree(c->jheads[i].wbuf.inodes);
 			kfree(c->jheads[i].log_hash);
@@ -1189,6 +1190,20 @@ static int check_free_space(struct ubifs_info *c)
 	return 0;
 }
 
+static void ubifs_stop_bgt(struct ubifs_info *c)
+{
+	int i;
+
+	if (c->jheads) {
+		for (i = 0; i < c->jhead_cnt; i++)
+			hrtimer_cancel(&c->jheads[i].wbuf.timer);
+	}
+	if (c->bgt) {
+		kthread_stop(c->bgt);
+		c->bgt = NULL;
+	}
+}
+
 /**
  * mount_ubifs - mount UBIFS file-system.
  * @c: UBIFS file-system description object
@@ -1570,16 +1585,18 @@ out_infos:
 	list_del(&c->infos_list);
 	spin_unlock(&ubifs_infos_lock);
 out_orphans:
+	ubifs_stop_bgt(c);
 	free_orphans(c);
 out_journal:
+	ubifs_stop_bgt(c);
 	destroy_journal(c);
 out_lpt:
+	ubifs_stop_bgt(c);
 	ubifs_lpt_free(c, 0);
 out_master:
+	ubifs_stop_bgt(c);
 	kfree(c->mst_node);
 	kfree(c->rcvrd_mst_node);
-	if (c->bgt)
-		kthread_stop(c->bgt);
 out_wbufs:
 	free_wbufs(c);
 out_cbuf:
-- 
2.43.0

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
