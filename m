Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C44606A326
	for <linux-mtd@archiver.kernel.org>; Tue, 15 Dec 2026 14:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i26UgQqr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YyP553oV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=o5t+TI0H3EP5oZibWcvBFeRmi1yeLkVHhrhR+xK5qOo=; b=i26UgQqrLF4y4UjkpZnVtwAniL
	gO/QTglF0Z81bY6Otn0u2yyhtJHZBMFRXZlh2/qgJNrDMVKa9k6dYYyYSeIEAWE43ovIPrj5NzzHC
	1lxB/AWJd0gtns3qLXVUs5KcXpMF0BAAUIu7DUfYLrN6GIqUCLMjGp6euWDICRXwbTvPSB7TB/JWp
	tSutfDMQFGlpdeFuxaXmf5HUUO8ru35uSj1ZRHO1lA7Fags/PgKqFau6qOBVtXspKeG9r4UZdkUtR
	vZ/vmIYPBhvIOorhYZfegSEfyEJJy8oW0UL7NWVKAxzrk/FgMMetOktoEUWce1QlAs/fMu4fJjvSO
	Rocr382w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTT7-0000000Apxe-1X02;
	Tue, 15 Dec 2026 14:25:29 +0000
Received: from m16.mail.163.com ([117.135.210.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTT2-0000000ApuQ-1Sza
	for linux-mtd@lists.infradead.org;
	Tue, 15 Dec 2026 14:25:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=cW
	Z3Q5ZW0ANh7885+hQdWxRq3eDZVq+zst3+bjBVS6k=; b=YyP553oVU1pEPP7T4O
	hRhL4ZzA+cqzwcmWwSlTIj/KtGQ2U3hCosicuSJu+rmywjpsKkNFKcfveVumX0U+
	uOITBRXA9QBRK+5o7w/TewUhdbdsYBSwhGXAU3yXWdcusAjJiReNG08zPqCZBinw
	Nj5jxU9OWDEyZxy3NSA+Me170=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3n4fETSFrblDTPA--.29444S2;
	Tue, 15 Dec 2026 22:25:09 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: dwmw2@infradead.org,
	richard@nod.at
Cc: linux-mtd@lists.infradead.org
Subject: [PATCH] jffs2: validate dirent name length against node length
Date: Tue, 15 Dec 2026 14:25:08 +0000
Message-Id: <20261215142508.1841878-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3n4fETSFrblDTPA--.29444S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJFWfZFWxWrykWw1kuF47twb_yoWrJFy3pF
	ZxGrW3tr45JrZ3Wrnagr4DA3W5Cr4rAFWIqrW7Jw1Sva1vvw1UtFZ8KryIvr10krs7Cw4Y
	vFs0k3W5JFyUtrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UljgxUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwWntWshTcXtGQAA3u
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_062524_818986_FCF19F2D 
X-CRM114-Status: GOOD (  13.90  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DIRENT scanner uses nsize as the strnlen() bound without first
checking that the node contains that many name bytes. A node whose
totlen covers only the fixed header can therefore make strnlen() read
past the scan buffer.

Check that the node contains exactly nsize name bytes and that nsize is
within the JFFS2 name limit before reading the name. Also reject a
DIRENT shorter than its fixed header in the eraseblock scanner.

Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: A KASAN kernel reports a slab-out-of-bounds read in strnlen() for a
        node with totlen 40 and nsize 254. The patched KASAN kernel rejects
        the node and mounts without a KASAN report; a valid 254-byte-name
        control image mounts successfully.
Reproducer: https://gist.github.com/shaos26/c478de4bb85bcb1611186a93e9f07f27

fs/jffs2/scan.c |   29 ++++++++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/fs/jffs2/scan.c b/fs/jffs2/scan.c
index 06e494797724..7a54efd5e7ce 100644
--- a/fs/jffs2/scan.c
+++ b/fs/jffs2/scan.c
@@ -448,7 +448,7 @@ static int jffs2_scan_eraseblock (struct jffs2_sb_info *c, struct jffs2_eraseblo
 				  unsigned char *buf, uint32_t buf_size, struct jffs2_summary *s) {
 	struct jffs2_unknown_node *node;
 	struct jffs2_unknown_node crcnode;
-	uint32_t ofs, prevofs, max_ofs;
+	u32 ofs, prevofs, max_ofs, totlen;
 	uint32_t hdr_crc, buf_ofs, buf_len;
 	int err;
 	int noise = 0;
@@ -817,6 +819,16 @@ static int jffs2_scan_eraseblock (struct jffs2_sb_info *c, struct jffs2_eraseblo
 			break;
 
 		case JFFS2_NODETYPE_DIRENT:
+			totlen = je32_to_cpu(node->totlen);
+			if (totlen < sizeof(struct jffs2_raw_dirent)) {
+				pr_warn("Dirent at 0x%08x has too short length 0x%x\n",
+					ofs, totlen);
+				err = jffs2_scan_dirty_space(c, jeb, PAD(totlen));
+				if (err)
+					return err;
+				ofs += PAD(totlen);
+				break;
+			}
 			if (buf_ofs + buf_len < ofs + je32_to_cpu(node->totlen)) {
 				buf_len = min_t(uint32_t, buf_size, jeb->offset + c->sector_size - ofs);
 				jffs2_dbg(1, "Fewer than %d bytes (dirent node) left to end of buf. Reading 0x%x at 0x%08x\n",
@@ -1051,6 +1085,7 @@ static int jffs2_scan_dirent_node(struct jffs2_sb_info *c, struct jffs2_eraseblo
 	struct jffs2_inode_cache *ic;
 	uint32_t checkedlen;
 	uint32_t crc;
+	u32 totlen;
 	int err;
 
 	jffs2_dbg(1, "%s(): Node at 0x%08x\n", __func__, ofs);
@@ -1068,6 +1103,17 @@ static int jffs2_scan_dirent_node(struct jffs2_sb_info *c, struct jffs2_eraseblo
 		return 0;
 	}
 
+	totlen = je32_to_cpu(rd->totlen);
+	if (totlen < sizeof(*rd) || rd->nsize > JFFS2_MAX_NAME_LEN ||
+	    totlen - sizeof(*rd) != rd->nsize) {
+		pr_notice("Dirent at 0x%08x has invalid length 0x%x for name length %u\n",
+			  ofs, totlen, rd->nsize);
+		err = jffs2_scan_dirty_space(c, jeb, PAD(totlen));
+		if (err)
+			return err;
+		return 0;
+	}
+
 	pseudo_random += je32_to_cpu(rd->version);
 
 	/* Should never happen. Did. (OLPC trac #4184)*/
@@ -1092,7 +1138,8 @@ static int jffs2_scan_dirent_node(struct jffs2_sb_info *c, struct jffs2_eraseblo
 		jffs2_free_full_dirent(fd);
 		/* FIXME: Why do we believe totlen? */
 		/* We believe totlen because the CRC on the node _header_ was OK, just the name failed. */
-		if ((err = jffs2_scan_dirty_space(c, jeb, PAD(je32_to_cpu(rd->totlen)))))
+		err = jffs2_scan_dirty_space(c, jeb, PAD(totlen));
+		if (err)
 			return err;
 		return 0;
 	}
@@ -1103,7 +1150,7 @@ static int jffs2_scan_dirent_node(struct jffs2_sb_info *c, struct jffs2_eraseblo
 	}
 
 	fd->raw = jffs2_link_node_ref(c, jeb, ofs | dirent_node_state(rd),
-				      PAD(je32_to_cpu(rd->totlen)), ic);
+				      PAD(totlen), ic);
 
 	fd->next = NULL;
 	fd->version = je32_to_cpu(rd->version);
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
