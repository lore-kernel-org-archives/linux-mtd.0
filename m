Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9356460A262C
	for <linux-mtd@archiver.kernel.org>; Sat, 19 Dec 2026 14:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WbNYlk1B;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFwXedG1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0R2i6E2BcdRICXm4//qhedAmxmniiG0L8xPxLbrOWZY=; b=WbNYlk1B+kJMfZpS6AQnfEtFkd
	IIblZXRADRfK6+IMZvBk4WbDRkkkhqNpXncydXHMT60Rkj0AWSbyMfFzHcsjjK4nc1SCUes94f8F7
	XHxdl5pXWExLxxo6Fc9gN8lY0CTxRcQxN8gxKBHIqVyL1BQERgyTljOUi2Jv6q2Ov20Me0JVYrkjH
	NFRHqOHtw9ZyR2GQpVDthgPG3LOgNfkJbYNcuQQpXAavjwKl1e/7mfdiZFi8kfevrvc3KrHpWmOfw
	6AMpgS8lo7mQ0eGwkEIg+00h08D/eH+b0nRxsRB61om8ZvmGjNW6/atU6Las8S2TABo6/5GFSQeX1
	by3vtQOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevaZ-00000004y5a-0ziS;
	Sat, 19 Dec 2026 14:39:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevaW-00000004y4u-14wz
	for linux-mtd@lists.infradead.org;
	Sat, 19 Dec 2026 14:39:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 570EB600E2;
	Sat, 19 Dec 2026 14:39:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797691147;
	b=PxL3VXx0EWNsVTDqqDhKlRS0fybWf1RhNNnqI0ga7JtMONxDaxaNayFWyWORfCqjtW8E
	 9/S2G98X3AblWv9N2iu1wCwEnzm1UFfCf2Q+3ROeseb4KMeaJvmDMNnzkZy/xE5NUYtUV
	 m6PsIx45LHiTu7pTPjOEMrbqraYwz1jgl+al9iMTT4zHX2f/c0IIX3PVUl1xdXo92lXoh
	 sP2Do07nq5k5z4tDRi12gX6Ay/RwY29GNKVuApMhvvkZSrsXkPhUytfXvg/O32o4Pp/KG
	 ouzngLxgcIeej4sPvrOs4KCo26POTekasdFWfcCS0g97504BZ+ctF/jbkvhzFOgZJ5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691147;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WKRqDTHsbY9dwmLi/jjPbWcJXYRBCPHK8TnFk/U1RRk=;
	b=btth4IfwPmr7oK5dScTIBHd1Hye9dVNfCmlnRet2acl56Ec+7gBodWf7INhcTdMcWqqC
	 MJ/1J3LtRxTcYJFl+ZLQRh2aFUcvwrjH2GVoYIdnnCB+HQAmJSJ+qL18ZdJ0I/7GSReFe
	 /rYtc/LJP2NK/+9jVyMdTSGCXqPbVJfgBDbXxw0yHj9evLCZEGyBQb+L3MiY5FqTEkQ17
	 N33AaS2OvCzVkGf8tKta3ATysc8IwqWXtaKFqZQHy8wcDlv0/c0S2JWy2bK9qjaH6ALWk
	 TJYvDp7VUFLtnSLfRa7snQi6dyihkLlhchePX/MNPrLbSCoSmgsV0Sb2HSmFjuTgG8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 81EBE1F000DA;
	Sat, 19 Dec 2026 14:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691147;
	bh=WKRqDTHsbY9dwmLi/jjPbWcJXYRBCPHK8TnFk/U1RRk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WFwXedG190fFLjBCVRfSFdg0LAFZcG7rfse+VUcCKh7458njCcwx0OfVN0CA36fEe
	 hmxSZNl/YSmOjejPS9uC17Pm3qrMPwYwwqLduRwNHCX7hikN+e7CRHvJp7SR9JsbiM
	 GNxTGO4OOeso5SPYvWzqkVpzQ4QdkPJxSCHvW6ZI3Q7yNYS1UncOLVjOZfVuGlq7uG
	 auvO3s4L8iICM6/7y2JfoqdBKlR6rNn4PQKKKlHrlLtHHcVOS0aHYcZ3XHo6VNZBh6
	 CPRAesfIVZr1hsuCSH8jHd1nzl+1wZlY0ERKASNTY4ufh2xNiS37cFshb1u8G/rjls
	 epwjbM+brC/nA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 11502558B8;
	Sat, 19 Dec 2026 14:39:06 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 17:39:04 +0300
Subject: [PATCH v16 1/7] mtd: rawnand: allow explicit monolithic page I/O
 without ECC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-b4-cs7542-nand-v16-1-76c5fac6bae5@gmail.com>
References: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
In-Reply-To: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 Thomas Gleixner <tglx@inhell4.tec.linutronix.de>, 
 David Woodhouse <dwmw2@infradead.org>, Fil Dunsky <filipp.dunsky@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797691144; l=2053;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=23wEQXrKZgO8FJ4GtiHeBO5qVpTNh7SuFNkgRgSgvd8=;
 b=DJeULG0QY7Ah2KGYiVYxC99LSMCO+LJSk520DrXmqBw5llrF6riGYmpHwE79wvwli0KovmESC
 RC0KV0qLYAeBsmL/g1xw5OxvV1Njddax/TijNGKPjie03h3b7+WJN4G
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: filipp.dunsky@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Some controllers need a combined data and OOB operation even when
ECC is disabled. Let those controllers request the standard
monolithic helpers for normal page I/O. Use the same functions
for raw and normal access in this mode.

A raw callback alone does not imply support for combined transfers
in every configuration. Leave existing controllers that only set
raw callbacks on their current path. When reading directly into
the destination buffer, skip the redundant copy.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/mtd/nand/raw/nand_base.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index fe8c6dcc9c071..6045a85cf9ff4 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -2863,7 +2863,7 @@ int nand_monolithic_read_page_raw(struct nand_chip *chip, u8 *buf,
 	if (ret)
 		return ret;
 
-	if (buf != chip->data_buf)
+	if (buf != read_buf)
 		memcpy(buf, read_buf, mtd->writesize);
 
 	return 0;
@@ -6301,11 +6301,17 @@ static int nand_scan_tail(struct nand_chip *chip)
 
 	case NAND_ECC_ENGINE_TYPE_NONE:
 		pr_warn("NAND_ECC_ENGINE_TYPE_NONE selected by board driver. This is not recommended!\n");
-		ecc->read_page = nand_read_page_raw;
-		ecc->write_page = nand_write_page_raw;
+		/*
+		 * A raw callback alone says nothing about normal page I/O.
+		 * Only use monolithic transfers when explicitly requested.
+		 */
+		if (ecc->read_page != nand_monolithic_read_page_raw)
+			ecc->read_page = nand_read_page_raw;
+		if (ecc->write_page != nand_monolithic_write_page_raw)
+			ecc->write_page = nand_write_page_raw;
+		ecc->read_page_raw = ecc->read_page;
+		ecc->write_page_raw = ecc->write_page;
 		ecc->read_oob = nand_read_oob_std;
-		ecc->read_page_raw = nand_read_page_raw;
-		ecc->write_page_raw = nand_write_page_raw;
 		ecc->write_oob = nand_write_oob_std;
 		ecc->size = mtd->writesize;
 		ecc->bytes = 0;

-- 
2.53.0



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
