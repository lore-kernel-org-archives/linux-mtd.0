Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493C0606A31A
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 16:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UDT4GB1p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KcNfANsR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X5PYlxk/+FM4nb1pbIeMp8vmN0ayc7S8occpqtx7TwE=; b=UDT4GB1pobtYLIbD7eYdVcUDzD
	UIZB1qv1Y565n8Tt+3HsLrDBFWh2UCLcOvI2Lt8hYFkqUD6vI9/SjHhIMC5nQuaf6nbvSOPV1Vlfe
	wpXQp9M1owyYK6vlodCQ2KWNXDRzxgRcdbCxU2cUn4SN/e6ubiA18EikSpiNQp1UwaDHovBe36lOd
	U++mip9RjZ0YzJhaMbQhmXu/oX8HAgYKpKuckqt7SPsHEy1wuiNJpmaQaUGMaJjTtmoCS9MlX0gFc
	baAunH/DrIsZZEWsl0MwDb+mjqHAwrBLbIDsOyT8OUxRLMhHLJPgytNxzbcTNG3KHDrVAg21bAuS/
	JdHBeGuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPf9-00000003JB0-1pLG;
	Sat, 12 Dec 2026 16:09:31 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPf6-00000003JAe-18Bg
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 16:09:29 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bc28257948so17038155e9.3
        for <linux-mtd@lists.infradead.org>; Sat, 12 Dec 2026 08:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091766; x=1797696566; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RrpZIP6P4itk+1dQ1UqPIQVmcmQ4x+djJhGnPsWIWlE=;
        b=KcNfANsRitxvSqem4sox/GXrmTlXZX/4t+L4AQWuHQO5tFnnkp3xzSuoHfeXUSGDmZ
         I3KhpmVgyGy3KeaFjV01bD7OO4oBJANYtxTtJI6c/GAn0zX//X6wODgo+VL9q3uBgyKv
         MBDLbxJtlEBjza3TFiCVnmMSz9IVn4D4Ba+MdnH2SimCAvp9XpmQ62bsjTANR9GbP10v
         Y/5ECAYY0UX7I8EfJEMStFZN2xWm5kWGy+bxk2qPL5HkVWj8MFVePOHJ2I7H7tvd9QY9
         iVmVcuNy7W8GVlw1ZfoZHIOcgAaUHQbi2JnjKguAeNBHWH1AgzT4vW9LeqY1vQqOcEYU
         vT+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091766; x=1797696566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RrpZIP6P4itk+1dQ1UqPIQVmcmQ4x+djJhGnPsWIWlE=;
        b=h64HAU8Xzfe++iWhjdE5nw3z/oBbvg0j4NwRqJSwAg05AvrUXQffzQ1Dr4vhsawrDv
         KjTwvoa/Q47lB0JVXTaFNyllF3JUl3RxNr410lPfYjQayLLITY4xWP5EG2l46Br6AGvI
         e/SZ4KmmVoAUXbiMyfCNy65qFpMuy+0XmmgPR1PvjZAwDWBpr559Dm3eUN5RiH5H50kT
         zdVHgD8PPB/vm/YI3zVAQczdWdR0cji/bQhw4tvzP0MQ5bikuzdQf0NNsOy8EU/hFHGF
         mLJPg2wvBqJmR2uMBO1D0C8yroXtwUKlORV04lPzHHlDmDQxxgtAybGHbBa/yUTPJvt2
         CfwQ==
X-Gm-Message-State: APuU4Z9cCLKkPlbBY3+izO7XHmbNTtxWjqi/m1cyRQV6b7qr7Vt3GGyP
	WA70SG4zXxhfbszzO4ZVaT2qUplcA7CPziaIRfD+TkrJPOFiR/Bnaxe5nqL5+a9F
X-Gm-Gg: AZFdTZcmBHfYXp38G/Su6xVFD0wTlBFFKk9ET93HwOBF3ZZE+QT7TLVflXeT91mAe4u
	ibrnIZqZdSiEWf5AMnUOMDNzNtAkU8vGu4/ZZBdoVy2Bj6j1TdbQVNxXMYwxB4mWtnfq7a88HFi
	e6lj+53lIG3Te2Y79cKjEnkoV2SdxcLL681v2VLgzzv7TPBlWd1hzxOBBwFpGe7cUo6eIcwmmGr
	8ZUbQbDv9aJHoxu/aSPRF/Tw+rYDY4JHI/vCi5+q6HMXUsn/ifAdIvVgTAjown4MYjBz60AIMyR
	wjKZmJxGb4PQhAwMIQ4FikPK1gHFZzAqzRBDfW677SbkeIamL9JZ4ir964dYmIwgHACdaVExHVz
	Tida6KHXX4fhjG9q5/LcalY5eXf9lkQfPFp9oix4FBKKUh3ODTAyN6FfYNj2sa+fwQUtiQnFlpn
	6KGxIgkL4qn5y+5dddgSfpAt5ngCFBQBaObB2YFapPNtTeeVNweCGbiW47+pylfRam4+WqvSd+o
	pI7HuAwYcDu/zV8BZ2lkKuWC7/UvlJoLpvA4F/uEUdyVYuEZqHDxI76Ait7FSd8376W69ZZnY4e
	5wPgpgKDD/KVEd5yt38EmLawCLFkBG5cmv6QLyDHRyYljItirzT9vw==
X-Received: by 2002:a05:600c:3b86:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bc34ce4b4cmr42262465e9.2.1797091765900;
        Sat, 12 Dec 2026 08:09:25 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e79951sm13374683f8f.21.2026.12.12.08.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:09:25 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: richard@nod.at,
	miquel.raynal@bootlin.com,
	dwmw2@infradead.org
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v3] jffs2: check the data CRC of a node in RAM, not through point()
Date: Sat, 12 Dec 2026 16:09:22 +0000
Message-ID: <20261212160922.141565-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211114851.3803152-1-orgads@gmail.com>
References: <20261211114851.3803152-1-orgads@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_080928_396977_8A593E96 
X-CRM114-Status: GOOD (  21.85  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

check_node_data() points at the node data when the MTD supports it
and runs crc32() over the flash, which saves a kmalloc() and a copy.
That paid off while the generic crc32() read words (slice-by-8). Since
commit 5e3c1c48fac3 ("lib/crc32: remove other generic implementations")
it reads a byte at a time, and on a CPU without an arch CRC32 and an
uncached map, such as a NOR flash on a boot bus, every byte is a bus
access of its own, while jffs2_flash_read() copies a word per load.
Besides RAM-backed MTDs (map_ram, mtdram, phram, slram, pmc551,
uclinux), point() is supported by cfi_cmdset_0001 (Intel NOR), lpddr
and map_rom, and in mtd/next by cfi_cmdset_0002 on maps that set
map->cached.

On an Octeon board with an 8-bit AMD NOR, with the point() support
of cfi_cmdset_0002 in mtd/next and the Octeon map setting map->cached
in mips-next, the first lookup of a 46.6 MB file
checks the data at 2.77 MB/s through point() and at 3.37 MB/s
from a buffer (16.8 s against 13.8 s), the rate of a plain read of
the partition.

Always read the data into a buffer. MTDs that can be pointed at now
pay a kmalloc() and a copy per node, as all others already do.

Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
v3: commit message only: list the RAM-backed MTDs too, and say the
    Octeon numbers need the mips-next map->cached patch (sashiko):
    https://lore.kernel.org/all/sashiko-outbox-263333@kernel.org/
v2: https://lore.kernel.org/all/20261211114851.3803152-1-orgads@gmail.com/
    point() for cfi_cmdset_0002 is in mtd/next now; the message says
    so instead of linking the series. Sent on its own: "jffs2:
    reschedule between the data CRC checks of an inode", the former
    2/2, does not depend on it.
v1: https://lore.kernel.org/all/20261118214045.107562-1-orgads@gmail.com/

 fs/jffs2/readinode.c | 65 +++++++++++++++-----------------------------
 1 file changed, 22 insertions(+), 43 deletions(-)

diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
index 1caabff9d..18a47b432 100644
--- a/fs/jffs2/readinode.c
+++ b/fs/jffs2/readinode.c
@@ -31,7 +31,7 @@
 static int check_node_data(struct jffs2_sb_info *c, struct jffs2_tmp_dnode_info *tn)
 {
 	struct jffs2_raw_node_ref *ref = tn->fn->raw;
-	int err = 0, pointed = 0;
+	int err = 0;
 	struct jffs2_eraseblock *jeb;
 	unsigned char *buffer;
 	uint32_t crc, ofs, len;
@@ -61,48 +61,32 @@ static int check_node_data(struct jffs2_sb_info *c, struct jffs2_tmp_dnode_info
 	dbg_readinode("check node at %#08x, data length %u, partial CRC %#08x, correct CRC %#08x, data starts at %#08x, start checking from %#08x - %u bytes.\n",
 		ref_offset(ref), tn->csize, tn->partial_crc, tn->data_crc, ofs - len, ofs, len);
 
-#ifndef __ECOS
-	/* TODO: instead, incapsulate point() stuff to jffs2_flash_read(),
-	 * adding and jffs2_flash_read_end() interface. */
-	err = mtd_point(c->mtd, ofs, len, &retlen, (void **)&buffer, NULL);
-	if (!err && retlen < len) {
-		JFFS2_WARNING("MTD point returned len too short: %zu instead of %u.\n", retlen, tn->csize);
-		mtd_unpoint(c->mtd, ofs, retlen);
-	} else if (err) {
-		if (err != -EOPNOTSUPP)
-			JFFS2_WARNING("MTD point failed: error code %d.\n", err);
-	} else
-		pointed = 1; /* successfully pointed to device */
-#endif
-
-	if (!pointed) {
-		buffer = kmalloc(len, GFP_KERNEL);
-		if (unlikely(!buffer))
-			return -ENOMEM;
+	/*
+	 * Read the data into RAM even when the flash can be pointed at:
+	 * the generic crc32() goes through it a byte at a time, and on an
+	 * uncached map each byte is a bus access of its own, while the
+	 * read copies a word per load.
+	 */
+	buffer = kmalloc(len, GFP_KERNEL);
+	if (unlikely(!buffer))
+		return -ENOMEM;
 
-		/* TODO: this is very frequent pattern, make it a separate
-		 * routine */
-		err = jffs2_flash_read(c, ofs, len, &retlen, buffer);
-		if (err) {
-			JFFS2_ERROR("can not read %d bytes from 0x%08x, error code: %d.\n", len, ofs, err);
-			goto free_out;
-		}
+	/* TODO: this is very frequent pattern, make it a separate routine */
+	err = jffs2_flash_read(c, ofs, len, &retlen, buffer);
+	if (err) {
+		JFFS2_ERROR("can not read %d bytes from 0x%08x, error code: %d.\n", len, ofs, err);
+		goto free_out;
+	}
 
-		if (retlen != len) {
-			JFFS2_ERROR("short read at %#08x: %zd instead of %d.\n", ofs, retlen, len);
-			err = -EIO;
-			goto free_out;
-		}
+	if (retlen != len) {
+		JFFS2_ERROR("short read at %#08x: %zd instead of %d.\n", ofs, retlen, len);
+		err = -EIO;
+		goto free_out;
 	}
 
 	/* Continue calculating CRC */
 	crc = crc32(tn->partial_crc, buffer, len);
-	if(!pointed)
-		kfree(buffer);
-#ifndef __ECOS
-	else
-		mtd_unpoint(c->mtd, ofs, len);
-#endif
+	kfree(buffer);
 
 	if (crc != tn->data_crc) {
 		JFFS2_NOTICE("wrong data CRC in data node at 0x%08x: read %#08x, calculated %#08x.\n",
@@ -133,12 +117,7 @@ static int check_node_data(struct jffs2_sb_info *c, struct jffs2_tmp_dnode_info
 	return 0;
 
 free_out:
-	if(!pointed)
-		kfree(buffer);
-#ifndef __ECOS
-	else
-		mtd_unpoint(c->mtd, ofs, len);
-#endif
+	kfree(buffer);
 	return err;
 }
 
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
