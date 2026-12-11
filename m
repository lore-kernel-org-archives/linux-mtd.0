Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D4AE606A33F
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 10:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OBkUM/v0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q0dnL8Xe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KdHiyUUki1A+BFotmoRzAYfWbxBSY6g6vpnNBraKCYg=; b=OBkUM/v06eTwdShDokb1Twxg5K
	RNl4hfhsuKt7IP+0UgwKtclw2uwBv0FvAdDbasdV4iaJ/lvnegDshNadmry8CJp2Xafl5uSw+Xsne
	+GfQ4rc0kEesyPp6l182bZMM620SwTD18cdlWrWzMCZA4tuwYK6OCqSdqvvOe2162URay6mtgYhFf
	q6ZtnR6qvdGy7laFoKcgSpOeBDwWZF7lgWQOP7DS9cNX+zof4J6086Cael8Q+r4zInuwRWDKykNDm
	o3Y0gM7WyBC4bVZuAbQGTJCLlUg7AxPyHvDvYzWLkRDy5tytUOEWHTITByFneEtH0x3A0eijqwsaO
	On4AewOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxzR-00000000S1M-167n;
	Fri, 11 Dec 2026 10:36:37 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxzN-00000000Rzr-2fM7
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 10:36:35 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so6582015e9.2
        for <linux-mtd@lists.infradead.org>; Fri, 11 Dec 2026 02:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985392; x=1797590192; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KG5TXcAqv44Ci29FQ8oD4bEm9ME+awI8ZksvAKIS4Sg=;
        b=Q0dnL8XejoIX5jfbUR6RKAPs/rLe5Bx2P+bE4PYQGNslon+FJsfC0COhSRpVvMA9cb
         /9hCnIY93yEG6gBIHSxGzGVfcgHlSDTaQyFYYNM+Z2v8qdqTvlFtVb25T0c6w73hoWc8
         2NMQJvUI2USeRzmtR9vpr2DChmgHFesnMNL/xpANqITp+rA92BVKMhKDXZybRJFkiZ+o
         98hRUF3+IUhY47+DA8cdFL5mqeJMN1n96RA6QnBZgYXtDlVbTT++S7PZLIqNjmDjr94h
         D8ZtSbLfvqvpGtTdSnhKQ2EwyynTKUXGdYJuxIWlrATGBpoJ0rLBKo7VXlOgDmX1+CPL
         YK+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985392; x=1797590192;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KG5TXcAqv44Ci29FQ8oD4bEm9ME+awI8ZksvAKIS4Sg=;
        b=zZwDs7nyJBBakqJkOwh7goI07hOvJ6j6GDan+pqA3Q8ME2N6+NrFrrAdCgwr221G4d
         FeD17L6SAFe7hEF9OqiKBqAgS2ueDUWTEwl1KA040LFMiT8tW9IUzT+Pcz2AXCbhkBiq
         CiJ+h0Oqb8WNmRVLYD0bXv2WXQwM1+FxoAOV+CS1+QF/AXGTgFGfIj7MWWEwuo0qEZIV
         pP/aa9SRxMDRZweHYeespMyFRRMhZXlwYDgfq6V8XiJJAUcdG40a+aZjvrkty+iZUk79
         PVp8xhLAN32JZwqkSKHHN1/Z3suUVQmUy+PR9vZ51N6HbCpxY4t5JtB2uNfCXsT5w+Ka
         IkSg==
X-Forwarded-Encrypted: i=1; AL+hErFHQJWjw5sJ/uyrn1tnTb2QdLzmjCaT6+37JohV1mdeiP+gLen/Ic8G/cQTrTJ/+pfefIIUKPqy6Ag=@lists.infradead.org
X-Gm-Message-State: APuU4Z/AvFxYoZFYcCqyGBVXpcVhZyVmQSXkVE0zDN5UmOMLFpv0s7aA
	DZlouwaBtjl7UdQLH7yDdak+6yE3gDtBgiJZiG3gZMDvmKRGuMcithPd7E6A69Yw7/0=
X-Gm-Gg: AZFdTZc2YroJR+MyiGdQEvw/G7Jm6MrLpyHO9/YarL6ObydMit+LijuRC9SC8l1Yrot
	QCIxTRv7tRNxKvQd2CdhvKA/xalMgpN09lO1ZjiVDJrbUEkFuMNe5ryir0S6w/l9BLwfNWrMsOX
	2nSlgh+yWUnGczqPqmLb5cLwdqxMDd1LcTcKOsNq3Mkl2cVbqwBaa/xKaKLeZVBN2lDRcWr5cV8
	WnYoJd6xfjLvpy8aRTWo7JeW3qB783A9TGSNCm53ZLfP7q7UNJYfspKzx300jMyjYxlSVB/rnZO
	NM0eRSoVa6678iqDZWwVSw7BCUP1iHgndgERuSu9dVPBnpUyDNkgb/Aig+YjGPZyaas+FDf1fOJ
	KVTuV0V2qq/feV5SxZNsUdl3XfIe8F6bqIGd9mNM/YVn7fYvU6OnQZs6KX6a5VnVzlFexhjjnKX
	H3ZEu91afyL3q7mqhXcUNVjyy6hDNQZeLu+qlBbfMzqkX8eNWrwfTer6u8WgYjS0TUvf01HZIDp
	sP5qflk8MF9Oq8TuGrliJJ/IkGQckV4u7elQoKIGWfddfT4FMigH6TjChpveBE95cSF7qKURaq/
	sLoHuoOQ0BvY+0mZpEzVbr9+KgSgl7Ij85QATn7Tgca2FhH0iFA=
X-Received: by 2002:a05:600c:3490:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bc27a49b61mr42319665e9.31.1796985391653;
        Fri, 11 Dec 2026 02:36:31 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm60217675e9.3.2026.12.11.02.36.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:36:31 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	linux-mtd@lists.infradead.org
Cc: Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Pengji Li <wjjsn@qq.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 0/2] mtd: spinand: foresee: FS35ND01G-S1Y2 fix, FS35ND02G-S3Y2
Date: Fri, 11 Dec 2026 11:36:27 +0100
Message-ID: <20261211103629.353092-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_023633_679677_8D43C256 
X-CRM114-Status: UNSURE (   9.48  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two patches for the Foresee FS35ND family, on top of nand/next.

Patch 1 drops SPINAND_HAS_QE_BIT from the FS35ND01G-S1Y2 entry that
was just applied. The chip has no QE bit: bit 0 of its configuration
register is reserved.

Patch 2 adds the FS35ND02G-S3Y2, the 2 Gbit part of the same family.
It is the flash of the SigmaStar SSD202D boards.

I tested patch 2 on an Industio Purple Pi R1 (SSD202D):

 - mtd_readtest, mtd_pagetest, mtd_speedtest, mtd_stresstest and
   mtd_torturetest pass;
 - UBIFS with 40 MiB of data passes;
 - the quad reads (6Bh and EBh) work with bit 0 of B0h left clear.

I have no FS35ND01G-S1Y2, so patch 1 is based on its datasheet and on
the quad tests of the FS35ND02G-S3Y2.

Angelo Compagnucci (2):
  mtd: spinand: foresee: Drop QE bit of FS35ND01G-S1Y2
  mtd: spinand: foresee: Add support for FS35ND02G-S3Y2

 drivers/mtd/nand/spi/foresee.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)


base-commit: 91d67e9cb907c85ad19e23bbb5657f467833c532
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
