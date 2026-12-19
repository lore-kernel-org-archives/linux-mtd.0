Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F23606A32F
	for <linux-mtd@archiver.kernel.org>; Sat, 19 Dec 2026 13:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rXzzXCC4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESYJGSbp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2hQVquNt+B3CVlYBmrdqxto379MhM2SyCUZvlZvN7gk=; b=rXzzXCC40qs3N2Lf+INosJLqjF
	usutZOspEBLGVyebDP+li8gK1DzPE8HOZ/oojV7w6JzVv2dD4kNOBwyhIyyU61qMDzlEkoRexMiqZ
	ENJbqXbeoBUunZs1Q1PFwnZbJfR2FI91MNmuhC8O00JWWEzPM3JpFxCEHJ6lhmPOHQGTiVVjz0NdV
	Y6iY1RwPN/oafCkzu72QsoSQ96MgrTEnOd2Yig4SYRagabNs4Ztylm6bi1YKtS8FRta7vuzLheZkE
	9r0TnR4LqzFxwUH+DT5BD6N2xQpE9M6bIhiE11PsLdi1ZDxzA8SdOyXWgchRb253dL90n9Rh7wJIG
	q+LrNzyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeuQE-00000004roP-3IfZ;
	Sat, 19 Dec 2026 13:24:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeuQD-00000004rns-0drW
	for linux-mtd@lists.infradead.org;
	Sat, 19 Dec 2026 13:24:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 361036123F;
	Sat, 19 Dec 2026 13:24:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 809621F000D9;
	Sat, 19 Dec 2026 13:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797686663;
	bh=+CdlnOgZkg3ukMyaO5lN5Qg/lfLB2IfJA3MuedmdJuE=;
	h=From:To:Cc:Subject:Date;
	b=ESYJGSbpe3uL7UgPc6i0E5TFNALy+Jjnq4TUNfSdpS+eqepFoVutnVf5yBqnZkTwW
	 JfK9f66tTIxxbfn+OUS77eOE3E+Y7IDt8GGrl36vivu10ffn9XToNBJuBzgAeSb0V3
	 7f6UMy7UuVO+OEnkXg9GBPkoFHnnQSb6az9LnnQm7XraINnKWySX/gr8x3uvgmjBNN
	 iN8MQpWUTdHPcyu6yA4sXIledAGgyh7ACJTglb/9dXlzyGJS9oQ0cL/nxjGrxs+HwU
	 ZW4MiPJXbukGxIqD2VOzbBmtBpjf0K+9xU6UcSIwBhULr2GtGJGSrPioR3fhTF1DSo
	 QN0KrhJGDfkLw==
From: Sasha Levin <sashal@kernel.org>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: linux-mtd@lists.infradead.org
Subject: [PATCH 1/4] jffs2: refile pending blocks when jffs2_wbuf_recover() empties the wbuf
Date: Sat, 19 Dec 2026 08:24:18 -0500
Message-ID: <20261219132421.2526174-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

When jffs2_wbuf_recover() finds no node left to rewrite, it empties the
write buffer without refiling the blocks on erasable_pending_wbuf_list.
Flushing an empty buffer does nothing, so on a nearly full filesystem
jffs2_find_nextblock() and jffs2_find_gc_block() can keep flushing and
retrying with alloc_sem held, and writes hang.

Refile the pending blocks on both early returns, as a successful flush
does.

Found while reviewing a fix for a report from slockdep.

Fixes: 9bfeb691e75b ("[JFFS2] Switch to using an array of jffs2_raw_node_refs instead of a list.")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Applies on top of v3 of the jffs2 write-buffer recovery series:
https://lore.kernel.org/all/20261218011011.1668102-1-sashal@kernel.org/

 fs/jffs2/wbuf.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/jffs2/wbuf.c b/fs/jffs2/wbuf.c
index 150a473d612ca..2f4a01bf195da 100644
--- a/fs/jffs2/wbuf.c
+++ b/fs/jffs2/wbuf.c
@@ -351,6 +351,8 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 		/* All nodes were obsolete. Nothing to recover. */
 		jffs2_dbg(1, "No non-obsolete nodes to be recovered. Just filing block bad\n");
 		c->wbuf_len = 0;
+		scoped_guard(spinlock, &c->erase_completion_lock)
+			jffs2_refile_wbuf_blocks(c);
 		return;
 	}
 
@@ -402,6 +404,8 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 			/* If this was the only node to be recovered, give up */
 			if (!first_raw) {
 				c->wbuf_len = 0;
+				scoped_guard(spinlock, &c->erase_completion_lock)
+					jffs2_refile_wbuf_blocks(c);
 				return;
 			}
 
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
