Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B51606A31D
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 03:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZkEmUENz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TX70SxiI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2Yu+9YK1p8UkShEQKpmHO0w4V9Q3uHnWsKvIowwS8wg=; b=ZkEmUENzBNv53rlnmWH42Dpu1N
	yUgjp/Wn8QVRokxhj0plf5P8/CRiSIa37dyeVrk2icVPZ2GnKy6y7qa50bZasOTX82FG8vXROWdNT
	hyti5SZjujIqG/JH5Qa3I4s8gQuEYCB/frleGDXyNUsOMv2U7LDrREBZeHcFn2bqOX4q1cnjP6hGH
	WVg4tyut4yU7jltyFMsb0EYDbhkwVPCi4Jqi620YOWkWkA4VOHRON4q1gQ9xsDKWACKC/g3roZj1r
	h+468kdBP6qrJdQO3kDcaWaZq2GXZvYKRatsf0fIjaencRXy3KoveUUJXsZuYWna5VvwtN7dwWk5S
	A565AQiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPKI-00000004XB2-1I5h;
	Mon, 07 Dec 2026 03:23:42 +0000
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPKB-00000004XAS-1th9
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 03:23:39 +0000
Received: by mail-pg1-x533.google.com with SMTP id 41be03b00d2f7-ccca948203aso1353589a12.3
        for <linux-mtd@lists.infradead.org>; Sun, 06 Dec 2026 19:23:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796613814; x=1797218614; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tcC+QNzXCqB10RoxXFIhth3p58rWpR1pqdJqAGLPUww=;
        b=TX70SxiIz/4jDmBketsYG7qUpTPkozhXBy4Ki3Hnht9GHVok+a1Y1NTBeuPhfiOa+f
         oFiZPxz55Wc4zV9D0FNDgBTgwDoottcjD8waLgUJ0hoDO/vE7E1T9rUZJzZ6IKVleDFR
         +fNJ0iZeglWdmOwQj+xpxDrkFAhu6N2FsvFeFkI7WfmZ5KkAxat7vDT3ImiB07r+vb6A
         D9xp3NXBffekrbF6TkxHIKg/mhPIMOm3XOSUeTYtCmwb0CQdw/3BtXPz1qUN4IYlKusM
         zDtjF/GnRHKB+i0IFs8io5QqBPgCw0oLCsjEPJYZPDKHallFSijgU25IFPsuwTfBfXxx
         /YNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613814; x=1797218614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tcC+QNzXCqB10RoxXFIhth3p58rWpR1pqdJqAGLPUww=;
        b=hPjULJvF4JXBfBwnXpd5eb+C4p+YSeuSaX7SMTcji1tZE35F8o23UQM74/2eX715pE
         Y1L7zQJ+jPBNXwiZw+sNOthkVUjF1De746OZLn/X0O/3o0/w1bPKvChGrvUnDeEM34ql
         IWPfXf8wi1QLcL5M/gAKRDkmXjFRyqV9YiIMmJsR3JNH3+ecRAwb796mqZtAu1Gi1c54
         9199zqBggXsXNXnqbLp5pJ3nYMIIQkaTveWR10lWOkWf0AI/fEXqGUfQcYNAI/c14Ap+
         HGjXqgZqjc2tRX6YM9bC+A8shhqNzT3wKDeRKJsvhp3rePXB7ELVmj2QWU1rXX/7GNIq
         mMcA==
X-Forwarded-Encrypted: i=1; AL+hErGDBkDMmFpp5rk+U0JnsAtPSgg/TrRqLXlaKsGJum+R/73bSkdZsK7Ssm0rzlIuzv0aFKlQYiM59Lc=@lists.infradead.org
X-Gm-Message-State: APuU4Z/kxXmceHSz/bl0wWF1QG6B0kHx8imfs8u/sLJosJZ2DHLocK9c
	F/Ugn2XIdeKJV9MxtKpm8j/py6q67TjL4fg761fHJDmOxjcCOBO/djbM
X-Gm-Gg: AZFdTZdxBb6AFWNVLfhpAdRjfQyTu7X991YKolOQ2BS025SltFKmfSpnHsSnnZU/iZ6
	ZfQyXjbViiAxQenPsUvp4hxihNTyozRIJXiXxfpRbuFp8WmZNdUGL9t5+lwUmK32pwEXfKAdjXM
	lw3D8cab+uvWYhcBehg3L904Cu9DTg+CKIpNjU/p7fXHGqc3Qg7qHZoX6Fh7kjSHz4AUf2kfOrV
	RTiR76S0w/66UZpIKgOivc6zZetFs5NvRLStLj7mewJgEz1dZOcPlzmKfsBZyt2xVtvW5LowqLx
	jkSMqnv0g/i0bTLbHdIq2EKuTLXiO80eV5HikOrM57t0w+y1z1NgbNYL12qPaR3W2zOiOzTLHjk
	htcGlwYd0Tn9wdYXFR78/amztml3KUxLOIZE7fIU+ZvNwTKAchoLjLgdbzcOPITNa940Jt6GBTM
	uPqQV1qxHvBwwsYpm/5Vk2qWVeIo2XmLNS+XzCfnyNXoOll4M+whlyJ/5zCgNo3zyfyJ4OF4q6n
	zLB3r9II/qWDuocMsRE2Ojzn1aCKsE467lFQweBCqcnFDgZhK43DHPxs2G/ExVXHv3qAEXRHGYO
	27aN8ARHq2PeCor1ZQAXbMKDPZBUE2gNxQ==
X-Received: by 2002:a05:6a20:748b:b0:3e1:fa57:1d4f with SMTP id adf61e73a8af0-4156261e0a1mr8951682637.59.1796613813589;
        Sun, 06 Dec 2026 19:23:33 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12336d2cbsm4479254a12.0.2026.12.06.19.23.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:23:33 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: sashiko-bot@kernel.org,
	miquel.raynal@bootlin.com
Cc: richard@nod.at,
	vigneshr@ti.com,
	tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	Ping Li <leeonion.muyu@gmail.com>
Subject: Re: [PATCH v5 1/4] mtd: core: add per-device bounce buffer allocation helper
Date: Mon,  7 Dec 2026 11:23:28 +0800
Message-Id: <20261207032328.1846420-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-253154@kernel.org>
References: <sashiko-outbox-253154@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_192338_251486_0E828B06 
X-CRM114-Status: GOOD (  10.21  )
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

Hi Sashiko, Miquel,

Thank you for the three reviews of this revision.

On the uncapped bounce buffer size, the history of this bound
is: v4 clamped the request to KMALLOC_MAX_SIZE, mirroring what
mtd_kmalloc_up_to() does.  Sashiko's v4 review pointed out that
this value is page-size dependent (4 MiB with 4 KiB pages, up
to 512 MiB with 64 KiB pages), which made the clamp both
unpredictable and ineffective where it mattered, and it
silently shrank large requests, contradicting the series'
no-degradation contract -- so I removed it in v5.  The new
review correctly points out that fully uncapped is not a good
place to land either: a userspace read() can now pin a
device-sized, unaccounted vmalloc buffer per syscall.

I do not have a good idea for where this bound should sit, if
anywhere, so I would like to hear your advice here, Miquel.

On the remaining findings: the missing size backoff and the
sub-page __GFP_NORETRY behaviour are the design agreed during
the RFC rounds -- an allocation failure is reported as -ENOMEM
rather than silently shrinking the buffer, and __GFP_NORETRY
keeps a trivial read() from invoking the OOM killer -- and I
intend to keep them.

The __GFP_ACCOUNT suggestion is a good one and will be folded
into the next revision: with it, the bounce buffer is charged
to the requesting cgroup.

Ping

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
