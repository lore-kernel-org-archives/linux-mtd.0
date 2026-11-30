Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E469606A31C
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 13:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VAPghVx/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XkF+xXHV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=b1l++I9jcwo2w4KC0wMYMJ8sOSyyG7s2lJ7YYOPmsbc=; b=VAPghVx/Qny6zxGkRFNB8d55LF
	+AAI1heWxeXNZijWbZQ+0yz4kuoRtN8CEE9lvqEkxwbckEbRXv1FRlujdgNpMb7PXdkvlwi9ZDXsd
	QQOIy+Y1UVqp1eXn6EYP4cww1MHpAieNMx+3OSRR27EyR6dCltDpVkf7LBns0eIFjf+eBaeZwXfaM
	9RH8kaGk+yTyU7I2wvz9kF/CVLSI+JZwQXJwcK7hz4x/dnzeGsb3Px/+O/nAQZw2YyvhbHR9gCFgt
	J7h9JYmVUc4s1CYFcXucGPmLuG/X7kD+j6GWmNzXt6umLx2xGURGywgxszzFaKku28cy+Bxm7HxQL
	D5a3ZVag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY181-00000004dRW-2gfj;
	Mon, 30 Nov 2026 13:09:09 +0000
Received: from m16.mail.163.com ([117.135.210.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY17w-00000004dOS-1Lal
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 13:09:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=r9
	HmxwHklseeQZG3Vw4hBjpgsHiU5Hpwmk7f/oYLR58=; b=XkF+xXHVzYydYVDnvR
	zMmTne1vlzrFpGPCGe7nUP2vMrAayfFYbAsi5v0XoQ/Aerkq9jsUPhtfTuJl+PLb
	WdpC6eLu4b2h4ClAM3KosDJfqH7VSqd1/rEb0kE+eLc6Twq/3PMPDlGAebcZ/FW0
	k20Rq5rCGycuW8eHWtlMcUTeM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3XyledQ1rS1yXLQ--.54608S2;
	Mon, 30 Nov 2026 21:08:47 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: miquel.raynal@bootlin.com
Cc: richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] mtd: nand: realtek: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:08:44 +0800
Message-ID: <20261130130844.79829-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3XyledQ1rS1yXLQ--.54608S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKw4fZFWrAry5uF1fWw1kAFb_yoW8Jr1fpr
	Z2ga48Cr1xGrWFya1jvay2kFWrJw1vqFW2kF1rt34q93WkZFya9390qay7Ga45AFs7JrWj
	qr9Yg3ZYv3WDArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRyGQ3UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7h+SW2sNdV9kAQAA3R
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_050906_866178_03562408 
X-CRM114-Status: UNSURE (   8.46  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ecc-realtek.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but MTD_NAND_ECC_REALTEK does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 3148d0e5b1c5 ("mtd: nand: realtek-ecc: Add Realtek external ECC engine support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/mtd/nand/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mtd/nand/Kconfig b/drivers/mtd/nand/Kconfig
index 1e57c8d..1d256d9 100644
--- a/drivers/mtd/nand/Kconfig
+++ b/drivers/mtd/nand/Kconfig
@@ -66,6 +66,7 @@ config MTD_NAND_ECC_REALTEK
         depends on HAS_IOMEM && HAS_DMA
         depends on MACH_REALTEK_RTL || COMPILE_TEST
         select MTD_NAND_ECC
+	select REGMAP_MMIO
         help
           This enables support for the hardware ECC engine from Realtek.
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
