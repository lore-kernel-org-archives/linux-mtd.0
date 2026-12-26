Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8345606A322
	for <linux-mtd@archiver.kernel.org>; Sat, 26 Dec 2026 07:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iuiIhXqs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqO/H9Uv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MYEmY+MEIzerndt9qkik6qtxdNazHovKK44K/PPsno4=; b=iuiIhXqs3+UxDtPtQaUMEeKtJj
	lpuGv8L4ZEGF5px6zoiKxSU6cG5vFJxS2+oObuNWqYgDc/UKGYRA4guRgAwpvs5raxl3V5xne25eK
	vuYMPw0wnLGIhzc3D5NQkwZaMG96yhSU0AGgPifOcD88FAqnP2r7UH2tDYTCAaDh09F5eRKRHGDK4
	u0h1pfekErFFqg32xD5HKzUqhufA/VoFgtc5qSmnnq2qtIV9tSNRXUcDzHDLqYTmQqRSRE/hPOEui
	BJupMCZCSIAlmHwWF1iSQ52M6tCuSeK1IzpW1rLp7M74g0FS8uMu/GNMz2QkRV9i0lqrEUPZ+8gMP
	3fS34hkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhLzi-0000000H5q2-3owy;
	Sat, 26 Dec 2026 07:15:10 +0000
Received: from mail-oo1-xc2b.google.com ([2607:f8b0:4864:20::c2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhLzf-0000000H5pb-4BN7
	for linux-mtd@lists.infradead.org;
	Sat, 26 Dec 2026 07:15:09 +0000
Received: by mail-oo1-xc2b.google.com with SMTP id 006d021491bc7-71dfc4c7511so3450971eaf.0
        for <linux-mtd@lists.infradead.org>; Fri, 25 Dec 2026 23:15:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798269306; cv=none;
        d=google.com; s=arc-20260327;
        b=R3ZXLpS2sKEXgeEo9kJRc5YgWBoGnh2NDFBGdlIoGpFJ/lXbZUZVdPADzCixsy6wJs
         zfRyK/Fm+UpvFYjC4yb+cZamSq9gb41/PsF/65aivqLPSwHPfDf/3stPMW+L1eFK2gcR
         Z1Dw/25UiFAzqLitXjGWha7l5mOePJ2kSt3VeYn4Y7Xm+K7Gr+GZy9entf7mW5KVGl83
         ugZny/tYQzF3AFAK21cLlFonOvrwFIooZFWAwbLQWuZBfaIvOBItgP3aF6FP5eOAVVSG
         9mQVyi62/IHUd/ZPPpsC8axlNZTUfn04TASKkZjvTnkgOF2IqHfToUZBuleP+BvUnhlu
         ierQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=lZt7pueFaTExq5LajI/m90wIsrg7EbfsrnGvSB5fgew=;
        fh=GUbodnYTNWYOFo0PySMc6t9+iSbDzwf9k1h9OFT/NfE=;
        b=G+nAoLQM6U2MI15Qa6VmFNxXm+PI2U2nQQf2V4FJakp1S3CcoMQJWYlT1W8YoJk8Y0
         6Oir12Jd/dkggjly6HiJGMBOBTyGNiER2kAfkL3a1eCL1bwN4yJT+QRsWL3RRokdn3AE
         PhaH+YKB+P37kTFMqLMhGu5dNn9NpKCpUqFid9I4iAufAV7BsPszLT5EBbT7V3GJs+IB
         LhTUH/WmI1A6L6GLdouq0+uyf0v/qkpCvYvUTf/OQeQvQQADhxE+i2Vb08tkyJHLjulc
         6U5Dgl+H82Gnv4pKXyJQcJyYQat3KKNMRlocYm4+ofEnxDTWtpgd1fJrGS+01PuVjRLu
         rNCw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798269306; x=1798874106; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lZt7pueFaTExq5LajI/m90wIsrg7EbfsrnGvSB5fgew=;
        b=nqO/H9Uvp97GqzDa0zLPlN3sZRYSNOvsEJQu4Cq82W9/CMfFi3lHnMh6/+36xBXkjY
         sdltA5oA/ZmKVYXiU4xU+mc72CpAnWEwrFSDu4i9ROOqBcDJgB6mynYmCQblkHyPuEdl
         zZyveSblqdvg0rztm9ILnHrvBtVhZjVS1mH9DRnKAz2QXnb3Jm+qUX4bnJWnu0oOJ3Ad
         dhotxq2BjD2r7oSVG0CAXAYijnd+cBA1Ui+sZCSguBiUMYpOMzEs7Ouo4tWIhAO0IVpB
         LljjC3NubcDubZBc2yrHPMwJtunLcSPGhEDyRM8cLk+zfq2IpUvOECaBD8i/cA+EeHvb
         B2tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798269306; x=1798874106;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lZt7pueFaTExq5LajI/m90wIsrg7EbfsrnGvSB5fgew=;
        b=Hpa/zXvc7/DppADv06TVerJT9ylsYvx1QpmDyvgr23hEcajw66CE9zdNnnb0qYsqt9
         OdI9EAuMxp2m9bjt8ynNcYDHZQOD4Y6Dn71pPtmbQnJ201240iqtaIU+DpDpgsxXm68P
         iEJNEgczpxTX2cXZ5fX5LYo0bWp7dip8n9LTVWpu2ET7rRpb4AdfXZFj57sw9RfBv9zV
         lkEMlNxIM7NLpxfEHgaQT4Olw9FuivotFQEO9x4o6otG+29lk5yrZaybQXZC1oaO8eTt
         YtEgOlywAzRXW6iy8X05kks+VvYozJZFpVzThdLKcEjca3BponUqSL/VZv0Vzg5pB7e1
         3FLA==
X-Forwarded-Encrypted: i=1; AL+hErFV/iqTqcv8LLh7Pe+iSEO78sFldelUuRdbqSbFjeIPWVHu6XGdYkmnfZF+W9TrP2ZX7d8DJ+eEGik=@lists.infradead.org
X-Gm-Message-State: AB4q+uEtLQujYUdMokrd2e+bjPYBjye8/l31V5mL+7Epwg3pVqoDY+Gt
	nAs7L07tjdiahGqbVkXo30FL9PHuIa6f3qs3G3TI/ps4DTBoSnlio9nWbrBkdnur5uZsqAEvtUG
	+jr4HEHGJmSdHS1WAaAbCidH8WkYBrGP3izbkBXo=
X-Gm-Gg: AZFdTZcVQvIDH8PBkmzNYUgBvdyBH2dqljzVuVa/ZEk4PQyUxkI0IB9bcQR8SVPIyAJ
	v42JlNVkv4vplDL8U8TBC38tbz9eAHYuMkzTrOJD2kMgTEu6mq3zkortWYiRLPSjuTNxv2pCHwi
	eMG894Ok8pCTD4zzkgldqn82wCl1IWMvg0ieogvj0FZlV9ZlsWp7DcoKBSYwMOPE8VbTvb02RPL
	UeSilYguLVELIXVsSk5ttp5Zm5AhptQEip3fMmVvj9P5OQU7eA4Y68HO7x5kmlJ/vrSFOYU58uG
	kq544LYh/1eDY64/jHTkesMsbRzuISDBTVVgPQcYWqldQMDDrqi69UsUFUf5KNMCqBxj5assID7
	Pro2J67LzG/vlhFl/fuR+6PV3PuqlFlQlbmV/oo36PaVs3sUottQtpHyyuwM=
X-Received: by 2002:a05:6820:6ae5:b0:71a:d8d7:91aa with SMTP id
 006d021491bc7-73ac40fa2b6mr7784926eaf.17.1798269306475; Fri, 25 Dec 2026
 23:15:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Carlos Caiza <ccelc7@gmail.com>
Date: Sat, 26 Dec 2026 02:14:55 -0500
X-Gm-Features: Aa3M54pcCDB6EaJq3t-maCXFg128x8vm9ApLYXi9cBkiBShcMPHZSPOBYoiO9Pw
Message-ID: <CAKBaGX3-KW1T0xXXewziRBKPEKuZv3Vb2Jxs=CMfs-M-x9ZvDw@mail.gmail.com>
Subject: [REGRESSION] mtd: spi-nor: 5 s stall on every s2idle resume since v7.2
To: Miquel Raynal <miquel.raynal@bootlin.com>, Michael Walle <mwalle@kernel.org>
Cc: Pratyush Yadav <pratyush@kernel.org>, Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
	Mika Westerberg <westeri@kernel.org>, linux-mtd@lists.infradead.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_231508_079822_99A4D0E4 
X-CRM114-Status: GOOD (  11.26  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Since v7.2, my laptop freezes for 5 seconds on every resume from s2idle.

The cause is b7b63475903c ("mtd: spi-nor: Create a local SR cache"). It
reads the status register in spi_nor_init(), which also runs on resume.
By then the driver can't reach the Intel SPI controller: soon after boot,
the firmware moves BAR 0 back to its own address (0xfe010000), while the
driver keeps using the one the kernel assigned (0x4f800000). The driver
reads all ones, takes that for a cycle in progress, and waits for the 5 s
INTEL_SPI_TIMEOUT.

BAR 0 moves on v7.1 too, but v7.1 didn't read the flash on resume. The
move itself looks like a firmware bug, so that would be a separate report
for the firmware provider. Also, I could only test this laptop, so I
don't know how many other machines are affected.

#regzbot introduced: b7b63475903c

Tested on mainline kernels.

    Stalls:
      7.4
      7.2-rc7
      7.1 with spi-nor as of b7b63475903c

    Doesn't stall:
      7.1
      7.1 with spi-nor as of the commit just before b7b63475903c
      7.4 with the read moved to spi_nor_scan()

A plain revert isn't possible on v7.4, because later code uses the cache.

The read move could be a fix, if the cache doesn't need a refresh on
resume.

Hardware: HP 250 G8 (board 881D, BIOS F.71), Core i5-1135G7, SPI
controller 8086:a0a4, XM25QH128A flash. Running Arch Linux.

As a disclaimer, claude helped with the diagnosis and report.

I can send dmesg, .config, traces or the change I tested, and I'm happy
to test patches.

Best Regards,
Carlos

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
