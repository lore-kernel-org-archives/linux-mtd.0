Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194C3606A32C
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 08:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XznOTfmF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=MexTafzs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wTnKXUwkqL7WtV4hZpAPVIpuXhShqCq2SI4ucSuKtnc=; b=XznOTfmFdmwNsAG5dWvHE0hGFp
	bMMrW6BQBvhtCjVEXYUe9N5W5vtyzzYZh4niIJM5uY7Am/VDA8WUaXhJq7ZhmB4302IkjBURaggO+
	dVqVqbHnruW11NVbp9Yhth6PvMea0Ybt8XwaPcZuoeyWFw1HyaqtrThfGEMggQ9vtGANcgM6rmD3L
	vESh5oXKeM/JCvngbXzQ68Wpyv7bD1nLe656nIFOO5b8AML/Qm3HkqdzHO+PVg7ULI0IZJqmtpRzq
	ztwXY0DZBhMH/LQOmw9wXhLvcPFyBqg2d1CwVm6iUhoXiTf3py1NzWoTSZc+a0XLXG7vhL2b8HrpD
	SCusjXRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1pQ-0000000Dnnh-2xPB;
	Thu, 03 Dec 2026 08:06:08 +0000
Received: from out28-169.mail.aliyun.com ([115.124.28.169])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1pM-0000000Dnl1-3nuL
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 08:06:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796285160; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=xIB/3t7Jl6aQU7NtbPhtI7xp8Ga4ilN7ohbOI42oiIo=;
	b=MexTafzsEmFeFQk27owo05JKpVhcgiC9Z1/6vlkXbBIwgyiXG/F6S6crh8Fjy791r8O0uc35ms3KlmzKLOra3f853I6naDS0btbN+Z6ylvMcuYcvrIzIddVr5i9l+VvPt9LorCFsHEtXXG/pT/EUmJ0AT8xQzNxTx7X0nngYe8k=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.04616573|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0294717-0.0104052-0.960123;FP=4387749034006422119|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037026024;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kFaIAZp_1796285159;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kFaIAZp_1796285159 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 16:06:00 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mtd: mtdpart: fix overflow check for partition offset and size
Date: Thu,  3 Dec 2026 16:05:47 +0800
Message-ID: <20261203080547.15619-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_000605_392164_C2AE2256 
X-CRM114-Status: GOOD (  13.12  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

allocate_partition() checks whether a partition extends beyond its
parent by adding the partition offset and size.  Both values are u64,
so the addition can overflow and wrap to a value smaller than the
parent size.  This allows an oversized partition to bypass the sanity
check and be registered without truncation, potentially causing
subsequent partitions to be placed at incorrect offsets.

Partition definitions supplied by MTD partition parsers, such as the
mtdparts= command line parser and device tree fixed-partitions, can
provide values that trigger this overflow.

Compare the partition size against the remaining space after its
offset instead.  The preceding check guarantees that the offset is
less than parent_size, so the subtraction cannot underflow.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
Base: v7.4-rc5 (fe6ff8d5d675); the original check is unchanged since
1da177e4c3f4.

Boundary analysis: with parent_size = 0x1000, offset = 0x100, and
size = 0xffffffffffffff80, the original addition wraps to 0x80.  The
original check therefore misses the oversized partition.  The new
check compares size against the remaining space (0xf00) and
correctly truncates the partition.

Testing: static analysis only; no runtime test performed.  The patch
applies cleanly in both directions against v7.4-rc5.

 drivers/mtd/mtdpart.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/mtdpart.c b/drivers/mtd/mtdpart.c
index ddded0dbe..1b396f3bd 100644
--- a/drivers/mtd/mtdpart.c
+++ b/drivers/mtd/mtdpart.c
@@ -143,7 +143,7 @@ static struct mtd_info *allocate_partition(struct mtd_info *parent,
 			part->name);
 		goto out_register;
 	}
-	if (child->part.offset + child->part.size > parent->size) {
+	if (child->part.size > parent_size - child->part.offset) {
 		child->part.size = parent_size - child->part.offset;
 		printk(KERN_WARNING"mtd: partition \"%s\" extends beyond the end of device \"%s\" -- size truncated to %#llx\n",
 			part->name, parent->name, child->part.size);
-- 
2.50.1 (Apple Git-155)


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
