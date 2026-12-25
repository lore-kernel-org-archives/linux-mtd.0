Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05DBF606A31F
	for <linux-mtd@archiver.kernel.org>; Fri, 25 Dec 2026 10:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G+JIAlDz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=sPlxAV7d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RtiJLawF0ZFRKk8JqEJUUKRDc65yDw6se6oESusRLdg=; b=G+JIAlDzvzeFmqvgy/gMI+ZASU
	29t1Mz/AE9SRIQAVMHmClnkvRFiZPeH+K34pZbDmCen+hXiA4x6N1tRNtc64BEAt4ByzTorJ3dxmH
	Xw3O1nIsPmuL38q9zSLJ8a6uY3u3fj+ks6uxyguBpSjxzXRVv+JdF1MYkR1IhksOBhfROHQ1pjcgq
	xzvPrqMHN14X6swXTnqvqIN+jUV9NgzDjMpdJ7MzWQO4W9Ja0nKxWkkrkXBMyPfFiLwYVUlQhz64w
	+USA1mgKCzzMSkA9xtE/ScS5pJmcUyRv7C9YYm4UR3aK04q+OsOPsn5T6maEM8fgCFu4Uyp9HkE6i
	+VKjZODw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh2nK-0000000GFia-1yMj;
	Fri, 25 Dec 2026 10:45:06 +0000
Received: from out28-101.mail.aliyun.com ([115.124.28.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh2nD-0000000GFgk-0zYg;
	Fri, 25 Dec 2026 10:45:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1798195489; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=cA8Pe4zZZgP7OyVzmepBcIUVofcmbQN9QTkAyoQWAVE=;
	b=sPlxAV7dVOGUFrM0C4FABgINs/RQ0rGTJeQV5pQWzqFJzOO5/QfTRYWYfvDFEeXZ3NbTaBsZWfqkdy4EmVNQJgD+d2lzhnBWpAR7ZwFP54jF3JEBO/tMQxHVdhLepXjUkO5UrTVziMkkUOGQa8AjYdSo5Oa56uvb0FKUQamlCVY=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.04890548|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00290493-0.000969069-0.996126;FP=2373821544761632398|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045023102;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kVsKLgV_1798195487;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kVsKLgV_1798195487 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 25 Dec 2026 18:44:48 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Liang Yang <liang.yang@amlogic.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-mtd@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: rawnand: meson: reject out of range CE index from device tree
Date: Fri, 25 Dec 2026 18:44:43 +0800
Message-ID: <20261225104443.91350-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_024459_483178_2D4CB0D2 
X-CRM114-Status: UNSURE (   8.77  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

meson_nfc_nand_chip_init() reads each chip-select index from the "reg"
property of a child node and passes it directly to test_and_set_bit() on
nfc->assigned_cs. Only the number of entries is checked, not the values.
assigned_cs is a single unsigned long, so an index past its width makes
test_and_set_bit() access memory past the field and corrupt adjacent
members of struct meson_nfc.

The binding allows indices 0 and 1 (MAX_CE_NUM is 2). Reject any index
>= MAX_CE_NUM with -EINVAL before test_and_set_bit().

Fixes: 8fae856c5350 ("mtd: rawnand: meson: add support for Amlogic NAND flash controller")
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
Base: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
Boundary analysis: MAX_CE_NUM is 2 and the DT binding allows 0 and 1.
assigned_cs is one unsigned long followed by bool no_rb_pin; an index of
64 or more accesses past the field. Rejecting tmp >= MAX_CE_NUM also
covers the smaller invalid indices. The log format uses %u for the u32
tmp variable.
The device tree is trusted configuration, so this is robustness against
a malformed DT rather than a low-privilege attack surface.
Testing: compiled meson_nand.o for arm64 with GCC 9.4 from baseline B
plus this patch; forward and reverse apply passed on B and C; a pure
boundary model (not driver or hardware execution) accepted tmp 0 and 1
and rejected 2, 64, 128 and UINT_MAX before bit operations. C was not
compiled; no hardware run.

 drivers/mtd/nand/raw/meson_nand.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mtd/nand/raw/meson_nand.c b/drivers/mtd/nand/raw/meson_nand.c
index b8834aa96e81..13f7b99ed51f 100644
--- a/drivers/mtd/nand/raw/meson_nand.c
+++ b/drivers/mtd/nand/raw/meson_nand.c
@@ -1413,6 +1413,11 @@ meson_nfc_nand_chip_init(struct device *dev,
 			return ret;
 		}
 
+		if (tmp >= MAX_CE_NUM) {
+			dev_err(dev, "invalid CS %u\n", tmp);
+			return -EINVAL;
+		}
+
 		if (test_and_set_bit(tmp, &nfc->assigned_cs)) {
 			dev_err(dev, "CS %d already assigned\n", tmp);
 			return -EINVAL;
-- 
2.50.1

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
