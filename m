Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF05606A334
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 13:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H4+QCO7B;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICQUWG8h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sk2w2x95uKVKEpppQtAskJideKjYsQHlrM302fd4c2M=; b=H4+QCO7B+wAvA+Nnp7zTYaT7uk
	sDv5A/y8b4M2rB3ayOY2ULhtmfdOTt/ieKBaiFG6VQ/7THvmzWbKIG9Op0oRW4jGs/UHOCnfHPgCi
	QREX0ae7uWCRRQeHwzfmmqJxqlDdhgGZmTsmq40BIrpR8EUbeaXMpZ4TfZivl6+qx0c7mRWbyytIY
	wcl4GAXt9Q6Z8+ZvbNey02QkIlVfZTqfbeiP5gTpaulzLPEoSvdUracxnWqmneZdgiILb59sd4uKI
	CQ9ZraEnDPj6sG/LlFMb0fqf4/FjDScdZPoGOQ7ZkA2h0E+QlbzapmgxtrT8GPGgRzE10OITVj9xe
	iCS0Icgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB9S-0000000GpH5-0Dj3;
	Thu, 17 Dec 2026 13:04:06 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB9Q-0000000GpGh-41e4
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 13:04:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 202356245C;
	Thu, 17 Dec 2026 13:04:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A01D1F01567;
	Thu, 17 Dec 2026 13:04:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512643;
	bh=Qv2AElpHv9GTo+U1ACBlp365o7K1iz2rAaKCAwp+vF0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ICQUWG8hpf9yUW+lvGXoLjv+CzHSMGFi0PSvMXfh8ARrhlkRwSQhIV5bhNTQFU162
	 1xnxcZCYWT7RG3Dar2KVp25SJAw7INE78A7ZAhFVWpxvgOxabFDHu5/uEz36aR10Nz
	 FdpienYRs50LTnQCozkWVJkTaKAyjEPOPdk8u8O4dROqgswP0TPuQbWtcqrfwxUItQ
	 kiJxFfgQk+bVzHWRzewwkO+I9ruAFMGQpK7TiznSPfVJ4t77pi4xV3jNWwmosv3Ly5
	 j0g/emg7feVb4JywvgJE4b8GzIc1eXqcrfof10U/m8iQcFFpjZdnJzCfy6b0vuUAXO
	 PtBHKfAetvWhg==
From: Sasha Levin <sashal@kernel.org>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: linux-mtd@lists.infradead.org
Subject: [PATCH v2 2/2] jffs2: don't BUG() in jffs2_wbuf_recover() for an inode being created
Date: Thu, 17 Dec 2026 08:04:01 -0500
Message-ID: <20261217130401.2741020-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217130401.2741020-1-sashal@kernel.org>
References: <20261217130401.2741020-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Creating a file, directory, symlink or device node on jffs2 over NAND
crashes the kernel when a failed page program makes the write buffer
recovery move the metadata node of the new inode. jffs2_wbuf_recover()
copies the buffered nodes to another eraseblock and, for every node of
an in-core inode, gets the inode with jffs2_gc_fetch_inode() to point
its in-core node at the new copy. jffs2_new_inode() hashes a new inode
with insert_inode_locked(), and the inode stays I_NEW and I_CREATING
until d_instantiate_new(), but its metadata node is written before that.
iget_locked() returns NULL for such an inode, and the recovery hits
BUG():

  jffs2: jffs2_flush_wbuf(): Write failed with -5
  jffs2: error: (242) jffs2_wbuf_recover: Failed to iget() ino #1451, err -12
  kernel BUG at fs/jffs2/wbuf.c:489!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  CPU: 2 UID: 0 PID: 242 Comm: guest-create.sh Not tainted 7.4.0-rc7+ #1 PREEMPT(full)
  RIP: 0010:__jffs2_flush_wbuf+0x2c62/0x2d40
  Call Trace:
   <TASK>
   jffs2_flash_writev+0x53d/0x1170
   jffs2_write_dirent+0x4ca/0xe10
   jffs2_do_create+0x5e9/0xc10
   jffs2_create+0x1b9/0x300
   lookup_open+0xac7/0x1230
   path_openat+0x539/0x16e0
   do_file_open+0x197/0x360
   do_sys_openat2+0x95/0x110
   __x64_sys_openat+0xf3/0x120
   do_syscall_64+0x15d/0x480
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

The task dies with the alloc_sem held, so every later write to the
filesystem hangs. Here the creating task ran the recovery itself while
writing the directory entry. The garbage collector and any other writer
that flushes the buffer while a create is in progress hit the same
BUG(). Waiting for the inode does not work either, since its creator can
be the recovering task itself or can be waiting for the alloc_sem that
task holds. Before commit c2b6d621c4ff ("new primitive:
discard_new_inode()"), iget_locked() did wait there.

Look up an inode that is being created with find_inode_nowait() and
take a reference to it without waiting for I_NEW to clear. Its metadata
node is the only node of it that the recovery has to update, and
f->metadata points to it, so the update is the same as for any other
inode. The reference keeps the inode alive if its creation fails in the
meantime. All other inodes are still fetched with jffs2_gc_fetch_inode().

jffs2_symlink() set f->metadata only after copying the link target, and
if that copy failed, it released the alloc_sem with the node written and
f->metadata unset. A recovery at that point would find the inode without
its node and hit the BUG_ON() in jffs2_incore_replace_raw(). Set
f->metadata right after the node is written. On that error path the
full_dnode is now freed with the inode, where it used to leak.

Found while testing a fix for a report from slockdep.

Fixes: e72e6497e748 ("jffs2: Fix NFS race by using insert_inode_locked()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
New in v2.

 fs/jffs2/dir.c  | 10 ++++++----
 fs/jffs2/wbuf.c | 34 +++++++++++++++++++++++++++++++++-
 2 files changed, 39 insertions(+), 5 deletions(-)

diff --git a/fs/jffs2/dir.c b/fs/jffs2/dir.c
index 23813f1912818..38b984fe31016 100644
--- a/fs/jffs2/dir.c
+++ b/fs/jffs2/dir.c
@@ -355,6 +355,12 @@ static int jffs2_symlink (const struct mnt_idmap *idmap, struct inode *dir_i,
 		goto fail;
 	}
 
+	/*
+	 * No data here. Only a metadata node, which will be
+	 * obsoleted by the first data write
+	 */
+	f->metadata = fn;
+
 	/* We use f->target field to store the target path. */
 	f->target = kmemdup(target, targetlen + 1, GFP_KERNEL);
 	if (!f->target) {
@@ -369,10 +375,6 @@ static int jffs2_symlink (const struct mnt_idmap *idmap, struct inode *dir_i,
 	jffs2_dbg(1, "%s(): symlink's target '%s' cached\n",
 		  __func__, (char *)f->target);
 
-	/* No data here. Only a metadata node, which will be
-	   obsoleted by the first data write
-	*/
-	f->metadata = fn;
 	mutex_unlock(&f->sem);
 
 	jffs2_complete_reservation(c);
diff --git a/fs/jffs2/wbuf.c b/fs/jffs2/wbuf.c
index 7ada419603f0c..32c0e82f560c2 100644
--- a/fs/jffs2/wbuf.c
+++ b/fs/jffs2/wbuf.c
@@ -226,6 +226,38 @@ static struct jffs2_raw_node_ref **jffs2_incore_replace_raw(struct jffs2_sb_info
 	return NULL;
 }
 
+static int jffs2_match_creating(struct inode *inode, u64 ino, void *data)
+{
+	if (inode->i_ino != ino)
+		return 0;
+
+	guard(spinlock)(&inode->i_lock);
+	if ((inode_state_read(inode) & (I_CREATING | I_FREEING | I_WILL_FREE)) !=
+	    I_CREATING)
+		return 0;
+	__iget(inode);
+	return 1;
+}
+
+/*
+ * A new inode stays I_CREATING until d_instantiate_new(), but its metadata
+ * node can be in the wbuf before that. iget() fails for it, and waiting for
+ * I_NEW to clear could deadlock: the creator may be this task, or it may be
+ * waiting for the alloc_sem we hold.
+ */
+static struct jffs2_inode_info *jffs2_wbuf_fetch_inode(struct jffs2_sb_info *c,
+						       u32 ino, int unlinked)
+{
+	struct inode *inode;
+
+	inode = find_inode_nowait(OFNI_BS_2SFFJ(c), ino, jffs2_match_creating,
+				  NULL);
+	if (inode)
+		return JFFS2_INODE_INFO(inode);
+
+	return jffs2_gc_fetch_inode(c, ino, unlinked);
+}
+
 #ifdef CONFIG_JFFS2_FS_WBUF_VERIFY
 static int jffs2_verify_write(struct jffs2_sb_info *c, unsigned char *buf,
 			      uint32_t ofs)
@@ -481,7 +513,7 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 			spin_unlock(&c->erase_completion_lock);
 			if (f)
 				jffs2_gc_release_inode(c, f);
-			f = jffs2_gc_fetch_inode(c, ino, unlinked);
+			f = jffs2_wbuf_fetch_inode(c, ino, unlinked);
 			if (IS_ERR(f)) {
 				/* Should never happen; it _must_ be present */
 				JFFS2_ERROR("Failed to iget() ino #%u, err %ld\n",
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
