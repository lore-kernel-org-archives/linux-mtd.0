Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AA1606A31D
	for <linux-mtd@archiver.kernel.org>; Tue, 15 Dec 2026 08:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NPOy68I5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPnwkuIY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version
	:Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9STt2ynYdNX0bT0WZtpcNpgJ4IOHJ3RSPysEUEN9Zew=; b=NPOy68I59OFTZIyidRzuXVk1kf
	V2AcDUkoR2lh4HUyb7MJ7I9dwY7nEHjpkR4hTaqsAb1w+MyVo2wD2EEa09vEfO9M9vW6G8s4r98Gt
	jPNHEpTtaoEzHp2dzuqYODg+ITPxFtcZE5A2vj8LWYRD+OttLBEGA5+1CmgNZWdgNqaQ3W6T/p7Hj
	mAtyKybch2A1uLOx8mAcaG2PXUkGGBqO8asoy/bm3VrZ2OrurSc5p7ApYJdwxp5IP1dGj8YeoQg2C
	26PxUjLySJaPs5io2v1w6iZyKIlNbMFMcqgNQPPDPH3VirPFhrlOIdCT9UGvn7GkHCqVOSEh9iNwx
	lMkq1lYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNW6-00000009qqY-2wpG;
	Tue, 15 Dec 2026 08:04:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNW5-00000009qqS-0IGZ
	for linux-mtd@lists.infradead.org;
	Tue, 15 Dec 2026 08:04:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7160B42D7F;
	Tue, 15 Dec 2026 08:04:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797321848;
	b=miE1iTWPxFqvOZ1qxSxIU6KIPRgme1moySLungWK3cK4U4NgNc4nzn45aq36njbkX3jE
	 qRa7K5poffqK2j+Q8XOPK4JRC6fCBe13OZN4QP29v1i5SlqAVGkx7XY1HCsYBQ1x90Ny1
	 NnjRWTsig26IUOwGYI6bs217nej9YOiHou2FKs6SxBiasUUDmcq3uy01UP+Whr504t+tR
	 Sgc/EDJDQ4ei0iBCCz+dHklHLT4BZklraKZCQl3DHqH80szuXRuGKTVqLlEG/btFvgJuD
	 enAWXGWOP57HnEN7YYboenxgw63b9mO+cPlX13j37BzzvNCCA7xen8zTI2/I/itgo7A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797321848;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZpvBvKu3wX59K3+ZaYYLdvFktMgAO92LODZdGJifq1U=;
	b=SA7xd/O6hjLVBtYdjaXikraD14ESOwniQ0N5qJm863VMT703PbWcCUZgaCxj0n3KQpvT
	 Lj+n+xijV9wmyWZ0JMK+un1We1S1mUcKaoK9uDl0wq7g6jKTaayOrolU8xbwEw22bDePP
	 213i/+DEy7aE5eRaMfbZJbSPG3OjFDbmmRt25e2/Yl7ZUM04c+4l25bKuVRlGqzqpN9Qd
	 xK/WLf3NTRhpkm3LtKqEqzpGRzhjAVhPds+/6xqNgGjVYiA7Cr0OXjg9pwD1fXQ4gJp8Y
	 Za9psSXkn+NbhSAHVeswMlNMUlDy1vNYaejb1lZECjiu1Cdhpe5yswAGqNI9r4ZbJ2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D8ABF1F01567;
	Tue, 15 Dec 2026 08:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797321848;
	bh=ZpvBvKu3wX59K3+ZaYYLdvFktMgAO92LODZdGJifq1U=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MPnwkuIYAAxh47SlN1/03bOZJ7Ypt2nNV6RZF6KRiJZrwYeoaqCjWLYNdZw3EZtys
	 rC98AL7myMkDZNYoRwdy5h2SrYBzkc/IMmY0R30q7d/gOC6pczbsRQxyVuLeKoMCN2
	 J1CH6YWb4+o8HEVasKRXo3YVAPTxvu9qoFvA6jC7HKmedHmL5P1Poh0YdevmRtsiKe
	 rtqkq4Zlx0dMDbxVVhJwGi/X42DLkFkfMPQSkQp0MVUlqNqAn7r5XPoJ52/4w+tpI1
	 04xECP7PrvbIXX+h3fCbW9XkKqgyLescyWQ/YIGTlKbnoX8TZCvsFv5/TvQ/ge4ZFB
	 HqWz584pmLPFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 36D625401F;
	Tue, 15 Dec 2026 08:04:07 +0000 (UTC)
From: HaeImAlan via B4 Relay <devnull+me.haeimalan.com@kernel.org>
Date: Tue, 15 Dec 2026 16:04:05 +0800
Subject: [PATCH] mtd: spinand: foresee: add support for F35UQA512M
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-f35uqa512m-v1-1-5dc7a1cc9c15@haeimalan.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3TRj09LCRFNDo1zdJCMjg+REI3MDwzRzJaCGgqLUtMwKsGHRsRB
 +cWlSVmpyCcgEpdpaAFYaeiFuAAAA
X-Change-ID: 20261215-f35uqa512m-b220ca2701f7
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 HaeImAlan <me@haeimalan.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1858; i=me@haeimalan.com;
 s=default; h=from:subject:message-id;
 bh=PVUtXcyliKTzJvayEJAewxFfMWuK9sQR2KU3rq+tXfo=;
 b=owGbwMvMwCX2VAkCGE+rJTFkK3wp42a8sfW7l8aCEo+g8zpNYplR15v+M+8sLn65RVB+iUXAl
 I6JLAxiXAyWYoosXpIvgi///7mf03Pqa5g5rEwgQ6RFGhiAgIWBLzcxr9RIx0jPVNtQz9BIx0DH
 mIGLUwCmuvQlw/+ktf3LNDmYNr1xOKtREKjUn8DvPdkqOz9FIqRvdodWnwDDf7/iz1entYixPZm
 U0GS2/aTBrb+VSxr3OZkf9NxgVu4ynQcA
X-Developer-Key: i=me@haeimalan.com; a=openpgp;
 fpr=4A19E853D3FFF9BF094995EBE522222222222222
X-Endpoint-Received: by B4 Relay for me@haeimalan.com/default with
 auth_id=1883
X-Original-From: HaeImAlan <me@haeimalan.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: me@haeimalan.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: HaeImAlan <me@haeimalan.com>

Add the FORESEE F35UQA512M, a 512 Mbit 1.8 V SPI NAND used in the Xiaomi
AX3000E router. It is a smaller F35SQA001G: 2048 + 64 byte pages, 64
pages per block, 512 blocks of which at most 10 are bad, and 1-bit
on-die ECC per sector with the same status bits and spare layout. It
supports the same x1, x2 and x4 cache read and program load commands.

The entry and this description were drafted with an AI coding assistant
(Claude). The values were checked against the datasheet, and the ID
against the chip on the board.

Link: https://www.lcsc.com/datasheet/C5126825.pdf
Signed-off-by: HaeImAlan <me@haeimalan.com>
---
 drivers/mtd/nand/spi/foresee.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/mtd/nand/spi/foresee.c b/drivers/mtd/nand/spi/foresee.c
index c12591395..a342f2d37 100644
--- a/drivers/mtd/nand/spi/foresee.c
+++ b/drivers/mtd/nand/spi/foresee.c
@@ -123,6 +123,16 @@ static const struct spinand_info foresee_spinand_table[] = {
 		     SPINAND_HAS_QE_BIT,
 		     SPINAND_ECCINFO(&f35sqa002g_ooblayout,
 				     f35sqa002g_ecc_get_status)),
+	SPINAND_INFO("F35UQA512M",
+		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x60, 0x60),
+		     NAND_MEMORG(1, 2048, 64, 64, 512, 10, 1, 1, 1),
+		     NAND_ECCREQ(1, 512),
+		     SPINAND_INFO_OP_VARIANTS(&read_cache_variants,
+					      &write_cache_variants,
+					      &update_cache_variants),
+		     SPINAND_HAS_QE_BIT,
+		     SPINAND_ECCINFO(&f35sqa002g_ooblayout,
+				     f35sqa002g_ecc_get_status)),
 	SPINAND_INFO("F35SQB002G",
 		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x52, 0x52),
 		     NAND_MEMORG(1, 2048, 128, 64, 2048, 40, 1, 1, 1),

---
base-commit: 91d67e9cb907c85ad19e23bbb5657f467833c532
change-id: 20261215-f35uqa512m-b220ca2701f7

Best regards,
--  
HaeImAlan <me@haeimalan.com>



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
