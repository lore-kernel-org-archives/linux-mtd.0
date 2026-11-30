Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81DF606A320
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 17:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y1gzDyVG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTVW5Y64
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version
	:Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HickNnoF6AeciH9myfnxzUZ0Z/i8dXKGzvihca1VSEY=; b=y1gzDyVGmpleGdlnzTfLDHOpiy
	bPIcCMu7aNY2JJIFeGk5HVc+Czb4WxaCdSSv8Wokr+eYJK4uqmuvb01cv9pU/y1hAE4wHzPfy1009
	2efXUPcZ2dvfIGJZMH0aZ+73O7mrjTPM5B9K7UVpb1bcsmjsl3pkFMZG7L3NJyRGlvlj6K9R5xPQg
	Z+K8oAB4IaTPociAt4mr43FJh3VZg4B5qp5a1cD6K1HrLgjxp/U9Eo27g2b7ChOKf3dZW3wVjjoVO
	voCSc/GB/ZC6707MQp5QAaVOIMWo3bVOS76qi+a17xUAaEvIlCxW4GD5hA4RTm/Mrx2PU7z4bGYMB
	i8BzhcpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5eK-00000005Xc0-3dNy;
	Mon, 30 Nov 2026 17:58:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5eJ-00000005Xbe-193V
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 17:58:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 831F642DD5;
	Mon, 30 Nov 2026 17:58:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796061524;
	b=sFcdWnkb2f8VCXLGINFGuECJlxV5JsBbDALpm97nPtrT+T7pz86mFCkgmptwSV+xc4B+
	 m/9OqmerVJTqUMWh7WBSTvCvVmGnkjz4NLhr1/dpLWHOtCIqwqVQaLQxomuEWtvj6C+zL
	 rxF5upvrid0i45iyrLsANeLqvoqmiC8vLcUNQQcR4W0kIY8UQQERsRLEsXflNpQ3Gg8jo
	 U/Y/gAqKN7e69YxMkQQa0JsKfEocFhnI496+eDG9twJkynzezooZ6IT5Jpmz0r2S908zy
	 sCdq35lUDMv0CA6SnzH4dVYeZKdiLcr9Jsq7UE5QmN7X98OMzUPMqxtPpBDPqcZ1y3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796061524;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=vf/8fGRJcpcBeX4O4/qE6j1K7FoaiZUt0/B83gZzrTU=;
	b=PpIkXX6ghSxzoadzBcI+EWwUr0RV67U1T6aoTL6qFamYLgmedcrQ0aMkskssiRc/Npfh
	 qD2Fd3r+cdXZoDnIokhiwgAkwtoK6sanmNDRS4xbpOVsgk4Wot87Woyec6w6bFj/HyA0s
	 UE6J8W1aoi5j5TM19JZgytzy4IOtcai8uYdFuikG1W+aIchoQ+z39Z9YX7BI2jB3bgHDR
	 MaLli8ZydlB7aU3OQlaiXa+o3Mqi8VxPR2HQd9c7utrJektu6MJwlHtyqVsedZ7ssZUC4
	 6Ub2EirempXLnSIdTD8CU+Wys75Fz80UOfCwNQHcQ3lVkbpKDx/Zz6MBbyX6D3nxljQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 133CB1F000C1;
	Mon, 30 Nov 2026 17:58:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796061524;
	bh=vf/8fGRJcpcBeX4O4/qE6j1K7FoaiZUt0/B83gZzrTU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=jTVW5Y64U2MljZCFcZFQHq+PhAvoLddui9Y4xv+ILIQjwwtASPL+ad3hd2pp4cSaw
	 nXIHhz/tKl3BfjC9UBrl4r62OlmPMW3je7iwYVRoxLDGz9eQmOPFo0SBJd6DC7NbQ3
	 a9M7/d2aWU4FuMUT5zrz2R+FqiABsk4mSRXR42h6pzrPk9g2Pc3z6P+eC4ZrlwcofM
	 mEEyOau5fTy+Ontuv8dmD09f6C6hVjIR4mHFSowmp4FaO/SFLs3vYc42DMC8+72ewF
	 cQ7r3p+TJQ4CtcRnEcRi5oooWwCvDKs7M7GPJOU3foRL9/lJefBzxg3y4DiNsJQW4W
	 Av/aijcTY8jdA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 844A54E96B;
	Mon, 30 Nov 2026 17:58:39 +0000 (UTC)
From: Devin Armstrong via B4 Relay <devnull+darmstrong.tantalus.com@kernel.org>
Date: Mon, 30 Nov 2026 10:58:31 -0700
Subject: [PATCH v2] ubifs: Bound lpt_gc() retries when LPT GC makes no
 progress
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-lpt-gc-send-v2-1-01849f3f5d29@tantalus.com>
X-B4-Tracking: v=1; b=H4sIAEa5DWsC/23Myw6CMBCF4Vchs3ZMWy5VVr6HYVHLAE2wJZ1KN
 IR3t7J2+Z/kfBswRUcMbbFBpNWxCz6HOhVgJ+NHQtfnBiVUI6WqcF4SjhaZfI8lGTFQqRrSAvJ
 jiTS496Hdu9yT4xTi58BX+Vv/O6tEifS46rq6aNv09S0Zn8z84rMNT+j2ff8CNsjMQakAAAA=
To: Richard Weinberger <richard@nod.at>, 
 Zhihao Cheng <chengzhihao1@huawei.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 jpark@tantalus.com, Devin Armstrong <darmstrong@tantalus.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796061519; l=5604;
 i=darmstrong@tantalus.com; s=20261124; h=from:subject:message-id;
 bh=yUBqMZx3U77kiok7/yWMPo9hjv18OUHfGUotmzY4ioA=;
 b=WDZXgE1eC+XZ0XNq6aL8L7gqyTDxYSLnCAQC5uIbbT8oZ/MjM9B81efhgXoaeX1mnBr18PReX
 bbqoM99f6gdAwhqclNltaC8V8FlHmq87FZEquCaisLlh4sA7sQyIcOV
X-Developer-Key: i=darmstrong@tantalus.com; a=ed25519;
 pk=jD9P/SgqHx/uS8fXsiq6ZAlPE3b8spE6dAOF7r+On3Y=
X-Endpoint-Received: by B4 Relay for darmstrong@tantalus.com/20261124 with
 auth_id=1630
X-Original-From: Devin Armstrong <darmstrong@tantalus.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: darmstrong@tantalus.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Devin Armstrong <darmstrong@tantalus.com>

ubifs_lpt_start_commit() and ubifs_lpt_post_commit() call lpt_gc() in a
"while (need_write_all(c))" loop. If lpt_gc_lnum() cannot dirty every
node of the LEB it was given, that LEB's free + dirty space never
reaches leb_size, need_write_all() keeps returning 1, lpt_gc() keeps
selecting the same LEB, and the loop never ends.

One way to get there is the LPT scanning problem reported in the link
below: the 0xff padding at the end of an LPT commit followed by the
first bytes of the next commit's lsave node can form a valid-looking
node (the 16-bit CRC matches by chance). When this happens, a read-write
mount or remount spins in the kernel at 100% CPU and can't be killed.
Read-only mounts never commit, so they are not affected.

Track the LEB and its dirty space selected by lpt_gc() in the caller's
loop. If the same LEB is selected UBIFS_LPT_GC_MAX_RETRIES times in a
row with unchanged dirty space, return -EUCLEAN. Any pass that makes
progress changes the dirty space and restarts the count, so the normal
GC retry cycle is unaffected.

The error makes the commit fail, which puts UBIFS in read-only mode, so
the mount or remount fails with an error instead of hanging. This does
not repair the LPT, it only turns an endless loop into a failure.

Link: https://lore.kernel.org/linux-mtd/97ca7fe4-4ad4-edd1-e97a-1d540aeabe2d@huawei.com/
Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
Reviewed-by: Zhihao Cheng <chengzhihao1@huawei.com>
Signed-off-by: Devin Armstrong <darmstrong@tantalus.com>
---
Tested on a v7.0 based kernel (out-of-tree ubifs.ko built with this patch).
Remounting a volume with the linked issue as read-write now fails
immediately with -EUCLEAN and UBIFS goes read-only, instead of spinning 
in the kernel.

Also tested on a 4.19 based kernel on SPI NOR hardware with the same result.

On a healthy volume, 2 million commits of mixed xattr/utime workload
showed no change in behavior and no "LPT GC" errors.
---
Changes in v2:
- Add Fixes: tag (suggested by Sashiko)
- Reviewed-by from Zhihao Cheng
- No code changes
- Link to v1: https://lore.kernel.org/r/20261124-lpt-gc-send-v1-1-eb975487c6d5@tantalus.com
---
 fs/ubifs/lpt_commit.c | 51 +++++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 47 insertions(+), 4 deletions(-)

diff --git a/fs/ubifs/lpt_commit.c b/fs/ubifs/lpt_commit.c
index f2cb214581..1e583f070c 100644
--- a/fs/ubifs/lpt_commit.c
+++ b/fs/ubifs/lpt_commit.c
@@ -1140,14 +1140,39 @@ static int lpt_gc_lnum(struct ubifs_info *c, int lnum)
 	return 0;
 }
 
+/*
+ * Maximum number of times in a row 'lpt_gc()' may select the same LPT LEB
+ * without its dirty space changing, before LPT GC is considered stuck.
+ */
+#define UBIFS_LPT_GC_MAX_RETRIES 10
+
+/**
+ * struct lpt_gc_leb_retry - state for detecting LPT GC that makes no progress.
+ * @lnum: LEB selected by the previous 'lpt_gc()' call (-1 if none)
+ * @dirty: dirty space of @lnum when it was selected
+ * @count: number of consecutive times @lnum was selected with @dirty unchanged
+ *
+ * The caller keeps this on its stack for the duration of its GC loop.
+ */
+struct lpt_gc_leb_retry {
+	int lnum;
+	int dirty;
+	int count;
+};
+
 /**
  * lpt_gc - LPT garbage collection.
  * @c: UBIFS file-system description object
+ * @retry: LPT GC progress tracking, see 'struct lpt_gc_leb_retry'
  *
  * Select a LPT LEB for LPT garbage collection and call 'lpt_gc_lnum()'.
+ * If the same LEB keeps being selected and its dirty space does not change,
+ * the LPT is damaged and collecting it again cannot help, so give up instead
+ * of looping forever.
+ *
  * Returns %0 on success and a negative error code on failure.
  */
-static int lpt_gc(struct ubifs_info *c)
+static int lpt_gc(struct ubifs_info *c, struct lpt_gc_leb_retry *retry)
 {
 	int i, lnum = -1, dirty = 0;
 
@@ -1165,6 +1190,19 @@ static int lpt_gc(struct ubifs_info *c)
 	mutex_unlock(&c->lp_mutex);
 	if (lnum == -1)
 		return -ENOSPC;
+
+	if (lnum == retry->lnum && dirty == retry->dirty) {
+		if (++retry->count >= UBIFS_LPT_GC_MAX_RETRIES) {
+			ubifs_err(c, "LPT GC of LEB %d made no progress after %d attempts",
+				  lnum, retry->count);
+			return -EUCLEAN;
+		}
+	} else {
+		retry->count = 0;
+	}
+	retry->lnum = lnum;
+	retry->dirty = dirty;
+
 	return lpt_gc_lnum(c, lnum);
 }
 
@@ -1193,6 +1231,8 @@ int ubifs_lpt_start_commit(struct ubifs_info *c)
 		goto out;
 
 	if (c->check_lpt_free) {
+		struct lpt_gc_leb_retry retry = { .lnum = -1 };
+
 		/*
 		 * We ensure there is enough free space in
 		 * ubifs_lpt_post_commit() by marking nodes dirty. That
@@ -1202,7 +1242,7 @@ int ubifs_lpt_start_commit(struct ubifs_info *c)
 		c->check_lpt_free = 0;
 		while (need_write_all(c)) {
 			mutex_unlock(&c->lp_mutex);
-			err = lpt_gc(c);
+			err = lpt_gc(c, &retry);
 			if (err)
 				return err;
 			mutex_lock(&c->lp_mutex);
@@ -1315,14 +1355,17 @@ int ubifs_lpt_post_commit(struct ubifs_info *c)
 	err = lpt_tgc_end(c);
 	if (err)
 		goto out;
-	if (c->big_lpt)
+	if (c->big_lpt) {
+		struct lpt_gc_leb_retry retry = { .lnum = -1 };
+
 		while (need_write_all(c)) {
 			mutex_unlock(&c->lp_mutex);
-			err = lpt_gc(c);
+			err = lpt_gc(c, &retry);
 			if (err)
 				return err;
 			mutex_lock(&c->lp_mutex);
 		}
+	}
 out:
 	mutex_unlock(&c->lp_mutex);
 	return err;

---
base-commit: a5e0055eac837a1168c781653943d4a0d9920af3
change-id: 20261124-lpt-gc-send-3ea0fe326e70

Best regards,
-- 
Devin Armstrong <darmstrong@tantalus.com>



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
