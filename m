Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE587606A31D
	for <linux-mtd@archiver.kernel.org>; Tue, 15 Dec 2026 14:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zfUv36/Q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mf/P1EPs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=L0Gi2ZP2lDGFYYF7X7cyL5Sq4NLQzBa3wF56URjm9fA=; b=zfUv36/QMFXDo3ggt7ezy2wS6O
	GouPqDP7pk7qRuPYISeAlsR7LYaKSnfYZ3TM8ES16EPnMu1n1UVmLqQdeh1PCMf5JTg11X4F5tXLj
	UFKQsrQtCpXh68Zj6WsG6mdmGqGftLj0UmchI4FmXN5xCh57yj5zrQG4QguSgOjD0knr3jEV74nkm
	vv5BEqmiGOikxrFXzDcRXdILLS/SwFCDk6clkoczYzU4chyibYghW0r6vRCmeFhQiiNl+DHXXX3Od
	PHBza1tV6NsZvrzsFz9/1i9EhEmZ5QWigPZvF3PQAma4ky5gccztuls3skAyxEltQegmYbzdBC6Mv
	4zYAf73w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTT9-0000000ApzW-2La5;
	Tue, 15 Dec 2026 14:25:31 +0000
Received: from m16.mail.163.com ([220.197.31.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTT3-0000000ApvH-0CJ8
	for linux-mtd@lists.infradead.org;
	Tue, 15 Dec 2026 14:25:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=uM
	9rm8zFC9nrDlCZLKjnTBxceLPo6F9WgR+ZWF5ofuU=; b=mf/P1EPsgaJRJfmbIA
	r74gGIxR/9MMHtlF7qwOCos7CE+WkXsHnPCY/LZyWXPFf2XYn6ZkP51kFGVGH4uu
	T7XMWJZAm7i/kjfQsQQ7EcxnoJn2cLfN9zPS/vE+L76GdP8d8Q4zP77X9+NH31vF
	xJN0HIhsQw/3HTtrTYW2cqmkU=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3lwi5TSFr+IaVOQ--.55340S2;
	Tue, 15 Dec 2026 22:24:58 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: dwmw2@infradead.org,
	richard@nod.at
Cc: linux-mtd@lists.infradead.org
Subject: [PATCH] jffs2: avoid overflow in eraseblock node bounds check
Date: Tue, 15 Dec 2026 14:24:57 +0000
Message-Id: <20261215142457.1841813-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3lwi5TSFr+IaVOQ--.55340S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur1DZr1rWw43CF4rWr4xtFb_yoW8XrykpF
	Z5KFW3trs5K3y3u3ZYqFs5Z3WrZws8WF40qF1jqw1jy3y8KFn2gan0ka4j9ry8KrZ7CFWY
	9FWYyay5Zr1UWFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07ULiSLUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzxqksmshTbrsiwAA3Z
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_062525_615002_8646AA65 
X-CRM114-Status: GOOD (  11.43  )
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

The eraseblock scanner checks a node by adding its on-flash length to
the current offset. A crafted length can wrap that addition and pass the
eraseblock-end check. The scanner then accounts for the oversized node
and reaches BUG() in jffs2_scan_dirty_space() while mounting the image.

Compare the node length with the bytes remaining in the eraseblock so
the check cannot be bypassed by integer overflow.

Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: On the unpatched 0c2bc7e77f8a image, the crafted image reaches the
        BUG in jffs2_scan_dirty_space(). With the patch, mount returns -EIO
        without a BUG; a valid root-only image mounts successfully.
Reproducer: https://gist.github.com/shaos26/381b5f23946c7c44bec61409f48bfdea

fs/jffs2/scan.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/jffs2/scan.c b/fs/jffs2/scan.c
index 06e494797724..4c427a119d3a 100644
--- a/fs/jffs2/scan.c
+++ b/fs/jffs2/scan.c
@@ -777,7 +777,9 @@ static int jffs2_scan_eraseblock (struct jffs2_sb_info *c, struct jffs2_eraseblo
 			continue;
 		}
 
-		if (ofs + je32_to_cpu(node->totlen) > jeb->offset + c->sector_size) {
+		if (ofs - jeb->offset > c->sector_size ||
+		    je32_to_cpu(node->totlen) >
+				c->sector_size - (ofs - jeb->offset)) {
 			/* Eep. Node goes over the end of the erase block. */
 			pr_warn("Node at 0x%08x with length 0x%08x would run over the end of the erase block\n",
 				ofs, je32_to_cpu(node->totlen));
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
