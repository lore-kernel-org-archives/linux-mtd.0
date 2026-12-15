Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04ADD606A327
	for <linux-mtd@archiver.kernel.org>; Tue, 15 Dec 2026 14:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=topGYwlB;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OCiyuOvX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=i33/7OrC7V/KnR//eQVbsGDTsZnVGa3j+Ka+8UrNu28=; b=topGYwlB0JAFy2ADQfiE4vdbQU
	/yo6B2SYIvrvfZrSlxlwfpxVoN5smwfnJPwHfzR+O5wrYT2P3L0OF49p9rM9sE+X+tDb8YnB4rm7n
	2t4SkmU7BNKEWHQjk5ghXGIi72A9HOVGuPS3UAYwGju+uKQ9fB8R3Di818LiqUsimAWTr4DvFGs70
	0NFsTsRpgshnFcr6v50dg3Rl+1NWCCuE1OnLVy+Nx8SXWi1wFidKgmMt5GwZj7LInQPGkb779MN2o
	S+3dfoS0PzrR/oOEPzS6uGpCk21fkABE7YAl85Sjti+dSnzayeUQKUQQBVwxKYTi0HZHCPmBxWbfK
	BiRqoX/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTT5-0000000Apwf-0oAy;
	Tue, 15 Dec 2026 14:25:27 +0000
Received: from m16.mail.163.com ([117.135.210.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTT0-0000000ApuH-4BY6
	for linux-mtd@lists.infradead.org;
	Tue, 15 Dec 2026 14:25:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=2H
	g6OqieHa6mATkcxAYf8vC7DaJpE3FXAw2IE/Jqyaw=; b=OCiyuOvXiLTFSXDDnx
	mUfVeutiymxlmZhmhBYWU0s6PjN2HS7lXlDoQku6iuUMJtqIgAdNyiemv7PtXrs+
	DWUXYD56fkfm0QbSQola7G8vpgU6/Y40/zw9B1B+36gSmGdYvtg1MTUM6UbjPpHq
	hLPJQKHEMV7EQaEW2NC8bBXY8=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3P6m9TSFrtErTPA--.15817S2;
	Tue, 15 Dec 2026 22:25:01 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: dwmw2@infradead.org,
	richard@nod.at
Cc: linux-mtd@lists.infradead.org
Subject: [PATCH] jffs2: reject undersized XATTR nodes during scan
Date: Tue, 15 Dec 2026 14:25:00 +0000
Message-Id: <20261215142500.1841838-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3P6m9TSFrtErTPA--.15817S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zr13Wry5GryfGry8CFy7GFg_yoW8ArWxpF
	Zagr4ay395ta4fWwnaqFs5Cw15Cr4rJFWjgr47XrySva18tw1qvas0g340vr10grs7G3yj
	9rs5KF13Jr1UGrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UYJmUUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8R2ls2shTb28qQAA3V
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_062523_505024_2B7D9BBF 
X-CRM114-Status: GOOD (  10.25  )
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

A JFFS2 XATTR node can advertise a total length smaller than struct
jffs2_raw_xattr. The scanner passes it to jffs2_scan_xattr_node(), which
checks a CRC over the fixed-size structure. When the node ends at the
scan-buffer boundary, that read goes beyond the buffer.

Reject a node shorter than its fixed header before calling the XATTR
scanner, and account for the rejected bytes as dirty space.

Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: A KASAN kernel reports a slab-out-of-bounds read in crc32_le for the
        malformed XATTR image. The patched KASAN kernel reports the short
        node, mounts without a KASAN report, and also mounts the valid XATTR
        control image.
Reproducer: https://gist.github.com/shaos26/6ffaf4713727d392536346780ddf8991

fs/jffs2/scan.c |   11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/jffs2/scan.c b/fs/jffs2/scan.c
index 06e494797724..287cf862dba4 100644
--- a/fs/jffs2/scan.c
+++ b/fs/jffs2/scan.c
@@ -835,6 +847,17 @@ static int jffs2_scan_eraseblock (struct jffs2_sb_info *c, struct jffs2_eraseblo
 
 #ifdef CONFIG_JFFS2_FS_XATTR
 		case JFFS2_NODETYPE_XATTR:
+			if (je32_to_cpu(node->totlen) <
+			    sizeof(struct jffs2_raw_xattr)) {
+				pr_warn("XATTR at 0x%08x has too short length 0x%x\n",
+					ofs, je32_to_cpu(node->totlen));
+				err = jffs2_scan_dirty_space(c, jeb,
+							     PAD(je32_to_cpu(node->totlen)));
+				if (err)
+					return err;
+				ofs += PAD(je32_to_cpu(node->totlen));
+				break;
+			}
 			if (buf_ofs + buf_len < ofs + je32_to_cpu(node->totlen)) {
 				buf_len = min_t(uint32_t, buf_size, jeb->offset + c->sector_size - ofs);
 				jffs2_dbg(1, "Fewer than %d bytes (xattr node) left to end of buf. Reading 0x%x at 0x%08x\n",
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
