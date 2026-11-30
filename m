Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB75606A320
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 07:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zZMayvhD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=p/zS7WJP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9bZpFk6IynYrPTLXWvIpF4INryXZYSqPXZl2P6R17aY=; b=zZMayvhDW67k3zbxQk3WrrQYO1
	PM9Bm5s4AmZeceNDEqGNsiUxTHuGTHwr7UB2tzqKjpEDUnp3brZ6cpGQMqtYb1dnMbIiDli5ONj+O
	95OvJD1UpoHXFRopyeX4ocHsyO4os+2LZ/aiVEE9kykzSmPzBFslympRD2a8UtRPzTlwjHSWXRPNX
	xC+p+YG3cQCHaD5j4fznDyDIgSWlrl4F+sucbtzDZeMIEVC8XpFpjjDABnJPtBUTLKKkEGMeNmbkT
	BTLF6e1ljw7hcIRuhcy6ggexrSoh6xbYb0D7nYPjKjtMKTxVIEgy+viZJ2KfUlhMWo1/WmWVrjhiB
	fnRyWM6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXw4t-00000003deP-3J4o;
	Mon, 30 Nov 2026 07:45:35 +0000
Received: from esa.microchip.iphmx.com ([68.232.154.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXw4h-00000003dWv-22hd
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 07:45:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796024723; x=1827560723;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=mzGjinilvOutaS1mf3W2GwPTk8NgmvlWOWxtPp4bLgs=;
  b=p/zS7WJP5n0Sw+gTrYIxng1aJh3OqiQul6OsxFXlOqxaH5yAkUkh25pd
   j80XrpFIm5mPW8sWSk9BxlhSBzMES8ixgHMhDA1R8nV54g1O8+S103L9B
   ukU7FoKnBd6WkBMD/Ky82s7RNBcDHcx+6CT8d3G9o8ciIICE52n1Zx/08
   ViwoqXuPiXpKwnPYMY9hN/OSVpx8ST7tRXxogOpEnXYREUiSF1CMMwAs3
   bHX+Zrj4Ym14vK6Z9iTRqPjsL4d1m68Rho0K3hzPcVELgUTQZSW3TdHEX
   m2j90i1LlY0cz6aGPH28fg/3a8bR2y4B8Pu/Vt3ysmQdb8KDcjhZePBAW
   A==;
X-CSE-ConnectionGUID: zhXJhovVRLGqdTSNx4qzMw==
X-CSE-MsgGUID: RZgGFJrQQxmYwMWzmagYkg==
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="67434734"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 00:45:23 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.87.152) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 30 Nov 2026 00:45:22 -0700
Received: from che-ll-i67131.microchip.com (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 30 Nov 2026 00:45:19 -0700
From: Manikandan Muralidharan <manikandan.m@microchip.com>
To: <pratyush@kernel.org>, <mwalle@kernel.org>,
	<takahiro.kuwano@infineon.com>, <miquel.raynal@bootlin.com>,
	<richard@nod.at>, <vigneshr@ti.com>, <srini@kernel.org>,
	<linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>
CC: <manikandan.m@microchip.com>
Subject: [PATCH v2 2/2] nvmem: core: stop deferring for a cell after the deferred probe timeout
Date: Mon, 30 Nov 2026 13:15:07 +0530
Message-ID: <ee2fda09bf32d61229fa670e393c40869320ba37.1796023057.git.manikandan.m@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796023057.git.manikandan.m@microchip.com>
References: <cover.1796023057.git.manikandan.m@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_234523_574378_52D931D9 
X-CRM114-Status: GOOD (  12.73  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvmem_cell_get() returns -EPROBE_DEFER for as long as the nvmem device
providing a DT cell is not registered. When that device never shows up,
for instance because the flash holding the cell is not populated on the
board, the consumer is deferred forever instead of falling back to
another source.

Once the deferred probe timeout has expired, as reported by
driver_deferred_probe_check_state(), return -ENOENT instead, so that the
consumer treats the cell as missing. A provider that is merely late is
still waited for until then.

Signed-off-by: Manikandan Muralidharan <manikandan.m@microchip.com>
---
 drivers/nvmem/core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index a755cc4318dc..a1208663b50e 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -1508,6 +1508,15 @@ struct nvmem_cell *nvmem_cell_get(struct device *dev, const char *id)
 
 	if (dev->of_node) { /* try dt first */
 		cell = of_nvmem_cell_get(dev->of_node, id);
+		/*
+		 * Don't wait forever for a provider that never shows up, e.g.
+		 * when the device holding it is not populated. Once the
+		 * deferred probe timeout has expired, report the cell as
+		 * missing so that the consumer can fall back.
+		 */
+		if (PTR_ERR(cell) == -EPROBE_DEFER &&
+		    driver_deferred_probe_check_state(dev) != -EPROBE_DEFER)
+			return ERR_PTR(-ENOENT);
 		if (!IS_ERR(cell) || PTR_ERR(cell) == -EPROBE_DEFER)
 			return cell;
 	}
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
