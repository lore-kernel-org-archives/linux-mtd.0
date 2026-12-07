Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 950FE606A31F
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 08:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fRwJ7z2Z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/2B2Q7u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CkJqg9SvsmFsBXgVcWfCDbofWsd4zbf2Omm6t9pMN5w=; b=fRwJ7z2ZUPozrkNqe1X/ObYEsa
	PF339isGERjKRBwWDcWdoboVggfHpUD8JuZKGPVsx+nexeRPRdE3q3oEjG0H5+HI9IruC6IbPgzae
	L4ipY2yaMKdFM/DwXppaHwC+5FQoh2kFJ/RqOc2LmtBuFeehSRSAsqjL6LwNjd8tL6SSc0OW8xFzc
	XGxl4tmOwIasdRerMPApC+jykfa7XLR0Fj2QUo+BNjruOCwgjhTWraIX1RYnMZq/h0ZZABC3G1DDL
	nnqet2Y81T0xiHjt1WvxU04MCYHrL1YP/0KTJ4t0ec6XNoP9uMDNUaEN12MlsmvPmajfgwQPhx5M2
	tJZB1Q7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaToo-00000004sdK-2g4F;
	Mon, 07 Dec 2026 08:11:30 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTol-00000004scd-0KzK
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 08:11:28 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4a358881793so1697158f8f.0
        for <linux-mtd@lists.infradead.org>; Mon, 07 Dec 2026 00:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796631085; x=1797235885; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C3r2CqGtR5Q6rmllWJkAKPi11hNgggwlwETMKmSllVE=;
        b=N/2B2Q7ujsJn9v2TMKGW0WDGfeXjKdCEwopoB6lGZ2mKGpmyH2E+Gvv2b3O40iwK/z
         c6WkQ//SyJ/1JY5aM7imz9uk62BGH/Gzn7XuVXAAJRowntsSHXJPfbcjNU7RRUZKeECV
         fOPLXli5Bl/JExsqz2IRy6Ldp7qHHFM0ORwC/tu2J3ucm1PY20vAM48RMbOjW0Csz0S5
         1RaIFXtSJBdSM1ETioQR2MgmAemY8NYYG9EgKYGRgBsPL5ri8MZ7hUmoPGL9s4nL1Rnf
         HMZ1U1EmJjI3urAS8LPjhuupKUrnXF7XNiKsFAqVaZaR89HrSQYRcb7jcgWa5E6nJ+UN
         sWSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631085; x=1797235885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C3r2CqGtR5Q6rmllWJkAKPi11hNgggwlwETMKmSllVE=;
        b=o0rcp+UtQ9iqZfeCQ5tcnvIZrAklstXchU6zWRfKKRC0zQ0XKy3TS56xpEP5qiWrby
         Uo90A/eHmx78/jxWWxkiAbdPGEYyAlhpJ8ZK5MicFducJkV+9GRLUtL/3g2u6QRKZwep
         ni1s/dJETP87P0iLp8zHXZlRNN6LsjK3T8tUHfQCkECg2h2laQb3xTUH1tENOf4WqCEQ
         mE+dP+VQH8bCa5kClmWzU8nl3T3SPP/F7BJ6G5ycvf2i51nnE6M90yvwuHUs7SFrhReD
         1zy7lu4fz8nUtlOll3VOJm5lcN455n/hEtJEtY1oshHxrRDAy4MhbirbeZE4Qok/ME51
         tQ4g==
X-Gm-Message-State: AB4q+uGus1+lSS1KaIGXnLkqOC8+1VoqXcyD/7FZyyddcZ/gFeLdyHTA
	eBSe822uWozFl1t3joI2eaZePJNT0ks0U8tX0CTY/MSYgb6CGUcCro/Z
X-Gm-Gg: AZFdTZcMEVCgz7Ox5AZcswNpb0Xs5xkNAXsOEiawcHS1kUnJbn+HV3Dr5RouCZ6Zd1k
	ONGtLCPcQtRtTKHZofFkB0n+8X4Y283glNU77qK/frxik1kd/edojD9t5xeSgqMutu9PRhsAY1N
	MfoBpkjbimVKuEf76oyXa7y/MvHtG0hClxa1pl8bj2F/Lh8DhxZu68GutoHgPnHEPAkxSfGeqoF
	f575ixzqHNerpx0xCqZ2zYZyQJVRG6jNw5j1rHpR65YkvAb0S/ZOWtJljl7VHvqa3xztJKJ3z4h
	2Uo3Sn0eZmIzDIV9drZpSPN5XrworEEws7alqvjJmM63yvMANhdc3VvT1Vn/mqSQRrAygjBFM4u
	GJzNbMOcDG0V4/4iMyy9OwZKlmbfBnHSDE6k0+fImfgdZ2xUeL3R6yCWoA38XC+glDciwwthDJ8
	MME2J+h6neo8mggSWkrVekxweacbipUSL0aZeE0/VAPTGl+gnVAW5Mdr2ZHPvtd5U45ox5ZnZh1
	FuSk7XGKhpUsgjet9+wF5hyjFUDTBb+17E7+hbthOEquydmBsW919bE/RDzWqK3Afq3pZjOTJ1J
	4FfcL0c7OdMDOgwmhKw9Pyk7MBqWe2egpcmNDr+CABRfeTzxQ1LKLdCo1grpfQWZ+oYWL9usAOA
	=
X-Received: by 2002:a05:6000:2f87:b0:4a7:ed95:7ca2 with SMTP id ffacd0b85a97d-4d1ecb04467mr19380887f8f.52.1796631084863;
        Mon, 07 Dec 2026 00:11:24 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e021sm21962730f8f.50.2026.12.07.00.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:11:24 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	lkp@intel.com,
	oe-kbuild-all@lists.linux.dev,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH] mtd: cfi_cmdset_0002: cast away __iomem in cfi_amdstd_point()
Date: Mon,  7 Dec 2026 08:11:22 +0000
Message-ID: <20261207081122.1626801-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205041615.AeQIjiTP-lkp@intel.com>
References: <20261205041615.AeQIjiTP-lkp@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_001127_157581_613F15A0 
X-CRM114-Status: GOOD (  12.41  )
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

cfi_amdstd_point() hands the mapping to its caller as a plain pointer,
and sparse complains that map->virt is __iomem:

  cfi_cmdset_0002.c:1290:15: sparse: incorrect type in assignment
  (different address spaces)
     expected void *
     got void [noderef] __iomem *

point() is only offered for maps that are linear and read through the
simple accessors, so the mapping can be read as memory. Say so with a
__force cast.

Fixes: 4e5457fcbc14 ("mtd: cfi_cmdset_0002: implement point() for simple linear maps")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261205041615.AeQIjiTP-lkp@intel.com/
Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
The commit is in mtd/next only, so squashing this into it is fine too.

cfi_cmdset_0001.c, map_ram.c and map_rom.c assign map->virt in point()
the same way and draw the same warning. They are not touched here.

 drivers/mtd/chips/cfi_cmdset_0002.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/chips/cfi_cmdset_0002.c b/drivers/mtd/chips/cfi_cmdset_0002.c
index 5b5a7811e457..8f39fafaffdd 100644
--- a/drivers/mtd/chips/cfi_cmdset_0002.c
+++ b/drivers/mtd/chips/cfi_cmdset_0002.c
@@ -1287,7 +1287,7 @@ static int cfi_amdstd_point(struct mtd_info *mtd, loff_t from, size_t len,
 	chipnum = (from >> cfi->chipshift);
 	ofs = from - (chipnum << cfi->chipshift);
 
-	*virt = map->virt + cfi->chips[chipnum].start + ofs;
+	*virt = (void __force *)map->virt + cfi->chips[chipnum].start + ofs;
 	if (phys)
 		*phys = map->phys + cfi->chips[chipnum].start + ofs;
 
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
