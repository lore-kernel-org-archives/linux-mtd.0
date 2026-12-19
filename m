Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17060606A333
	for <linux-mtd@archiver.kernel.org>; Sat, 19 Dec 2026 13:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h/l2yU3A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZJRIEdB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y93xZKs8sdhlNC4V3Pec0HDfm1xhxr0ZteqAGdxqKJw=; b=h/l2yU3Ap6npt2sW+Vy1kH/+TH
	5qQGyTnlDaPoXl857r745uGJnB2qRSbmdLmihNVKsRy8vWeIuvD/oFJmhwPALZeSq/YVTQRAMyrvG
	5K40O5N4KTcDZYVmhY7fsQAsLU0YhvHpqy/kslr9kusoCjcA3jcwoCUspEwJNkeZ6x44JVBDuPNqs
	F1O6BLj/NwCbtQLEKwp0S2EQS09HEzbSIWxYNFzPb1jSVWCRLhmKWp8C3mZLx+9PLjnKNfRXy0IBb
	6w8XZ2fhmLbgiMfI2nq59XE5+nGT62MdwLNMTk7DCHC0qg/eAjrNLztUUPjd0IwixoFm+1mzlOOZx
	hVOAkJZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeuQI-00000004rp3-2jl6;
	Sat, 19 Dec 2026 13:24:30 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeuQE-00000004roN-3O4c
	for linux-mtd@lists.infradead.org;
	Sat, 19 Dec 2026 13:24:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 350B86140D;
	Sat, 19 Dec 2026 13:24:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AC531F000DB;
	Sat, 19 Dec 2026 13:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797686665;
	bh=Uu0n1odTX2oWBV/QC0e5S+H5tXGj2dk+S2yb17IslIQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PZJRIEdBq5Bn5eSZOBTV8F03uVX2fWxGRWul4LwuZ2+0gPameFkXl7a5PPVnX4VYJ
	 sqIcWQ3EmeR9iwF31KbiWUYqHDGHHfvcr3zXeGU7qgpFlXCtB6XB28tHP6b5o3rfJ9
	 cI68mT8k6WVfjtIrgVq/LarhuF4kRKsZsdXENV7ftaccxDKR0SnC2A2308a6NX1Wfh
	 ZJtprtPLQISrEIcBCRinsY/oP6AvZH6H+cd8j5g+Y+LQvm6EPlETuxZoYo9Is62Kng
	 QgYx20K4LiFzaI4vU9NunnyoXbQYSlzzREz1Mom35KeS6C5T4icnFVlrVVKL+W+3j4
	 TnTgyActU21FQ==
From: Sasha Levin <sashal@kernel.org>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: linux-mtd@lists.infradead.org
Subject: [PATCH 4/4] jffs2: keep jffs2_wbuf_recover() away from an inode being read in
Date: Sat, 19 Dec 2026 08:24:21 -0500
Message-ID: <20261219132421.2526174-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219132421.2526174-1-sashal@kernel.org>
References: <20261219132421.2526174-1-sashal@kernel.org>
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A failed write-buffer flush crashes the kernel when the buffer holds a
node of an inode that another task is reading in, for instance a file
looked up again after drop_caches:

  jffs2: jffs2_flush_wbuf(): Write failed with -5
  jffs2: error: (2689) jffs2_wbuf_recover: Inode #3 is in strange state 5!
  kernel BUG at fs/jffs2/wbuf.c:568!
  RIP: 0010:__jffs2_flush_wbuf+0x2f62/0x2f80
   jffs2_flash_writev+0x53d/0x1170
   jffs2_write_dnode+0x381/0xc40
   jffs2_write_inode_range+0x5a3/0xbb0
   jffs2_write_end+0x442/0x9c0

The reader takes wbuf_sem only around each flash read, so the recovery
can run while the reader holds pointers to raw node refs that the
recovery moves, and that are freed once their eraseblock is erased.

Hold wbuf_sem for read across jffs2_do_read_inode_internal(), read the
flash inside it with a new __jffs2_flash_read() that doesn't take
wbuf_sem again, and move the node of an inode in INO_STATE_READING as
for an inode that is not in core.

Found while reviewing a fix for a report from slockdep.

Fixes: 9bfeb691e75b ("[JFFS2] Switch to using an array of jffs2_raw_node_refs instead of a list.")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Applies on top of v3 of the jffs2 write-buffer recovery series:
https://lore.kernel.org/all/20261218011011.1668102-1-sashal@kernel.org/

 fs/jffs2/debug.c     |  2 +-
 fs/jffs2/os-linux.h  |  7 +++++++
 fs/jffs2/readinode.c | 41 ++++++++++++++++++++++++++++++-----------
 fs/jffs2/wbuf.c      | 30 ++++++++++++++++++++++++++++--
 4 files changed, 66 insertions(+), 14 deletions(-)

diff --git a/fs/jffs2/debug.c b/fs/jffs2/debug.c
index 0925caab23c4b..bff71d8c6404e 100644
--- a/fs/jffs2/debug.c
+++ b/fs/jffs2/debug.c
@@ -780,7 +780,7 @@ __jffs2_dbg_dump_node(struct jffs2_sb_info *c, uint32_t ofs)
 
 	printk(JFFS2_DBG_MSG_PREFIX " dump node at offset %#08x.\n", ofs);
 
-	ret = jffs2_flash_read(c, ofs, len, &retlen, (unsigned char *)&node);
+	ret = __jffs2_flash_read(c, ofs, len, &retlen, (unsigned char *)&node);
 	if (ret || (retlen != len)) {
 		JFFS2_ERROR("read %d bytes failed or short. ret %d, retlen %zd.\n",
 			len, ret, retlen);
diff --git a/fs/jffs2/os-linux.h b/fs/jffs2/os-linux.h
index bff2134d771d1..a3dde2f0dddeb 100644
--- a/fs/jffs2/os-linux.h
+++ b/fs/jffs2/os-linux.h
@@ -78,6 +78,9 @@ static inline void jffs2_init_inode_info(struct jffs2_inode_info *f)
 
 #define jffs2_flash_write(c, ofs, len, retlen, buf) jffs2_flash_direct_write(c, ofs, len, retlen, buf)
 #define jffs2_flash_read(c, ofs, len, retlen, buf) (mtd_read((c)->mtd, ofs, len, retlen, buf))
+#define __jffs2_flash_read(c, ofs, len, retlen, buf) (mtd_read((c)->mtd, ofs, len, retlen, buf))
+#define jffs2_wbuf_lock_read(c) ((void)(c))
+#define jffs2_wbuf_unlock_read(c) ((void)(c))
 #define jffs2_flush_wbuf_pad(c) ({ do{} while(0); (void)(c), 0; })
 #define jffs2_flush_wbuf_gc(c, i) ({ do{} while(0); (void)(c), (void) i, 0; })
 #define jffs2_write_nand_badblock(c,jeb,bad_offset) (1)
@@ -116,6 +119,10 @@ static inline void jffs2_init_inode_info(struct jffs2_inode_info *f)
 int jffs2_flash_writev(struct jffs2_sb_info *c, const struct kvec *vecs, unsigned long count, loff_t to, size_t *retlen, uint32_t ino);
 int jffs2_flash_write(struct jffs2_sb_info *c, loff_t ofs, size_t len, size_t *retlen, const u_char *buf);
 int jffs2_flash_read(struct jffs2_sb_info *c, loff_t ofs, size_t len, size_t *retlen, u_char *buf);
+int __jffs2_flash_read(struct jffs2_sb_info *c, loff_t ofs, size_t len, size_t *retlen,
+		       u_char *buf);
+void jffs2_wbuf_lock_read(struct jffs2_sb_info *c);
+void jffs2_wbuf_unlock_read(struct jffs2_sb_info *c);
 int jffs2_check_oob_empty(struct jffs2_sb_info *c, struct jffs2_eraseblock *jeb,int mode);
 int jffs2_check_nand_cleanmarker(struct jffs2_sb_info *c, struct jffs2_eraseblock *jeb);
 int jffs2_write_nand_cleanmarker(struct jffs2_sb_info *c, struct jffs2_eraseblock *jeb);
diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
index 1caabff9dc910..f3fe0a7973e47 100644
--- a/fs/jffs2/readinode.c
+++ b/fs/jffs2/readinode.c
@@ -82,7 +82,7 @@ static int check_node_data(struct jffs2_sb_info *c, struct jffs2_tmp_dnode_info
 
 		/* TODO: this is very frequent pattern, make it a separate
 		 * routine */
-		err = jffs2_flash_read(c, ofs, len, &retlen, buffer);
+		err = __jffs2_flash_read(c, ofs, len, &retlen, buffer);
 		if (err) {
 			JFFS2_ERROR("can not read %d bytes from 0x%08x, error code: %d.\n", len, ofs, err);
 			goto free_out;
@@ -658,8 +658,8 @@ static inline int read_direntry(struct jffs2_sb_info *c, struct jffs2_raw_node_r
 		int err;
 		int already = read - sizeof(*rd);
 
-		err = jffs2_flash_read(c, (ref_offset(ref)) + read,
-				rd->nsize - already, &read, &fd->name[already]);
+		err = __jffs2_flash_read(c, (ref_offset(ref)) + read,
+					 rd->nsize - already, &read, &fd->name[already]);
 		if (unlikely(read != rd->nsize - already) && likely(!err)) {
 			jffs2_free_full_dirent(fd);
 			JFFS2_ERROR("short read: wanted %d bytes, got %zd\n",
@@ -956,7 +956,7 @@ static int read_more(struct jffs2_sb_info *c, struct jffs2_raw_node_ref *ref,
 
 	dbg_readinode("read more %d bytes\n", to_read);
 
-	err = jffs2_flash_read(c, offs, to_read, &retlen, buf + *rdlen);
+	err = __jffs2_flash_read(c, offs, to_read, &retlen, buf + *rdlen);
 	if (err) {
 		JFFS2_ERROR("can not read %d bytes from 0x%08x, "
 			"error code: %d.\n", to_read, offs, err);
@@ -1042,7 +1042,7 @@ static int jffs2_get_inode_nodes(struct jffs2_sb_info *c, struct jffs2_inode_inf
 		dbg_readinode("read %d bytes at %#08x(%d).\n", len, ref_offset(ref), ref_flags(ref));
 
 		/* FIXME: point() */
-		err = jffs2_flash_read(c, ref_offset(ref), len, &retlen, buf);
+		err = __jffs2_flash_read(c, ref_offset(ref), len, &retlen, buf);
 		if (err) {
 			JFFS2_ERROR("can not read %d bytes from 0x%08x, error code: %d.\n", len, ref_offset(ref), err);
 			goto free_out;
@@ -1142,9 +1142,9 @@ static int jffs2_get_inode_nodes(struct jffs2_sb_info *c, struct jffs2_inode_inf
 	return err;
 }
 
-static int jffs2_do_read_inode_internal(struct jffs2_sb_info *c,
-					struct jffs2_inode_info *f,
-					struct jffs2_raw_inode *latest_node)
+static int __jffs2_do_read_inode_internal(struct jffs2_sb_info *c,
+					  struct jffs2_inode_info *f,
+					  struct jffs2_raw_inode *latest_node)
 {
 	struct jffs2_readinode_info rii;
 	uint32_t crc, new_size;
@@ -1218,7 +1218,8 @@ static int jffs2_do_read_inode_internal(struct jffs2_sb_info *c,
 		return 0;
 	}
 
-	ret = jffs2_flash_read(c, ref_offset(rii.latest_ref), sizeof(*latest_node), &retlen, (void *)latest_node);
+	ret = __jffs2_flash_read(c, ref_offset(rii.latest_ref), sizeof(*latest_node),
+				 &retlen, (void *)latest_node);
 	if (ret || retlen != sizeof(*latest_node)) {
 		JFFS2_ERROR("failed to read from flash: error %d, %zd of %zd bytes read\n",
 			ret, retlen, sizeof(*latest_node));
@@ -1274,8 +1275,9 @@ static int jffs2_do_read_inode_internal(struct jffs2_sb_info *c,
 				return -ENOMEM;
 			}
 
-			ret = jffs2_flash_read(c, ref_offset(rii.latest_ref) + sizeof(*latest_node),
-					       csize, &retlen, (char *)f->target);
+			ret = __jffs2_flash_read(c, ref_offset(rii.latest_ref) +
+						 sizeof(*latest_node),
+						 csize, &retlen, (char *)f->target);
 
 			if (ret || retlen != csize) {
 				if (retlen != csize)
@@ -1324,6 +1326,23 @@ static int jffs2_do_read_inode_internal(struct jffs2_sb_info *c,
 	return 0;
 }
 
+/*
+ * jffs2_wbuf_recover() moves the nodes in a write buffer that failed to
+ * flush and updates the in-core nodes that point to them, which it cannot
+ * do for the nodes collected here. Keep it out until the inode is built.
+ */
+static int jffs2_do_read_inode_internal(struct jffs2_sb_info *c,
+					struct jffs2_inode_info *f,
+					struct jffs2_raw_inode *latest_node)
+{
+	int ret;
+
+	jffs2_wbuf_lock_read(c);
+	ret = __jffs2_do_read_inode_internal(c, f, latest_node);
+	jffs2_wbuf_unlock_read(c);
+	return ret;
+}
+
 /* Scan the list of all nodes present for this ino, build map of versions, etc. */
 int jffs2_do_read_inode(struct jffs2_sb_info *c, struct jffs2_inode_info *f,
 			uint32_t ino, struct jffs2_raw_inode *latest_node)
diff --git a/fs/jffs2/wbuf.c b/fs/jffs2/wbuf.c
index b9409be0c04bf..fd4bdbec4f270 100644
--- a/fs/jffs2/wbuf.c
+++ b/fs/jffs2/wbuf.c
@@ -605,6 +605,7 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 								      (void *)(buf?:c->wbuf) + (ref_offset(raw) - start));
 			} else if (unlikely(state != INO_STATE_PRESENT &&
 					    state != INO_STATE_CHECKEDABSENT &&
+					    state != INO_STATE_READING &&
 					    state != INO_STATE_CLEARING &&
 					    state != INO_STATE_GC)) {
 				JFFS2_ERROR("Inode #%u is in strange state %d!\n", ic->ino, state);
@@ -1054,7 +1055,9 @@ int jffs2_flash_write(struct jffs2_sb_info *c, loff_t ofs, size_t len,
 /*
 	Handle readback from writebuffer and ECC failure return
 */
-int jffs2_flash_read(struct jffs2_sb_info *c, loff_t ofs, size_t len, size_t *retlen, u_char *buf)
+/* Called with wbuf_sem held, or with alloc_sem held, which keeps the wbuf as it is */
+int __jffs2_flash_read(struct jffs2_sb_info *c, loff_t ofs, size_t len, size_t *retlen,
+		       u_char *buf)
 {
 	loff_t	orbf = 0, owbf = 0, lwbf = 0;
 	int	ret;
@@ -1063,7 +1066,6 @@ int jffs2_flash_read(struct jffs2_sb_info *c, loff_t ofs, size_t len, size_t *re
 		return mtd_read(c->mtd, ofs, len, retlen, buf);
 
 	/* Read flash */
-	down_read(&c->wbuf_sem);
 	ret = mtd_read(c->mtd, ofs, len, retlen, buf);
 
 	if ( (ret == -EBADMSG || ret == -EUCLEAN) && (*retlen == len) ) {
@@ -1110,6 +1112,30 @@ int jffs2_flash_read(struct jffs2_sb_info *c, loff_t ofs, size_t len, size_t *re
 		memcpy(buf+orbf,c->wbuf+owbf,lwbf);
 
 exit:
+	return ret;
+}
+
+void jffs2_wbuf_lock_read(struct jffs2_sb_info *c)
+{
+	if (jffs2_is_writebuffered(c))
+		down_read(&c->wbuf_sem);
+}
+
+void jffs2_wbuf_unlock_read(struct jffs2_sb_info *c)
+{
+	if (jffs2_is_writebuffered(c))
+		up_read(&c->wbuf_sem);
+}
+
+int jffs2_flash_read(struct jffs2_sb_info *c, loff_t ofs, size_t len, size_t *retlen, u_char *buf)
+{
+	int ret;
+
+	if (!jffs2_is_writebuffered(c))
+		return mtd_read(c->mtd, ofs, len, retlen, buf);
+
+	down_read(&c->wbuf_sem);
+	ret = __jffs2_flash_read(c, ofs, len, retlen, buf);
 	up_read(&c->wbuf_sem);
 	return ret;
 }
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
