Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 187DA606A325
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 16:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vmuNoQhB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KpW3detV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ijy6sajRH4XCe2AfTwCDtwuwNkl5+c85zXA8S5emAFk=; b=vmuNoQhBZqaPAn3PxLDZlUnOT9
	pze/ne34h4sWySjInHdHL5Yja2AHihnZBu2AFUje0cRCbtg2evIVKSuMhNtiuUJ6N48LOuN/lnrZI
	nZa9lu/z6eVvYWslZpDWxih2CkH7MQBr6sze+txbN7yWryhhPS7NugsR+xscwpI9G16pDz8CWMANM
	LgpSetkOWat5DUZ493RUyXBU2Z0H0tR6+dILTLaGGZC2RUX3zrFe8LeGqSYGu72RahXUZLWKd2r2J
	yUfoJnY5tG+7m1m9dAvZg0pPz8ixmJXxevCrrjRZI//vfzoWNdQs5NF7terEgRNHB6FnOM4CIyOys
	eHM6Z3Ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPfS-00000003JDH-3SIR;
	Sat, 12 Dec 2026 16:09:50 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPfP-00000003JCr-201c
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 16:09:48 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1286237f8f.2
        for <linux-mtd@lists.infradead.org>; Sat, 12 Dec 2026 08:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091785; x=1797696585; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=grKvxRXhW30VSqJW+zhTjTB1bPMMHzFLtTu/mTUReFo=;
        b=KpW3detVv+/rhbIgBOWWFkWLH+cRHzogJl66Ls9p28pMfrXLPM9rSrp9qkUla/XOZN
         bLKUHoH9ZwoHpQZOBUpkSNKNCXcD5owQqRVn50Y+weKqCiI3iOI7RId5adiwdhRAbo6s
         ez0C483V+5cEGNhdq/24GhoJZXN9uAAtT8Oh5BT3regKsjDaSBp12tjpEb52ACAwqslR
         uiPuqmidRkBRHtNLH/UEgE/0HrnceQIp1/+GL5eJ/GsQ+sioJPVRpO7J8DwWx9Idwi8Q
         ZBOk8cIBgUbZXOmwjBoX7cQtAZFNdf64Pj1PNX4QW2Z3xDvQSfEpdUDFxN4UpoO+agkn
         eEBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091785; x=1797696585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=grKvxRXhW30VSqJW+zhTjTB1bPMMHzFLtTu/mTUReFo=;
        b=CDcoBF1zZn/Ku+9usRE1rxURfbqXQtt2lA50+QK2/AWrNB2GPTLBu0aHEeb2P/5S+u
         Y9uL1YRQN7Lo8nfXl0FBrJ01AH2aLumvJvsaFBnPfrc1Ld5o3lmcitgQzZZ+CLDqrLxj
         EfoFF9Za1JvWVg88vM1Smo4L1uYXUgnNAJlccWCX1iKso7FR654PPJhL3kNrbhi8L1OO
         MshpCncdt1jtyzTSSMdlpg2uiqoRF0tu76dttwq6c4lkRMM2YMnG5ZuuYkjFbG6aEdiC
         U5CNps8tqECrb2NE/WAYT8fz0iTwUYg3c4q6NxUMgfG8x7trLvS2oEZq98AQhTLNLBN2
         a+cQ==
X-Gm-Message-State: AB4q+uGZhApLJ5IpG2WIgGneNVxc+des/p8twPlCOyrrpjfISzmDPTrb
	pRrhAx0Xn0upVvJWJ1jBQSeUfl9c2n78gJysRnrA4TqHe0bzNEf4C0BX
X-Gm-Gg: AZFdTZfMFcCBUcG/2quRBXl+aLoZ/ddIe3zGopFfxJ04Zuwcr6WcrM75oLboUuqQxGw
	86vdEKmk0bjxOZZZseTfq5EZuO5gf1W0CZvJTxbWFKXuHt/gkZjYQUyAzbi/277x37LmbomqOlm
	U9BbyxnaAGWkESKgPnkmQMjWtgYCS1O/sdk+xpciuHpzKUWFF0V+r/96Bwf5bj1RXkdgVdrB1P4
	EY7oTCh4kKKz/FhPyZyJ2ljZL4HCHV2mLQdzFVFuU4/b6Nq7xdrHowLrXfgi6jLpzdKPpih9ulS
	RUO6HhX02zlEF1DZF5qQ+RRjzscUHykP1NH0UjgsneogHPXWE2iV+Xp5sBdABp6x/54/dYKml55
	gAIjizhn+Df4LMUNEnw44PhLKISfOW359D93vaOikOAP6N6ajQv3NacwY4HMtn6HMkgnjMCWL62
	fOKL/KkZNy1mj0+QTT49LCfxgC9BtD0sQjDm0NVFbO9PJsD35sE4BS6QcbIt+jJRIsHv0Hh+mCF
	PoM0lb54ynWuNvNdySCl67YSm9wE16jUlWoes0OPGlISSVl3hlnPXfulpF1v/CyloW9bQb+s2Ee
	aQr2HduK+qAHRsXA2YLWH5+GpJEq8Q95uVc9y7pKEJhabUhKk7tesA==
X-Received: by 2002:adf:e001:0:10b0:4aa:812f:4cc6 with SMTP id ffacd0b85a97d-4e4e5a5217bmr2668176f8f.22.1797091785304;
        Sat, 12 Dec 2026 08:09:45 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7ceasm13173310f8f.58.2026.12.12.08.09.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:09:43 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: richard@nod.at,
	miquel.raynal@bootlin.com,
	dwmw2@infradead.org
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2] jffs2: check the data CRC of a node in RAM, not through point()
Date: Sat, 12 Dec 2026 16:09:41 +0000
Message-ID: <20261212160942.141693-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-263333@kernel.org>
References: <20261211114851.3803152-1-orgads@gmail.com> <sashiko-outbox-263333@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_080947_602726_96EB7836 
X-CRM114-Status: UNSURE (   6.14  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Neither physmap-core nor Octeon's flash_setup sets map->cached, so an
> uncached AMD NOR no longer takes the mtd_point() path.

Octeon's flash_setup sets it in mips-next: b28fa14015b4 ("MIPS: Octeon:
flash: use the simple map accessors without a shared eMMC") sets
map->cached to map->virt. With both trees the board takes the point()
path again. The numbers were taken when cfi_amdstd_point() returned
map->virt; it now returns map->cached, the same address, so the reads
are the same. v3 says the board needs the mips-next patch.

> The list of pointable MTDs also omits mtdram, phram (when cached),
> slram, pmc551, and uclinux.

Right, I listed only the flash ones. Those are RAM-backed, where a
buffer costs a copy that point() saves. v3 lists them:
https://lore.kernel.org/all/20261212160922.141565-1-orgads@gmail.com/

Orgad

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
