Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A3F606A69C
	for <linux-mtd@archiver.kernel.org>; Mon, 28 Dec 2026 15:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l5nhKA0T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKtsvMNN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I4rBhTnLT5QzdhbKLe8afl/HYaURuVzaTYCBX+y+e6k=; b=l5nhKA0TlZ5eEH9G83hbBo/snS
	rfa4OBYbgGNqQfAuM4BycuFNyW/fp9ITNgKO+Q1CLMV59wflWcxt06MHFchLDodu7oJd0vhfsyXaS
	a/mHJwgDgHDG/gyG5sSusFzoB6f5/eOcsRZWzg1NTlbiC4xzQ8S5bWxUVBGt4rJpG02GxL3tshyUL
	JSfxYUxdouQ0lwHjZP91veXslShaerfBC+zzVjfSjIljVZqRRj20KvdU/m9FiKCZkUtpQWv4/B0wW
	zX6CrrjxSXZiXQ3XPNri5IrQLWa91wcCMMnj4bizrIduimHi7nCAW/6nnn7+RGXmC7RYx13PObHTh
	InoYrrVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiCwf-00000002WsL-3NGa;
	Mon, 28 Dec 2026 15:47:33 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiCwd-00000002Wrk-1maY
	for linux-mtd@lists.infradead.org;
	Mon, 28 Dec 2026 15:47:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E97E544484;
	Mon, 28 Dec 2026 15:47:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798472850;
	b=sLQ+MnvK1j5C+MO/q/BzY/YNLjH4oaCw5YvGG3ky+ZzwRoef4CROBc9v7nyOpL2vAzgb
	 n3nmSia/aHV19nOT19DfoK3/VZRhruXMkLoSYpw/rEHcohjTS3rJkPm1A6yhLxJ8mylPI
	 YMw5Ru3ADGyCfxZ9Es0IGYmKNCOVqscnBBqpf6qw6v3Kng2LFoKZrm+o9MmPRrqUQ/5Bc
	 LkuSnWS/Jh6V1A70D9VDVpQR+RptoIYuePMTjSnHwIg/jFxk9zDRS2BfbQuU7L6bCVX/2
	 FYCtxPMh4jrOP8gW+vYko8wJ+qDXs31pQTNhN7nOcvnLWlub8UWJoOVK3cDrnoLV94g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472850;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2gpcAioqCmbBIE6dwEUydyz42aQcTkbPzsuoKFnsfy0=;
	b=QAIvCYpib1uN39BPsftfuxdVvqOGZ6of2Msuz/URKIyhCZ93rNUkPetPEODalDpzpOa2
	 PPH/UsU22kZT8FxNOYMV7rQ4BgHRF+s62nblkWoaC2Y779oHigDZfHPoSiHdUBWSPRa0E
	 8QsQt/gFdY/0mXeX6Z4e7FfYDiVWDa6rptPG2aGYRgyueksUvbp4kfGK4oVNt8PUWGsZg
	 Uz3Fp0kAmh+I2crIlwWSyfNpnnLziCYsZ4IBf+LdUgO5XQlq5aCwBiHLxo2s9+e86Ssc0
	 UhXrComYESBhGFuDTtlvTr+4lYsjtIqUARo4/D0sL5UKOsY0sMiRDHX+rtAvnJwPo8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DFB561F000DD;
	Mon, 28 Dec 2026 15:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798472850;
	bh=2gpcAioqCmbBIE6dwEUydyz42aQcTkbPzsuoKFnsfy0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SKtsvMNN1mGN19QdKtr3uLJziPpRWLdhi8iltXP24DLLqOiKdCysBm5U6GzMXneeL
	 EiTbCsTacuPNAIimHkBUMyEUemtfARa1pMz1n+3hIOh4I7d9QwAariI00JpvyP/74O
	 VjnnSwa4aCAbEuLEPriYWqtXMhWRutgjM9uKlXlxBN1fjGYSL1W64WdTTsMF82aiKM
	 xXuX9U/g2ecl+vslYvCsafxcEnPUTVQiWOuk+0XobZ3w2fGr92PDDiiiCL1XszNY+J
	 /gCr/hlkJA176nuSgB/mbnvF6J8vQ0YYXloGCOAmembUYsn/O/G0ORaHrZe4277yG4
	 blN9V0DZko9jA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7330D583CA;
	Mon, 28 Dec 2026 15:47:29 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 09:47:31 -0600
Subject: [PATCH 3/3] mtd: parsers: qcom: Accept up to 80 partitions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-mtd-qcomsmem-80-v1-3-2c7aaee8ff16@gmail.com>
References: <20261228-mtd-qcomsmem-80-v1-0-2c7aaee8ff16@gmail.com>
In-Reply-To: <20261228-mtd-qcomsmem-80-v1-0-2c7aaee8ff16@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>, linux-mtd@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798472848; l=1160;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=kSfDnZ2Y+RZJEHrMpy3I0gYldrcxRVAk0hIy4jxYuSE=;
 b=ns/tV+IIs9IitU8jT4a8enhQ00abXG6XtaV1fLyZ1m9jsaujYC0ZUu/PcGiqhBl8SDyasW5RO
 b2yJ7zdQlkWC/vkD7mxcdgiKFSVSxaV965UChOOeK9zWAhG88EcaUhk
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: christophergriffin05@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Griffin <christophergriffin05@gmail.com>

The parser refuses a version 4 table with more than 48 partitions
("Partition numbers exceed the max limit"), and the flash then has no
partitions at all. The Inseego FX4200, a router with a Qualcomm SDX72,
has 56.

Raise the limit to 80, the number that the downstream NAND driver for
this platform accepts in a version 4 table. The table is checked against
the size of the SMEM item, so the limit does not guard the memory access.

Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/mtd/parsers/qcomsmempart.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/parsers/qcomsmempart.c b/drivers/mtd/parsers/qcomsmempart.c
index 6d4461707..dbfef1771 100644
--- a/drivers/mtd/parsers/qcomsmempart.c
+++ b/drivers/mtd/parsers/qcomsmempart.c
@@ -18,7 +18,7 @@
 #define SMEM_FLASH_PART_MAGIC1		0x55ee73aa
 #define SMEM_FLASH_PART_MAGIC2		0xe35ebddb
 #define SMEM_FLASH_PTABLE_V4		4
-#define SMEM_FLASH_PTABLE_MAX_PARTS_V4	48
+#define SMEM_FLASH_PTABLE_MAX_PARTS_V4	80
 #define SMEM_FLASH_PTABLE_HDR_LEN	(4 * sizeof(u32))
 #define SMEM_FLASH_PTABLE_NAME_SIZE	16
 

-- 
2.43.0



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
