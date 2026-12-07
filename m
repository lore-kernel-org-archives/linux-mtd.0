Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24EA606A31D
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 08:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yaHvZY/C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZTfJ7ugf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References:In-Reply-To:
	Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gOgWHf/u0/6BjHC5t/2RwgfBZHIqiNCIBSFxr1wQN3c=; b=yaHvZY/Cwff0qvDzIkaZkeNFVz
	RVYU0xJervyT1FVys1rtWcuKFhkR/KFLluASn+Bm1Vzr9cHLSsj9Q91BiiydveFIGNKruwUPJqpIw
	AwhY0poZmXSvDnn49NCTeYVtjxeBDFjgI/gtexttQB8MB3uNvP4f4umNJ1LZ6Iuj+QVW/dNv8pmDD
	T0GxUySNxebZ+0ySV4KnoeOUT4xvVsppzWTQ+6JQJAj6Embcb/u64G5/M8En2sp10b+RhlzjFsCmD
	sfkZ09BAvCxWWELnEVm5v/ZfinneaxXFknHVPexjEUu8AV5vV1N0xu7ZisQZoIc7aKhi5VqA26B7n
	Plx3Kc5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTqv-00000004t7x-28QN;
	Mon, 07 Dec 2026 08:13:41 +0000
Received: from mail-lf1-x12f.google.com ([2a00:1450:4864:20::12f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTqn-00000004t6z-0ULQ
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 08:13:37 +0000
Received: by mail-lf1-x12f.google.com with SMTP id 2adb3069b0e04-5c3a20a4fe5so341213e87.2
        for <linux-mtd@lists.infradead.org>; Mon, 07 Dec 2026 00:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796631211; x=1797236011; darn=lists.infradead.org;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Uz9hcAMeiFOEWLZQeQduHTtMTs0QDj8OOgLb7NrIpQ=;
        b=ZTfJ7ugfv+W+WeGTicRuxywz/T9q0NkHASgHY6uhORsYwEryfy+tzZxANwR8fdwxus
         u3GTLnHHtnC7pd51hge2d9ZieK3CsIvwkMPaAamF3aED0x4Cx+RtZ/5mEi5pN0FGYekV
         DuoZphODx9AbwUX8NUNwfJaLhegNZOMFP+ffH/rb6OGfJ4DbkMeYGOa0TRnDMbO+WFRm
         joAWATaxFvbKrJar8aHA7/u9lzoPn38do/iMNEowPVM8gwzSiAGUEWprbeUmI0pABtwe
         vP8n5qHxAYFdq16/Tz/G33CakOkaGYdBz0d6AGMvW+F9z1eqa25hiIUbDF61MS5V+CyC
         4+PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631211; x=1797236011;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Uz9hcAMeiFOEWLZQeQduHTtMTs0QDj8OOgLb7NrIpQ=;
        b=DV0NXSNqVHk7WrwSdAZuLsiPznX2hX9+InFkIqrbgikPC639l5Z1h14j8ehwgw4H4q
         CplZp5myQ0lkPYuMGPIRmohI/aTFZbnuuPpbF8Dy5MCeNMRXRDQ8fAIU1PlRgTZbgrzi
         52CXWM43G5z2rjy0MteOlzXA7cLIdq8EpnRpbKnO8i+GEo7ij3T0puP7OEpSJXpoGLjw
         eNtKhyvABW7jCDJgTciBW8gAbEiGRB1HaDfhwulICiduQ7k4HTq2sl+jBzp+KdgKe7rK
         +Fpwwju/dNe9e4pckkGuQ6xvwfEd3AJS9GwpgaWt4gsczxOi2diiq6A0/HGLU2pY8OMH
         Ch6w==
X-Forwarded-Encrypted: i=1; AL+hErGmo2Jq2KGypuaDo99GR/CjtO5FnKYi+LVGlMe01PTxIorQceU1MSDdnYg1tmdHJIvRnvkCIa9svKw=@lists.infradead.org
X-Gm-Message-State: AB4q+uG1ROPjWDGIGlZY8S7vda6W7SvXqrDXpH6Y8bKhIsp3r+BguLfC
	L2LsoMYilouYZECWzbpjxODLLhS2nLfPbF5v4AJ5v5BQwmrSsh1GGNAR
X-Gm-Gg: AZFdTZcCX0CHHFTRmi+UxERrfVuKIO7mHJgM3U81EJDCMpsm8EUbjc43Ku5zCyasFc8
	m5jf9XyemXA66ouELIVmrUA1t26wtZ6SXpCwWeIHTHro+qGd7tUCSuJcY6LeuP0lHgjhcrpO0UW
	3kzbB9QZ6Sf4myvS5Br+RQCIX1l/fyXPUOOiTXuj4FNSvtiysdfXsjSseaBU0Tb3qlOWlZEWPpG
	iDjFt8FEM5RN5AzkRhEnN5ImOIFOS5ei6D2dPUiXeQ4YI823mcMWk/dJaoF9Sn4ACKAOFQO6AD4
	U+tZg3RxAKgF3/nvibjRwnGcBn2sRMSLycLvVpiJMgtP0unlFMuETvzE5O6W1WxKiGuqH6RzT0u
	gEuYODOuxW1ESNOtxabRd8yvB3A/DJz6qBY9ZyBtoGSV4WFNIS5dI7OzcxWp4t/K7lfL640Rb0K
	Vnho0E2ImL2qPFxL0sxbH2M3lpvSiQtAPkDYdFqs8LN+wKR+x2psWqrU8CAiDsfZVfXzbCM/1w9
	W3bLaTBNjMEeclH2/BGp41gNxrclDOyAuhILgKnFelx3Zi/P/72p2YUorTbTBRLJS+xPmUnFK1m
	PM5fPwGSBADGOCjmr2dSpmdGJ2ME9NfPFNOmQvpUaZjA9bvCkKPkJC8=
X-Received: by 2002:a05:6512:3e09:b0:5b6:1a7c:59dc with SMTP id 2adb3069b0e04-5c3861d34e5mr2393010e87.54.1796631210330;
        Mon, 07 Dec 2026 00:13:30 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a77737sm2745825e87.46.2026.12.07.00.13.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:13:30 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 linux-mtd@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v9 2/4] dt-bindings: mtd: Add Cortina CS7542 NAND controller
In-Reply-To: <sashiko-outbox-252486@kernel.org>
References: <20261206-b4-cs7542-nand-v9-0-b79bd1478bec@gmail.com>
 <20261206-b4-cs7542-nand-v9-2-b79bd1478bec@gmail.com>
 <sashiko-outbox-252486@kernel.org>
Date: Mon, 07 Dec 2026 11:12:59 +0300
Message-ID: <179663117930.8.2852002563278913198@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_001333_172795_92961704 
X-CRM114-Status: UNSURE (   9.82  )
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="fixed"
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for reviewing the binding. I made the register bank and banked
data aperture mandatory in v10. The binding now describes the shared
flash block when configured for NAND. The Almond+ has one instance of
the block and one NAND device, and the block's registers, clock,
interrupt and shared reset are described together.

I agree that the same resources should have one owner if a board uses
multiple interfaces. The flash type is selected at the block level.
I do not have a verified board configuration that uses multiple
interfaces or enough information to define how they would share the
registers. If a parent node is preferable for the NAND configuration
too, I would appreciate guidance on the representation you expect.

The vendor implementation uses SSP DMA queue 5 for NAND transfers.
I have not verified the DMA controller binding and specifiers for
both directions, so I have left those properties for when that
interface can be described and validated.

v10 is at:
https://lore.kernel.org/all/20261207-b4-cs7542-nand-v10-0-cf1eeb051708@gmail.com/


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
