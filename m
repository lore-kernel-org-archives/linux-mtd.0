Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D402606A333
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 10:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l86wGpXf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2NFfHoo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mC1PD+bdWbNsFasJCUZtqmFDFQASt+nRH3I46iVXFLI=; b=l86wGpXfS9BKrPl3au66kFnRD8
	UHteJJQN+jhovgHzuwRXzF2Xlsj7zezeWFN8ULH7Sq3M80CMajVl3IBVhPymwDzXlKK+aIq75wrXu
	ZL3AqEYEFXpsBbDUXgpAX2aXx0Cn0ch6XqSFjqqC8tJpZiMPbV6S+EbN8S0P3JsW3AlAd38zCR/Vc
	F8cSBWCvaimym+Sx2X4hLFDgPqRg4oBb/Ce3XiX7kT1OKvjh1AwO6ECGax7/Xs/uGEf+DL5wNIwKR
	Uts2LHWMDvj8HjsIsZh8Fxoak6m5mAF1/WJXNOPHWCik9JJt4CtcFRoWP/TSf81q1WiGkboQNwUX5
	kXpO7wkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8vP-0000000GRiT-19O8;
	Thu, 17 Dec 2026 10:41:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8vN-0000000GRhB-3fsM
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 10:41:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EE27061FB4;
	Thu, 17 Dec 2026 10:41:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797504084;
	b=1G8/iz3fD1mXYd45LLA+ZdfkVyZ1P+kPN4FigIQf5FgXPv/2VZsPzrdoqF4KNiLodsnw
	 J+Q0veKvJIsOrQxn7U+823jy091TgHvaFrmxlHJXCqWlvSo+SDJSkN8/PdlXKiRqrzxoB
	 Z83HxZmOcBrC/GFamJBH3Pno//dOVgZvUHnAR0muNojWABoac5ztNbfbsvfiAnq2OuuIe
	 nk7VKxzI+DdtEWQmz159K0EkIPkSOtqRSzNKO6C0m+9IhfKt3H8net6vTld57OzJR46Ee
	 dF4/R/gz7I0Zh/4IRwbXQn7W5eRVWnEkDGKS+Uu5iHvRbjmlwjg+hQoqIRymwWAQJUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797504084;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pCXT0DNxBNAtLaIC+kppml4/J7PDInFA+9GJVLKe9Oc=;
	b=GZL+8Tax1FZI1LXXZB8Wbg+0+D1QMK6So+EVX2/ml3h1BU8xmH3FtnW34/UgKqkeQOHb
	 4nAsNBDJhGynvlzRLyhQAwxohcQq/ahfLmCtVCH0Zka2Vqy8UeV8EKqHlqICqOHorQ0zk
	 oHoqMAN11xIUBndYA9IyisDidfumPMyYDBeEFK+zal0BpCjWYMqEZ8rd/abtpIhWE1NUA
	 Km+Zt/Oyjew9e3r8H84m88A6U42EHMi5ru1dmSAxQ8WqPCfIGBdH8uuvJrOPxdyVMj3XT
	 cjNplBoee1WHg8vb9+0GFXI1s6U+wSyPQvwoCWY6dMzfQ92Qrc2fsSgQnU11QhVah6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DBDDC1F01565;
	Thu, 17 Dec 2026 10:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797504084;
	bh=pCXT0DNxBNAtLaIC+kppml4/J7PDInFA+9GJVLKe9Oc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=R2NFfHoowId16gJAkFSKiDIDVGzIDQYrwn2OyCxXkQewWDWxQG9j8A1iCFWxrbGpx
	 GcsVKl/ZrGotyC6gyaqEJj8viSNdnu67UvWb06Bwa+f5/Kl+1+R51XBKvMeNC1dYQ6
	 xG2miVvqT5MGtIpM+J0CoG9LQs+l8TXYOJrerD19vhXTl7QnutEXfY4LlschSIGOol
	 9myFDXzgI9feWGXxC2ucKqcQnb2JDAur4+ikzHYJM9L932kkExI6t9RlzpaSZCTnO4
	 haY6fYVSo7sc5rc9QAXsPwgIKmncgKqdS4dh1v1HriP06d54Xr/K+UCuC1EzvYqtkq
	 v6Mf2GmBE4iWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6B32E54BBC;
	Thu, 17 Dec 2026 10:41:23 +0000 (UTC)
From: Eric Yun Lin Chiang via B4 Relay <devnull+ericyunlinchiang.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 18:40:34 +0800
Subject: [PATCH v2 2/3] mtd: spi-nor: sfdp: parse the SCCR multi-chip map
 after the SCCR map
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-b4-spinor-dice-v2-v2-2-c3c9f1ade589@gmail.com>
References: <20261217-b4-spinor-dice-v2-v2-0-c3c9f1ade589@gmail.com>
In-Reply-To: <20261217-b4-spinor-dice-v2-v2-0-c3c9f1ade589@gmail.com>
To: pratyush@kernel.org, mwalle@kernel.org
Cc: miquel.raynal@bootlin.com, tudor.ambarus@linaro.org, 
 linux-kernel@vger.kernel.org, richard@nod.at, vigneshr@ti.com, 
 linux-mtd@lists.infradead.org, takahiro.kuwano@infineon.com, 
 Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797504050; l=3369;
 i=ericyunlinchiang@gmail.com; s=buildserver; h=from:subject:message-id;
 bh=R40x2EZRe15dMwa3UiPdqniWU/8GXEhdWEWPYEnBE1o=;
 b=U7uYeQpunXYN0pWCaV+CzLnPyvd0zmSJmtaN86Qy1HsHmOQTVvGsKgMAx+eIcjk5d0aRiUalK
 iPMjMYP7QGdDpRcYnsMW65NfUwKl0LG6NRZw8BRNt17wWMMhx/om/3d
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>

spi_nor_parse_sccr_mc() resizes params->vreg_offset to one entry per die
and fills entries 1 to n_dice - 1. Entry 0, the die 0 offset, comes from
spi_nor_parse_sccr(). When SFDP lists the multi-chip map but no usable
SCCR map (none, or one shorter than 22 DWORDs, which is rejected and
rolled back), vreg_offset is still NULL, devm_krealloc() allocates it
without zeroing, and entry 0 is never written. The Spansion fixups then
use it as the die 0 register address; their check
(!n_dice || !vreg_offset) does not catch it.

The parameter headers can come in any order, and when the multi-chip map
is listed before the SCCR map, spi_nor_parse_sccr() later resets n_dice
to 1 and the offsets of the other dice are lost.

Parse the multi-chip map after all other parameter tables, so it always
extends a parsed SCCR map, and reject it when there is none, so it is
dropped like any other bad optional table.

Found, fixed and tested with an AI coding assistant (Claude); reviewed
and submitted by the author.

Fixes: 7ab8b810757a ("mtd: spi-nor: sfdp: Add support for SCCR map for multi-chip device")
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
v1 -> v2:
- Subject was "ignore the SCCR multi-chip map without an SCCR map": the
  multi-chip map is now parsed after all other parameter tables, so a
  map listed before the SCCR map keeps its offsets (v1 left that case as
  it was). A multi-chip map without an SCCR map is still dropped.
---
 drivers/mtd/spi-nor/sfdp.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/spi-nor/sfdp.c b/drivers/mtd/spi-nor/sfdp.c
index 4d77354ee..4baa1285f 100644
--- a/drivers/mtd/spi-nor/sfdp.c
+++ b/drivers/mtd/spi-nor/sfdp.c
@@ -1422,6 +1422,14 @@ static int spi_nor_parse_sccr_mc(struct spi_nor *nor,
 	size_t len;
 	int ret;
 
+	/*
+	 * The table only describes the additional dice. Die 0 comes from the
+	 * SCCR map, so without a parsed SCCR map vreg_offset[0] would be left
+	 * uninitialised.
+	 */
+	if (!params->n_dice || !params->vreg_offset)
+		return -EINVAL;
+
 	len = sccr_mc_header->length * sizeof(*dwords);
 	dwords = kmalloc(len, GFP_KERNEL);
 	if (!dwords)
@@ -1537,6 +1545,7 @@ int spi_nor_check_sfdp_signature(struct spi_nor *nor)
 int spi_nor_parse_sfdp(struct spi_nor *nor)
 {
 	const struct sfdp_parameter_header *param_header, *bfpt_header;
+	const struct sfdp_parameter_header *sccr_mc_header = NULL;
 	struct sfdp_parameter_header *param_headers = NULL;
 	struct spi_nor_flash_parameter *save_params;
 	struct sfdp_header header;
@@ -1695,7 +1704,8 @@ int spi_nor_parse_sfdp(struct spi_nor *nor)
 			break;
 
 		case SFDP_SCCR_MAP_MC_ID:
-			err = spi_nor_parse_sccr_mc(nor, param_header);
+			/* It extends the SCCR map: parse it after the loop. */
+			sccr_mc_header = param_header;
 			break;
 
 		default:
@@ -1716,6 +1726,15 @@ int spi_nor_parse_sfdp(struct spi_nor *nor)
 		}
 	}
 
+	if (sccr_mc_header) {
+		save_params[1] = *nor->params;
+		if (spi_nor_parse_sccr_mc(nor, sccr_mc_header)) {
+			dev_warn(dev, "Failed to parse optional parameter table: %04x\n",
+				 SFDP_PARAM_HEADER_ID(sccr_mc_header));
+			*nor->params = save_params[1];
+		}
+	}
+
 	err = spi_nor_post_sfdp_fixups(nor);
 	if (err)
 		goto clear_sfdp_ptr;

-- 
2.53.0



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
