Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F402606A31D
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 12:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AvfnH/Ua;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=jkPRlcef;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JOamWiLY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3GG1mxnPLpU74b9LEtz+WTB3E9osrQlB+K2SLJuuhl0=; b=AvfnH/Ua3JyY03NJzI50keyS+/
	VMUhGyrMAnHeHAX2BNF/Y/VFjwjYzV5ORHc+ZwY8Kh4FTMvsMAd1+Z6PkWziGF8Rqz0dG76Tmpb7P
	0TTip2cccqwieDLd0AHYGJZ8BGkbTORnsWRW2Sb49mPwDM1fwJBh1f7s3sCZ1OM41QOS3NOaDkraM
	jw46V9wnHR9vyIaxgzs4aezR3jQjKwAJmiTsICxjmB+MS7EjHT81s8LxP8I5XCD8Kg4frzv1SLgxD
	KkjOU10vausju4rHRk+9/chzJzWErvjWImARWKOICDMEHYvbpnLezdalAUzPgYv5ge70G2dw6qkJi
	0rFFbZpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzJp-00000000coe-0Adh;
	Fri, 11 Dec 2026 12:01:45 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzJm-00000000cn6-43nF
	for linux-mtd@bombadil.infradead.org;
	Fri, 11 Dec 2026 12:01:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=nMp+OBczJyQGULV85NFOKHncU5lclPIWMrtyMRMoPYw=; b=jkPRlcefkiNE+w0NqaY5glZ8l3
	Ex+NcgXXZQycCLEnKYsnLWC7+Up1S0B0OpX+4oKVAsj0RXq0INckXDGr27eEKOziHJJ+mRBr0+O7q
	9JEiPQXZcptCkQHzn7rzjgXerXhgWlVejEoQcJ2rSdaVR6jFAqdELQozvgxqlhOU3EQdQHLYS9jiu
	/5+ktF+27Y8d9+Nq2l+QVmq7HXMYOwTiEmgqXEe09fXEA2P7jexTFzJNzkfkwsuk4pytGsbhTWJy5
	3yKccIX9Ujskj4aEs8aJq29cRdLIeXckUAO8sTbWTXl4LilU4icEaHyaDJLlj1ZTeb0DdyVPZiGtZ
	/Fd1NeFQ==;
Received: from smtpout-04.galae.net ([185.171.202.116])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzJi-00000002b6G-2aMY
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 12:01:40 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 63E8DC0A280;
	Fri, 11 Dec 2026 12:01:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 777B460223;
	Fri, 11 Dec 2026 12:01:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9238C11ED00D7;
	Fri, 11 Dec 2026 13:01:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796990485; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=nMp+OBczJyQGULV85NFOKHncU5lclPIWMrtyMRMoPYw=;
	b=JOamWiLYL+M0bOpd+sEEORKsRUGT5smqM6loh+bwKejtHSzVVMCC6OQMZ1+fYkYpshUQvY
	aQxIKWZxMir3Z5qUgd2fRYBLhJsk52qcQxYbEYfF2e9RTav0kyduc929W8KcO3bOQKamfg
	dim+9fIB0ZyOSN8MplmexgglQVwfVB5QMCqGSnHElzejwok4w5ieuTGp0zA/MPDzAVoIrX
	OB00TiUvT5vmHm+lYZJnUHh5gYEAZQB/+EFku3kT8wkUpn/JRzwOFLJ1FttFZI0RrUtBro
	LIZf3YW+m1pg1EvJjavhhBiW88heyE0fAJ+5ir8LxEQUefF9URvCxkZDGrGTJw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Fri, 11 Dec 2026 13:01:11 +0100
Subject: [PATCH 01/13] mtd: spi-nor: winbond: Prepare introduction of
 W25HxxRV parts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-winbond-upstreaming-spi-nor-w25h-v1-1-73aedf953359@bootlin.com>
References: <20261211-winbond-upstreaming-spi-nor-w25h-v1-0-73aedf953359@bootlin.com>
In-Reply-To: <20261211-winbond-upstreaming-spi-nor-w25h-v1-0-73aedf953359@bootlin.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <STLin2@winbond.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_120138_687380_21205AB3 
X-CRM114-Status: GOOD (  16.53  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

W25HxxRV devices are Winbond new automotive 3.3V SPI-NORs. The -Q
variants share the JEDEC ID of the W25QxxRV family (EF40xx), but report
a newer SFDP revision (minor 0Ch versus 0Ah), which allows
discriminating them. The -M variants have their own JEDEC ID (EF90xx).

They also feature the same on-chip ECC as the W25QxxPW family. 16 bytes
chunks are protected against single errors. In case a non-aligned or
repeated write happens, ECC is locally disabled until the next erase.
Add a match helper and apply the ECC configuration fixup to the
W25HxxRV-Q chips only, leaving the non-ECC W25QxxRV parts untouched.

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 drivers/mtd/spi-nor/sfdp.h    |  1 +
 drivers/mtd/spi-nor/winbond.c | 30 ++++++++++++++++++++++++++++--
 2 files changed, 29 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/spi-nor/sfdp.h b/drivers/mtd/spi-nor/sfdp.h
index 1e49ed548a7e..1cf02d141a72 100644
--- a/drivers/mtd/spi-nor/sfdp.h
+++ b/drivers/mtd/spi-nor/sfdp.h
@@ -13,6 +13,7 @@
 #define SFDP_JESD216A_MINOR	5
 #define SFDP_JESD216B_MINOR	6
 #define SFDP_JESD216F_MINOR	10
+#define SFDP_JESD216H_MINOR	12
 
 /* SFDP DWORDS are indexed from 1 but C arrays are indexed from 0. */
 #define SFDP_DWORD(i)		((i) - 1)
diff --git a/drivers/mtd/spi-nor/winbond.c b/drivers/mtd/spi-nor/winbond.c
index 51f6bcd3f8e5..df1d4c7a95f6 100644
--- a/drivers/mtd/spi-nor/winbond.c
+++ b/drivers/mtd/spi-nor/winbond.c
@@ -43,6 +43,22 @@ static bool is_w25qxxrv(const struct spi_nor *nor)
 	return sfdp_h->minor >= SFDP_JESD216F_MINOR;
 }
 
+static bool is_w25hxxrv(const struct spi_nor *nor)
+{
+	struct sfdp_header *sfdp_h = spi_nor_sfdp_get_header(nor);
+
+	/*
+	 * W25HxxRV chips are the automotive counterparts of the W25QxxRV
+	 * family. Their -Q variants re-use the same JEDEC ID as W25QxxRV.
+	 * Chips are very similar, but the W25HxxRV family features on-chip ECC.
+	 *
+	 * They can be distinguished based on their SFDP minor revision:
+	 * W25QxxRV: JESD216F, minor revision == 0Ah
+	 * W25HxxRV: JESD216H, minor revision >= 0Ch
+	 */
+	return sfdp_h->minor >= SFDP_JESD216H_MINOR;
+}
+
 static bool is_zd25q128c(const struct spi_nor *nor,
 			 const struct sfdp_parameter_header *bfpt_header)
 {
@@ -71,6 +87,11 @@ static bool winbond_rv_match(const struct spi_nor *nor)
 	return nor->sfdp && is_w25qxxrv(nor);
 }
 
+static bool winbond_w25h_q_match(const struct spi_nor *nor)
+{
+	return is_w25hxxrv(nor);
+}
+
 static bool is_w25qxxpw(const struct spi_nor *nor)
 {
 	struct sfdp_header *sfdp_h = spi_nor_sfdp_get_header(nor);
@@ -239,8 +260,9 @@ static const struct spi_nor_fixups winbond_nor_partname_fixups = {
 static int winbond_nor_ecc_configuration_post_sfdp_fixups(struct spi_nor *nor)
 {
 	/*
-	 * PW chips feature automatic error correction. Non 16-byte aligned
-	 * writes work, but disable error correction on the region until next erase.
+	 * Chips featuring automatic error correction protect 16-byte chunks.
+	 * Non-aligned or repeated writes work, but disable error correction on
+	 * the region until the next erase.
 	 */
 	nor->params->writesize = 16;
 	nor->params->flags |= SNOR_F_ECC;
@@ -669,6 +691,8 @@ static const struct spi_nor_fixup winbond_fixups[] = {
 	{ .id = SNOR_ID(0xef, 0x40, 0x19), .fixups = &w25q256_fixups },
 	{ .id = SNOR_ID(0xef, 0x40), .match = winbond_rv_match,
 	  .fixups = &winbond_nor_partname_fixups },
+	{ .id = SNOR_ID(0xef, 0x40), .match = winbond_w25h_q_match,
+	  .fixups = &winbond_nor_ecc_configuration_fixups },
 	{ .id = SNOR_ID(0xef, 0x40, 0x21), .match = winbond_jv_match,
 	  .fixups = &winbond_nor_multi_die_fixups },
 	{ .id = SNOR_ID(0xef, 0x40, 0x22), .match = winbond_jv_match,
@@ -688,6 +712,8 @@ static const struct spi_nor_fixup winbond_fixups[] = {
 	  .fixups = &winbond_nor_ecc_configuration_fixups },
 	{ .id = SNOR_ID(0xef, 0x80), .match = winbond_pw_match,
 	  .fixups = &winbond_nor_partname_fixups },
+	{ .id = SNOR_ID(0xef, 0x90),
+	  .fixups = &winbond_nor_ecc_configuration_fixups },
 };
 
 const struct spi_nor_manufacturer spi_nor_winbond = {

-- 
2.56.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
