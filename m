Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DC8606A322
	for <linux-mtd@archiver.kernel.org>; Tue, 15 Dec 2026 14:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M8oXv3PF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bN8lO+rT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3twTd8sSGbUwgF22T/RD6LJQkicDDj6CJSk8zz8lUTk=; b=M8oXv3PF/+xzmpWy+zMaOQ2iKR
	51BMa1gVB3Mc8I3rJjHzVp3JcwStrKVgN7xnldL5r0P4d8/6w/P+2pr44XA5zVsq5shUAyFcotcIY
	ICzc0w7iAnrP+foJFaIjVUAtUY7QyHN8JF0rzYteIctaH0emvnqWigU6EgeHltNVKsdZkFAxZVA3A
	56wjoVUCKBBMQkBMIdgY0G8UIba/EyCPVVmydHFjYX4k2pSaqlz2PeOxyzLEeFf9icCp9DA9cCD6n
	G+CCBj4mTxeRTMsGV56mVjx7IEgUkfIcPzFfeedDdspBnq8p1bEKAwy4Jb+fKDmn0FloSkm1f5iIB
	InkNp4aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTT7-0000000Apxo-1z6f;
	Tue, 15 Dec 2026 14:25:29 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTT3-0000000ApvM-2ttb
	for linux-mtd@lists.infradead.org;
	Tue, 15 Dec 2026 14:25:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=iH
	zBqAP7raNRXdG/i13rJmUkOyQFmKZKzOrhCK1ZEf4=; b=bN8lO+rTwTRVe9IENL
	0+HRFoPQ6ZbrKuFIJA3AuBrooAKbB/YtVsNJ+Ish3YaLtEMk6pZTWkIgvl47wtlz
	S0GpbxnXD3XrMFvQwkFm7SIhsiGbSdlCmRcpmqjoLdJeffUtuQczR/qFVocXlTHt
	MawfDi/gFxeUUhnRqNZC5ND/U=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3X3XITSFrxlLTPA--.9497S2;
	Tue, 15 Dec 2026 22:25:12 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: dwmw2@infradead.org,
	richard@nod.at
Cc: linux-mtd@lists.infradead.org
Subject: [PATCH] jffs2: limit final-page reads to the inode size
Date: Tue, 15 Dec 2026 14:25:12 +0000
Message-Id: <20261215142512.1841898-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3X3XITSFrxlLTPA--.9497S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw43uF4kZw48Xw47Xr4rGrg_yoW8Zw4fpr
	98KF98Crs5J343urs3tFn8Zw1Fk3s3Way8WFWfGw4fuFZ5K3sYgw15ta4a9r1jqr48CrWI
	grZ5XFy3Z3WUJrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Udl19UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8giotmshTcjMwAAA3n
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_062526_188085_BBBD05B3 
X-CRM114-Status: GOOD (  12.55  )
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

jffs2_do_readpage_nolock() reads PAGE_SIZE bytes even when the folio
contains the end of the file. For a valid inode with size 0xffffffff,
the last page starts at 0xfffff000; adding PAGE_SIZE in
jffs2_read_inode_range() wraps its 32-bit end offset to zero, so the
folio can be marked uptodate without being filled. A read then returns
stale bytes from the reused folio.

Limit the read to the bytes remaining in i_size and zero the rest of the
folio before marking it uptodate.

Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: On the unpatched kernel, repeated reads of the last 4095 bytes
        return bytes from a freed tmpfs page sprayed with Z instead of the
        JFFS2 data A. With the patch, all 4095 bytes are A on every round.
Reproducer: https://gist.github.com/shaos26/80e2754db2ab91822be0c62fd32b11bd

fs/jffs2/file.c |   12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/fs/jffs2/file.c b/fs/jffs2/file.c
index 1e18d3a79840..0b4c168d2861 100644
--- a/fs/jffs2/file.c
+++ b/fs/jffs2/file.c
@@ -86,6 +86,9 @@ static int jffs2_do_readpage_nolock(struct inode *inode, struct folio *folio)
 	struct jffs2_inode_info *f = JFFS2_INODE_INFO(inode);
 	struct jffs2_sb_info *c = JFFS2_SB_INFO(inode->i_sb);
 	unsigned char *kaddr;
+	loff_t offset = folio_pos(folio);
+	loff_t isize = i_size_read(inode);
+	unsigned int len = 0;
 	int ret;
 
 	jffs2_dbg(2, "%s(): ino #%llu, page at offset 0x%lx\n",
@@ -94,10 +97,13 @@ static int jffs2_do_readpage_nolock(struct inode *inode, struct folio *folio)
 	BUG_ON(!folio_test_locked(folio));
 
 	kaddr = kmap_local_folio(folio, 0);
-	ret = jffs2_read_inode_range(c, f, kaddr, folio->index << PAGE_SHIFT,
-				     PAGE_SIZE);
-	kunmap_local(kaddr);
+	if (offset < isize)
+		len = min_t(loff_t, PAGE_SIZE, isize - offset);
+	ret = len ? jffs2_read_inode_range(c, f, kaddr, offset, len) : 0;
 
+	if (!ret && len < PAGE_SIZE)
+		memset(kaddr + len, 0, PAGE_SIZE - len);
+	kunmap_local(kaddr);
 	if (!ret)
 		folio_mark_uptodate(folio);
 
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
