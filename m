Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E69606A31D
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 06:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FnTSmWG+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBkdZ58H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PsV30B/NCO7GcWOhhV8ByODu1XK8aBX1D/XQyxkaZaM=; b=FnTSmWG+e6Mi5R1FbBs/9unpZN
	MhbDP9pabspH95VoNt5aLLXCB2asvandHMYJew8PyqKfGiFOgmZMnQ+LDZnPFdFYfFPA0BDUkmaDj
	OK6HHcm2zTByU+n4xtBatfOjJStEDaSjNIOzg8ABgcQN7aWP6vweVnpHAblELlNwHB5UJ1vO3wYd2
	R8YCNW6VRlVy6loTC0Fr1Fm7zI7UwvwXy5Bh5e/d86xi5miBkdvzo0NP2/VOKycLd0oA8lqYXaSE5
	qYdI1dJfKiPzxy1NaEehgo4Uem4XGrCHJ6YRUIwIMWACPqpDxlLHqCYQCHRiBSeVnyO38imJDIldN
	qbbaymEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRCw-00000001I6x-3Vo4;
	Fri, 18 Dec 2026 06:12:46 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRCu-00000001I6c-2uO3
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 06:12:46 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so1544716a91.0
        for <linux-mtd@lists.infradead.org>; Thu, 17 Dec 2026 22:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797574363; x=1798179163; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IZOaTjOTKTbM5wNMWrgIdeSsrVZK9YKX4FRL7ynVP9I=;
        b=MBkdZ58HW24k1ProU5d9EikrgK+db0JntVhQl5QGFLP14ekOLxFfy5XVPBeCa2NHCB
         x7vt7HXU3f1kdNOM8z2ed+3qBP4NRDGzcW7IxvfjVgkIaZOFWjP/2+rjdHvRNJc/owJ4
         BZHtan6d9sOlnr90m8MC5L5RMPNBco3y4wD6wWeT+ZLXT+UOL7Enwj7KVZIa4abaS3ai
         UN5V/CbEVUw4+rMaUiTWFDfCuBAB+YFXPKcWdvDtFrLpjBgwKelPGyoRfI3+9RVXGU5w
         XVo9g9nNdsonmrnXG/NYAzDtrBF3C2FVg/fuL8XWIWqn8xTeaAbp5ia758gwr/03hK8W
         +Eiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574363; x=1798179163;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IZOaTjOTKTbM5wNMWrgIdeSsrVZK9YKX4FRL7ynVP9I=;
        b=ezmZpF8R98EWDtkSZMP50JwXXtWIcFCwmVJTC2oaclG9AcGq/FrLUmQnZjYZcQA5Vq
         XeEWLScpVtlLvWEtsbfdRxyJhLjHu0sjYrQrJd6fOQLYK3zD0Ty0M/Cd/N2Mi6Di+xIP
         3ljgwwCob3Aj1ssV+6KVmY/a+gnoWVj29EF9mkF7CDsmwc0xNg+/KyzmQD9dmB2r+NcI
         ukwO6ZNVxa8WByONhCS02cuSFl/I0+D5ZvPYcK4craioRzrmat6noTYG4qu6ufam848j
         dfrNvi/gF0p8/KVabLwViLQJv1IQ6oAKHw0erm04hidGOM+esQ/Z31codkOHL1QMCEAM
         kbMQ==
X-Forwarded-Encrypted: i=1; AL+hErFjQ2c25iFhODYdnq8swcRLNQwjaG5k/orQ7smCTuuoXyK2K4h7cZhPuut2JX6Cwta2OWqUkGxu+CA=@lists.infradead.org
X-Gm-Message-State: AB4q+uGOll9l5+FqMCX8m/eFVQboP/brnHTyC7V/U453UWmNZLOEGseE
	m1esiY2uPTnJxwjYyr3NtZmxjFcCwZXJtnmZBqkewVz0W2V1CGRufcML
X-Gm-Gg: AZFdTZfXwjmuey95Ik0nVOS92u63kJx8LyJ3i4mYlZDor8Ipu4xOCd9dnentLqoMqt5
	Ue3h4QX4WQ7WUuBNda8s2+W/ZsAvVBiptSqSkp1E9mYQKpsiVxriAa3/rakeJC/hribRd5m0fI+
	EkOSTSR5Y05UFLvaMFNiAZBGWGuGt+HiHFaxI4l/RzIWPVfKiya3a94R0P2Pdigs9IuXSzYxTeZ
	fY2+MvLsFlXW2T2LHhyWXUE7ISN+SO0kxGMPPq/MYjs/Rbm8erwuRMwaTii7Y1hqltEn6+Hmks7
	Gyjr9XVN9NND9Tevca4QOqwMJqBFjTKus8MxdOcGXo8SntAdz1nWBiWbG3vRf9e7POZnK/yB02q
	4eXcMXKyRt57GGhAHmbRawtm/dYn7bBsdkbmLr0MGPrudZDj9vW5Ze+SBlmt+FjpZtR95shMG5j
	ObH7/ntIx+s/Zi/STgVMAqXAY0pX46YHCp86gBjs65GkvVioNg+uOy6ya7LbDfL31h+nMvcgUfw
	JqnOh0nuA3mMbBkRuqr5kKFBRTY38kovOXo6eGd6n6gTfw+XtF3LYU1DhYl7zoMkmgQyT22mNUs
	79OkRGwfZe/o/WS4FfgH3mE5mxKSXNPdiLTHwaORhoTMv4CyqGHpp6pK/5etz8G3/LWg/tB6rJk
	MkaP8EPtohhVFOGTLRjRvxH7TNMmBQdR0
X-Received: by 2002:a17:90b:4c89:b0:3b5:728d:2d18 with SMTP id 98e67ed59e1d1-3b96f55add6mr3484043a91.2.1797574363384;
        Thu, 17 Dec 2026 22:12:43 -0800 (PST)
Received: from localhost.localdomain (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6a8esm88293435ad.61.2026.12.17.22.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:12:42 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Takahiro.Kuwano@infineon.com
Cc: pratyush@kernel.org,
	mwalle@kernel.org,
	miquel.raynal@bootlin.com,
	tudor.ambarus@linaro.org,
	linux-kernel@vger.kernel.org,
	richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org
Subject: RE: [PATCH v2 2/3] mtd: spi-nor: sfdp: parse the SCCR multi-chip map after the SCCR map
Date: Fri, 18 Dec 2026 14:12:06 +0800
Message-ID: <20261218061206.4187429-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <MA9PR03MB6724380FC65E6C221F7C5F452C935C2@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261217-b4-spinor-dice-v2-v2-0-c3c9f1ade589@gmail.com> <20261217-b4-spinor-dice-v2-v2-2-c3c9f1ade589@gmail.com> <MA9PR03MB6724380FC65E6C221F7C5F452C935C2@MA9PR03MB672438.eurprd03.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_221244_757835_14B69184 
X-CRM114-Status: GOOD (  13.53  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 02:50:42AM +0000, Takahiro Kuwano wrote:
> I think the change like below can address the case SCCR map comes later
> than SCCM MC map, doesn't it?

Yes. I ran it on the KUnit setup I used for this series (S25 and S28
1 Gb tables with the multi-chip map listed before the SCCR map): both
dice keep their offsets, on x86_64 and ARM32. I'll use it in v3 with
your Suggested-by.

The same run also covered a multi-chip map without a usable SCCR map
(none, or one shorter than 22 DWORDs). With your change alone,
vreg_offset[0] is never written and the driver sent Read Any Register
to 0x6b6b6b6f (the slab poison plus the CFR3 offset). So v3 adds one
step after the parameter loop: if no SCCR map was parsed, drop the die
information (n_dice 0, vreg_offset NULL).

> Even if SCCR map is missing, should we collect SCCR MC info anyway so that
> vendor/chip fixup can just fill the vreg_offset[0]?

No, I don't think so. The per-die loops in spansion.c
(sr_ready_and_clear, quad_enable_volatile, octal_dtr_en/dis,
get_page_size) all start at vreg_offset[0], and the guard
(!n_dice || !vreg_offset) can't tell an unfilled [0]. With [0] set to
0 in the test, get_page_size read 0x000004 on all three tables
(S25 and S28 1 Gb, S25 2 Gb). Table 9 of the S25HS02GT datasheet lists
0x000004 as CFR3N, the non-volatile copy; CFR3V is at 0x800004. The
quad enable and octal DTR paths would then write to the non-volatile
addresses; I didn't run those. The only fixup that sets [0] today,
s25fs256t_post_sfdp_fixup(), allocates its own one-entry array, so a
future part can do the same. None of the 60 public SFDP dumps I have
has a multi-chip map without an SCCR map.

I'm dropping 1/3: as you said, you don't have 2 Gb parts whose SFDP
describes a single die. For 3/3 I'll move the check after SFDP
parsing, into spi_nor_late_init_params(), and turn off die erase when
the dice don't split the flash evenly. So v3 will have two patches.

Eric

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
