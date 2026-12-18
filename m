Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6C5606A332
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 20:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nQmykf9o;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=nSXSm9Rb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mJGkY0lf4bbHf2VLDFahcz9uriycinQ2oNzRXvE5pDY=; b=nQmykf9ogkqG3YgVMD4KPGN+MJ
	4rg9Xt9Im+yQtQt+XyyJTtkZewZQy+f1aPfSjeZrc8xBhxUgtBn6KJ1Aiz1TKBg9jg6MK4GWP93pL
	jp//2tCUtSTYxSPwkpJyTD300WUwPekBN2H/hfuoEqi3ukspKNPn6mNBxyxdIDan0lJYbJJhTS7k9
	sIjZOR+7CAEwUFLxWGNr7C9aLdGBDL5FFDYprN4kwwANDBzQaDmfaSdocyIz1fwbKPmsh4sHVi+A5
	XRu5BptQe+aG4S3/wK3hsxLPKnOtD26QRvq8AQNfWQktKEKh0ccPZPUQx9qXCjca6n9O8mz0JFGTE
	JKVOzfeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeego-00000003day-41za;
	Fri, 18 Dec 2026 20:36:30 +0000
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeegm-00000003dad-0pMj
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 20:36:29 +0000
Received: by mail-pg1-x536.google.com with SMTP id 41be03b00d2f7-cd69954c755so1738421a12.3
        for <linux-mtd@lists.infradead.org>; Fri, 18 Dec 2026 12:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797626187; x=1798230987; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kFtIoAgXoW92tn1BpnZmmzr/jYeAtzDPM/H50O2zXYI=;
        b=nSXSm9Rb79pFteGTVIzrAsZPBMZK/AfRNKMDyuJpD69OMHAf67wkjV0lQXjUyec21t
         F77eV9hFxDrLA6dk910ZuEBOWTZHWYPqcLhm41cRekxivgawQ9hkImP/jd7ylAcHskkr
         Nvlr4Xzb06/j19Qd0LP6Eg6MmINkIc5yE9ao7PlXKXlXHKDXtyRgFiNgpfjTyMeK44re
         tzi04PKq+8UiJmxjXLK4mpsUxOHZFu4Anfdop0J5jx1J8JceZyOUC2qPqvK474UZCKWr
         CsyHJIdDTXJDgfpsBO91LEp2upL5DkBWxBLsALERAO8UPtg/J1skjNAu1Bj5Hj+leRFj
         MUdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626187; x=1798230987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kFtIoAgXoW92tn1BpnZmmzr/jYeAtzDPM/H50O2zXYI=;
        b=xd0HQg7vTsGrOAE5SK0rhUvyAKd+LzPR9yp1t/XJP6phcmN9FDWm6UZb4HiZkF6frR
         8Jx6UNFjURTsIRXMMb+RW8J/9TvMVv2FBgLz+f9gbaVyHWPBYqmDoKX6DkPRCfcAsCZD
         ucN1kiboFGwCYZHSflgCwrE6Z9KRaOigbcfmgst/+JODT/m6BIc9jOPHm7F+RB4m0cUh
         ptHECibL4mj2Q7HJWt+BSOps7M2Akhhf0AsZRlPK6ThmmtIP6jN0Br3u7uycfD2wSy9+
         ErHmWwrgKOcr8CTBvKq5NGtqfb9pwRwIEw50hwTDBHoxPoxITTCJmJuQZKCUGiJAnwmD
         ygiA==
X-Forwarded-Encrypted: i=1; AL+hErE/6FOAXiyizrT8v1Jba1zyZWB5yFDh0TRCTnmZifH3Muxix6nhResT1VP/N6feX5yQKOyU0yU082k=@lists.infradead.org
X-Gm-Message-State: AB4q+uH9ade3RZJq54A9Y2qnThmkDsjtzqy8fZOpUzOjZXH7DZRhOkBi
	29TMvRq551Pgck2IC6M6Klc+u8dXlMjf0jLeAVreHYJzT+qbidufVwRyh+ZbuBLfIfI=
X-Gm-Gg: AZFdTZeJGVKLUM0FOxxX4qppPldN/SKwaAx2AVJdART1M0FjQPt2wiSvU30xM7x9N2B
	Ta9phroA1qWamrVdTyr9Av20KC14zo+p4DeWMmVwtDpwk5rsLgA6YsnGqph9HNLJs9VCpyVX7YA
	/7j/2nIm+WIoySmTY+PUJm8fYbbTcggwkioUYAOz53tXdh8jExCZmY+al4BpI+3Vv8CAHUGk4y0
	M0FNaan6ybQvtghVin3t0jbahotpN1modqkvKOZz7uass3TNsBYla35iI8zvDunCrWZ5hAt+1AT
	AvTHkI/QMpLDDIxCbBNWwNjj5WWtv5csqBdys6GBb+WE6g+iMq2eiD3cw3i50/2IwBrmHUdifcm
	bJn0206s7SCG7ge7VzSwmjv3UGTlAmYUGnqtRqpa9eVOgHbK3Qo72oPNTSmFbxPScUEE9B7BdRy
	+txjAIGOsRmxWHa4AEH5h8nyu2zZs5fE38Ui3Wxo6TBZU34O7WJpgjd+RXEX184To4t+Y/37Xqb
	gCpN1y4HEPYtKGeToy2pUXKUsMqlSChK6kvmxYTZn4gz7XEFoUNyAmuylvXDV/cvDgWTsi8Xiy0
	+fyi6og55HPqpdPMs7j+e4NWadXHIgZXi8igKOIbfDer49TbQ2eBJ11eNL2y2IH1slUe9JMfFNM
	8xn3WlKsk73L0rJhrLZl3CNmyiGBtptRhBBs=
X-Received: by 2002:a17:90b:388d:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3b96ffa96c4mr5513896a91.47.1797626187137;
        Fri, 18 Dec 2026 12:36:27 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b229c3sm911383a91.7.2026.12.18.12.36.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:36:26 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mtd: spi-nor: release read lock and yield between read chunks
Date: Fri, 18 Dec 2026 20:36:25 +0000
Message-ID: <20261218203625.3992029-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <87fqvuc2we.fsf@bootlin.com>
References: <20261218095406.4156626-1-william@wkennington.com> <87fqvuc2we.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_123628_238873_C40FA1CB 
X-CRM114-Status: GOOD (  11.39  )
X-Spam-Score: 1.2 (+)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Miquel,

On Fri, 18 Dec 2026 11:13:37 +0100, Miquel Raynal wrote:
> Fine, the idea and the implementation is okay. It might invalidate my
> recent change in the Nuvoton driver since there would be no longer the
> need for individual controllers to call cond_resched() in those cases.

Thank you. We carry a similar downstream workaround in spi-npcm-fiu that
calls cond_resched() after every 16-byte UMA chunk in npcm_fiu_read().
That runs much too often and yields while still holding nor->lock,
ctlr->bus_lock_mutex, and ctlr->io_mutex.

In an isolated A/B test on an ARMv7 NPCM7xx board running Linux 5.15
(HZ=250, addressed UMA reads capped at 4 KiB, ~2.3 MiB/s or ~1.65 ms per
4 KiB chunk), comparing without vs with the 16-byte cond_resched():

- Uncontended raw reads (nice -15) stayed flat (2.22-2.34 vs
  2.28-2.37 MiB/s), and same-CPU wakeup latency against a 64 KiB reader
  dropped from p50 862-956 us to 72-73 us.
- Even for 512-byte reads (which already drop nor->lock per read) with
  two CPU spinners on the reader's core, a concurrent 64-byte read on
  another CPU rose from p50 58 us (p95 242 us) to 1.89 ms (p95 2.21 ms)
  because the reader could be scheduled out mid-transfer while holding
  the locks.
- For 64 KiB reads, our downstream test also paired this with an earlier
  need_resched()-gated spi_nor_read() unlock; the 16-byte cond_resched()
  cleared TIF_NEED_RESCHED inside the transfer and prevented the outer
  unlock, pushing concurrent 64-byte reads from p50 0.59 ms to 16.46 ms
  with no spinners (0.41 ms to 72.60 ms with two). Boot read_ticks on
  the rootfs mtdblock device also rose from 24.3-29.7 s to 40.6-48.8 s
  across two reboots each (~77k-79k sectors read).

Unconditionally unlocking around cond_resched() in spi_nor_read() avoids
holding those locks across a yield, and we sent the companion
spi-npcm-fiu RFC to speed up UMA reads and cap addressed reads to 4 KiB
via adjust_op_size():

  https://lore.kernel.org/r/20261218095403.4156599-1-william@wkennington.com

Specifically patch 2/2 adds the 4 KiB cap:

  https://lore.kernel.org/r/20261218095403.4156599-3-william@wkennington.com

Thanks,
William

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
