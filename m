Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4807606A31A
	for <linux-mtd@archiver.kernel.org>; Sun, 27 Dec 2026 14:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dts7s4MH;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OjkOkim3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vU6VR8PKVfAbF1JTGa6WJTOE6wP3S+42gWEAvVdXVso=; b=Dts7s4MHeyVEsfO1psT9Q1ZsBP
	9St7IcJwKMxMkeEc3BvWx+0MFgjtHLAAvMv53Sgp4E8+kkQxFfv2mXRScrWbCGH6uQFX1fTLw7hqT
	ZqAGCLsU2RAT/LAqASgWq01mRZh6U/YT0xYN/9fDALtt6p/p90wrxpeDZWXd4DoxP87PMMs/rIpb9
	yoHHw/h1tOndxPYZWTOV8Uz6inIexRmKqdgKS+UCOQ/uAOJfC2p1sZQg3SZUxyff6kS1Z60ngXQzc
	+yfHLGGG9AEHfoGJzVJ8anSL+DITuYVkeWtJ6upDYGG74m6uySoTNp5lKRJoHgSIvseFI/fM3QwhQ
	60rOeGLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhpVA-00000000pkP-3ch5;
	Sun, 27 Dec 2026 14:45:36 +0000
Received: from m16.mail.163.com ([220.197.31.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhpV3-00000000pgx-3mVg
	for linux-mtd@lists.infradead.org;
	Sun, 27 Dec 2026 14:45:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Bp
	kzR08ytvknv4SsJZiYQPlizSaZUhmjwwBcpwpqjJc=; b=OjkOkim32PM1baDSN7
	CWokXyeYiEUILMI366bnvxkHxOb5qRhx/1xrf9Kq9fptwNXwB7o/G/0zIAYIVtx7
	hbNwSS8T9v78p+93+4q2NmSCC5n1hvfPJ61/C7EqZS+v6LG5wxJyIYfPA4oaG/Tn
	qf8kufUyaAnImZdNBt7G0zWyk=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3P+FxJDFrLCGdRg--.38900S2;
	Sun, 27 Dec 2026 22:45:06 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Richard Weinberger <richard@nod.at>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] ubi: fix out-of-range pread()/pwrite() in volume cdev
Date: Sun, 27 Dec 2026 22:45:04 +0800
Message-ID: <20261227144504.2042860-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3P+FxJDFrLCGdRg--.38900S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAw1DJr1ktw4ftF4UWF4fuFg_yoW5AF1fp3
	ykJFySyr18tF47ArnrGanxZw17Ww4qy3WftFWkJ3ZxZFnF9r4Y9a45KFy5tFy8Kas3Ar4U
	XFWqgF4fuF4UZr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UXYFZUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hNMnGsxJHOTSgAA35
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_064531_358985_C3A7B34E 
X-CRM114-Status: GOOD (  12.65  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
and blkdev_write_iter(). Clamp with count > vol->used_bytes - *offp so
the subtraction cannot underflow.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64 and tested in QEMU with KASAN and
lockdep using nandsim and UBI_VOL_PROP_DIRECT_WRITE; not tested on real
hardware.

Fixes: 801c135ce73d ("UBI: Unsorted Block Images")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2:
- In vol_cdev_direct_write(), return -ENOSPC (instead of 0) for
  non-zero writes at or past vol->used_bytes, while keeping return 0
  for count == 0 (reported by Sashiko AI review).
- v1: https://lore.kernel.org/r/20261227095120.1925434-1-zihengw03@163.com

 drivers/mtd/ubi/cdev.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/ubi/cdev.c b/drivers/mtd/ubi/cdev.c
index 8dd005ef376b..0be308e6d8df 100644
--- a/drivers/mtd/ubi/cdev.c
+++ b/drivers/mtd/ubi/cdev.c
@@ -189,13 +189,13 @@ static ssize_t vol_cdev_read(struct file *file, __user char *buf, size_t count,
 		ubi_err(vol->ubi, "damaged volume, update marker is set");
 		return -EBADF;
 	}
-	if (*offp == vol->used_bytes || count == 0)
+	if (*offp >= vol->used_bytes || count == 0)
 		return 0;
 
 	if (vol->corrupted)
 		dbg_gen("read from corrupted volume %d", vol->vol_id);
 
-	if (*offp + count > vol->used_bytes)
+	if (count > vol->used_bytes - *offp)
 		count_save = count = vol->used_bytes - *offp;
 
 	tbuf_size = vol->usable_leb_size;
@@ -264,13 +264,18 @@ static ssize_t vol_cdev_direct_write(struct file *file, const char __user *buf,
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
 		return -EINVAL;
 	}
 
-	if (*offp + count > vol->used_bytes)
+	if (count > vol->used_bytes - *offp)
 		count_save = count = vol->used_bytes - *offp;
 
 	/* We can write only in fractions of the minimum I/O unit */
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
