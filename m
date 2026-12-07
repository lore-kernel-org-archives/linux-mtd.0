Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984D4606A335
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 19:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I4E3dg9I;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gwy5ea0x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MjhVWfPUHh4Q/rWoiUAYx9eiz1bdVOisgGn78nZ9+vE=; b=I4E3dg9IO9NxrmqZypi1PwFiaN
	+yxI/xaXMudiUmM61JUoTbqiEw6zJPAFm8kl8+660eEWCAyw69xAZ9TYI3PrrNZdZEMQMkhtA20XR
	cUCAW8TsN5cvwnQPSQHhLqn1aq/oO1AyKX5YI7NgUgGnfwZaZQ4Tsf1yfGwY9G4/mw4ojrrww1Nab
	DFq1B1dkDsmEmXJ6OKbQm7bAHHxMfD+E4h8eDQ/4AjPoNmT0e5zvc8aC5ngktv9OKWEXnvAnMuF/B
	IoQ+H5ULPHG6in5q8B2+53yoiv/q58JFsrET/i5AKFPMFIMGbHVgzQT3Kx4vz8egvxiJAjjeYlBVy
	JnVbzn9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeH4-0000000735d-1JrE;
	Mon, 07 Dec 2026 19:21:22 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeH0-0000000732s-372s
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 19:21:20 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso3825903f8f.0
        for <linux-mtd@lists.infradead.org>; Mon, 07 Dec 2026 11:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796671276; x=1797276076; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U3/GL4sXhnuWCWEKArJSvuqt8ewBCkt7x9lLuTwr/Dg=;
        b=gwy5ea0xCwO0uFuiUNrCGjdWlxeH3XUTkE5ytKSu/+1vB8JDdlGpSABt1JMMgvIiOQ
         s2u7ap62tSYsF7leQJz/M65H1mVIHoxp2MhcQR59KIkLAfoKINnGU1V++gyN0qaF580B
         CoDG0efTuTSt6/Fr1gDj6dDIOtUnjqtSeLZNLSLdZhcTQYc4/Z8tII+lM1gsxmSXsL15
         kBYz4AAud9TADHpfy43il5FJ+Q4oWDeM/oAJkJ1TkTV12CKPhU36gx1OZZbcX2bdy8VU
         zLDX5wgGAlEwRP3r4hZxQLZHMitpogzeyHtem33YL71mRCNSHeeQstby+YySdTCboW3z
         SpcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671276; x=1797276076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U3/GL4sXhnuWCWEKArJSvuqt8ewBCkt7x9lLuTwr/Dg=;
        b=KFiUWBzjzCxz/BwLMSRoVOHhIhgLhOrINMZQv6nVkoWMC9kCj7tM00AtB2+DgVTTIt
         /thYsCKRScJfywTqa+l+tWCgs9qW263Qhy7YxpkLgyqArW1ljlfgsXpNJpvewY+/zkqr
         e6JazWEu8EpKqIRKVGiRPHHs0r1acCqgK6lXwHO3XQXlkQ4p8xSe6D8ZMDdnlPaBoCat
         tmWEbYZysCdmz+cS0JnjLQzw2wGSB0gTAZzNVfbfYmZNAQMT+uPZmmZzn6Gib5FQkhSM
         5v+iGJSjpvvXlbkHvVbh0HhlgnV3Bp2Ru0hZB9KjC5LIQPg5S1TdUyOZAmEIVucIBKsU
         W6OA==
X-Forwarded-Encrypted: i=1; AL+hErFUxHOzHg648KIr0reLhh9sXAE+ZIDc4+4lZ2rPWHAFMpAMr+tyn/3K7/U0hDwvRiVuxWbrJgED824=@lists.infradead.org
X-Gm-Message-State: AB4q+uHd7AQN0Xp2LVH4+ZwIblUaqDMymmR+D4ey8XNPxzXNDPBMVpmh
	hZiLz2KLEpe3wdduT++8P9csgY03PUwga+r0C+jNbIvjfj8oMv6BMQ51
X-Gm-Gg: AZFdTZc3KoBQ22Vz5WuF0T9NDRbv7Orb4cojEcUjavHQMjBdHZ++eGmlJJHo3+8oVbo
	J92PGsiiZDe8gFH6itclVGuJGpYqIm6B2aQPMfVl4+euZmx/rEaeRT4taqkKu9jqcjg4l56sNIB
	GZidvIAxbDiHF7F9g7s8iQuVUQx6YwVuK3yM6wlUTN+7hYQMY7XFfEpUukuaUtRfkjq4y5dV7F0
	G+IS32kQdroZdXoVFeneeD0xvpJoHS7VP7WMf3vUhqv/JlpgHbsdn/skaXuWvIP+i5S3PA17n8m
	AJiQ2LRak4MDaPvjHV3iJhblR4hk/Fp8UPQq6fegvjw24nCj+jyLb03Ce5MqBZji3ZedsNTgqI6
	BIRTwhLSyoU+mJ+gJ8gvg2zJK9IqYiuHITLqubD/5R2EDNjCUCjGznsoJCPRyEg+rTBKatw+xU5
	pgDxfp79OLNOJ90e0G3TO0pKgFkvTh4Bf2tgAsGQ9uMxBd4wot1SwN0OC/RBYydNBk/9AgifUx6
	cOyHinwtRkhpu10CMdm8oPhtJSfdAOl0MarLBu+HXZ9UnAUiS5Hn8Hp7E2ybnFk9vSClv4CLLp/
	5IFPApey/vPbzpKXcjgq2MhFLdgbyVzSO5WO5S10wcqxAGkuaqgK3w==
X-Received: by 2002:adf:e008:0:20b0:48d:ee35:b3fe with SMTP id ffacd0b85a97d-4d1e291e0e9mr16905872f8f.8.1796671275784;
        Mon, 07 Dec 2026 11:21:15 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm27182850f8f.53.2026.12.07.11.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:21:15 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	miquel.raynal@bootlin.com,
	linux-mtd@lists.infradead.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v6 2/2] MIPS: Octeon: flash: use the simple map accessors without a shared eMMC
Date: Mon,  7 Dec 2026 19:21:12 +0000
Message-ID: <20261207192112.1839696-2-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207192112.1839696-1-orgads@gmail.com>
References: <20261207192112.1839696-1-orgads@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_112118_852733_5E63C1E1 
X-CRM114-Status: GOOD (  21.68  )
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

CAVIUM_OCTEON_SOC selects MTD_COMPLEX_MAPPINGS, and since
commit 8c1e6b14e27d ("MIPS: OCTEON: Protect accesses to bootbus flash
with octeon_bootbus_sem.") the flash map accessors take the semaphore
around every access; that commit gives no reason beyond "Without this,
we get bus errors." The semaphore's only other user is the eMMC host
of the older parts ("cavium,octeon-6130-mmc" in
drivers/mmc/host/cavium-octeon.c), which shares the boot bus; the CIU3
parts serialize their eMMC with a lock of their own.

On boards without that host the semaphore guards nothing, but the
custom accessors make the map non-simple, so MTD will not let jffs2
point at it and its mount copies every used eraseblock. Use
simple_map_init() there. The test is for the node, not the driver, so
a disabled mmc node keeps the semaphore.

simple_map_init() BUG()s on an unsupported bank width; the old code
warned and then hit the BUG() in the inline map accessors on the first
probe command. Check the width before mapping anything and fail the
probe instead.

On an Octeon CN6635 board (no eMMC) with a 100 MB jffs2 partition on
an 8-bit NOR the mount drops from 15-30 s to under 1 s together with
point() support in cfi_cmdset_0002.

A little-endian kernel keeps the semaphore accessors: the boot bus
there needs the address swizzle of the I/O accessors, and a pointed
address would be read with plain loads.

With the simple accessors the map also sets map->cached to its
mapping, uncached XKPHYS, which plain loads may read: cfi_cmdset_0002
points only through map->cached. mtd_read() then copies with memcpy()
instead of the generic memcpy_fromio() loop; jffs2 already reads the
flash with plain loads through point().

Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
v6: set map->cached, which cfi_cmdset_0002 requires for point()
    with this mtd fix (sashiko):
    https://lore.kernel.org/all/20261207192032.1839464-1-orgads@gmail.com/
    Works on mtd/next with or without that fix.
v5: keep the old accessors on little-endian kernels (sashiko);
    quote the reason 8c1e6b14e27d gives, and drop a duplicated
    bank width comment.
v4: rebased onto v7.4-rc1; the Assisted-by tag is dropped (an LLM
    helped write this series).
    On top of the new 3/4: simple_map_init() gets the per-device
    map, and the bank width check runs before the allocation.
v3: Assisted-by in the documented form.
v2: check the bank width before ioremap() and drop the added
    iounmap() calls: flash_map was one static instance, so they could
    unmap a mapping that an earlier probe registered (sashiko).


 arch/mips/cavium-octeon/flash_setup.c | 44 ++++++++++++++++++++++++---
 1 file changed, 39 insertions(+), 5 deletions(-)

diff --git a/arch/mips/cavium-octeon/flash_setup.c b/arch/mips/cavium-octeon/flash_setup.c
index d69249a..058fbf5 100644
--- a/arch/mips/cavium-octeon/flash_setup.c
+++ b/arch/mips/cavium-octeon/flash_setup.c
@@ -61,6 +61,17 @@ static void octeon_flash_map_copy_to(struct map_info *map, unsigned long to,
 	up(&octeon_bootbus_sem);
 }
 
+static bool octeon_flash_bus_shared(void)
+{
+	struct device_node *np;
+	bool shared;
+
+	np = of_find_compatible_node(NULL, NULL, "cavium,octeon-6130-mmc");
+	shared = !!np;
+	of_node_put(np);
+	return shared;
+}
+
 /*
  * Module/ driver initialization.
  *
@@ -85,6 +96,11 @@ static int octeon_flash_probe(struct platform_device *pdev)
 	 */
 	region_cfg.u64 = cvmx_read_csr(CVMX_MIO_BOOT_REG_CFGX(cs));
 	if (region_cfg.s.en) {
+		if (!map_bankwidth_supported(region_cfg.s.width + 1)) {
+			pr_err("Unsupported flash bank width %d\n",
+			       region_cfg.s.width + 1);
+			return -EINVAL;
+		}
 		map = devm_kzalloc(&pdev->dev, sizeof(*map), GFP_KERNEL);
 		if (!map)
 			return -ENOMEM;
@@ -107,11 +123,29 @@ static int octeon_flash_probe(struct platform_device *pdev)
 			return -ENOMEM;
 		pr_notice("Bootbus flash: Setting flash for %luMB flash at 0x%08llx\n",
 			  map->size >> 20, map->phys);
-		WARN_ON(!map_bankwidth_supported(map->bankwidth));
-		map->read = octeon_flash_map_read;
-		map->write = octeon_flash_map_write;
-		map->copy_from = octeon_flash_map_copy_from;
-		map->copy_to = octeon_flash_map_copy_to;
+		/*
+		 * The boot bus semaphore only serializes the flash against
+		 * an eMMC host that shares the bus (the CIU3 parts have
+		 * their own). Without one, use the simple accessors: they
+		 * let MTD point at the flash, so jffs2 scans it in place.
+		 * Not on little-endian: the boot bus needs the address
+		 * swizzle of the I/O accessors, which a plain load through
+		 * a pointed address does not get.
+		 */
+		if (octeon_flash_bus_shared() ||
+		    IS_ENABLED(CONFIG_CPU_LITTLE_ENDIAN)) {
+			map->read = octeon_flash_map_read;
+			map->write = octeon_flash_map_write;
+			map->copy_from = octeon_flash_map_copy_from;
+			map->copy_to = octeon_flash_map_copy_to;
+		} else {
+			simple_map_init(map);
+			/*
+			 * The mapping is uncached XKPHYS, which plain loads
+			 * may read, so MTD may point into it.
+			 */
+			map->cached = (void __force *)map->virt;
+		}
 		mtd = do_map_probe("cfi_probe", map);
 		if (!mtd) {
 			pr_err("Failed to register MTD device for flash\n");
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
