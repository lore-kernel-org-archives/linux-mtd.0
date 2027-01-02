Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77EF606A31F
	for <linux-mtd@archiver.kernel.org>; Sat,  2 Jan 2027 07:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WXZlNGSh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qNDdOlYY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Vyjn6ft6ERF1uA+dv38yVPlEs48TdvEPfGRbnZts+vk=; b=WXZlNGShQvZGZw3baOPcWdd4Rh
	7mksc9Hp3JZrfkXZGMXIbnVtlHzMuO/Iv3HFmidqzVoFfws4Y4jmjdYLkJV2I5e9jlxs5mBSho67C
	XqvX/UM+GVLZOWInXb+HgGp0IH/00CetIHVwJpiKgNyCjW7ahXKGJiEjfUsah9nXrTzbr9gw6j+U+
	2fW7aeWw3T3iUFlCZY6U4RgqEcwGqlBdyYWeMjaDbLIdPHSixBga1lXCY7sUkNEAmdeEOp7X69Jim
	geF7RxQtjc/+y3ieChK9kSKE8zsrNP6roPef8uRdoqTQK6KZhu0YMVb8dv+/2rTgEyV5gkCXGQmS1
	Qdl/BIJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtgA-00000002Dej-0wNc;
	Sat, 02 Jan 2027 07:37:30 +0000
Received: from m16.mail.163.com ([117.135.210.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtg5-00000002DeM-3OOp
	for linux-mtd@lists.infradead.org;
	Sat, 02 Jan 2027 07:37:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=z6
	s59DxvqElmh7SuuR4lYbK3ewFT5rU5seECh8zLY/8=; b=qNDdOlYYGrIlqCsH2C
	noYQgC04QRLUwB/Qp89o2B6i57E8uQM1VMP2U1BqRkvRWObgHyDx1XhkiTbyxnyU
	BHa+qqDsghskEgDF9ItZP1doxK2K/vDHwdUFzl0jXquHoDvJjHi60z8eLq/ftlLl
	locikEU8G9mMJmCUc3BNV5n7A=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wBnbpcbqThrXboBSA--.15688S2;
	Sat, 02 Jan 2027 15:36:59 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: dwmw2@infradead.org,
	richard@nod.at
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] jffs2: use per-call buffers in jffs2_compress()
Date: Sat,  2 Jan 2027 15:36:58 +0800
Message-ID: <20270102073658.3214610-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wBnbpcbqThrXboBSA--.15688S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Jry8Wrykur1kCryftF4kXrb_yoW7GFyfp3
	sxGry3tF48XFnrXrs5Jr48KrySgrW0gF4jgr4xt34ayF4Fqr97Xw18t3s2vrW5JrZaqw1v
	ya1UJr15Jw4UXF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jZF4iUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+BtZ7Gs4qRuPyQAA3x
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_233727_747122_EC48A4EA 
X-CRM114-Status: GOOD (  14.15  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In JFFS2_COMPR_MODE_SIZE and JFFS2_COMPR_MODE_FAVOURLZO,
jffs2_compress() stores scratch output buffers on the shared struct
jffs2_compressor and drops jffs2_compressor_list_lock while freeing,
allocating, and compressing into this->compr_buf. Concurrent writers
and GC threads can race on the same pointer, causing double-free,
use-after-free, NULL dereferences, data corruption, or memory leaks.

Allocate per-call work_buf and best_buf buffers with GFP_NOFS (avoiding
recursive reclaim under f->sem), swap them when a better compression
result is found, and remove the now-unused compr_buf and compr_buf_size
fields from struct jffs2_compressor.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; not tested on real hardware.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 fs/jffs2/compr.c | 48 +++++++++++++++++-------------------------------
 fs/jffs2/compr.h |  2 --
 2 files changed, 17 insertions(+), 33 deletions(-)

diff --git a/fs/jffs2/compr.c b/fs/jffs2/compr.c
index 764f19d..baac8f3 100644
--- a/fs/jffs2/compr.c
+++ b/fs/jffs2/compr.c
@@ -152,7 +152,7 @@ uint16_t jffs2_compress(struct jffs2_sb_info *c, struct jffs2_inode_info *f,
 	int ret = JFFS2_COMPR_NONE;
 	int mode, compr_ret;
 	struct jffs2_compressor *this, *best=NULL;
-	unsigned char *output_buf = NULL, *tmp_buf;
+	unsigned char *work_buf, *best_buf;
 	uint32_t orig_slen, orig_dlen;
 	uint32_t best_slen=0, best_dlen=0;
 
@@ -172,38 +172,25 @@ uint16_t jffs2_compress(struct jffs2_sb_info *c, struct jffs2_inode_info *f,
 	case JFFS2_COMPR_MODE_FAVOURLZO:
 		orig_slen = *datalen;
 		orig_dlen = *cdatalen;
+		work_buf = kmalloc(orig_slen, GFP_NOFS);
+		best_buf = kmalloc(orig_slen, GFP_NOFS);
+		if (!work_buf || !best_buf) {
+			pr_warn("No memory for compressor allocation. (%d bytes)\n",
+				orig_slen);
+			kfree(work_buf);
+			kfree(best_buf);
+			break;
+		}
 		spin_lock(&jffs2_compressor_list_lock);
 		list_for_each_entry(this, &jffs2_compressor_list, list) {
 			/* Skip decompress-only backwards-compatibility and disabled modules */
-			if ((!this->compress)||(this->disabled))
+			if (!this->compress || this->disabled)
 				continue;
-			/* Allocating memory for output buffer if necessary */
-			if ((this->compr_buf_size < orig_slen) && (this->compr_buf)) {
-				spin_unlock(&jffs2_compressor_list_lock);
-				kfree(this->compr_buf);
-				spin_lock(&jffs2_compressor_list_lock);
-				this->compr_buf_size=0;
-				this->compr_buf=NULL;
-			}
-			if (!this->compr_buf) {
-				spin_unlock(&jffs2_compressor_list_lock);
-				tmp_buf = kmalloc(orig_slen, GFP_KERNEL);
-				spin_lock(&jffs2_compressor_list_lock);
-				if (!tmp_buf) {
-					pr_warn("No memory for compressor allocation. (%d bytes)\n",
-						orig_slen);
-					continue;
-				}
-				else {
-					this->compr_buf = tmp_buf;
-					this->compr_buf_size = orig_slen;
-				}
-			}
 			this->usecount++;
 			spin_unlock(&jffs2_compressor_list_lock);
 			*datalen  = orig_slen;
 			*cdatalen = orig_dlen;
-			compr_ret = this->compress(data_in, this->compr_buf, datalen, cdatalen);
+			compr_ret = this->compress(data_in, work_buf, datalen, cdatalen);
 			spin_lock(&jffs2_compressor_list_lock);
 			this->usecount--;
 			if (!compr_ret) {
@@ -212,22 +199,23 @@ uint16_t jffs2_compress(struct jffs2_sb_info *c, struct jffs2_inode_info *f,
 					best_dlen = *cdatalen;
 					best_slen = *datalen;
 					best = this;
+					swap(work_buf, best_buf);
 				}
 			}
 		}
 		if (best_dlen) {
 			*cdatalen = best_dlen;
 			*datalen  = best_slen;
-			output_buf = best->compr_buf;
-			best->compr_buf = NULL;
-			best->compr_buf_size = 0;
 			best->stat_compr_blocks++;
 			best->stat_compr_orig_size += best_slen;
 			best->stat_compr_new_size  += best_dlen;
 			ret = best->compr;
-			*cpage_out = output_buf;
+			*cpage_out = best_buf;
+			best_buf = NULL;
 		}
 		spin_unlock(&jffs2_compressor_list_lock);
+		kfree(work_buf);
+		kfree(best_buf);
 		break;
 	case JFFS2_COMPR_MODE_FORCELZO:
 		ret = jffs2_selected_compress(JFFS2_COMPR_LZO, data_in,
@@ -306,8 +294,6 @@ int jffs2_register_compressor(struct jffs2_compressor *comp)
 		pr_warn("NULL compressor name at registering JFFS2 compressor. Failed.\n");
 		return -1;
 	}
-	comp->compr_buf_size=0;
-	comp->compr_buf=NULL;
 	comp->usecount=0;
 	comp->stat_compr_orig_size=0;
 	comp->stat_compr_new_size=0;
diff --git a/fs/jffs2/compr.h b/fs/jffs2/compr.h
index 3716b6b..42ec8ac 100644
--- a/fs/jffs2/compr.h
+++ b/fs/jffs2/compr.h
@@ -56,8 +56,6 @@ struct jffs2_compressor {
 			  uint32_t cdatalen, uint32_t datalen);
 	int usecount;
 	int disabled;		/* if set the compressor won't compress */
-	unsigned char *compr_buf;	/* used by size compr. mode */
-	uint32_t compr_buf_size;	/* used by size compr. mode */
 	uint32_t stat_compr_orig_size;
 	uint32_t stat_compr_new_size;
 	uint32_t stat_compr_blocks;

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
