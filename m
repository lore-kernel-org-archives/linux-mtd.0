Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6136606A31A
	for <linux-mtd@archiver.kernel.org>; Mon, 21 Dec 2026 07:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V/Boeyqz;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ll/7hC/v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Aq0sVdAiH87SvwMHGrWoTSmw7nn4TyAUV+stORRlHFE=; b=V/BoeyqzVaLrSSzgfdsDsGxDgj
	6M13H7o6qYU1sBcTut+ysFJc6ztSVa3ke2jFOtYQQuvyH67+IeRR5QbGw4sOqBOOYzTXZKgPr3g8V
	CgEhTDV5FUZvwgsKZohiOZnaQNgBqXd0QuvZzoAVJfBanuS/iAwDZNN2EUGLWNJE4Ups8lbBQJQmC
	See6N0DEs/VUuIojiyB+SpAt99M4FdX5Kxzx+iOJA8wVmapEpi29xOH3CrNrd8j9MLKCXcuazKPaC
	E0J6cMNDDi+Y7ZVXXNMS+GketuE6Bh0YZzx8YxzQ7kXG0jyQMlLn4rFbQYgrh7JVD/hdtfceKwMP/
	MB/HROdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfY0m-00000007NAl-29Gq;
	Mon, 21 Dec 2026 07:40:48 +0000
Received: from m16.mail.163.com ([220.197.31.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfY0j-00000007NAL-1l52
	for linux-mtd@lists.infradead.org;
	Mon, 21 Dec 2026 07:40:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Yl
	bKPiNuRftFThIxWXW0HHUaevDMLYmWKUfooOnHFAI=; b=Ll/7hC/vmGyAojgI9h
	Qh+Npw0Q8MFnotCX61k41Gl237ESncvrD9j7CcyFv45W8knZmcf7HlDPl7fubcCS
	M1ox6Rvkk4nzfSXy+aVD8dOF2y8T/1F2vtJkIb6amp6Aheqp/0BiyKEBqF2LgQpV
	iZw1R3EE2TfI1PsiC9J0Lncy4=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBndnrp1yhrwNTVLg--.39964S2;
	Mon, 21 Dec 2026 15:40:26 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] mtd: rawnand: toshiba: handle NV-DDR in BENAND ECC status read
Date: Mon, 21 Dec 2026 15:40:24 +0800
Message-ID: <20261221074024.318639-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220130422.209542-1-zihengw03@163.com>
References: <20261220130422.209542-1-zihengw03@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PCgvCgBndnrp1yhrwNTVLg--.39964S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Jw4DKr17tF18uFy8GrW7Jwb_yoW7ur48p3
	yYkayakr1UXr1fZr1DAa18Kr13uan5JrW7CryfZ3s3C3Z8KF4Yv3s0yry2v3WUCrZrJr1j
	qFyIg3ZrWFnrA3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UQXoxUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gsVZWso1+u0kwAA3N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_234046_151295_AC9E19A0 
X-CRM114-Status: GOOD (  17.09  )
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
interface configurations supply tADL_min. Reject non-positive or
out-of-range chip->ecc.steps (> TOSHIBA_NAND_MAX_ECC_STEPS) with
-EOPNOTSUPP. When nand_interface_is_nvddr(conf) is true, allocate a
2 * chip->ecc.steps byte heap buffer via kcalloc() so controllers such
as cadence-nand-controller do not DMA-map a stack buffer, then copy
every even byte back into ecc_status[] on success, matching
nand_readid_op() and nand_read_data_op() in nand_base.c.

Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1);
runtime-tested in QEMU (KASAN + lockdep) with a mock ->exec_op()
selftest; not tested on real BENAND hardware.

Fixes: a9ecc8c814e9 ("mtd: rawnand: Choose the best timings, NV-DDR included")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Changes in v3:
- Allocate the NV-DDR bounce buffer with kcalloc() instead of putting
  it on the stack, because cadence-nand-controller checks
  virt_addr_valid() without !object_is_on_stack() and can DMA-map an
  8-byte NV-DDR status read on kernels without CONFIG_VMAP_STACK.
- Reject non-positive chip->ecc.steps (<= 0) alongside
  > TOSHIBA_NAND_MAX_ECC_STEPS (avoiding zero-length transfers and
  ZERO_SIZE_PTR).
- v2: https://lore.kernel.org/r/20261220130422.209542-1-zihengw03@163.com

Changes in v2:
- Point Fixes: to a9ecc8c814e9 ("mtd: rawnand: Choose the best timings,
  NV-DDR included") instead of fca88925d769, because only SDR existed
  at fca88925d769 and older stable trees lack NAND_COMMON_TIMING_NS()
  from d7a773e8812b.
- Handle NV-DDR double-byte 8-bit status reads in
  toshiba_nand_benand_read_eccstatus_op() using a temporary 2x buffer
  and copying even bytes back into ecc_status[], and guard
  chip->ecc.steps against TOSHIBA_NAND_MAX_ECC_STEPS.
- v1: https://lore.kernel.org/r/20261220093324.183232-1-zihengw03@163.com

QEMU (x86_64, KASAN + lockdep) runtime selftest details (temporary
in-module selftest calling toshiba_nand_benand_eccstatus() against a mock
->exec_op() modeling NV-DDR double-clock-edge byte duplication and
verifying !ZERO_OR_NULL_PTR(out) && !object_is_on_stack(out) &&
virt_addr_valid(out) on NV-DDR transfers). All 7 cases passed with zero
KASAN or lockdep reports:
- NV-DDR 4-sector [1, 2, 3, 0x0F] (len=8, dma_safe=1, max=3,
  corrected=6, failed=1, delay_ns=400)
- NV-DDR 8-sector [0..6, 0x0F] (len=16, dma_safe=1, max=6,
  corrected=21, failed=1)
- SDR 4-sector [1, 2, 3, 0x0F] (len=4, max=3, corrected=6, failed=1,
  delay_ns=400)
- NV-DDR -EIO error path (fallback to nand_status_op())
- ecc.steps=9 and ecc.steps=-1 (-EOPNOTSUPP fallback to
  nand_status_op())
- ecc.steps=0 on NV-DDR (-EOPNOTSUPP fallback to nand_status_op(),
  ret=0, fb=1)

 drivers/mtd/nand/raw/nand_toshiba.c | 34 ++++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_toshiba.c b/drivers/mtd/nand/raw/nand_toshiba.c
index 32062b26a1f6..0302de7403c2 100644
--- a/drivers/mtd/nand/raw/nand_toshiba.c
+++ b/drivers/mtd/nand/raw/nand_toshiba.c
@@ -6,6 +6,8 @@
  * Author: Boris Brezillon <boris.brezillon@free-electrons.com>
  */
 
+#include <linux/slab.h>
+
 #include "internals.h"
 
 /* Bit for detecting BENAND */
@@ -32,16 +34,40 @@ static int toshiba_nand_benand_read_eccstatus_op(struct nand_chip *chip,
 	u8 *ecc_status = buf;
 
 	if (nand_has_exec_op(chip)) {
-		const struct nand_sdr_timings *sdr =
-			nand_get_sdr_timings(nand_get_interface_config(chip));
+		const struct nand_interface_config *conf =
+			nand_get_interface_config(chip);
 		struct nand_op_instr instrs[] = {
 			NAND_OP_CMD(TOSHIBA_NAND_CMD_ECC_STATUS_READ,
-				    PSEC_TO_NSEC(sdr->tADL_min)),
+				    NAND_COMMON_TIMING_NS(conf, tADL_min)),
 			NAND_OP_8BIT_DATA_IN(chip->ecc.steps, ecc_status, 0),
 		};
 		struct nand_operation op = NAND_OPERATION(chip->cur_cs, instrs);
+		u8 *ddrbuf = NULL;
+		int i, ret;
+
+		if (chip->ecc.steps <= 0 ||
+		    chip->ecc.steps > TOSHIBA_NAND_MAX_ECC_STEPS)
+			return -EOPNOTSUPP;
+
+		/* ECC status bytes are received twice in NV-DDR mode */
+		if (nand_interface_is_nvddr(conf)) {
+			ddrbuf = kcalloc(2, chip->ecc.steps, GFP_KERNEL);
+			if (!ddrbuf)
+				return -ENOMEM;
+
+			instrs[1].ctx.data.len *= 2;
+			instrs[1].ctx.data.buf.in = ddrbuf;
+		}
 
-		return nand_exec_op(chip, &op);
+		ret = nand_exec_op(chip, &op);
+		if (!ret && ddrbuf) {
+			for (i = 0; i < chip->ecc.steps; i++)
+				ecc_status[i] = ddrbuf[i * 2];
+		}
+
+		kfree(ddrbuf);
+
+		return ret;
 	}
 
 	return -ENOTSUPP;
-- 
2.43.0

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
