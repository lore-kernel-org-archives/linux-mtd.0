Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A35606A680
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 19:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sDkSpRF0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PwmdMHFr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e/N2OVd56eud2WKv2ENoQqtUDeK36/nrUI8D46f3H58=; b=sDkSpRF0Bf230TJVXS8WMu1wEi
	/3Pd4W643eX+i8fniKGtHusatlxFkOf8Km+lXOz0aNHZtzGGz0czzb3+CCFB7D6zgtVhb1xeWVdAR
	WS54Xa9xv6Y5QMspL8LA+0Pf016oDQqhv18TO7gzRw/jaXDR+mvBJfPM3weqK41U0BKckK439Kbq6
	MTQMOyUHIsMxl/U9JXwO4PP7QVa8xHy2eVleks9W7PclgfzTbAscspDT1xrS3jerSOdSOBLggfb4C
	KpV3US8M91H3qwm5sl+Ku05hKgk1H+y48vZqspagg3pZOzf9QrWNZTHdFIFWiS7JM9uzJxQaNLWVL
	j0Kh0oFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeGO-000000072wL-2DgR;
	Mon, 07 Dec 2026 19:20:40 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeGL-000000072vo-0BPV
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 19:20:38 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so1845265e9.1
        for <linux-mtd@lists.infradead.org>; Mon, 07 Dec 2026 11:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796671235; x=1797276035; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7E4UUF/AK7BjOI6YC/WOHb6Rr9vShQv5ReHxUFH0+WA=;
        b=PwmdMHFrAMqFJPJYFa45c6MtJpzgi5mmuUIL7lUqjnZl06flFXiKwKyJJob5eaXWv7
         gYr0kw65uhRn0vKD+/Ov18tAwMvw9q8DMEoAGoj1DXSUIgwjclj4ptRYM4JljqpxoWxN
         rN3p0uD4R4kkOeFcMmFrGeUhIKORbDbysyug9zKugqHpRCRxiK2xdxUODpV2DpAgcMME
         z1YA/ZrwDRAgUFCGJ6csyCXhZUVxvN8nyc9mrWn2+wa0onhp8K1PVWWN2AEVyGX69hw/
         P7vWrwiPOXBtdic9ljnX72vYUckfZ7aLrCjrnq6hc3OoBABS27KGT+DZRCotw+tHazJp
         0uSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671235; x=1797276035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7E4UUF/AK7BjOI6YC/WOHb6Rr9vShQv5ReHxUFH0+WA=;
        b=L9u90Ff8fOgSypKqeto2aAQ1tQNdBTsOjJw4Y3o6DQzuRCyLqWrlMciTYxZOPgg5Jd
         EXYYX4Tj/3eUNSeSYoJ4BeH7f9yVBhuBnd968gHBJX2FusmIiOsp5TCqcyAk4PzgAwzE
         3bMsZMfGykbEr1uMWkNgmSZmFi78pOBn6mm5R9L5SbcS57D0rCSpK92gIYwJj5+yXAIH
         ne1wti+kDDlUQffkZ3S74SfR+B876r97514f7x/HwY3rXhUmYlxCejGg4h8WeH4gSHyS
         wGnM4xU/ikDbck6t8c96etsP4XbhR0NP2dpLw+vq1SHbuq7xwdA+7U7Q3m/iP99ATbBc
         NMpQ==
X-Gm-Message-State: APuU4Z82fvMicxYQjCa4B7CBQErfFBg25hC8Se8l+YmjQXhi4jozmE/N
	sKjkjy6fd782maRKnwxIr+0EIl62hdP6SW4rP7x4zCjaJOj44vBl1wly2fcMmMxM2FI=
X-Gm-Gg: AZFdTZccLnIr4rA/BGYE6sMkrTzdqx2gKBcmswFhHSX1neGjOAWgQ9se0FZcNWZnLJK
	suhMJai22/aCXq7br8syM/Vv75dZqzUlafwje2h+fUXPG0EZTHbyNFwXydIl8X1fjBXgrxdMzb1
	0Ft2VlGpvKIGaufFZ2uDkiuDW1Er+lXL3AywSq7qjw1isqTvHSgue5KP+CGQKOPwYzXxpMxN+sl
	tR7tVOV7f74bvHimfpTxQnYY7Io7sjvDIeb8lVoFnrhJYcIxW8ZG8fDlpVs3m9f5ctlGhipRmS/
	65znqNJyHPD68Q3kIRyAkJweC7btU2R2iB5oJ+mMomHygMZuZFX21sfxHFpPq1mQ90FkOnPkIM8
	zPD3HQd1sdtt0n2fkpMjD7prqeJa92e5o0Fx22TDPVaByWQr0G3PfGFWhC54KQgt00sJBToR8/a
	vXq+Kl5buDdT3KylBKCFKpPRe5eycItUIPknBNRzaEzCGlFdZhJd/Cb149sPMv7R7klwga27H3B
	wjjIqH/h7HjHgvX9nVRo2y5Tr8wYyA5l4Vk2TyNvyM7g4SqK7z1+CqBRNkp0qZgdPefUHxKsmEl
	j9CiNpZIFdVv5CWbzuWJv1m5+SGha2nU/C0OjtIRk6l888x19GRMk4s=
X-Received: by 2002:a7b:cc12:0:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bc06bd69f2mr7141825e9.15.1796671234595;
        Mon, 07 Dec 2026 11:20:34 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc072a3e84sm3523685e9.2.2026.12.07.11.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:20:33 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	lkp@intel.com,
	oe-kbuild-all@lists.linux.dev,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v2] mtd: cfi_cmdset_0002: point() only through map->cached
Date: Mon,  7 Dec 2026 19:20:32 +0000
Message-ID: <20261207192032.1839464-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207081122.1626801-1-orgads@gmail.com>
References: <20261207081122.1626801-1-orgads@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_112037_147224_9BF87410 
X-CRM114-Status: GOOD (  18.64  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cfi_amdstd_point() hands out map->virt, an __iomem mapping, as a plain
pointer, and sparse warns about the address space. The warning is
right: the caller reads the pointer as memory, and a linear map with
the simple accessors does not make that safe. Those accessors read
map->virt with memcpy_fromio(); only map->cached is read with
memcpy(). On arm64, physmap maps the flash as device memory, where the
unaligned loads of a plain memcpy() fault; on sparc64, sun_uflash's
of_ioremap() returns a physical address. Both pass the current test
and probe AMD-style chips, so a jffs2 mount there now faults where it
used to read through mtd_read().

Offer point() only when the map driver set map->cached, and point into
that mapping. That also leaves no __iomem pointer to cast.

Fixes: 4e5457fcbc14 ("mtd: cfi_cmdset_0002: implement point() for simple linear maps")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261205041615.AeQIjiTP-lkp@intel.com/
Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
v2: point only through map->cached instead of casting the __iomem
    pointer (sashiko). The Octeon map sets map->cached in the MIPS
    patch that goes to Thomas; until then Octeon is in the same state
    as the other maps. cfi_cmdset_0001 has the same gap since long
    before; not touched here.
v1: https://lore.kernel.org/all/20261207081122.1626801-1-orgads@gmail.com/

 drivers/mtd/chips/cfi_cmdset_0002.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/chips/cfi_cmdset_0002.c b/drivers/mtd/chips/cfi_cmdset_0002.c
index 5b5a7811e..03cc022b8 100644
--- a/drivers/mtd/chips/cfi_cmdset_0002.c
+++ b/drivers/mtd/chips/cfi_cmdset_0002.c
@@ -518,13 +518,17 @@ static struct cfi_fixup jedec_fixup_table[] = {
  * Let jffs2 scan a linearly mapped flash in place, as cfi_cmdset_0001
  * does: without point() its mount copies every used eraseblock. Only
  * for maps read through the simple accessors - a pointer bypasses any
- * byte swapping or bus locking a map driver does in its own.
+ * byte swapping or bus locking a map driver does in its own - and only
+ * through map->cached: the caller reads the pointer as memory, and an
+ * __iomem mapping may not be read that way (unaligned loads fault on
+ * arm64 device memory, sparc64 hands out a physical address).
  */
 static void fixup_use_point(struct mtd_info *mtd)
 {
 	struct map_info *map = mtd->priv;
 
-	if (!mtd->_point && map_is_linear(map) && map_is_simple(map)) {
+	if (!mtd->_point && map->cached && map_is_linear(map) &&
+	    map_is_simple(map)) {
 		mtd->_point   = cfi_amdstd_point;
 		mtd->_unpoint = cfi_amdstd_unpoint;
 	}
@@ -1280,14 +1284,14 @@ static int cfi_amdstd_point(struct mtd_info *mtd, loff_t from, size_t len,
 	int chipnum;
 	int ret = -EINVAL;
 
-	if (!map->virt)
+	if (!map->cached)
 		return -EINVAL;
 
 	/* ofs: offset within the first chip that the first read should start */
 	chipnum = (from >> cfi->chipshift);
 	ofs = from - (chipnum << cfi->chipshift);
 
-	*virt = map->virt + cfi->chips[chipnum].start + ofs;
+	*virt = map->cached + cfi->chips[chipnum].start + ofs;
 	if (phys)
 		*phys = map->phys + cfi->chips[chipnum].start + ofs;
 
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
