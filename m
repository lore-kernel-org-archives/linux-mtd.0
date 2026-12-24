Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92839606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 24 Dec 2026 09:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z8DvB63a;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Rfdsnlah
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vq4zZKqb8YKU1R6v9HV2YcT5zD0IvDwbJM2+I2sL8Ms=; b=z8DvB63aur48YO+7E6S2nrT+5P
	kcKy8MflHor5nusVp6ScvhT1/SQBfZ/5oDn0cWzYbQEpMobSb6eARz9lOT7Fy+QrV8KIDk6XzHda0
	GyXykxe0kZjUVt0FZz9z77SNUzL1k3f1K6O0Zn+uuAXTrplY8y57ev6o+o6ramsBH9ho4YpUpXYq7
	AWxZtOJW95InYcueUElhNHuSmfRT9ESztzoH8oW6+qKvtZONJYgy20eezRXeD7lZnDqhseNiG6NSP
	wujGeeKMOjgdfWAOkIDR407o7kJwq5gRoYte58NRMBKNvPK57uaDqINgU3kOljnyakeowAYhmoznI
	9RUdw2vA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfYy-0000000Eq7W-2fqZ;
	Thu, 24 Dec 2026 09:56:44 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfYv-0000000Eq7B-0Mog
	for linux-mtd@lists.infradead.org;
	Thu, 24 Dec 2026 09:56:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=B0
	/tiIxbS1kX3AaKHohRy+t0IK2+sX4d1C/8/mDicb4=; b=RfdsnlahTWZeck3zfw
	K41aNHliDL4/2INabALSoR0nUGDvtCeNl97XaSLJvAnZgsl6bscbGAZRAdhXxPhB
	Z2pb0AG3AnwtZRQteVFg2BSZqFwv31/ZlobhzMnCrWZ6PhZ0k8uPHAOn0uqwcmUK
	yBiKsK2n5/RUzN+idfcdN/Bxg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD31xVG7CxrYwT_RA--.53611S2;
	Thu, 24 Dec 2026 17:56:23 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5] mtd: rawnand: toshiba: handle NV-DDR in BENAND ECC status read
Date: Thu, 24 Dec 2026 17:56:19 +0800
Message-ID: <20261224095619.262635-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD31xVG7CxrYwT_RA--.53611S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Jw4DKr17tF18uF18uw4DArb_yoWfWr1fpF
	WUKa13Cr1UGF4SvF1DAay3Cry3J3Z5JrW5Wr95u34Uu3ZxGryj9r10y34IvF1YkrZxAr15
	XFWjga4YqF1DA3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UQL0OUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Qgzg2ss7EjCBAAA3w
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_015641_615125_0A31D1C0 
X-CRM114-Status: GOOD (  18.66  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

toshiba_nand_benand_read_eccstatus_op() passes
PSEC_TO_NSEC(sdr->tADL_min) without checking the return value of
nand_get_sdr_timings(). That helper returns ERR_PTR(-EINVAL) when the
configured interface is not SDR. Because nand_choose_best_nvddr_timings()
also tries NV-DDR mode 0 for non-ONFI devices on controllers that accept
it, a BENAND ECC status read on an NV-DDR interface dereferences an
ERR_PTR.

In addition, 8-bit status reads with force_8bit receive every byte
twice in NV-DDR mode (once per clock edge). Without doubling the read
length into a temporary buffer and keeping every even byte,
ecc_status[] only captures the first half of the sectors duplicated,
so toshiba_nand_benand_eccstatus() double-counts bitflips for the first
half of the page and silently misses ECC status (including uncorrectable
errors) for the second half.

Use NAND_COMMON_TIMING_NS(conf, tADL_min) so both SDR and NV-DDR
interface configurations supply tADL_min. Pre-allocate a
2 * TOSHIBA_NAND_MAX_ECC_STEPS (16-byte) DMA-safe heap buffer via
kcalloc() in toshiba_nand_benand_init(), store it in manufacturer
private data, and free it in a new toshiba_nand_cleanup() callback.
Reuse that buffer (serialized by chip->lock via nand_get_device()) for
both SDR and NV-DDR status reads instead of passing a stack buffer or
allocating on the page-read I/O path, where GFP_KERNEL direct reclaim
could deadlock under chip->lock, chip->controller->lock, or filesystem
locks such as JFFS2 f->sem.

Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1);
runtime-tested in QEMU (KASAN + lockdep) with a mock ->exec_op()
selftest; not tested on real BENAND hardware.

Fixes: a9ecc8c814e9 ("mtd: rawnand: Choose the best timings, NV-DDR included")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Changes in v5:
- Remove the redundant !status_buf and chip->ecc.steps range checks in
  toshiba_nand_benand_read_eccstatus_op(), as requested by Miquel
  Raynal, and initialize len directly for NAND_OP_8BIT_DATA_IN().
- v4: https://lore.kernel.org/r/20261223070729.105593-1-zihengw03@163.com

Changes in v4:
- Remove the per-read kcalloc(..., GFP_KERNEL) / kfree() from
  toshiba_nand_benand_read_eccstatus_op() to avoid direct-reclaim
  deadlocks under chip->lock, chip->controller->lock, and filesystem
  locks (e.g., JFFS2 f->sem) as well as per-page slab churn and
  -ENOMEM fallbacks, as requested by Miquel Raynal and Sashiko AI
  review.
- Pre-allocate a 2 * TOSHIBA_NAND_MAX_ECC_STEPS (16-byte) heap buffer
  once in toshiba_nand_benand_init() via nand_set_manufacturer_data(),
  free it in toshiba_nand_cleanup(), and reuse it for both SDR and
  NV-DDR reads.
- Propagate -ENOMEM from toshiba_nand_benand_init() through
  toshiba_nand_init().
- v3: https://lore.kernel.org/r/20261221074024.318639-1-zihengw03@163.com

Changes in v3:
- Avoid placing the NV-DDR bounce buffer on the stack because
  cadence-nand-controller checks virt_addr_valid() without
  !object_is_on_stack() and can DMA-map an 8-byte status read on
  kernels without CONFIG_VMAP_STACK.
- v2: https://lore.kernel.org/r/20261220130422.209542-1-zihengw03@163.com

Changes in v2:
- Point Fixes: to a9ecc8c814e9 ("mtd: rawnand: Choose the best timings,
  NV-DDR included") instead of fca88925d769, because only SDR existed
  at fca88925d769 and older stable trees lack NAND_COMMON_TIMING_NS()
  from d7a773e8812b.
- Handle NV-DDR double-byte 8-bit status reads in
  toshiba_nand_benand_read_eccstatus_op() using a temporary 2x buffer
  and copying even bytes back into ecc_status[].
- v1: https://lore.kernel.org/r/20261220093324.183232-1-zihengw03@163.com

QEMU (x86_64, KASAN + lockdep) runtime selftest details (temporary
built-in late_initcall selftest calling toshiba_nand_benand_init(),
toshiba_nand_benand_eccstatus(), and toshiba_nand_cleanup() against a
mock ->exec_op() modeling NV-DDR double-clock-edge byte duplication and
verifying !ZERO_OR_NULL_PTR(out) && !object_is_on_stack(out) &&
virt_addr_valid(out) on 0x7A ECC status-read transfers; fallback
nand_status_op() 0x70 transfers are not covered by that assertion).
After setup via toshiba_nand_benand_init() (ret=0, priv=1), all 6
cases passed with zero KASAN or lockdep reports:
- NV-DDR 4-sector [1, 2, 3, 0x0F] (len=8, dma_safe=1, max=3,
  corrected=6, failed=1, delay_ns=400)
- NV-DDR 8-sector [0..6, 0x0F] (len=16, dma_safe=1, max=6,
  corrected=21, failed=1)
- SDR 4-sector [1, 2, 3, 0x0F] (len=4, dma_safe=1, max=3,
  corrected=6, failed=1, delay_ns=400)
- SDR 8-sector [0..6, 0x0F] (len=8, dma_safe=1, max=6,
  corrected=21, failed=1)
- NV-DDR -EIO error path (fallback to nand_status_op(), ret=0, fb=1)
- Cleanup clears priv and second cleanup is idempotent (priv_null=1)

 drivers/mtd/nand/raw/nand_toshiba.c | 57 ++++++++++++++++++++++++-----
 1 file changed, 48 insertions(+), 9 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_toshiba.c b/drivers/mtd/nand/raw/nand_toshiba.c
index 32062b26a..e82b140cc 100644
--- a/drivers/mtd/nand/raw/nand_toshiba.c
+++ b/drivers/mtd/nand/raw/nand_toshiba.c
@@ -6,6 +6,8 @@
  * Author: Boris Brezillon <boris.brezillon@free-electrons.com>
  */
 
+#include <linux/slab.h>
+
 #include "internals.h"
 
 /* Bit for detecting BENAND */
@@ -29,19 +31,35 @@
 static int toshiba_nand_benand_read_eccstatus_op(struct nand_chip *chip,
 						 u8 *buf)
 {
-	u8 *ecc_status = buf;
+	u8 *status_buf = nand_get_manufacturer_data(chip);
 
 	if (nand_has_exec_op(chip)) {
-		const struct nand_sdr_timings *sdr =
-			nand_get_sdr_timings(nand_get_interface_config(chip));
+		const struct nand_interface_config *conf =
+			nand_get_interface_config(chip);
+		bool nvddr = nand_interface_is_nvddr(conf);
+		/* ECC status bytes are received twice in NV-DDR mode */
+		unsigned int len = nvddr ? chip->ecc.steps * 2 :
+					   chip->ecc.steps;
 		struct nand_op_instr instrs[] = {
 			NAND_OP_CMD(TOSHIBA_NAND_CMD_ECC_STATUS_READ,
-				    PSEC_TO_NSEC(sdr->tADL_min)),
-			NAND_OP_8BIT_DATA_IN(chip->ecc.steps, ecc_status, 0),
+				    NAND_COMMON_TIMING_NS(conf, tADL_min)),
+			NAND_OP_8BIT_DATA_IN(len, status_buf, 0),
 		};
 		struct nand_operation op = NAND_OPERATION(chip->cur_cs, instrs);
+		int i, ret;
+
+		ret = nand_exec_op(chip, &op);
+		if (ret)
+			return ret;
+
+		if (nvddr) {
+			for (i = 0; i < chip->ecc.steps; i++)
+				buf[i] = status_buf[i * 2];
+		} else {
+			memcpy(buf, status_buf, chip->ecc.steps);
+		}
 
-		return nand_exec_op(chip, &op);
+		return 0;
 	}
 
 	return -ENOTSUPP;
@@ -119,9 +137,16 @@ toshiba_nand_read_subpage_benand(struct nand_chip *chip, uint32_t data_offs,
 	return toshiba_nand_benand_eccstatus(chip);
 }
 
-static void toshiba_nand_benand_init(struct nand_chip *chip)
+static int toshiba_nand_benand_init(struct nand_chip *chip)
 {
 	struct mtd_info *mtd = nand_to_mtd(chip);
+	u8 *ecc_status_buf;
+
+	ecc_status_buf = kcalloc(2, TOSHIBA_NAND_MAX_ECC_STEPS, GFP_KERNEL);
+	if (!ecc_status_buf)
+		return -ENOMEM;
+
+	nand_set_manufacturer_data(chip, ecc_status_buf);
 
 	/*
 	 * On BENAND, the entire OOB region can be used by the MTD user.
@@ -141,6 +166,8 @@ static void toshiba_nand_benand_init(struct nand_chip *chip)
 	chip->options |= NAND_SUBPAGE_READ;
 
 	mtd_set_ooblayout(mtd, nand_get_large_page_ooblayout());
+
+	return 0;
 }
 
 static void toshiba_nand_decode_id(struct nand_chip *chip)
@@ -273,14 +300,19 @@ static int th58nvg2s3hbai4_init(struct nand_chip *chip)
 
 static int toshiba_nand_init(struct nand_chip *chip)
 {
+	int ret;
+
 	if (nand_is_slc(chip))
 		chip->options |= NAND_BBM_FIRSTPAGE | NAND_BBM_SECONDPAGE;
 
 	/* Check that chip is BENAND and ECC mode is on-die */
 	if (nand_is_slc(chip) &&
 	    chip->ecc.engine_type == NAND_ECC_ENGINE_TYPE_ON_DIE &&
-	    chip->id.data[4] & TOSHIBA_NAND_ID4_IS_BENAND)
-		toshiba_nand_benand_init(chip);
+	    chip->id.data[4] & TOSHIBA_NAND_ID4_IS_BENAND) {
+		ret = toshiba_nand_benand_init(chip);
+		if (ret)
+			return ret;
+	}
 
 	if (!strcmp("TC58TEG5DCLTA00", chip->parameters.model))
 		tc58teg5dclta00_init(chip);
@@ -298,7 +330,14 @@ static int toshiba_nand_init(struct nand_chip *chip)
 	return 0;
 }
 
+static void toshiba_nand_cleanup(struct nand_chip *chip)
+{
+	kfree(nand_get_manufacturer_data(chip));
+	nand_set_manufacturer_data(chip, NULL);
+}
+
 const struct nand_manufacturer_ops toshiba_nand_manuf_ops = {
 	.detect = toshiba_nand_decode_id,
 	.init = toshiba_nand_init,
+	.cleanup = toshiba_nand_cleanup,
 };

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
