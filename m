Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB84606A31A
	for <linux-mtd@archiver.kernel.org>; Sun, 20 Dec 2026 09:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hoPOkh1u;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qfHIC1OD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=w0s2/dSazCwQikih/b2qX5SGayniG05gz75vbmiIwLg=; b=hoPOkh1uy1mXB4DDs7wejnNhs2
	D+ElvQ10VJlGQ0oCZm/F5Bjwp5qLUasyb45t4vXQmn09DogVl33oVc89VMYPikJPSC+ohTuJ5WaBj
	eq088bVxCJ7WUFvYg/XdUd9EcvFAR5qb4wJ/zpDraXy/3Iud7KcKrTehc4C9jIsSC2V7sDR1W8nSO
	f1JDdbSLEFWrYMIYLOArmhhcmyzudfIEWXXWvHM5aBHxj7IZdUt6N33YKFVWVdyl4L4zG6l/Uhi/L
	YztGJOf16MPqOh388ltjImdmMKlAVDZoSYYATVi/F/1WeIyTkTn7Tn3pmt5ChBitxOnUe9y8mG5mj
	BdWeXEHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDIj-00000005wf4-3zmL;
	Sun, 20 Dec 2026 09:33:57 +0000
Received: from m16.mail.163.com ([220.197.31.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDIe-00000005weO-2wmH
	for linux-mtd@lists.infradead.org;
	Sun, 20 Dec 2026 09:33:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=En
	cDC2satpcTlYBN0EgXOCl3DRZ8KTNXs7u71nQQ46M=; b=qfHIC1ODDcPP/TEG4v
	Y7mlNZHo1FE/OVRjoN/xyvQaErM0Z588wIVdSIdbAHqa3K090czKotv9Qq+IYaOX
	axJEbbBtuGGqJRlfnig6Evj1v3tdY8Ebr0MZO7H8PgUKbC128tGZZYQ8e1H1VOmA
	lnazuvGH2XZyLDw06+gO8uPrA=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDHpCHkoCdrvbUhQA--.44954S2;
	Sun, 20 Dec 2026 17:33:25 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: rawnand: toshiba: use NAND_COMMON_TIMING_NS() for BENAND ECC status
Date: Sun, 20 Dec 2026 17:33:24 +0800
Message-ID: <20261220093324.183232-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wDHpCHkoCdrvbUhQA--.44954S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KrWrJw1UCFW8KFWDGw43Awb_yoW8KF4kpa
	yjkay7Gr45GFWrAr1Duay8ury3W3Z5GrWYkryrZ34fuFnxXFyYvw1Yq342yF15C3yxZr13
	WFy0ga4jq3WUA3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Um-ewUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gUGVmsnoOV+5gAA3q
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_013353_307910_8FE8E42C 
X-CRM114-Status: GOOD (  10.89  )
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

Use NAND_COMMON_TIMING_NS(conf, tADL_min) instead, matching nand_base.c,
so both SDR and NV-DDR interface configurations supply tADL_min safely
without falling back to a regular status read.

Fixes: fca88925d769 ("mtd: rawnand: toshiba: Support reading the number of bitflips for BENAND (Built-in ECC NAND)")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1).
Not tested on real BENAND hardware; runtime-tested in QEMU (x86_64,
KASAN + lockdep) with a temporary in-module selftest calling
toshiba_nand_benand_read_eccstatus_op() on both NAND_NVDDR_IFACE and
NAND_SDR_IFACE: unpatched crashed with a KASAN null-ptr-deref/GPF on
NV-DDR; patched succeeded on both interfaces with delay_ns=400 and
zero KASAN or lockdep reports.

 drivers/mtd/nand/raw/nand_toshiba.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_toshiba.c b/drivers/mtd/nand/raw/nand_toshiba.c
index 32062b26a..0a470218c 100644
--- a/drivers/mtd/nand/raw/nand_toshiba.c
+++ b/drivers/mtd/nand/raw/nand_toshiba.c
@@ -32,11 +32,11 @@ static int toshiba_nand_benand_read_eccstatus_op(struct nand_chip *chip,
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
-- 
2.43.0

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
