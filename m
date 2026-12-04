Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C712A606A32D
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 11:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HC9AAOho;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=SMZs8ZCc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jCYBlXJx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Dft9jhQZv9yLHKKAaQCKCNQV7vWFQLOXau9o53yqruA=; b=HC9AAOho7j4VY2iQN6SZSDWXCa
	TIkrZY2unW+gzE6shee3Q3iDYcoSRVSU729aMJO7+issp5azLkfUe/HXgDKkh0N6fwCBsu/I59Sgy
	ytuypgBazNr6EzFPhN8EeqBvarjNZxVh2E7/cP9vzYlfqcgcvOB0ahvIHT9YwHbPTNzVbAkq5aqDF
	50GVfkCPwEd1TBXv7lkFCXuC0P/T3XCcCtQ9Qto9kCabH/B1zpDLHrimvZ4pDUhDSVrwjxjBf1bF2
	p9kcUnRSKCDhHEm299ze2QtQwPJy22cl6lN5SS3JsR9Tov8CwiMM15Vw9EyMKZn7v4AwaVfljr+GW
	a8DOOoyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZR9p-000000004wp-1L4F;
	Fri, 04 Dec 2026 11:08:53 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZR9b-000000004p8-0xBS
	for linux-mtd@bombadil.infradead.org;
	Fri, 04 Dec 2026 11:08:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
	Reply-To:Content-ID:Content-Description:In-Reply-To:References;
	bh=NLaeuegwO3iSY/B+ZCGK2WbzAZDIvp3xI1OnzU25t8U=; b=SMZs8ZCcytWr8zs6TibiUtnIwL
	sxub//z8sCIsEme28zq5wLuHE0vY7QK1eqC4SpZCX09HW3kfhFMSv4EIIPT7Vr66me9KEI/oI2K+X
	s1OkJ51oe9hTuidgQPP87oWjR9wV7rbofHOulDXHMirtsQiZGhWm0sIRfOfLLIee67DaEWcQ43rci
	cT+lhs9lZkiZCOG2Psm8z+P+0mn/gIfFf0G+/YS19i39tTQfAI9PAJv1ZH8fT4zegA8N12i8rMvsS
	9iqm+c5iELWxFPPn/YQ8t9Ld+1nzEG14GV0I+PB50sb2X/G+3L3gD2/73vReft9tmwNv0s2qVQKgJ
	c0cWXhgw==;
Received: from smtpout-04.galae.net ([185.171.202.116])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZR9Y-0000000EIvC-0GsM
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 11:08:38 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 06FD3C026D8;
	Fri,  4 Dec 2026 11:08:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2AC26603C4;
	Fri,  4 Dec 2026 11:08:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1E8AA11EA1964;
	Fri, 04 Dec 2026 12:08:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796382507; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=NLaeuegwO3iSY/B+ZCGK2WbzAZDIvp3xI1OnzU25t8U=;
	b=jCYBlXJx0qCgwxKdRvxLDsKUIqDzosOr7qtI3rz3Ni0j+roNH54axl3qU0ylbxZQzV62lV
	8WwpZvXNfFN8EYqHq0shTFRuTHISvsIEi48BuqN9ATyCU8/287XncelVzy5spqDAaLZwu5
	ytBtZWM4moOFhRjHAr28lxeCSoWRog7ZjGp4v4iDRMqTSdZBlmhVF4650O5PLdlAhKstk4
	7sHjrNZC7zhPsd0EZ7UD8ZJ/uVN67uJBisA36FpP7a9qVXOsspQRbL1Ec2ljTEWDG3wjXq
	Hc9ozhEDnHneUZchgJrigKZAM2OnS1MPDip1u0HzbkkJES0kHbnGpngE/2zIgA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Fri, 04 Dec 2026 12:08:13 +0100
Subject: [PATCH] mtd: spi-nor: Report missing SR2 support as -EOPNOTSUPP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-winbond-upstreaming-fix-sr2-einval-v1-1-ab136bfb2129@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2NQQqDQAwAvyI5G9gNpWK/UnrY1agBGyWxtiD+v
 YvHgWHmAGcTdnhUBxjv4rJogVhX0E1JR0bpCwMFukcKN/yK5kV7/Ky+Gae36IiD/NCNkEX3NGP
 bUGhjzqGLA5TQalyMa/J8necfX3CFJ3QAAAA=
X-Change-ID: 20261204-winbond-upstreaming-fix-sr2-einval-972091bb0c1f
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_110836_099203_B9B70AC2 
X-CRM114-Status: GOOD (  11.70  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 63489002d397 ("mtd: spi-nor: Refactor Read Status/Write Status
support") made spi_nor_read_sr2() return -EINVAL when opcodes.read_sr2
is unset. This does not only happen with flashes lacking SR2, but also
when the controller cannot issue the read opcode.

The OTP NVMEM registration path treats -EOPNOTSUPP as "OTP unsupported"
and ignores it, but not -EINVAL. Probe may therefore fail on Intel SPI
platforms with chips featuring an OTP region.

Return -EOPNOTSUPP instead, restoring the v7.3 behaviour for
spi_nor_otp_is_locked_sr2().

Fixes: 63489002d397 ("mtd: spi-nor: Refactor Read Status/Write Status support")
Cc: stable@vger.kernel.org
Reported-by: Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>
Closes: https://lore.kernel.org/linux-mtd/111cfeb5ffc603883b6573c62e49675bc3924b0a.camel@linux.intel.com/
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
Build tested only.
---
 drivers/mtd/spi-nor/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
index a04d22d2e2e1..2374e1f5fadb 100644
--- a/drivers/mtd/spi-nor/core.c
+++ b/drivers/mtd/spi-nor/core.c
@@ -842,7 +842,7 @@ int spi_nor_read_sr2(struct spi_nor *nor, u8 *sr2)
 	struct spi_nor_flash_parameter *params = nor->params;
 
 	if (!params->opcodes.read_sr2)
-		return -EINVAL;
+		return -EOPNOTSUPP;
 
 	return spi_nor_read_sr_ll(nor, params->opcodes.read_sr2, sr2, 1);
 }

---
base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
change-id: 20261204-winbond-upstreaming-fix-sr2-einval-972091bb0c1f

Best regards,
-- 
Miquel Raynal <miquel.raynal@bootlin.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
