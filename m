Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B391760A261F
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 10:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0kExU6Wq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/p+cSpa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GVG7HMxu0qfnNzMLGdKk+ccWmwpEXwaThheBaN5fIgI=; b=0kExU6Wqq1XZolh+hdWLSeY+dQ
	ECWa/og2E+ydhSnXKDy4XUlOufRHHa584r87S3f419fthPtfVdPU/NxJF00S5vyOxtmbkDDcyptDA
	8oRNBbW9yj7va54cj73wB6DkB0DUSU21sEZM8ldrGfT5vOgx1stJeh0yeQHSPFDuthc8gcozMUE2l
	kN4lb0doFisA3pEFxt+2w4WvIcoi0MHQqUNWbjRy8KGT+27UQzBwd8LiihXQNHQhlISrGcFsEVt8M
	/4D07aVYtUj089aRfwF6uvdxUkxlDEi+iW1YlOyvvEUd/UeRQvpjfmbytHO9MgNi6soOycSM6eLhQ
	HXUQKbEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUvu-00000001zIJ-1mUa;
	Fri, 18 Dec 2026 10:11:26 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUvq-00000001zF7-08rA
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 10:11:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 770BB44635;
	Fri, 18 Dec 2026 10:11:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797588681;
	b=hit7HbLCtGtzeGGrkdn0Rflw6YXlRFimnSHPT2B+Dn8ZLTG6shd/dA3RjQHh1vfF2SIw
	 SepkEw+EOqqM5HCv95aFz1hDk46Dzv5j7y8zqM0uneRq8n19zh/Qtjr+CIRJcFmd+Far7
	 fCd5Ve5aXktLHu8WwNORdD8m/EgdwMl9k8LKsfutMggWu0Sh5oCsgg998QUw2pGMW5lml
	 FoGjsIiHY0E1fdkUS1qr/y9Amfi4F64kGS7S4Eo/5AKUa/8QKTFOUjdufu4miQ1zKL9kp
	 UyjT1RjwYoNS0mBDK4BRk4lplMIoww+2iqXWR/adac6QACIhAm4LCZ9fKwzes2STBaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797588681;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OOckocaUcYkrOxZOdZbyvTfKxwLUr7WtMY6I1+1Kbjo=;
	b=Ha7Rrzy/Q6pOsftLn8ihqHSMkyLV5Ssm0kPUxsUh9qfJ5js55zCNbPjulVSE6b5SaxIK
	 9LjTXIxiJYX7T+BbAd1ZuACd3q09m2KKxbOwYn89I/O5gpIIsBbS1omXlFH0EYvp7f9jP
	 /tJOeYlbqm1eYW3lBIvYIrvTqqk8VvAFoubYNz73QdEIte0wMIiYShIpEKtPOX6jmJ6+d
	 omnUF7NPW6LHW0btQOeOSdCglpP6c3m+YPgrYDVG/KAw4V99eDcXDlziG+gLqFDEKMwSu
	 WZwfdYZuvU/9bnE9d3hHHhgqL9Qo6HlIMEBOc0gIlLys3g6o4HF40MDbiwkFnkyirug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 744AE1F000E7;
	Fri, 18 Dec 2026 10:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588681;
	bh=OOckocaUcYkrOxZOdZbyvTfKxwLUr7WtMY6I1+1Kbjo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M/p+cSpadVwg9GdvxYb1DVKnCx8IHg56bFpe+dkyTlhlXGRDbX24/boKd7WSlyna2
	 Zz8AfsYjIgSlwSwuxGLwt75kK95tEAZs1PblHHKpB/qq4T/z5iEKttTvJFa545r8vE
	 4Bvs5aWhlmkcbr5y9Peqjlo6xCqZBCsekbmWFiw69QfAmwDtlzfAoMOz16VlOFRW5a
	 LonI5jOP0O2pgdyKNFQSm6jKuWk28lfnlHFX1XLst7vdiig1fKxuk2RJZKQFZ72goU
	 tRFCsTeiANmIKooLnkFF/WShPCDN3laCck/jUimbPUjtIgUwaGVwrRuARxgva+fw2q
	 w1VMNX31t+tRA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 031F955208;
	Fri, 18 Dec 2026 10:11:12 +0000 (UTC)
From: Eric Yun Lin Chiang via B4 Relay <devnull+ericyunlinchiang.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 18:10:26 +0800
Subject: [PATCH v3 2/2] mtd: spi-nor: erase by die only when the dice split
 the flash evenly
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-b4-spinor-dice-v3-v3-2-4d2893a62235@gmail.com>
References: <20261218-b4-spinor-dice-v3-v3-0-4d2893a62235@gmail.com>
In-Reply-To: <20261218-b4-spinor-dice-v3-v3-0-4d2893a62235@gmail.com>
To: pratyush@kernel.org, mwalle@kernel.org
Cc: richard@nod.at, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, miquel.raynal@bootlin.com, vigneshr@ti.com, 
 tudor.ambarus@linaro.org, Takahiro.Kuwano@infineon.com, 
 Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797588639; l=5696;
 i=ericyunlinchiang@gmail.com; s=buildserver; h=from:subject:message-id;
 bh=3aUU/C5cBEn9dgLxoeko+lfe1UJmVoxtvfzi1g/0em4=;
 b=AxMIgd708aSAoHhwZxEh0Xzn8oPSLoHp5o9mbnJx2YVyRzTrhEuy5quo17KCbKDCb280bgCkY
 KQOFbVmQ2lYA2f+JFhScRh4s6fy92BFcFIDsKqrArrrYF9/wEOP+R3+
X-Developer-Key: i=ericyunlinchiang@gmail.com; a=ed25519;
 pk=SLmxL70hUNjRfGszN4A3xVdFdXkbmwKTu3X58JWsH2I=
X-Endpoint-Received: by B4 Relay for ericyunlinchiang@gmail.com/buildserver
 with auth_id=1832
X-Original-From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: ericyunlinchiang@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>

spi_nor_erase() uses die erase when the request covers the whole flash,
or when addr and len are multiples of die_size, tested with the mask
die_size - 1. die_size is mtd->size / n_dice. The size comes from the
BFPT density and the die count from the SCCR multi-chip map or a vendor
fixup, and nothing checks that they give equal, power-of-two dice. When
they do not:

- the mask test accepts requests that are not die aligned. With three
  dice on a 128 MiB flash (die_size 0x2aaaaaa), a 64 KiB erase at 0
  passes and becomes an erase of the whole first die;
- spi_nor_erase_dice() subtracts die_size until len is zero, which does
  not happen when len is not a multiple of it, so it keeps issuing die
  erases past the end of the flash (in the test it stopped only because
  the fake controller refused further commands). spi_nor_erase_dice()
  takes len as size_t; on 32-bit builds the subtraction wraps and can
  reach zero: with one die and a 96 MiB density, a 32 MiB erase at 0
  issued 43 whole-chip erases and returned success on ARM32.

Check the geometry once, in spi_nor_late_init_params(), after the SFDP
tables and all fixups (including the late_init ones that set n_dice)
have run. When n_dice does not divide the size into power-of-two dice,
warn and set SNOR_F_NO_DIE_ERASE; spi_nor_erase() then uses sector
erase for every request. This includes a whole-chip erase: on such a
table it is no longer one chip erase command but one erase per sector
(24576 with 4 KiB sectors on the 96 MiB single-die table), which is
slower but stays inside the flash. n_dice itself is kept: the Spansion
and Winbond ready and register helpers loop over it, and with n_dice 0
they would report the flash ready without polling any die. Without die
information (n_dice is 0) nothing changes. All in-tree flash_info sizes
are powers of two and the in-tree vendor die counts divide them, so no
supported part changes behaviour.

Found, fixed and tested with an AI coding assistant (Claude); reviewed
and submitted by the author.

Fixes: 9641423174d0 ("mtd: spi-nor: add erase die (chip) capability")
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
v2 -> v3:
- The geometry check moved from spi_nor_erase(), where it ran on every
  erase, to spi_nor_late_init_params(), after SFDP parsing and all
  fixups (Takahiro asked for the check after SFDP parsing). It sets the
  new SNOR_F_NO_DIE_ERASE flag (shown in debugfs) instead of being
  tested per request.
- New behaviour: when the size divides evenly but not into power-of-two
  dice (the 96 MiB single-die table), a whole-chip erase now uses sector
  erase too; v2 still sent one chip erase there.
---
 drivers/mtd/spi-nor/core.c    | 21 +++++++++++++++++++--
 drivers/mtd/spi-nor/core.h    |  1 +
 drivers/mtd/spi-nor/debugfs.c |  1 +
 3 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
index 91e140f47..d11f1fa30 100644
--- a/drivers/mtd/spi-nor/core.c
+++ b/drivers/mtd/spi-nor/core.c
@@ -1778,6 +1778,7 @@ static int spi_nor_erase(struct mtd_info *mtd, struct erase_info *instr)
 {
 	struct spi_nor *nor = mtd_to_spi_nor(mtd);
 	u8 n_dice = nor->params->n_dice;
+	bool die_erase = !(nor->params->flags & SNOR_F_NO_DIE_ERASE);
 	bool multi_die_erase = false;
 	u32 addr, len, rem;
 	size_t die_size;
@@ -1795,7 +1796,7 @@ static int spi_nor_erase(struct mtd_info *mtd, struct erase_info *instr)
 	addr = instr->addr;
 	len = instr->len;
 
-	if (n_dice) {
+	if (n_dice && die_erase) {
 		die_size = div_u64(mtd->size, n_dice);
 		if (!(len & (die_size - 1)) && !(addr & (die_size - 1)))
 			multi_die_erase = true;
@@ -1808,7 +1809,7 @@ static int spi_nor_erase(struct mtd_info *mtd, struct erase_info *instr)
 		return ret;
 
 	/* chip (die) erase? */
-	if (len == mtd->size || multi_die_erase) {
+	if ((len == mtd->size && die_erase) || multi_die_erase) {
 		ret = spi_nor_erase_dice(nor, addr, len, die_size);
 		if (ret)
 			goto erase_err;
@@ -2929,6 +2930,22 @@ static int spi_nor_late_init_params(struct spi_nor *nor)
 	if (params->n_banks > 1)
 		params->bank_size = div_u64(params->size, params->n_banks);
 
+	/*
+	 * Erasing by die needs the flash to split into n_dice equal parts of a
+	 * power-of-two size. The density and the die count may come from SFDP,
+	 * so check them once all fixups have run.
+	 */
+	if (params->n_dice) {
+		u32 rem;
+		u64 die_size = div_u64_rem(params->size, params->n_dice, &rem);
+
+		if (rem || !die_size || die_size & (die_size - 1)) {
+			dev_warn(nor->dev, "%u dice do not split %llu bytes into equal power-of-two parts, die erase disabled\n",
+				 params->n_dice, params->size);
+			params->flags |= SNOR_F_NO_DIE_ERASE;
+		}
+	}
+
 	return 0;
 }
 
diff --git a/drivers/mtd/spi-nor/core.h b/drivers/mtd/spi-nor/core.h
index 670182b3c..f52399ed0 100644
--- a/drivers/mtd/spi-nor/core.h
+++ b/drivers/mtd/spi-nor/core.h
@@ -109,6 +109,7 @@
  */
 enum spi_nor_option_flags {
 	SNOR_F_HAS_SR_TB	= BIT(0),
+	SNOR_F_NO_DIE_ERASE	= BIT(1),
 	SNOR_F_BROKEN_RESET	= BIT(2),
 	SNOR_F_4B_OPCODES	= BIT(3),
 	SNOR_F_HAS_4BAIT	= BIT(4),
diff --git a/drivers/mtd/spi-nor/debugfs.c b/drivers/mtd/spi-nor/debugfs.c
index f9ec5697a..25bd15881 100644
--- a/drivers/mtd/spi-nor/debugfs.c
+++ b/drivers/mtd/spi-nor/debugfs.c
@@ -14,6 +14,7 @@
 #define SNOR_F_NAME(name) [ilog2(SNOR_F_##name)] = #name
 static const char *const snor_f_names[] = {
 	SNOR_F_NAME(HAS_SR_TB),
+	SNOR_F_NAME(NO_DIE_ERASE),
 	SNOR_F_NAME(BROKEN_RESET),
 	SNOR_F_NAME(4B_OPCODES),
 	SNOR_F_NAME(HAS_4BAIT),

-- 
2.53.0



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
