Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AE1606A31F
	for <linux-mtd@archiver.kernel.org>; Tue, 29 Dec 2026 08:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m01xFwzQ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RtT7wxDn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=olFXmOPCp0CSy9+zA4+wIa4QezQffaQeoyH9eqZZwaM=; b=m01xFwzQrONv/Nkskvcn86kb5V
	/IxwDg49H5YFTgw7Wmq4IB7uh03FwCjMksN2zGZv1Ue70h0A6As2XSkxFyi9iMrWdGSpSSbOB5J12
	f+zMTj2X8plIZi/4Q8ahgK4AsZaZhmgtKrZA9YK6ti8C23P1arRGREX4NyfrEkxKlw0iTCxecW8Zp
	OFRql0JrSEYa8D1vupRvLLtpJyTSPq00TBAG0utZm+8EnwRw6cb6d3rIV0f2TlVUdjpqcuyBWZH2/
	WR2ut9VG89SqhKEiYDMX8s2DsnQ6VvwwDozaRXQ4a98alEtX1cnwdvETXI3mC/DV5lXL+Ev1mZZ5N
	1BZ5NY1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSdj-00000003bsG-3a2p;
	Tue, 29 Dec 2026 08:33:03 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSdg-00000003brT-2yin
	for linux-mtd@lists.infradead.org;
	Tue, 29 Dec 2026 08:33:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=w6
	sfzUej40pcIYwULvhdh05HScAC7SyVlPSBZLWBovk=; b=RtT7wxDnVp9mPIft7n
	bvlTYV5jtf0cwmBf9t1s/3A7oKxE5fXX/u2kh2KfXS6fYum+qVXiz0oN+qd5ZaqE
	rKXVlGUymfwhFOEhNxU2IxMOdA77eCRgisMonhXhPRPh5MyaCWHf/poxCxEbq8gN
	MSxGyA8mRwbJ8jMK9pC143Y94=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgAX0wohcDNrza0GNw--.40628S2;
	Tue, 29 Dec 2026 16:32:34 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Richard Weinberger <richard@nod.at>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] ubi: fix out-of-range pread()/pwrite() in volume cdev
Date: Tue, 29 Dec 2026 16:32:31 +0800
Message-ID: <20261229083231.2224698-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PSgvCgAX0wohcDNrza0GNw--.40628S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAw1DJr1ktw4ftF4UAF4fZrb_yoW5WFykpF
	WkKFySyr18t3WxArnrGanxZ34UX3yDJasagFW8JasrZF13Wr4Y9345KFy5tF95Gas3Cr4j
	qFWqgr4fuFWUAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UCYLPUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QTMHWszcCRWCgAA3o
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_003301_969679_BC0C5FB0 
X-CRM114-Status: GOOD (  13.18  )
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

vol_cdev_read() treats only *offp == vol->used_bytes as EOF, and
vol_cdev_direct_write() does not check *offp >= vol->used_bytes at all.
vol_cdev_llseek() uses fixed_size_llseek(), but pread64()/pwrite64()
can pass *offp > vol->used_bytes. The following clamp then underflows
count because count is size_t:

	if (*offp + count > vol->used_bytes)
		count = vol->used_bytes - *offp;

The oversized read or write walks past the volume, and
ubi_eba_read_leb()/ubi_eba_write_leb() index
vol->eba_tbl->entries[lnum] with an out-of-range lnum.

Treat *offp >= vol->used_bytes as EOF (returning 0) in vol_cdev_read().
In vol_cdev_direct_write(), return 0 for count == 0 and -ENOSPC for
non-zero writes when *offp >= vol->used_bytes, matching mtdchar_write()
and blkdev_write_iter().

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; earlier v2 was tested in QEMU with
KASAN and lockdep using nandsim and UBI_VOL_PROP_DIRECT_WRITE prior to
dropping the redundant clamp rewrite; not tested on real hardware.

Fixes: 801c135ce73d ("UBI: Unsorted Block Images")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v2 -> v3:
- Drop the two redundant '*offp + count > vol->used_bytes' clamp
  rewrites and the corresponding commit-message sentence to keep the
  change minimal (rw_verify_area() already guards '(loff_t)(pos + count)
  < 0' on the VFS path), as suggested by Zhihao Cheng.
- v2: https://lore.kernel.org/r/20261227144504.2042860-1-zihengw03@163.com

v1 -> v2:
- In vol_cdev_direct_write(), return -ENOSPC (instead of 0) for
  non-zero writes at or past vol->used_bytes, while keeping return 0
  for count == 0 (reported by Sashiko AI review).
- v1: https://lore.kernel.org/r/20261227095120.1925434-1-zihengw03@163.com

 drivers/mtd/ubi/cdev.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/ubi/cdev.c b/drivers/mtd/ubi/cdev.c
index 8dd005ef376b..df949a163b86 100644
--- a/drivers/mtd/ubi/cdev.c
+++ b/drivers/mtd/ubi/cdev.c
@@ -189,7 +189,7 @@ static ssize_t vol_cdev_read(struct file *file, __user char *buf, size_t count,
 		ubi_err(vol->ubi, "damaged volume, update marker is set");
 		return -EBADF;
 	}
-	if (*offp == vol->used_bytes || count == 0)
+	if (*offp >= vol->used_bytes || count == 0)
 		return 0;
 
 	if (vol->corrupted)
@@ -264,6 +264,11 @@ static ssize_t vol_cdev_direct_write(struct file *file, const char __user *buf,
 	if (vol->vol_type == UBI_STATIC_VOLUME)
 		return -EROFS;
 
+	if (count == 0)
+		return 0;
+	if (*offp >= vol->used_bytes)
+		return -ENOSPC;
+
 	lnum = div_u64_rem(*offp, vol->usable_leb_size, &off);
 	if (off & (ubi->min_io_size - 1)) {
 		ubi_err(ubi, "unaligned position");
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
