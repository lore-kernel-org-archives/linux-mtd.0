Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C04606A32A
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 14:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iOczUdGC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=ZC8JQvip
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Cc:To:From:Mime-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gO3YaV7M8Rz9Tm/0b+s99hV57drEfS3X07YB0QpkQTY=; b=iOczUdGCLKDgP+97/EBdWzX+VP
	u5UHm2kQqzMVh4ewPYaBeDMM6ZSpBUup/3rLWUd3+l1tZHEEP2ALkpoezpJ5cK3iqXXkOYsfVPrGU
	zqDXg1T21B20sPTOMisvqvhE5PnNCeCBjn1NclErrr4qEqsPIzHIOdPKRfT5LqarfUNHQYRS+qAOe
	IcKxo3mSsV1MlK28dnViCB+lJaRTJtDmFSWWVVaAed+s+KNpbND7MGsdSLEq01FfjtcDSxN6vJeyN
	4QKFdoINp3NeDnzfvxd2A4dDWc/8m3pxCqxDfnYHnp+a6JfBm+nxR84AZnUmAowW+XfXxB20z7H0n
	s3juDRQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPCL-00000008RHW-0wrg;
	Tue, 01 Dec 2026 14:51:13 +0000
Received: from mxhk.zte.com.cn ([160.30.148.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPCE-00000008RCo-1PIw
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 14:51:09 +0000
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jf3jQ6knBz8Xrrh;
	Tue, 01 Dec 2026 22:50:50 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796136650;
	bh=emuaTUG8ptnwVHc+Bon9PImJuxe2BGbdY5f2rTvES8I=;
	h=Date:From:To:Cc:Subject;
	b=ZC8JQvipG1F3wFi9oIVSayC6HRD8r7/ukc02MmEWTAx1NBbN8UWvgE+z69Ku8Vi1/
	 pj1+xzOjO3YyLPQsgBOCtnWN/Rv7t8MJc4tR6XlXmaY85fhw7f4Cbw/iv070unx99+
	 i1TKZdSv2mwJBcH9f8EBtNrF/ZLrCUhYOs2oq4Opjk0PN2tsEwU9CmiyuIJXcEqnP8
	 ClwaZqoPxx1xPj+pE2mzLbKOn7No2Nw/DuOVM24D9+mZTMqP8G+TtUh5KgcIIf5Vnr
	 V/R6shhnETSIKMVdcV0abPcQnI2gQJwWI+olC3BMFHNR1U1n7nannXsLFa01G6JCtK
	 jrE7NuwBGrihA==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6B1EoheL054991;
	Tue, 1 Dec 2026 22:50:43 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 1 Dec 2026 22:50:46 +0800 (CST)
X-Zmail-TransId: 2afc6b0edec6ce5-477df
X-Mailer: Zmail v1.0
Message-ID: <20261201225046814_l7P_pKitpwLv0fPKbc5_@zte.com.cn>
Date: Tue, 1 Dec 2026 22:50:46 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <miquel.raynal@bootlin.com>, <richard@nod.at>, <vigneshr@ti.com>,
        <linux-mtd@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIXSBtdGQ6IHBhcnNlcnM6IHRwbGlua19zYWZlbG9hZGVyOiBwcmV2ZW50IG91dC1vZi1ib3VuZHMgdGFibGUgcmVhZHM=?=
X-MAIL: mse-fl2.zte.com.cn 6B1EoheL054991
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Tue, 01 Dec 2026 22:50:51 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B0EDECA.001/4jf3jQ6knBz8Xrrh
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_065107_196258_3CA1C08C 
X-CRM114-Status: GOOD (  14.24  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shao Mingyin <shao.mingyin@zte.com.cn>

The SafeLoader parser starts scanning the partition table at offset 4.
The read helper allocates size + 1 bytes and writes a NUL at buf[size],
but the scan does not check its starting offset against the table length.

If size is less than 4, the first sscanf() starts past the buffer. If
the last entry is followed directly by the NUL instead of a newline, the
bytes + 1 step skips the NUL and can put the next sscanf() past the
buffer. Both cases can cause a KASAN slab-out-of-bounds report in
vsscanf().

Return the table length from the read helper and check offset < size
before calling sscanf(). The parser still accepts a final entry without
a trailing newline.

Fixes: 00a3588084be ("mtd: parsers: add TP-Link SafeLoader partitions table parser")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on next-20261130 (QEMU/TCG aarch64 virt guest) with a test-only
hook (not part of this patch) that registers a RAM-backed MTD device whose
image holds a crafted safeloader table; the hook only feeds data to the
parser.  The parser is architecture-independent and was built on arm64 by
relaxing its Kconfig dependency in the test tree only.

A table whose last entry has no trailing newline advances the scan to
offset == size + 1, and a table shorter than
TPLINK_SAFELOADER_DATA_OFFSET starts the scan past the allocation.  With
KASAN the guest reports a slab-out-of-bounds read of size 1 in vsscanf()
called from mtd_parser_tplink_safeloader_parse():

  table                    unpatched                            patched
  no final newline (85)    0 bytes past the 86-byte allocation  2 partitions
  two-byte table (2)       1 byte past the 3-byte allocation    0 partitions

Kernel next-20261130 (253f86660c1f); arm64 defconfig with CONFIG_MTD=y,
CONFIG_MTD_PARSER_TPLINK_SAFELOADER=y and CONFIG_KASAN=y; built with
aarch64-linux-gnu-gcc 13.3.0 and run on QEMU 8.2.2 (TCG).

 drivers/mtd/parsers/tplink_safeloader.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/parsers/tplink_safeloader.c b/drivers/mtd/parsers/tplink_safeloader.c
index b770f41ef874..cd4c66623d9b 100644
--- a/drivers/mtd/parsers/tplink_safeloader.c
+++ b/drivers/mtd/parsers/tplink_safeloader.c
@@ -18,7 +18,8 @@ struct safeloader_cmn_header {
 	uint32_t unused;
 } __packed;
 
-static void *mtd_parser_tplink_safeloader_read_table(struct mtd_info *mtd)
+static void *mtd_parser_tplink_safeloader_read_table(struct mtd_info *mtd,
+						     size_t *table_size)
 {
 	struct safeloader_cmn_header hdr;
 	struct device_node *np;
@@ -61,6 +62,8 @@ static void *mtd_parser_tplink_safeloader_read_table(struct mtd_info *mtd)
 
 	of_node_put(np);
 
+	*table_size = size;
+
 	return buf;
 
 err_kfree:
@@ -78,6 +81,7 @@ static int mtd_parser_tplink_safeloader_parse(struct mtd_info *mtd,
 	char name[65];
 	size_t offset;
 	size_t bytes;
+	size_t size;
 	char *buf;
 	int idx;
 	int err;
@@ -88,14 +92,14 @@ static int mtd_parser_tplink_safeloader_parse(struct mtd_info *mtd,
 		goto err_out;
 	}
 
-	buf = mtd_parser_tplink_safeloader_read_table(mtd);
+	buf = mtd_parser_tplink_safeloader_read_table(mtd, &size);
 	if (!buf) {
 		err = -ENOENT;
 		goto err_free_parts;
 	}
 
 	for (idx = 0, offset = TPLINK_SAFELOADER_DATA_OFFSET;
-	     idx < TPLINK_SAFELOADER_MAX_PARTS &&
+	     idx < TPLINK_SAFELOADER_MAX_PARTS && offset < size &&
 	     sscanf(buf + offset, "partition %64s base 0x%llx size 0x%llx%zn\n",
 		    name, &parts[idx].offset, &parts[idx].size, &bytes) == 3;
 	     idx++, offset += bytes + 1) {

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.43.0

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
