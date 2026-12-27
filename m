Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C745606A31A
	for <linux-mtd@archiver.kernel.org>; Sun, 27 Dec 2026 09:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ezYTNckL;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=B7peBRqn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bQrFQuCcuB4ryMNKVb1PkeWOBexAGaHXu60RsOwWlTs=; b=ezYTNckLaoK6qAI7x216sEZIZO
	rdOYIQsxfFzJziyMPJRTVaSi57Bh9I01CDak8ApIcN358vzeIWvnfVEK7nCtpQa0/5l3limIXeJkX
	VjHvZQuQND7eL06aebMOMuGymlJvfWH3dQd0o9C4/LKTl0HAho/9PJAdvBSxBnIQf00JxourK9R9h
	0e4F6CICMsj1pw3rZSX7uSRUH5jYV4ouZQAxRChZtykPdcbvgFv8FB0iIN9XXuGZvXg78Y3WXN7wY
	cqnx3uGD7HdXVHYQzpkUyr2zhnD0BTqU6gyVENnhTz7ZPJ0ft0bw8AuHxgAJOutcrUwayh6oZs5Hg
	4TjXng5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhkv2-00000000a5Q-0bMp;
	Sun, 27 Dec 2026 09:52:00 +0000
Received: from m16.mail.163.com ([117.135.210.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhkuy-00000000a53-2uXF
	for linux-mtd@lists.infradead.org;
	Sun, 27 Dec 2026 09:51:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=lW
	eUh01r1sruRpmOKuEPH074bnHnY+ALFTXT6TeFU/Q=; b=B7peBRqn/IE/US3suX
	6/XYaWZdt6ygvAi+4kQg3gzyLrHevl+o4flWgy9rnJw5NPMlqQBk0yxmsUh1tnRi
	8ZllRUuE52T9boffBFY9YOx8e9mcXGCyLa5NIEOoiW1iJgJUiO2aocmgbJDiNHUb
	QTTj4dL5qg/VgQRRTetS6SsTs=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDXX+aa3zBriLdIRA--.34621S2;
	Sun, 27 Dec 2026 17:51:23 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Richard Weinberger <richard@nod.at>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ubi: fix out-of-range pread()/pwrite() in volume cdev
Date: Sun, 27 Dec 2026 17:51:20 +0800
Message-ID: <20261227095120.1925434-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wDXX+aa3zBriLdIRA--.34621S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAw1DJr1ktw18Xr1kAF43ZFb_yoW5Wrykp3
	yktFySyr18tF4fAr1DJanxZw15Ww1qya4ftFWkJasxZFn7Wr4Y9a45GFy5tFykKas3Jr47
	XFWqga1fuF48Ar7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UCFAXUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RsFVWsw35vBJwAA3f
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_015157_228986_E5B3F0B9 
X-CRM114-Status: GOOD (  12.49  )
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

Treat *offp >= vol->used_bytes as EOF (returning 0) in both
vol_cdev_read() and vol_cdev_direct_write(), and clamp with
count > vol->used_bytes - *offp so the subtraction cannot underflow.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64. QEMU KASAN and lockdep A/B tested
with nandsim and UBI_VOL_PROP_DIRECT_WRITE: unpatched pread64() and
pwrite64() past vol->used_bytes hit KASAN slab-out-of-bounds in
ubi_eba_read_leb() and ubi_eba_write_leb(), respectively; patched
pread64() and pwrite64() returned 0 with 0 KASAN/lockdep warnings
while in-bounds 2048-byte pwrite64()/pread64() matched. Not tested on
real hardware.

Fixes: 801c135ce73d ("UBI: Unsorted Block Images")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/mtd/ubi/cdev.c |    9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/ubi/cdev.c b/drivers/mtd/ubi/cdev.c
index 8dd005ef376b..69cda29c8694 100644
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
@@ -264,13 +264,16 @@ static ssize_t vol_cdev_direct_write(struct file *file, const char __user *buf,
 	if (vol->vol_type == UBI_STATIC_VOLUME)
 		return -EROFS;
 
+	if (*offp >= vol->used_bytes || count == 0)
+		return 0;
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
