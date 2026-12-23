Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19CA606A31A
	for <linux-mtd@archiver.kernel.org>; Wed, 23 Dec 2026 15:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zjrkv/sM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=zcRouMJg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Cc:To:From:Mime-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uc2oTIqvhan/zF/zj/xJQ1HIuUj1O9IvDe6fXwwZBlE=; b=zjrkv/sM0BST4eXjrSYMZaY6SS
	LHzvJ25T8sHHRCf9TedffBqsaSPDEoq8MQOb8vTLbAUE/z9Y8tKfCtgZdW8ifyeiOBFRQloakirCe
	srCwSWvmGmndUC0Bw+yU+hzxrO4HQyoxIvsCVBQyhsNUhOkDR57KaITEY8bjp5+d9nC0eDw98SqCc
	c1lcoN2OoeMz/4/FTuwEV4n8GS8p0YgU0NUOt6zQ35rnjR0CByzG5OdyBF9I5qxSIkO4DcCtpAiRG
	GFvVb7ZK2oeeGmGW4VecQvtz27QEn+LFrBaMe46+u5HfeUBebHbfXvoQ7B+gj7k3hgR7p1tHhd+W5
	8mzRsELA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOdT-0000000DkQp-21wm;
	Wed, 23 Dec 2026 15:52:15 +0000
Received: from mxhk.zte.com.cn ([160.30.148.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOdQ-0000000DkPX-3ipK
	for linux-mtd@lists.infradead.org;
	Wed, 23 Dec 2026 15:52:14 +0000
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jvc225vspz8Xrnw;
	Wed, 23 Dec 2026 23:52:10 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798041130;
	bh=uzRmoMVXXy4kVx4MYSZ+NHHROc0DbEcnxd0b7Y2imBE=;
	h=Date:From:To:Cc:Subject;
	b=zcRouMJgT5Wu79XPBGONQxJ2qGduMZpjJBuoJ53oiW5zFqxB8Oay7Ou8Z3g2CVimI
	 iyH5+aWpIBCpWUl1KXdaBe1rlv6Euqh4FziybBKtH2y/5MEm7rYuF24b4iVdIZ7hBD
	 kmnja5n6/xN7Volhp/oDzGmnlxwSp3x837aWtL3XrmK/clLEVZcZusmDgx4xCmsgl9
	 YQjK17k87QMP0NbDUEKO3icZc89PdM9Kd9L1iluw84uIUiIEP6rzKcmOZoY/5UgD27
	 cCoQkblo+4QOQYlJ8D/K6C7HWHY/HT4IGojbnC43Ah0OTEykVGcRSHMjN+cAI9lfMd
	 rFPMF1i3MObuA==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6BNFq2R8052687;
	Wed, 23 Dec 2026 23:52:02 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 23 Dec 2026 23:52:05 +0800 (CST)
X-Zmail-TransId: 2afb6b2bee2513a-c0ef3
X-Mailer: Zmail v1.0
Message-ID: <20261223235205681sArzjuKNlWF3kjYjSOrc7@zte.com.cn>
Date: Wed, 23 Dec 2026 23:52:05 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <miquel.raynal@bootlin.com>, <richard@nod.at>, <vigneshr@ti.com>,
        <linux-mtd@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>,
        <aambrozewicz@nvidia.com>
Subject: =?UTF-8?B?W1BBVENIIFJFU0VORF0gbXRkOiBtdGRzd2FwOiBhY2NvdW50IGZvciB0aGUgc3dhcCBoZWFkZXIgcGFnZSB3aGVuIGRpc2NhcmRpbmc=?=
X-MAIL: mse-fl2.zte.com.cn 6BNFq2R8052687
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 23 Dec 2026 23:52:10 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2BEE2A.000/4jvc225vspz8Xrnw
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_075213_110154_F764BFE3 
X-CRM114-Status: GOOD (  10.90  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shao Mingyin <shao.mingyin@zte.com.cn>

When the "header" module parameter is set, mtdswap_writesect() and
mtdswap_readsect() reserve block device page 0 for the emulated swap
header and shift every other page down by one before indexing
d->page_data[]:

	if (header) {
		if (unlikely(page == 0))
			...
		page--;
	}

mtdswap_discard() does not do that.  A discard of block device page N
therefore releases the page_data[] slot of page N+1 and leaves page N
mapped, so the discarded page is not discarded and the following page's
data is silently dropped.  Discarding the header page itself frees the
first real page.

Apply the same header shift in mtdswap_discard().  A discard range that
starts at page 0 drops the header page from its range instead, since the
header has no backing page.

Fixes: a32159024620 ("mtd: Add mtdswap block driver")
Cc: stable@vger.kernel.org # v2.6.39+
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
This is a standalone resend of 2/3 of the original series [1], as
requested; there were no review comments on this patch.  No code or
commit message changes.

[1] https://lore.kernel.org/all/20261216183146939pxLTd6fSrbHZJnerwBWqb@zte.com.cn/

Re-checked against mtd/next d9b68b042560 and linux-next next-20261221
(742bc5bf1c12): drivers/mtd/mtdswap.c is unchanged (blob
92e38ece8931) and the patch applies cleanly.

Tested on next-20261204 (29beb21c21ad) in an x86_64 QEMU guest with a
256 KiB RAM MTD device (four 64 KiB eraseblocks) and mtdswap.header=1.
It writes page 1=0xa1 and page 2=0x55, discards the header page at
offset 0 (reading page 1), then discards page 2 at offset 8192.

                               unpatched             patched
  page 1 after header discard  0x00 (lost)           0xa1
  page 2 after page 2 discard  0x55 (not discarded)  0x00

Scope: no swap allocator; RAM MTD is not real flash.

 drivers/mtd/mtdswap.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/mtd/mtdswap.c b/drivers/mtd/mtdswap.c
index 92e38ece8931..b9921489e26e 100644
--- a/drivers/mtd/mtdswap.c
+++ b/drivers/mtd/mtdswap.c
@@ -1148,6 +1148,14 @@ static int mtdswap_discard(struct mtd_blktrans_dev *dev, unsigned long first,
 
 	d->discard_count++;
 
+	if (header) {
+		/* Skip the emulated header page, as reads and writes do. */
+		if (first)
+			first--;
+		else if (nr_pages)
+			nr_pages--;
+	}
+
 	for (page = first; page < first + nr_pages; page++) {
 		mapped = d->page_data[page];
 		if (mapped <= BLOCK_MAX) {
-- 
2.43.0

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
