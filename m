Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727B9606A31D
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 11:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=csnelcaH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxEAmrP9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wY67hnnNJTOhFpUIVXfYGS3+ebIktz07x64PlCUV/vE=; b=csnelcaHlZ0SBLGWNXZuzsEzFf
	mm/WKl2erjVGIzuWppPdFE/ovxgKvh3pt8G5RrXV6HNWsUoVrWpADX/IHwvhELA6l99iF96a9Ko5C
	LdR35br9K/bNqhbrqR4P2wcSzQpn5gf28dpdNZLcLavmP5nGoGttRu9aC7LpvFp+9npKYF0F3bFIo
	a+mMr3dcW/wydaImecQqvlaOrKcIMXxtJ7kJEbdh+/MrNi58lx5GyEZbfWIk+9gPaZr7bHSTcMMWk
	pcUsmpaJJQ79+RtgYQlQ3NfFQafnedEZwY/q+oCYwh+eOH7bK+2D6zCPhS6s6bYOI3RXmi83VIwyp
	HkbqhB5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbz7S-00000000bVg-02Vq;
	Fri, 11 Dec 2026 11:48:58 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbz7O-00000000bUk-3vHM
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 11:48:56 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bc2e1bbb7dso3031635e9.0
        for <linux-mtd@lists.infradead.org>; Fri, 11 Dec 2026 03:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989733; x=1797594533; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1A1JEF+Ue2TeT9HUx1nkQt5HoJLxtrXWhaoyiOhPtAc=;
        b=HxEAmrP9BNdvhsZ3gp32PJKs/uKc76sd46LsLdIdIcPEp2+/K1mtEv95svW3zle2Dz
         5Ow5LKKwYIoTdbhZFwLTJnyUAsLx/c0PeuIARK2kwEhci2xGl0TJMW4TPFj8A+9cDh8l
         qHhokCxWMb1HbrYEaoVaKwMNDh+F6pMc8HOjCTrPZjhb6Nn5rPxGhlgtkS4bMOxcMgx4
         nn0+7ATJpy7NJRIWukHOFqrBucLLPiPvKCb+uW3r2mE1BlcBj8xIubc5QpbhwO/4ZAXe
         Un+S8gz2XJZJ3Ufc35sCsxV6+F+tsskigS2bHn9c+Iy6YP+70FxDNq2l8aLzoQ217FbV
         4IXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989733; x=1797594533;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1A1JEF+Ue2TeT9HUx1nkQt5HoJLxtrXWhaoyiOhPtAc=;
        b=k/khJ7Nmkd4N3Avrn3dMcDA85Adh3LhG+CkW0xuzbqrnTuVoy/Y5MndA7OGo7ZMZXn
         XKTffsrjtfnErSCArCp4tUypRN1q54vHebuc3/SRP2CGbaBhWavy1g06X1oR5/Tb8lhT
         vX2GUzzIln3i30mOU2Ki5kJRD74xgXW/zRy7ypeAJkqmz1hEfaeJKOH0Zjg6PnQuG1dK
         cnfQ2v6SJVn7MSd79jl2H+aS5QEx1WnI6MQPvCwA4HWeiciq/q3XaeS/ap0GMIjp5VCV
         F+FRjWoN+POuC+XGh3qXNcS6hDadzAnGeG4oFfiDOxJPPAG1HoBNALws63/B2lFo3vOg
         y84A==
X-Gm-Message-State: APuU4Z8DDrC4GbPTQBPYITpLmUTdv18D62V6EvNLpc8dheYcX3jgnRe+
	GqAhbIa/lnTVk2dxOVpY+P4nFB9RzdCq7gvujK5aZUsKQFa9HmC6aefo
X-Gm-Gg: AZFdTZfJkyIuUpYRlUim/c0S9EdNO84YmXtE0mzTTPXZcyk3HVIeBxndp8Ryn66mBSp
	BmjY0K9nr/qS7hU2fwhQTwi3j/mPXnNjT5HhsognTmNCzHLiy+l6gpyZEfR85FLht32gEb9Ak3A
	fdlV7WAh2Y6BCm8KXBnIDuOLSPEiELr5tAxeQnLkdE5ZimGlXudx4CUAShWm6fBMVMNrxBNEZwV
	oz/+lD5JEBUd8DNozka9epD//TjMeoauPvEghDETsZ/H3Ch9K0Xd86AJFTUL4seyDbNYMoXPbjZ
	szO8n7LWqe/HiIJKPY0+6xi1ksyTwp9ypQuFq95s9x/sTeveZ/aLv6mXDjE3B9TMUrin6kon4Py
	xL9FHBnvttb0uGuNysV7hNKjMAarTCHtOhK+DZecNF2qSTGnSOHJwCUczx8EfADgngE7k+HAYmj
	wGqUaFR4GDRppnQGiVZjKUb3XEUOurUp/sYNYPimSJ2n/lr3qYhwCORBdzaj5TOf82emmvBxEE8
	/YphsATLpaS/800bnNCkJuXKp3gcZBDOh2uSoAd3gxZO5XZZNUpiy3qavhJUYiYBHJ5gmg4ngD4
	b0gFc9ztbmiz+9HB87/e9NCtS2rm8F9+wgs36bMyQMIm5IFD+NmZHc4=
X-Received: by 2002:a05:600c:19cc:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bc27a40ea1mr41731375e9.33.1796989732745;
        Fri, 11 Dec 2026 03:48:52 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774a88sm50443705e9.5.2026.12.11.03.48.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:48:52 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: richard@nod.at,
	miquel.raynal@bootlin.com,
	dwmw2@infradead.org
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v2] jffs2: check the data CRC of a node in RAM, not through point()
Date: Fri, 11 Dec 2026 11:48:51 +0000
Message-ID: <20261211114851.3803152-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_034855_001784_B9A4D22F 
X-CRM114-Status: GOOD (  21.01  )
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
The MTDs that can be pointed at today are cfi_cmdset_0001 (Intel NOR),
lpddr, map_ram and map_rom, and in mtd/next cfi_cmdset_0002 on maps
that set map->cached.

On an Octeon board with an 8-bit AMD NOR, with the point() support
of cfi_cmdset_0002 in mtd/next, the first lookup of a 46.6 MB file
checks the data at 2.77 MB/s through point() and at 3.37 MB/s
from a buffer (16.8 s against 13.8 s), the rate of a plain read of
the partition.

Always read the data into a buffer. MTDs that can be pointed at now
pay a kmalloc() and a copy per node, as all others already do.

Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
v2: point() for cfi_cmdset_0002 is in mtd/next now; the message says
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
