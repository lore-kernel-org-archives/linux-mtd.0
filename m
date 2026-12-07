Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244CA606A33C
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 19:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yz8fMzJ4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WI8IaGLu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hPMkDsfggnYXRlIzLp9pEfTBa1MN/gNxz25i002BXnw=; b=yz8fMzJ4VOA7GvoRKsElYgxjIV
	FpZLv+L5JVQVwsd9alWXyJ535MdmAmxG5+ZJNRruWMad/uUkRhlL6c6xLs4o371xe2UeVFbC+gS26
	Yo0cs5uHW0Boih10g+RLrJuJgjYg5KtZvTixN+4daJRCky8Ygz8iFX685rYQyzQE8CGeRuBwtAXv3
	icgzXnVpOySCDSB5rqUvLuYIP55fkvnVI8Bl15XA0tnnJVhTGSIRCRxfOPBQOuWsE8SdVN8B8BRgl
	tnHXgtNVWFCcBW27FRM6i/nromdCTO4XQP5pCmt8Z7GxbiXXB59X3PKfy9ytKQVYjmRkf8iGh17pl
	ejwZxISQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeH2-0000000734P-3ZXB;
	Mon, 07 Dec 2026 19:21:20 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeGy-0000000732n-3SFw
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 19:21:20 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so3110825f8f.0
        for <linux-mtd@lists.infradead.org>; Mon, 07 Dec 2026 11:21:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796671274; x=1797276074; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yq3V1E/SFwVpmnyvjpiehFUVU6hfx8qkR/Dyp7B6gK4=;
        b=WI8IaGLuMyOxcgFf3fOXWsgVOSa98ME7z81Jd3iqUhRefl0ROu/0506HIOEmIflMoB
         JpFqquOOx+Guha7KnP4n5Pg8rc0VO8gpFJ0/bejCT0Rf6ny3PT7wNdoxLTVEDkC0ls3+
         MHOee00Ka/YGPyJjDoWG4w365UZyWhdRJXmUmJtauGmLyJgAp6uh1kr8/YTNIOz+j55s
         VqtkORiC4eP5ZZrN1UO+tVcrWYCwZCDyH+pnDlpGeRs0qAjveh0fhM03SowPmlQMou+R
         bg96Uo+3DQzhyuOImJP1ZVE6K49VRhhooOaPBWTcpVl/Zrq4FhRZHWzEeOrsO/p/6/Uq
         Ip2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671274; x=1797276074;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yq3V1E/SFwVpmnyvjpiehFUVU6hfx8qkR/Dyp7B6gK4=;
        b=xfIUfIRBf12wo0xMmCiFrWLB409N3fZb5/+miWHJxjyrr67K1pRsxBucyHfttfvDLz
         aV1TFOeIGguqH+Y8mfYLb/f7QQbmtMMQgWqQUFK9CjPnavx//I+lRjHVMH6wf0lBmBL7
         io+mqzEKLNr6hIZsonZ6ThtvSzQ9SdhklLSOGL+t1GWx+BBOrtptv/l2JNk/QCOBVusv
         rOi5H/FRXB3bSbzxqOqVKs1MLfUwWsd3zcP/kpWLAmjqpbs31yh9R5J0dZz+6e2O2cFZ
         Z9gR+sGa28ucr6pFvCsQ7E3iGPNUqBhwDh4Plau/SKCysT6lOOhnMHIEwe2/QeGyU0BQ
         H4Fw==
X-Forwarded-Encrypted: i=1; AL+hErGPOoppXZGd6PBRN0aw9RQ+q14CaftJ3jupgUP6ZXfn3rEFOdEBN9gE0KMxHL4/pQfRWbKiC37WIH8=@lists.infradead.org
X-Gm-Message-State: APuU4Z+OOSeuAL0DYf7ne/AgZ1gQnmPfKpXDweX6SNCNoKZXCNEok1NN
	OR4gp2xh6cF6kD+ZRqKwi0dDHHMErFUWv1UNuopo8C4BW3J2RoGoS9tQ
X-Gm-Gg: AZFdTZdTynIWb0s3MvVaFsQD4NRWmvngFzBjT5l0wDWs7lbRKF2l7WUe6CiOJKJDSLC
	MmYU5G9rPhdG0L6pZh/Nga7tF66cwrgQHEHOjmB3pPijB22Ms/TiEv/izvjPN/BboTaFfQUX48V
	yWxj5tFIe2mli1KubOhnZZR3HeQtq2vLeuLidtwsKFcuLge/jdRxH+VWyeF4S459oQwX5Njdikn
	RkFfmf73s1xK3nIXul48euUqBczYrTVD1CMVW0vIgySd56kN7Fx4rzHZP2G/rlNiGSXj5/mArez
	iI8kVTG+hTyCf4XgIXFMHg+qgBBIDTMaraL2WEJOWIerJGzOAtF88C1wpA6eVHvDBpbxoFguNuh
	47h+is5pWehDfkbJ6lcaKDGmbH3RG7iXxR5ooaPiZ0tl+pgJQCfJzoTVI+7Go0xT2X9REgsJFcG
	xS8CgTrHfLk2aaxFWXdJ2Lzm4Qu2mcYpD+6hOm/BPZmikygLAhzvVI7KzSHfvq/URY9EjJ0M+8v
	uSafoXBdzjwq8LDTk6oivWm+YmmAF7/l8LlBEfsPkdzbeYC/3ueXjRl4ehQR4PFj6oXebxOkJGU
	NPm618XPb0lEp8OvwfYohXBAS2yH0c5YUIrr7hxBwFFc3tSVkTdHxA==
X-Received: by 2002:a05:600c:859a:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bc05e3b5b8mr19067805e9.33.1796671273880;
        Mon, 07 Dec 2026 11:21:13 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm27182850f8f.53.2026.12.07.11.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:21:13 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	miquel.raynal@bootlin.com,
	linux-mtd@lists.infradead.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v6 1/2] MIPS: Octeon: flash: allocate the map per device
Date: Mon,  7 Dec 2026 19:21:11 +0000
Message-ID: <20261207192112.1839696-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_112118_240526_CB064074 
X-CRM114-Status: GOOD (  19.39  )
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

octeon_flash_probe() fills in one static map_info for every "cfi-flash"
node it binds to, so a second chip select overwrites the phys, virt,
size and bank width of the first while that MTD device still uses the
map. A probe whose do_map_probe() finds no chip also keeps its
ioremap() mapping and still returns success.

Allocate the map with devm_kzalloc(), map it with devm_ioremap() and
fail the probe when no chip is found or the partitions cannot be
registered, so the mapping goes away with the device. mymtd was never
read; drop it.

The driver has no remove(), and the mapping is now device-managed: a
sysfs unbind would unmap the flash while its MTD device stays
registered. Set suppress_bind_attrs to rule that out.

Fixes: 7f481716bc90 ("MIPS: OCTEON: Use device tree to probe for flash chips.")
Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
v6: no change. Sent on its own for mips-next: Miquel took v5 1/4
    and 2/4 into mtd/next (916a23c3ce2d, 4e5457fcbc14).
    v5: https://lore.kernel.org/all/20261126085906.814373-1-orgads@gmail.com/
v5: add the Fixes tag (sashiko); join the split pr_notice() string.
v4: new. sashiko flagged the shared static flash_map against v2 and
    v3 of the next patch; v3 left it as it is in mainline, this fixes
    it first.


 arch/mips/cavium-octeon/flash_setup.c | 51 ++++++++++++++++-----------
 1 file changed, 31 insertions(+), 20 deletions(-)

diff --git a/arch/mips/cavium-octeon/flash_setup.c b/arch/mips/cavium-octeon/flash_setup.c
index 66d173b57..d69249acf 100644
--- a/arch/mips/cavium-octeon/flash_setup.c
+++ b/arch/mips/cavium-octeon/flash_setup.c
@@ -18,8 +18,6 @@
 
 #include <asm/octeon/octeon.h>
 
-static struct map_info flash_map;
-static struct mtd_info *mymtd;
 static const char *part_probe_types[] = {
 	"cmdlinepart",
 #if IS_ENABLED(CONFIG_MTD_REDBOOT_PARTS)
@@ -71,6 +69,8 @@ static void octeon_flash_map_copy_to(struct map_info *map, unsigned long to,
 static int octeon_flash_probe(struct platform_device *pdev)
 {
 	union cvmx_mio_boot_reg_cfgx region_cfg;
+	struct map_info *map;
+	struct mtd_info *mtd;
 	u32 cs;
 	int r;
 	struct device_node *np = pdev->dev.of_node;
@@ -85,6 +85,9 @@ static int octeon_flash_probe(struct platform_device *pdev)
 	 */
 	region_cfg.u64 = cvmx_read_csr(CVMX_MIO_BOOT_REG_CFGX(cs));
 	if (region_cfg.s.en) {
+		map = devm_kzalloc(&pdev->dev, sizeof(*map), GFP_KERNEL);
+		if (!map)
+			return -ENOMEM;
 		/*
 		 * The bootloader always takes the flash and sets its
 		 * address so the entire flash fits below
@@ -94,26 +97,32 @@ static int octeon_flash_probe(struct platform_device *pdev)
 		 * access 4MB.
 		 */
 		/* Use this name so old part lines work */
-		flash_map.name = "phys_mapped_flash";
-		flash_map.phys = region_cfg.s.base << 16;
-		flash_map.size = 0x1fc00000 - flash_map.phys;
+		map->name = "phys_mapped_flash";
+		map->phys = region_cfg.s.base << 16;
+		map->size = 0x1fc00000 - map->phys;
 		/* 8-bit bus (0 + 1) or 16-bit bus (1 + 1) */
-		flash_map.bankwidth = region_cfg.s.width + 1;
-		flash_map.virt = ioremap(flash_map.phys, flash_map.size);
-		pr_notice("Bootbus flash: Setting flash for %luMB flash at "
-			  "0x%08llx\n", flash_map.size >> 20, flash_map.phys);
-		WARN_ON(!map_bankwidth_supported(flash_map.bankwidth));
-		flash_map.read = octeon_flash_map_read;
-		flash_map.write = octeon_flash_map_write;
-		flash_map.copy_from = octeon_flash_map_copy_from;
-		flash_map.copy_to = octeon_flash_map_copy_to;
-		mymtd = do_map_probe("cfi_probe", &flash_map);
-		if (mymtd) {
-			mymtd->owner = THIS_MODULE;
-			mtd_device_parse_register(mymtd, part_probe_types,
-						  NULL, NULL, 0);
-		} else {
+		map->bankwidth = region_cfg.s.width + 1;
+		map->virt = devm_ioremap(&pdev->dev, map->phys, map->size);
+		if (!map->virt)
+			return -ENOMEM;
+		pr_notice("Bootbus flash: Setting flash for %luMB flash at 0x%08llx\n",
+			  map->size >> 20, map->phys);
+		WARN_ON(!map_bankwidth_supported(map->bankwidth));
+		map->read = octeon_flash_map_read;
+		map->write = octeon_flash_map_write;
+		map->copy_from = octeon_flash_map_copy_from;
+		map->copy_to = octeon_flash_map_copy_to;
+		mtd = do_map_probe("cfi_probe", map);
+		if (!mtd) {
 			pr_err("Failed to register MTD device for flash\n");
+			return -ENXIO;
+		}
+		mtd->owner = THIS_MODULE;
+		r = mtd_device_parse_register(mtd, part_probe_types,
+					      NULL, NULL, 0);
+		if (r) {
+			map_destroy(mtd);
+			return r;
 		}
 	}
 	return 0;
@@ -131,6 +140,8 @@ static struct platform_driver of_flash_driver = {
 	.driver = {
 		.name = "octeon-of-flash",
 		.of_match_table = of_flash_match,
+		/* No remove(): the map and the MTD device stay registered */
+		.suppress_bind_attrs = true,
 	},
 	.probe		= octeon_flash_probe,
 };
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
