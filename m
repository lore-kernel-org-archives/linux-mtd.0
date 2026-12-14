Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 748FD606A32C
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 13:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ySnl3arg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=dwTT+ik2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ShpEDWoWB0G9bvk28Tnek/W7CwEkhfdKaV090l+4hPo=; b=ySnl3argskwD7/ua//MqOEXlV8
	CW35ViD+1NAQswRonptqSFv+EpuA2/VdYdLb1ByW/476QSbm1bWJgU19n6p8M+6EfqQMuBofRpYqV
	cLgMkBhTU3+0xRlrSXHGVBmdf7d0n0TupluunBf6bdcRQWnVi0ukjj5E/k+yaI9sV6eU+wXa5GRu0
	+dLa3S64d57Ohk9m7NrypqccXncVL10ev0pjRa6hInGfXAVPCdqbPoKbjnGvsnG+ko6v46W3024nd
	3ORisy8Lw5/JKlV1qKR8maFB+K0WX5GyT45X+6HpA0caFdR9wegVed9VUYRLNroQDEblJOJCu8FVA
	TE7FfeFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5wM-00000007e6H-0ScA;
	Mon, 14 Dec 2026 13:18:06 +0000
Received: from out28-4.mail.aliyun.com ([115.124.28.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5wH-00000007e4J-4Ah9
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 13:18:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797254271; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=KFeWz72dYSuP6dwUnhusrChfO+xnV59hGJ9g2bxSf28=;
	b=dwTT+ik2mupg2Lbs6tLKjgKGjvOy/dng13k1X3H6nZEE6ScklBBbNt1XN0COoXg2q2HfHAE19R3IMQyfn5gkNdQERbezbKsjonaltnO5q/KIAvGSuWhQhoT2SHT7/5+hHOI5p7olY9wPuNrLx4UxMJmAsTs9/SqzRSgKRaaXS3o=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.1333229|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0118931-0.000368587-0.987738;FP=18367055003325584963|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kNfrtCK_1797254270;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kNfrtCK_1797254270 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 21:17:51 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: miquel.raynal@bootlin.com
Cc: richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/2] mtd: rawnand: diskonchip: fix parts[] under-sizing
Date: Mon, 14 Dec 2026 21:17:44 +0800
Message-ID: <20261214131746.53932-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_051802_256426_94245707 
X-CRM114-Status: UNSURE (   6.53  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both patches grow a struct mtd_partition[] stack array in the
DiskOnChip G3 driver to match the number of entries its partscan
helper can produce when show_firmware_partition is set.  With the
parameter enabled the last entry scribbles past the caller's array;
the default path is unaffected.

The two fixes are independent one-line size bumps and share the
same Fixes: tag (1a78ff6b4114 added show_firmware_partition without
widening the caller arrays).

Fang Xieyan (2):
  mtd: rawnand: diskonchip: size inftl parts[] for the worst-case
    partition count
  mtd: rawnand: diskonchip: size nftl parts[] for the worst-case
    partition count

 drivers/mtd/nand/raw/diskonchip.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

-- 
2.50.1 (Apple Git-155)


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
