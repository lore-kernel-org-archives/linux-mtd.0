Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09124606A333
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 10:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VsQmFOwt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=S2dxZ+hj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xeDDRmWykdqsgupJcbJ7QnZBYDGCSiDSDwv1/pyuLhY=; b=VsQmFOwtcuLVDx8ax765KL1MX+
	y61zHI623erEBHHBP/Z31TQcjSWWZqacGhlH/eiSZo6W4KbIpKskyneXLAksWoKTM5DlDB96plGHW
	ocxWINPD+mAZM5muu7bF+dtLAtqGMomIo4tS7kHSPuXBIJtT+cCM0tZ3pnJxgfsyv7/o+kYHQc9cj
	xMm9pNGfThqsp1PYO2eEdNk4/1wmR+DZhUchHlIUbFaW2uIbRmrHWWhxVquYAOHHz0bYTBOiFuHC5
	Jp5NN9PMoEyyywXa+VsxQjTed5D2vKeulPBeyROwA1tnl3JjGuJpL3NiwMdhUYAvdUBadbVTtkJKP
	JjXgQ14A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwgT-0000000AKmR-2Qtc;
	Tue, 22 Dec 2026 10:01:29 +0000
Received: from out28-195.mail.aliyun.com ([115.124.28.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwgQ-0000000AKiX-2XbA
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 10:01:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797933679; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=9Lqj7ofvcIU1QAkGqrdSKYaMuKEzD5VTEmLxHBXxYW8=;
	b=S2dxZ+hjgXEFp++AY4d7YIn9JcGdrTli5LCAcT6ojKG0yN/GzUBtvZm5Ou7ORgC79yMJv1k0dVz+6Mv8J+992rctcpIZ8AAifvjX0ymEPuD64M4hcpZ1hl3LPs+WIDYJvSSYyAiaikbB8nZ8b/RaIG9wuLfWz01DTpQb9+q+KCs=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.06284154|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00270153-8.62171e-05-0.997212;FP=13494834481512697035|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037026024;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kTWGPT1_1797933677;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kTWGPT1_1797933677 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 18:01:18 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] mtd: rawnand: nuvoton: validate BCH error counts and addresses
Date: Tue, 22 Dec 2026 18:01:14 +0800
Message-ID: <20261222100116.76262-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_020126_992585_02AA6C3D 
X-CRM114-Status: UNSURE (   8.79  )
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The error count and the error byte addresses reported by the Nuvoton
MA35 NAND controller are passed to ma35_nfi_correct() unchecked.  Both
are only meaningful within the ECC code word the driver has configured:

 - Patch 1 rejects an error count above the configured BCH strength.
   The count is masked out of the status register with ECC_ERR_CNT_MASK
   (up to 31) and then used to walk the 24-entry correction tables, so
   a larger count reads them past the end and records bits as corrected
   that the driver cannot correct.

 - Patch 2 rejects error byte addresses outside the code word and in
   the padding gap before the parity code, where the parity offset
   calculation underflows or overshoots and the correction turns into a
   read-modify-write of an unrelated register or OOB byte.  All
   addresses of the step are checked before any correction is applied.

Both are reported the same way: ma35_nfi_correct() returns -EBADMSG and
ma35_nfi_ecc_check() counts the page as failed and returns -EBADMSG
instead of reporting the page as corrected.

Fang Xieyan (2):
  mtd: rawnand: nuvoton: reject invalid BCH error counts
  mtd: rawnand: nuvoton: reject invalid BCH error addresses

 .../nand/raw/nuvoton-ma35d1-nand-controller.c | 31 ++++++++++++++++---
 1 file changed, 26 insertions(+), 5 deletions(-)

-- 
2.50.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
