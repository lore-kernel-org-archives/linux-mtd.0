Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199B4606A335
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 10:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tf0GK08D;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f/1Y1D1D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y74k87NKsQ3u/RzpgDSa+6J4uPj6ye82UkzoQB/RYoY=; b=tf0GK08DyNzUZgZpfC6KpNIvJi
	hs3ymkotnBsgWoXg1CryZqXbqv5lIBIc+s0Ih6e2pvZ/tx2oSfR0V/FJ9UAsQHGHMA7EOSGTX8huS
	v/jpcY+JuWY2RU/6kN7OoJ2vyrf00EIuFLRdJCZXwZW++YzRpteymryYDlq68oz+r6cpXHqaTIKk9
	0CURHVso/oEJOrqbyFZDteUpD4JvLyBHlerOBnXFQ1sz1PbFSSejg8ePmDbny4rHjAJ4a0liWYDCi
	O60hJl8IB7oNA574XStM+ZVb77DqW9ut7qXseE950yCqCpY7JAYiM6vTOahUWzrNMzGDB0Co+cwFJ
	439fQrYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxzT-00000000S1f-1Z5V;
	Fri, 11 Dec 2026 10:36:39 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxzO-00000000S01-2kR3
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 10:36:36 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so6250615e9.3
        for <linux-mtd@lists.infradead.org>; Fri, 11 Dec 2026 02:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985393; x=1797590193; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xIkrw37AO6X4i9L1cWHhFvVKC6pdjLKgzl1HqoFk9dw=;
        b=f/1Y1D1DnNKDQneqqirS0n51oXT4EsO30CCFi6R5gyqVg0yYjwhWsJO4ijvJ3dCXKC
         qIvKyC9LSXde1TKOEbDj7tX2lA8NwCFwZaUH+rAmeHceeqoXHkrMj0yL1m97Y+1zIpHO
         ikMpVSxalafd9B1PcEDEDHCzrrFX7s25TqsMBhSJ5WiV6yLJv4CUkcpu3X3Q85zRTFgF
         0qPLpcYw08Zw+JptPprAcrcCnll7s37o01JCudmyig3ZGIJDxHUc/Hrsp0pk8fScXYe9
         jTNkHV55/o/bQOW3l3pEUNKF6ddcOt1rCe2baYefYzwwaCFwuX08tZDPYodXeJ6tWLEv
         0sag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985393; x=1797590193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xIkrw37AO6X4i9L1cWHhFvVKC6pdjLKgzl1HqoFk9dw=;
        b=nrP46QTH18DpRmmaF5/aNBJyzfDifUXakfAMBAji7NXUeJmljfaEnLTyAncotKTNJQ
         0KX+TG59rlvEHwb3BHgUZdwaYWb4gEJO45Ublf50i69lFDWzDTMBzRrOGiASPkEdE+jl
         3Ym71zqV9CDGWsKJTiM+u0vDKmBffWehsHGm3xvJ2/aQhizc9JljLnYY2mKPKlpValRQ
         0UHepodARQ5g9oFr4HHF9OdOdIWtk5ZIbRsPFFj1j9J11DgKKFAtoomXV7iNa45LYsCH
         i+Ryf8r7UcTFxxGwXiIASw8si5sCjxgY1rDxaLqBV2ZldEnpjDeHM7J6byBbvsbVgLkG
         Y4ug==
X-Forwarded-Encrypted: i=1; AL+hErFQ3LDxhy0xst5h0anpUKZhiRCTpdKkccdcvYYX9jko+WHgeuYWzcn0j+LLMnYcTI9EqeqvC89nb0w=@lists.infradead.org
X-Gm-Message-State: APuU4Z97d0LWiXz07fWV6P/9kmcMXRJcEQzp6gmq5LEcAhzoLft7M7IR
	CTNL8c2gAkyj2Sp6FZHP564Kl1s8Z2Tk3/lEdSfS7fthkn+eu+XczNBO
X-Gm-Gg: AZFdTZcCLQZ5xUdE73NxxgjXHEJWCWbC60M09WbQVXEXc2FRQ8zMClPDXLFkDLtf7/c
	l/m604DElY5gPAEDluXMwyyAAJmjQTAftxXRtfbAwPbjYJs43Y6xRTYIhtEgH1uO01i/dOYtw97
	oJD07ojKoQGXkvv/0CacsL3ME4Ceu2vR30qgLfI0NdCMAw4obmQHqZ3vP0+2XszvcJsq2ZY8ePi
	iWKCpz4nOP6tuEHkWsNE7Z/tnYItFZ3oBkPg4rtQF/++JXDf5jtse2t/hrr6m6snNdhM272Mi8i
	zbp2LDkALvcNic3o1/EpRpxvLBQvZSph5vc5M3kYMfsoCq1MCR9zXqtLPHwtEOiKH3uWCiANUYY
	hS+af+/FBfmpw3qjCwyCjhRxbY6TlMkDzD9z0nS1nxC/q93435MezMRXV6OdtQbLq3ALCg2UI6I
	FOJJRO6xgQ1c7x0ATmaWblC8lBSl88zFTAsR0hQkzu2lyWN6Drh2LiiXr7x26OqpXuOAiJVxYJ9
	QZDGMVTREhrW8FWJ/zNQP6RUg3gP2e+2ORjCHpiR+VmKmQ0WjR49VUkQMw7I6djbvaZZ8f61UcH
	ciLVzWFRbEYsrGjoVD4cZ0BrlNv/jjL7UF4G3ZPlCVbigrMj/Ac=
X-Received: by 2002:a05:600c:1d9c:b0:4bb:a5e1:720a with SMTP id 5b1f17b1804b1-4bc27a200e0mr42276835e9.15.1796985392915;
        Fri, 11 Dec 2026 02:36:32 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm60217675e9.3.2026.12.11.02.36.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:36:32 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	linux-mtd@lists.infradead.org
Cc: Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Pengji Li <wjjsn@qq.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 1/2] mtd: spinand: foresee: Drop QE bit of FS35ND01G-S1Y2
Date: Fri, 11 Dec 2026 11:36:28 +0100
Message-ID: <20261211103629.353092-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211103629.353092-1-angelo.compagnucci@gmail.com>
References: <20261211103629.353092-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_023634_709350_FA2D1F56 
X-CRM114-Status: GOOD (  12.45  )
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

The FS35ND01G-S1Y2 has no QE bit. In the datasheet (Rev 1.4,
figure 3-26b), bit 0 of the configuration register (B0h) is reserved.
Section 2.1.3 says that the quad commands need a QE bit, but no
register has one.

The quad commands are disabled only by WP-E in the protection
register (A0h), see note 10 of table 4. The core leaves WP-E at 0,
so the quad commands work with no setup.

The FS35ND02G-S3Y2, the 2 Gbit part of the same family, was tested in
quad mode without setting any QE bit: the 6Bh and EBh reads work with
bit 0 of B0h left clear.

With SPINAND_HAS_QE_BIT, the core sets the reserved bit when it picks
a quad op. Drop the flag.

Link: https://datasheet.lcsc.com/datasheet/pdf/675207bf902e7778b52e6f0f18fb2d89.pdf?productCode=C719495
Fixes: b239bcea9269 ("mtd: spinand: foresee: Add support for FS35ND01G-S1Y2")
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/mtd/nand/spi/foresee.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/spi/foresee.c b/drivers/mtd/nand/spi/foresee.c
index c12591395a300..b06e3b15fd198 100644
--- a/drivers/mtd/nand/spi/foresee.c
+++ b/drivers/mtd/nand/spi/foresee.c
@@ -140,7 +140,7 @@ static const struct spinand_info foresee_spinand_table[] = {
 		     SPINAND_INFO_OP_VARIANTS(&fs35nd01g_read_cache_variants,
 					      &write_cache_variants,
 					      &update_cache_variants),
-		     SPINAND_HAS_QE_BIT, SPINAND_ECCINFO(NULL, NULL)),
+		     0, SPINAND_ECCINFO(NULL, NULL)),
 };
 
 static const struct spinand_manufacturer_ops foresee_spinand_manuf_ops = {
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
