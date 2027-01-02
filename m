Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C124B606A31F
	for <linux-mtd@archiver.kernel.org>; Sat,  2 Jan 2027 06:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gOal/ciw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jVl5gJmc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QHN9xYUx0kHmMpmkq9XQR5UQ0tVaRlGQWcwVO824wk0=; b=gOal/ciwN2be567Hqs0I1zAbVF
	fD0YHT7/gitVpW9pmTD0EcDAnY5fKnjTBPV/vJpUj0WITXvYzibj7TYOzz1M5U23Ir6h0MNoABGuX
	Er/AootpIrEMini9JgcXT/tJ4V+C2g09MDqCh9bHJ6muF+v/BhaWZjcHi53J6CQNJoVnqMBDrabHY
	qggce+F3Kj1HlumHgGiVc/qF1F3FHT7Afs1qPeOPZqeu/Dg8Fyc9+Bgsa8mZEzou4yUoR5f9pqzsL
	rnD6p5KaBh4UwWMdfeH/q4YmW4uMqXzD9Q4HZC4/qWTr3TutQOxWqwdX6GNAsLVIYSKRq3F1bh3om
	Zyx6z5Jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsMH-000000029zO-3x5N;
	Sat, 02 Jan 2027 06:12:53 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsME-000000029yw-3hKm
	for linux-mtd@lists.infradead.org;
	Sat, 02 Jan 2027 06:12:52 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8f0d314463aso287003b3a.3
        for <linux-mtd@lists.infradead.org>; Fri, 01 Jan 2027 22:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870370; x=1799475170; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6+kQT8p/nsn2OWSZfYUCS7uTdOGFm9y8OdVNag3YQ64=;
        b=jVl5gJmc60FEq6U3BLPfxc/GRG1M/La2ORvafNjy7ZUl/VK0Iutds2Z1XKL/vIWn/u
         0enAhmuY7L1zjCcCR1FHA1hiNpScdI9tZHWiwu0tPrV0ofY2FwC2KKeiHkYLX5cCvD7v
         5rF/SYE5/+OgUPZ6UWdjbn6M1nD74EawA0GOU1WxMfQgXaIaVdVChinla/TihZKEixIC
         kPjQOfbeXTL8c8KHFhweTfULYNyPxLNFo2GDMiRzQ7mPAM8MYz3XgQs0l+NkrXNssCix
         Gf+8Oi+1SGHmdmqVVbdmCnSgV0JX8OnOUu51NYvuLmJiQhC9Ls+8IxVucgtJjxLO9V7f
         ep7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870370; x=1799475170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6+kQT8p/nsn2OWSZfYUCS7uTdOGFm9y8OdVNag3YQ64=;
        b=P0BLoysjSkFgmxKPq/tT5Cg65XEyNHsSqyV5axTLTQkPg/IDI+ipAuZeup097vQSS9
         TLxsl3n0s4Jn/E2v8ck4OEjlIbbLOKoPivmrELLDBKftvTBnjeb2eY32QmsMsoLIk3PB
         73xvwC4gXkk5slcqU2LirSU39cbrXxvqZcKhkPiQd0m8QuW5tA4kz5R0gdA5N+FPtf3r
         CF4IZcOoI2T9bIKYTV25hGLyzLH0B2zI5rYm0phegr3VjC31v2L+qEak2CpDf7fJi6U1
         bjURWsd0T/IFqkL88xNws9LrYdiHBusFbiM9hd/wWQahLO+xdEkYgrNB3OEi8TQlfqbJ
         1XaA==
X-Forwarded-Encrypted: i=1; AL+hErEcetmMuG3Kjr/h2miIt5kckBdvt7ioTvQb5ehh9DM1ENOAveWVy5Pc0ysnIHGOarDhjQGJ+tjjHdE=@lists.infradead.org
X-Gm-Message-State: AB4q+uFlU4SRp54LZ+cDXf5zJ7i1kbFAbAT5o2SV9OWIG76wUXAH3uLD
	GpmeCGueEYeJ1dLIlBUIEZP7iMIqqk8XvEIf5XkAPmxudNxI6GBc+QYhifCidg==
X-Gm-Gg: AZFdTZdhAm/6w5AegPwqIMTyjoefMAcX3pitLgz5+dgM2gCAeAq2/A5lTMC1+Qb+yYN
	VqXdtlHkavrLdrcOGingzBmAKzvHwvHxn1XNuzJPPFHCVjFrzksogoYkZasppQaitzDg/G/mw/6
	NFzHMvHCD/6FL/M1CP8SPk3olNoMLNrDCEb5nJwdQ4tRGAqMyjpnsltqfJsNrttA/NPyy3dGfKm
	hBXzSP9NWRwHpqoHRXgeLqBgP/zp/7gsKHatoVRuAuVZGLjMfs3/zoedH95tVf0hUzdunyJatCT
	/T06QBD/ixuoD6D/x7wdMqjGPXwa7MIR9dNX2Dy9HLDVf12613v8upJbW4V/C2NKhcZ+5MthpNu
	tKghudANRQkjPsf4vrmcDqoGxMoOjjxWCQ0c4fAp+JYRHz6d0biIOrxriTtzDuF0lqSCcYXDQ+o
	oF+0bPbW/JaPJy7gnHv/b2yChkR0EpbCBuCf/IEjCfgQpkS+nqGVYzNXWCBdmQGj5GHPmEpRWOU
	Lfyi21Z1tAlO2BR6FedOkQLgL4mPHVZ7r+TNS0clqx20I5NsUDr4LjaZO3Yt6R2bHQvzRUD2AQ7
	dxqy72sLKIxDB+C0D/bfp4ZU0h4p7BdaOXh0DNQIQGFoCzJ3EC4mm98miYPZFPyXCMU+ps/wMkE
	F4S7D0iYvIg5h7cGKAWbpwgTtNEw8
X-Received: by 2002:a05:6a00:c085:b0:8f2:3db0:29f4 with SMTP id d2e1a72fcca58-8f274db1063mr29361285b3a.2.1798870369768;
        Fri, 01 Jan 2027 22:12:49 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net ([49.216.105.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm29886352b3a.22.2027.01.01.22.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:12:49 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH 1/9] ubi: don't refuse a small device because of one corrupted PEB
Date: Sat,  2 Jan 2027 14:11:56 +0800
Message-ID: <20270102061205.4041-2-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102061205.4041-1-zwwe1f@gmail.com>
References: <20270102061205.4041-1-zwwe1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_221250_922233_867A83A9 
X-CRM114-Status: GOOD (  17.23  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UBI refuses to attach a device which has too many corrupted PEBs. This
was meant to be 5% of all PEBs, but at least 8. Commit 0525dac9fd31
("UBI: do not put eraseblocks to the corrupted list unnecessarily") lost
the second part. Since then one corrupted PEB is enough for UBI to
refuse a device with 20 to 39 PEBs:

  ubi0 error: scan_all: 1 PEBs are corrupted and preserved
  ubi0 error: scan_all: too many corrupted PEBs, refusing

A power cut can leave such a PEB. Right after the start of an erase only
a few zeros have become ones. The LPT LEBs of UBIFS have few zeros in
their data, so the ECC may still be able to correct the data, but not
the VID header. UBI does not know what this PEB is, and preserves it. So
the PEB stays there, and the device never attaches again.

Refuse a device only if there are at least 8 corrupted PEBs, as it was
before that commit.

I use Claude Code. It found this in a test which cuts the power of a
simulated NAND, and wrote this patch.

Fixes: 0525dac9fd31 ("UBI: do not put eraseblocks to the corrupted list unnecessarily")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 drivers/mtd/ubi/attach.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/ubi/attach.c b/drivers/mtd/ubi/attach.c
index 0ce7ff7400..f2e1204222 100644
--- a/drivers/mtd/ubi/attach.c
+++ b/drivers/mtd/ubi/attach.c
@@ -1210,7 +1210,7 @@ static int late_analysis(struct ubi_device *ubi, struct ubi_attach_info *ai)
 	int max_corr, peb_count;
 
 	peb_count = ubi->peb_count - ai->bad_peb_count - ai->alien_peb_count;
-	max_corr = peb_count / 20 ?: 8;
+	max_corr = max(peb_count / 20, 8);
 
 	/*
 	 * Few corrupted PEBs is not a problem and may be just a result of
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
