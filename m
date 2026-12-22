Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DE6606A31A
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 06:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R1T+58oY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qRk3QAAn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yYov+SraW6sBbdlUwr+mp2K0jVAEEGSLPnRdhuYAWig=; b=R1T+58oYlkg+FNF31XcNVHUfiB
	P4OxSKoHKghTJQ9o+T9MBIi40R+AwxbdtxuJ/xUnd3fO01hB2+Ms0uueYYuKcgmTIuqQjr6s8AaRL
	7waJ+5GNEz0bu/LJd5Y14xKF0MoVl4W00N+qNv01iuSP9877uBq3O5zvDVtHFfvuZ2eM+ELp7Qwbw
	ts15cs4CpFTFpQoWHqIh0N32+ntN6LXBPgt94le47dpqEUJB18M6WrCCbq/llzITr3BN9V65NhdCz
	SkLWnS8yUYED4xH1deisU4HSVKhv1ozfgVGyX+DoiohZPeQfKQkfI5/W+6DfDnZKrxsrTHkPWSahV
	HHo2dELQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xft08-00000009nrt-2ZRW;
	Tue, 22 Dec 2026 06:05:32 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xft05-00000009nqF-0ozv
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 06:05:31 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso161311a12.3
        for <linux-mtd@lists.infradead.org>; Mon, 21 Dec 2026 22:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797919528; x=1798524328; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8PFvsxyYBxPR4jaWR4fppM841wxbnhdWbFWjOHsSaAA=;
        b=qRk3QAAnvDGvCbJ50/9UjPDBcwaH2BCnwlj0popPXI3fFc4K6yom+vOV7sDGK7ghiu
         f6UKKR7SSdTVHXiMmAV2iBkasiVP11u3B0gG2meApjAIubiP92fLMhaJjeu9GMVhCgoX
         4uon9pdQJD+ShMmBoOAOvHPTbNF8Ng5ElmwKDI7WIyojgRwlbw2HIYff+r2uDLvig630
         62Ke9DnVGtj1PpY/XM4xrYpL039qDatCRR1jOl8n9aBnQKDKL3HgfUC4Xrqs+XnD1nfA
         quid3s6ixT8yWGWFQicNkYg+VS8sn2hOT0e/n8d58w+ySVD/cjmLB/MXkXj7FI8zhBkr
         JxVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797919528; x=1798524328;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8PFvsxyYBxPR4jaWR4fppM841wxbnhdWbFWjOHsSaAA=;
        b=Bf024awEynfeyFB3Elwb65pOLDvSymVaXB4FsMfemw05+nPMcGfgEiba+c7nQyXQCF
         7NGU+rvb0A4d7IKg8wP9G2LhCI+IdyeauM9W8F2xxiGjNk8RXH+pAL7O45ENeVOIWyzr
         DOPIsSdGCgIGq0YS+IBEDK0owKRil/PnEWT1cZZAIQWc3c/ziP377dIyxfneR9Jb5/Mm
         Vi5A6NwTMYRc5KfwZi/j6PM/AHF5eUFXyukbReIPmYLaiZiupdPvfjNzWR1LqHTGGtQB
         txxZtCK708pXWm6bEuUWWt5XP4GFC8QG+PvNAB/BVcNIxwZLdXi49JQ2mrWhr9nmeYnK
         yN+g==
X-Forwarded-Encrypted: i=1; AL+hErF8cDHnGcaC1U0LwMF9dTzo69+ttY4tTBaka1ocRSC+uBOHLzD6tthStwWlr+GVmZQ1EQ9ilxTvc6c=@lists.infradead.org
X-Gm-Message-State: AB4q+uERCE2d9yOpbOEyvMmrFul09qP8FOsU//nsOVSfBBG+RP1C6bfY
	RWzo/OjnVCwIkj0xPSE7HaW4UH0hG1I4K3CeOfzEJ+PqDuBqTXxKLluu
X-Gm-Gg: AZFdTZftzV3UG6euHHcjNpCglqz1i+iO0xsvApT0fiuU0/RYGpx7av6k645WMrLa8us
	ua993K/PQozdNPXY0iaXyPQD+j0E1pUPg314EalDFhr9Qt1axTXXlzB1yIPHXCnwvry46fm+BFG
	rL6EXfJeQ4yATsTK/XuVSxta1GLMbuRT0vxlwji5skO41mmZwxt3nTQjSvcySMDOVUbkPteyiQu
	Kiu9AUnTvdrB5Umu15C+3oIzPOdRDrjDif6n12tIDP0lGDkuXsjDmwXQwYd+q79iLm+xf+PjVL2
	mScwisQ3KXBw4QZ3IW7t41vFgB/v4Yurl2G68LtoYE1fGfTkvGXUtzSdp8K8062HedvF3k7UuRE
	HRjKFf2lwgVpKlCLcNu+MQJZMuBIkjwDC1fg+1rK7wy0aqIe0KX8qqK/hoYlr5phBcZB6Yz52PV
	KqhFerlOo2p/NC5vPfctcoGOE1fQfHRjRXZMpcKGh3MCL3XUulYbD7s3Plgk3Gt+iiW6Gog+ySZ
	SPPnEHZmGWc1ajqXr0uBRUC8mPZxIBhUZtQfDkP7vzRk4uQDaiSUta7g4LdZOVVFX0IlgKodTSQ
	ZPVGHUJUkDblSdHIJyqmMfxyoy5KmobnBT7e0mnz3IWV4WeX/RVVyn0c9iDMluqgRw2UGEbbeqn
	d
X-Received: by 2002:a17:90b:3c91:b0:3bb:66f0:4aae with SMTP id 98e67ed59e1d1-3bbbb7e0d40mr936436a91.66.1797919528007;
        Mon, 21 Dec 2026 22:05:28 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1456f6sm7479749a12.15.2026.12.21.22.05.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:05:27 -0800 (PST)
Date: Tue, 22 Dec 2026 14:05:23 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH v3 1/9] mtd: spi-nor: swp: Clear volatile WIP/WEL bits before
 writing SR1
Message-ID: <ayoTIyu8EVkmBCPG@gigadevice>
References: <bb21f4a4dc2d44bf910dbcf8a13460a2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <bb21f4a4dc2d44bf910dbcf8a13460a2@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_220530_311046_92FA908E 
X-CRM114-Status: GOOD (  11.41  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a program or erase command targets a block-protected region, some
SPI NOR flashes (such as GigaDevice GD25/GD55 series) reject the
operation without clearing the Write Enable Latch (WEL) bit in SR1.

If a subsequent lock/unlock operation reads SR1 via
spi_nor_read_sr1_and_sr2_careful(), SR_WEL remains set in status_old[0]
and is carried into best_status_new[0]. Because WRSR ignores the
read-only WIP/WEL bits and automatically resets WEL to 0 upon
completion, the readback comparison in
spi_nor_write_sr1_and_sr2_and_check() fails with -EIO even though the
flash status register was updated as requested.

Mask out SR_WIP and SR_WEL when reading SR1 in
spi_nor_read_sr1_and_sr2_careful().

Fixes: 40b7d5cccc59 ("mtd: spi-nor: Check all the bits written, not just the BP ones")
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---
 drivers/mtd/spi-nor/swp.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/mtd/spi-nor/swp.c b/drivers/mtd/spi-nor/swp.c
index 7e667e4ca84d..d4bdeddd7973 100644
--- a/drivers/mtd/spi-nor/swp.c
+++ b/drivers/mtd/spi-nor/swp.c
@@ -237,6 +237,15 @@ static int spi_nor_read_sr1_and_sr2_careful(struct spi_nor *nor, u8 *sr)
 	if (ret)
 		return ret;
 
+	/*
+	 * Mask out volatile read-only status bits (WIP/WEL). On flashes that
+	 * leave WEL set when a program or erase to a protected region is
+	 * rejected, carrying SR_WEL into a subsequent WRSR write causes the
+	 * readback check in spi_nor_write_sr1_and_sr2_and_check() to fail
+	 * with -EIO because WRSR clears WEL upon completion.
+	 */
+	sr[0] &= ~(SR_WIP | SR_WEL);
+
 	return spi_nor_read_sr2_careful(nor, &sr[1]);
 }
 
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
