Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C8F606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 01:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t2Kv2LLZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Gz5qO3P6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KJMHaa4C1DDBxHAK4F+ukqohYaNDpk0r6XAt+2CITLc=; b=t2Kv2LLZ84hRvUIlu4buOe/w3o
	dsjm2NaKIkkxQ1zFQMiVDCLDOBNv3tqhl0BekzVoHCto5tLPksIczYJ9N2YhsbdDrZ+65/J6kpAA9
	ZW5wqczbsB4xRzVXEHBhopqIeHJb9y/eMdHz4n+c2oMsrMpBPYHVPJ9oZEV1AZdkHb8VC83b38mlF
	NFhMdEVRzCYyitNsBlGzKKGo+hxOF4PJifoRDT077mMRrWEHKsyiTvv5Ff6pkqoeITQVYyUcP1yPw
	vHDxAHwFqyA1RrZyr85CXfRCwt9QdArWvJ55gTNJi9ckbf8Aju4INUPVFDzpU5L3sb26XZZWt2DkE
	36R6OYJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIVO-0000000GNR4-1Fyj;
	Fri, 04 Dec 2026 01:54:34 +0000
Received: from m16.mail.163.com ([220.197.31.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIVC-0000000GNPj-3zIY
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 01:54:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=6P
	mY3SUzp9oMWsaeLV7nMzk+LcQfQE5F2o1bxrHL6vs=; b=Gz5qO3P6eC60TovZZo
	7j5nc+y6bg9Gk/NBpx4oZFuco4k2Wt6m6+dwkFUq5jHEN0NzjD+tRDNS5VSBqaCW
	U/RdJ1vfYn25j6dA/JqjurxYN7MkKhXjsoJmL2lkPDLTeCS1z/XCncJDXI+AGPSa
	XJwOVJ5UWrHa6/wdX1deRZbNg=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDnrzE1HRJrkSnUJA--.56135S2;
	Fri, 04 Dec 2026 09:53:58 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] mtd: parsers: bcm63xx: depend on MTD=y
Date: Fri,  4 Dec 2026 09:53:55 +0800
Message-ID: <179634923561.74470.5343395292020239968@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PSgvCgDnrzE1HRJrkSnUJA--.56135S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF48XF4xAr48Zw18XrWkJFb_yoW8GFWxp3
	93CrW0y3y7JF4Fka17CFWIgrW8Wws3ArWUXF1rJw10va4rZry0vrnxKrW2gF98Crs7Ja43
	XrWrW3WqyFW7ArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRppBxUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RazfGsSHTZVGwAA3o
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_175426_704211_5FE067ED 
X-CRM114-Status: UNSURE (   7.67  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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

The BCM63xx partition parser is a boolean suboption. Selecting it below
a modular MTD puts the parser in obj-y in a directory entered for
modules.

Restrict the parser to a built-in MTD core. Keep the existing platform
and compile-test dependencies.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: b597cc75f7fe ("mtd: parsers: bcm63xx: Do not make it modular")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
On x86-64 with COMPILE_TEST, Kconfig previously accepted the parser with
MTD=m. After the change it was disabled with MTD=m and remained
selectable with MTD=y. This was a configuration test; no target binary
was built.

 drivers/mtd/parsers/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mtd/parsers/Kconfig b/drivers/mtd/parsers/Kconfig
index da03ab6efe04c6ed16affabbdec2dd7fa7a3eb17..24302c37e32b76a0a5af22f03d5a6bac79b9493c 100644
--- a/drivers/mtd/parsers/Kconfig
+++ b/drivers/mtd/parsers/Kconfig
@@ -8,6 +8,7 @@ config MTD_BCM47XX_PARTS
 
 config MTD_BCM63XX_PARTS
 	bool "BCM63XX CFE partitioning parser"
+	depends on MTD=y
 	depends on BCM63XX || BMIPS_GENERIC || COMPILE_TEST
 	select CRC32
 	select MTD_PARSER_IMAGETAG

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
