Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9AA606A33E
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 11:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RyAl8B4f;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=aZXANnnp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SeQEaFS4Cuh1FjN2ZRGtL2NpoqX3vrcQheGVBaDsXw4=; b=RyAl8B4fXK8Xl45mgpyuXxXm2c
	tXQtCkR4h9cDXu6o1CNk30d02fX9i5pQ1tsCoIxKIB1XGKvzsbjFT4newtdK5nui/VVPK8sV4Gx4w
	vcquCAtc4nTEG3ZG3TpLiXnGplsmCHxEq07BjGzcbdrI2HGnAhpGJcj5kWW1y0zJSFdBQO+5vOvTd
	ryzjcwVy5JlVLXmPtczYBo8YhDKBJzfKOO12CpJkqM7CToNmKPL+j5X+DTLGs2u9VFtLNW82+qCUe
	F0EFrW6YGL+V1edPsHOCtAXX1eUz3r2NdNlNgk+AHfFxrRFXMg2H5vGaaDgD78gW2Z9i40HT9Qkkt
	7QbVL+qA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5Dc-0000000EQJ3-48xv;
	Thu, 03 Dec 2026 11:43:20 +0000
Received: from forward102d.mail.yandex.net ([51.250.60.162])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5DY-0000000EQFy-0LzH
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 11:43:19 +0000
Received: from mail-nwsmtp-smtp-production-main-63 (mail-nwsmtp-smtp-production-main-63.yp-c.yandex.net)
	by forward102d.mail.yandex.net (postfix) with ESMTPS id 74F06C0346;
	Thu, 03 Dec 2026 14:43:09 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-63 with ESMTPSA id 3hKgRd9gvOs0-4nfP4JOB;
	Thu, 03 Dec 2026 14:43:08 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1796298188; bh=jt1TEtP1sFeeXzuX1IQ+gEoBLnN/jjXgxiApbvXsgvo=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=aZXANnnp/m9aaO43KJlDr5sXnK+2FO97g7L8bOk0wUL51zecom9rxRErv0mlk4jsd
	 ghdSJ8dXTbEpEKvoK82zuqpMX5QekhCJmjoGM1YeM7gDiH1keuyBjRKh8QjoDDcejU
	 xP6sshNzvMSA+QPOnhLvKJkgMOZegI7HsBf+odB0=
Authentication-Results: mail-nwsmtp-smtp-production-main-63; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Rosen Penev <rosenp@gmail.com>
Cc: linux-mtd@lists.infradead.org,
	lvc-project@linuxtesting.org,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH] mtd: sm_ftl: fix memory leak in sm_add_mtd()
Date: Thu,  3 Dec 2026 14:43:00 +0300
Message-ID: <20261203114300.1108693-1-dmantipov@yandex.ru>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_034316_645751_77CC9A0F 
X-CRM114-Status: GOOD (  10.35  )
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

Local fuzzing has found the following memory leak:

unreferenced object 0xffff88801755f000 (size 1024):
  comm "swapper/0", pid 1, jiffies 4294937883
  hex dump (first 32 bytes):
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace (crc 86f303b2):
    __kmalloc_cache_noprof+0x189/0x400
    sm_add_mtd+0x5e/0x1d60
    blktrans_notify_add+0x9f/0xf0
    add_mtd_device+0x1126/0x1600
    mtd_device_parse_register+0x7bd/0xaf0
    mtdram_init_device+0x20c/0x2c0
    init_mtdram+0x9f/0x120
    do_one_initcall+0xf5/0x4f0
    do_initcall_level+0xea/0x1c0
    do_initcalls+0x59/0xa0
    kernel_init_freeable+0x1d7/0x2e0
    kernel_init+0x22/0x1d0
    ret_from_fork+0x231/0x590
    ret_from_fork_asm+0x1a/0x30

Fix this leak by freeing previously allocated 'struct sm_ftl'
instance in case of sm_get_media_info() failure.

Fixes: 87eee18f2974 ("mtd: sm_ftl: allocate cis_buffer with main struct")
Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
 drivers/mtd/sm_ftl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/sm_ftl.c b/drivers/mtd/sm_ftl.c
index fb0f97fb94f0..bb9383b50a3b 100644
--- a/drivers/mtd/sm_ftl.c
+++ b/drivers/mtd/sm_ftl.c
@@ -1145,7 +1145,7 @@ static void sm_add_mtd(struct mtd_blktrans_ops *tr, struct mtd_info *mtd)
 	/* Read media information */
 	if (sm_get_media_info(ftl, mtd)) {
 		dbg("found unsupported mtd device, aborting");
-		goto error1;
+		goto error2;
 	}
 
 
-- 
2.56.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
