Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99EE8606A331
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 08:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ivbpbcZg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zNgBhFqx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yCcOq31pUHVX4HeS75MZFQx+qOVco3lQ2h3SVXJn7FI=; b=ivbpbcZgW8f+e4LkxVZMsJ/5Op
	V8+HSvDLipnMPcLUZmVYkgeXXWy7hGqsDwuAVfqV1UlQ31vsk3irSiev3Gm5rw+lztwbTkU9DBTnb
	Hobpu04QcWYLVK0mfZBi5Ghj55bsgfi5mdC23Zag2rb3DNvtzqvrZzj31i4Q3RDyQ28bybCKOxXsm
	Ad8pdvipIqDbTPrqAbWCAAlwLa9AkUCoQ02vmDiCs3+NaCRoZRgMFOVnCe7YgV56aBdyVYHYJnvyv
	aM3FeEOzU5NC+UlG5cdws5MkS3vqIDcMWYywx8eg3Le0Ao/m+x3Er4VisRHRbmlSQI56x9pPUvEpI
	fpsjQ7Nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJIq-000000071n1-3c0r;
	Tue, 01 Dec 2026 08:33:32 +0000
Received: from mail-pj2-x0b.google.com ([2607:f8b0:4864:39::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJIY-000000071lk-0HH7
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 08:33:30 +0000
Received: by mail-pj2-x0b.google.com with SMTP id d9443c01a7336-2f042b6ef3aso85547225ad.1
        for <linux-mtd@lists.infradead.org>; Tue, 01 Dec 2026 00:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796113993; x=1796718793; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+S8zVbYRRoChnRKuxxLc7MimbxZgxc3ITEIhG+zx1vk=;
        b=zNgBhFqxAnUT+V1cFCxjoRDgza9eUl32Pl+lFuF4/hyO/5KdZhZntTDiZ/oFXpiKkn
         UEand1GM39U8JG56VHuNwwI8cunT1RUfhzA4g8SpTI7tsqur5n+Lp9yMMSj0DGb2y/fv
         3osz0pOUPRKTOJFk3mGde+QWj/s6oaEikjczeyNZPz/eaMillZ+6RwSd1HVScEgLzymy
         QXlLi/Pk6ln/N7t6ndY0zeJcwQUndjs9cA8XSyYZBrRQ2EL+pnGGbJYXmgjEeNs7BSF2
         Xebp3Mf0snTTXE6aBdUujYwLl8fm2OjfNo4MdU4yjE2xbCMBo/wSItDcgV+lJ+kMP2Z2
         tsfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113993; x=1796718793;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+S8zVbYRRoChnRKuxxLc7MimbxZgxc3ITEIhG+zx1vk=;
        b=zbcBOQsdy3OXZWEsRuFEdGcoP8F/P6vBuCiHOR9trSMxACzqWl6nlHHfC5+bn2M2iW
         hD+4vBQCo9cUSTSqBCBOPL+y3yDTcYOIWdK7F5l59YtTWqbXsJjd57TpzZPTbqpPPuP0
         Ba/ylxab2bNfuXMNvw1MJe8/YxhU4SG3ff8QA+kuZuuMWTuL6p2MBrd3OOT8vOHLvY+V
         s50/DPVHmH56TepSmYTqEalFaTL4zMzIey3pB9HFJuRTfMM8tP4id6QUNzWKpOc5tFqq
         GIzJSTu9V41tywNZ7IVq68DcjHdDfnztMLZlhcXJBBLf3HSAuIjmJRYyLTqKbK2SRotk
         w7pA==
X-Gm-Message-State: APuU4Z98fF8Rypa60hbWv0VyLvvPx3yKRQEaZLJF6ePmbfmXNiBBGOF6
	w1Zw2AThpTVQPIqLlEem5yn+avtdpO5KcnI32dx5twgUQyRHOxZabu9LFTkaMQFLVf489/BP/EE
	=
X-Gm-Gg: AZFdTZeybJk9Y/n66LBKWo2/LHILaITLaMSwKmHepkmbHMJpNfqEjG7YdKktzqLpCw+
	WX1KFQu730J77ZmzYlDELR4evADs1yPejPg60CF+IyTgrmvtFAhsna0Stw42fIIKkrZq2X/hXTD
	8x0AvDeso/WvtLNHqf/qkDHy2LoJwVkgpRZPK9wBdrjFMeFBCfRago+5j8OHHHiKiG0AzV+QgIR
	7cj/VEwN8N+Z0WNDaErWrSKeFtWXQsUAiVLixBgd2YdBx/xMOxeDsesAG8O3m9x04nEVBalRixT
	FCVSbntFqTBN1OU2YLnzVhD0tG/yqLI1RQbEx0Z0XEZWwAVzuDtdSzKhj5urOiq8Lnzx2170kXa
	+sctTpXp2dlJ3Xgere1BeusAmNx7PV9xX3M4xPwe+sNXmJ+eRZ9R7GpJIqO+gW9qHrMNuZLKMko
	Io1nky7hD2nqUcvUVm8fYl3icABK7k30XZl8MYt1OhyBOoBT71sqmuOt9r8d8v0/PhuZj0LuJ9x
	uq6WYsKTl0SwPN8I4sC8X4ruLQOt/CFHKPh4fBSFU3J+1Jw6b6tm9Dz96wsi0rZffcCpbu6mFVK
	gGl+wXAEcm1CCAOococ4ZZOV9hDvdhVHU8JgHOAS9CW5XQ==
X-Received: by 2002:a17:903:240e:b0:2ef:f656:2dc2 with SMTP id d9443c01a7336-2f03f14102emr375343345ad.31.1796113992786;
        Tue, 01 Dec 2026 00:33:12 -0800 (PST)
Received: from ThanhNguyxn ([2001:ee0:4101:4a8f:294a:adcf:603c:1c4d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0742996aesm148404315ad.11.2026.12.01.00.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:33:12 -0800 (PST)
From: Thanh Nguyen <thanhnguyxntester@gmail.com>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Thanh Nguyen <thanhnguyxntester@gmail.com>,
	syzbot+f9e8c522812e12a70ee5@syzkaller.appspotmail.com
Subject: [PATCH] jffs2: reset unchecked_size on summary fallback to full scan
Date: Tue,  1 Dec 2026 03:33:03 -0500
Message-ID: <20261201083303.521-1-thanhnguyxntester@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_003314_128088_838B67AC 
X-CRM114-Status: GOOD (  10.86  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In jffs2_sum_process_sum_data(), summary entries for INODE, DIRENT,
XATTR, and XREF nodes are linked via sum_link_node_ref() with
REF_UNCHECKED, which increments both c->unchecked_size and
jeb->unchecked_size while decrementing free_size.

When an unsupported compatible node type is later encountered in the
same summary, the default branch falls back to a full eraseblock scan
and restores c->free_size by (c->sector_size - jeb->free_size), while
subtracting wasted_size, used_size, and dirty_size from the superblock
counters. However, it fails to subtract jeb->unchecked_size from
c->unchecked_size or reset jeb->unchecked_size to 0.

This leaves both c->unchecked_size and jeb->unchecked_size inflated by
the previously scanned unchecked nodes, violating the space-accounting
invariant and triggering BUG() in __jffs2_dbg_acct_sanity_check_nolock().

Subtract jeb->unchecked_size from c->unchecked_size and reset
jeb->unchecked_size to 0 before calling jffs2_free_jeb_node_refs().

Fixes: 7807ef7ba2a4 ("[JFFS2] Fix summary handling of unknown but compatible nodes.")
Reported-by: syzbot+f9e8c522812e12a70ee5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f9e8c522812e12a70ee5
Cc: stable@vger.kernel.org
Signed-off-by: Thanh Nguyen <thanhnguyxntester@gmail.com>
---
 fs/jffs2/summary.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/jffs2/summary.c b/fs/jffs2/summary.c
index 4521a7723..94d0ce7bb 100644
--- a/fs/jffs2/summary.c
+++ b/fs/jffs2/summary.c
@@ -557,7 +557,9 @@ static int jffs2_sum_process_sum_data(struct jffs2_sb_info *c, struct jffs2_eras
 				c->free_size += c->sector_size - jeb->free_size;
 				c->used_size -= jeb->used_size;
 				c->dirty_size -= jeb->dirty_size;
+				c->unchecked_size -= jeb->unchecked_size;
 				jeb->wasted_size = jeb->used_size = jeb->dirty_size = 0;
+				jeb->unchecked_size = 0;
 				jeb->free_size = c->sector_size;
 
 				jffs2_free_jeb_node_refs(c, jeb);
-- 
2.56.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
