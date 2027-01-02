Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84153606A31F
	for <linux-mtd@archiver.kernel.org>; Sat,  2 Jan 2027 07:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1fpUOOfG;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hctZco8i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3dMb/4wntQLXQngGKGdmZ8sFYEf59XGdlVN9JubOh/Q=; b=1fpUOOfG29TcnwUCR3pVFhPv5B
	hkIwPNhvE53kDqAItknJH6MW4C/aPkQzOOuRIUh8q+trNs99xA67GgdonLlWQ+wui6G1XrT4FZGND
	DLgEi/JWAn9an/LfnNZ0y4Bv+J6pngwPFDZFDaQMvZm1seAFh6u3B2PSkAlJkHkLV/mceDHy4Bucp
	E0tThrgJkatwPj/QWlBhuFxDCKXTHX++JuvEOuwFrzhWgLj6DfYS9MOa+mBIQiZxTEFsKW1PyKSM5
	MkmuPOSPxhNziz0XGOt46vvrJ+Mxz26V00e/c03ZthA1eDvhnbKETr7taQn9PKa4OHCEawEhtyE6g
	hX5ohrFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtYK-00000002DLW-0VHw;
	Sat, 02 Jan 2027 07:29:24 +0000
Received: from m16.mail.163.com ([117.135.210.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtYG-00000002DKz-2XiU
	for linux-mtd@lists.infradead.org;
	Sat, 02 Jan 2027 07:29:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=wR
	kOflrKq8kCBwWG3MH5UilteWn2QJStllnhRrPA1yM=; b=hctZco8iNRO3Lo4DYz
	z83iolb0JBQgGMkpx6tlEZQ7RcvMLpYpWIyyzZ/rxaRysibnpj4RHBnChItn7Dr5
	tjM9msuLgFGlrYNeIAp/SFKo7xOOj1n08AtdfsF8jJAAEvXWFntU0t0j8cOUtlHn
	HC6ls4mKGOB1xTUHHiMA54LAY=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD33zE0pzhroeawSg--.27409S2;
	Sat, 02 Jan 2027 15:28:53 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: richard@nod.at,
	chengzhihao1@huawei.com
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ubifs: avoid empty sleb->nodes dereference in GC
Date: Sat,  2 Jan 2027 15:28:49 +0800
Message-ID: <20270102072849.3209870-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD33zE0pzhroeawSg--.27409S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WF1rWw4kCFyrWr48CF18uFg_yoW8CF1fpa
	1rCa4Ygr4rGr4I9a42qFs7trWaqr4kJFZ8Kr15Aa4Syay3Cr4agw18Kw1Fgr45Aa18CF4U
	uF4jgr98Kw4UZw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jkjjgUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC3BXfc2s4pzWs5wAA3v
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_232921_352656_D0741D43 
X-CRM114-Status: GOOD (  10.19  )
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

In ubifs_garbage_collect_leb(), the free-LEB fast path is skipped when
LPT reports lp->free + lp->dirty != c->leb_size. On a corrupted or
crafted image where that LEB actually contains only empty space or
padding nodes, ubifs_scan() succeeds with an empty sleb->nodes list.
ubifs_assert() does not abort execution by default, so list_entry()
casts &sleb->nodes to struct ubifs_scan_node and reads snod->type out of
bounds past struct ubifs_scan_leb, triggering a slab-out-of-bounds read
and type confusion.

Replace the assertion-only check with an explicit list_empty() check
that logs the inconsistency and returns -EUCLEAN via out so the caller
handles the corruption safely (switching to read-only or failing
recovery mount).

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 fs/ubifs/gc.c |    9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/ubifs/gc.c b/fs/ubifs/gc.c
index 933c79b5cd6b..a2c81d728203 100644
--- a/fs/ubifs/gc.c
+++ b/fs/ubifs/gc.c
@@ -537,8 +537,13 @@ int ubifs_garbage_collect_leb(struct ubifs_info *c, struct ubifs_lprops *lp)
 	if (IS_ERR(sleb))
 		return PTR_ERR(sleb);
 
-	ubifs_assert(c, !list_empty(&sleb->nodes));
-	snod = list_entry(sleb->nodes.next, struct ubifs_scan_node, list);
+	if (list_empty(&sleb->nodes)) {
+		ubifs_err(c, "empty LEB %d (free %d, dirty %d)",
+			  lnum, lp->free, lp->dirty);
+		err = -EUCLEAN;
+		goto out;
+	}
+	snod = list_first_entry(&sleb->nodes, struct ubifs_scan_node, list);
 
 	if (snod->type == UBIFS_IDX_NODE) {
 		struct ubifs_gced_idx_leb *idx_gc;
-- 
2.43.0

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
