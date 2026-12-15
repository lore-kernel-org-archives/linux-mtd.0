Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0219F606A324
	for <linux-mtd@archiver.kernel.org>; Tue, 15 Dec 2026 14:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=etTUFIw8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PEvYa7jo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0c8jWFREJRVYOFXi4smzMTV3+9sr5ariQcjd+6gE5Vk=; b=etTUFIw8QKxmSFIJGVHTielZmO
	tXjyE4CRDRrXBmnXwu4vXW1PBYcc7nRYnvVz5Y+3NvwmQbza3lyiQ4u6koQmKrtp73cQTt1pECJc/
	o3Wh1Cmh8Wggrfrjwae51o1myrcd9YySsHaKgVkOJWzwVz+egysO690wI3eJoEaNkyy4GTC94sP/J
	5rQ7y+/iLTcV5LK4xhdxrxuM0/tcRj8MZHxAsJHrr/Fb4JPMeFFO1J3tAx5OhYPqHQKeBVjXaPGKK
	yOz0INzxy+kahVRVOghx4THcgcCAjd5sqmv8HpDXAOWNLvUEJPReQ/4JRDtSwceFKgsnnsAi1crEC
	fpeodtJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTT5-0000000Apwy-17fO;
	Tue, 15 Dec 2026 14:25:27 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTT1-0000000ApuW-1T85
	for linux-mtd@lists.infradead.org;
	Tue, 15 Dec 2026 14:25:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=T4
	IMAXPz6FeMin2M3VSi6AI2TvZmNV2dCHuRzC494gg=; b=PEvYa7joyTkPuYJQQ7
	hpJRsjfx4d0c/5gvYXS1kFRxk1nDK7LwXr9K0rnUDzM3ZpK71r7HK6xd9V4j49Ab
	kSy6KnGf2u51NAPDKNAfjGvMUKVYvcAXu2AJcHuRQf/5Ad0A02GZsZZE/EDjQV3F
	vuAVKFV0Vg0XWmElNN/bfjAGw=
Received: from shaos.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgBnoxrBTSFryOwlLQ--.53754S2;
	Tue, 15 Dec 2026 22:25:05 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: dwmw2@infradead.org,
	richard@nod.at
Cc: linux-mtd@lists.infradead.org
Subject: [PATCH] jffs2: reject undersized XREF nodes during scan
Date: Tue, 15 Dec 2026 14:25:05 +0000
Message-Id: <20261215142505.1841858-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PSgvCgBnoxrBTSFryOwlLQ--.53754S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF45JrW3tF1DXryftry7ZFb_yoW8AF1UpF
	ZagrW3t3y5tryfWwnaqFs5Cw1Ykr4rJFWjgF47X34Sya10gryq9wn0g3y0vr18Krs7G3yj
	9rZ5KF15Gr1UGrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U5WrAUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0AGmtGshTcE2ewAA3I
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_062523_836739_80C6194D 
X-CRM114-Status: GOOD (  10.26  )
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

A JFFS2 XREF node can advertise a total length smaller than struct
jffs2_raw_xref. The scanner passes it to jffs2_scan_xref_node(), which
checks a CRC over the fixed-size structure. When the node ends at the
scan-buffer boundary, that read goes beyond the buffer.

Reject a node shorter than its fixed header before calling the XREF
scanner, and account for the rejected bytes as dirty space.

Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: A KASAN kernel reports a slab-out-of-bounds read in crc32_le for the
        malformed XREF image. The patched KASAN kernel reports the short
        node, mounts without a KASAN report, and also mounts the valid XREF
        control image.
Reproducer: https://gist.github.com/shaos26/fe33c72b6640c74e01e5160ef2fc7f0f

fs/jffs2/scan.c |   11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/jffs2/scan.c b/fs/jffs2/scan.c
index 06e494797724..97283c3119ce 100644
--- a/fs/jffs2/scan.c
+++ b/fs/jffs2/scan.c
@@ -852,6 +875,17 @@ static int jffs2_scan_eraseblock (struct jffs2_sb_info *c, struct jffs2_eraseblo
 			ofs += PAD(je32_to_cpu(node->totlen));
 			break;
 		case JFFS2_NODETYPE_XREF:
+			if (je32_to_cpu(node->totlen) <
+			    sizeof(struct jffs2_raw_xref)) {
+				pr_warn("XREF at 0x%08x has too short length 0x%x\n",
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
 				jffs2_dbg(1, "Fewer than %d bytes (xref node) left to end of buf. Reading 0x%x at 0x%08x\n",
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
