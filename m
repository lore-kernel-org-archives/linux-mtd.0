Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23E1606A31C
	for <linux-mtd@archiver.kernel.org>; Sun, 29 Nov 2026 12:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1pxcKc9d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UduZCrsq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KQnzHEhBMvzFrTcT1NeC7DKB6j1sODRPl2+5DvNYNtc=; b=1pxcKc9dQeyTgTEo+cOJHhDD0D
	TXS/fOngRG2+Ogcxl8plPusmmkv5Tf9k3TqX4CFay9Jg+KaTQAGa60YQny7+G6jQbM2h/ROSUEFiy
	XqYKCN8s+j1iXLPJMRM/Fdw/Hrd0mhjXHiumH1XVhetImHfJSR8wYsu3ocFHWh6sGSqOlgunfd38K
	zrltdNIi7DiKSws+b7JC64+Pz8HGXFI3Y7k1/SK9ni9/GZC1mRO42CWUAo+iSDfDq8ys8LydrI8Ad
	t14UqF5Btuo1lKqCDK0NDOWOaXQsOEcujHJ0EztnJSBMANPnPE+cFVbtDCKNIC3anYukXQo4r7mUM
	mQIs7+Pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeMK-000000021AC-2nuQ;
	Sun, 29 Nov 2026 12:50:24 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeMH-0000000219Q-3Ghp
	for linux-mtd@lists.infradead.org;
	Sun, 29 Nov 2026 12:50:22 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso4085886a12.3
        for <linux-mtd@lists.infradead.org>; Sun, 29 Nov 2026 04:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795956620; x=1796561420; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mu7TbOTvalcRlWzjLlVCnxi4bTObH9GMAYbM+uO1kYQ=;
        b=UduZCrsqHHvds3GhaUbKFKoLxE79rIc2N4uPfs2/WINMddHei2HBTdhkumlHTeX7W4
         tTLBHXKASHMSzgmVEUX+ZVkgiG7cBiWvUWkA2whuMSn0TgfNmBp7WD9it+vlJVFOf8MF
         fVO5NIpiKT9zWNW7Aaw9dY2Eq6tynqma2SsAYoTFa1PIzGwn2HkOEr8cFcwhFn8/PKsl
         TtJIT6sKolswrR19/HQO8pxuPfVU3uCPmAqxD5JZlF3M8Nc3sBrW32fr3PvTRcAgnVgQ
         P02gY5y8t+NMriDxEUxAaQ5Yk70jl8l446OuyxXHgle0NThus32DlbuLHfwgf9d/wMZd
         ZAkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956620; x=1796561420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mu7TbOTvalcRlWzjLlVCnxi4bTObH9GMAYbM+uO1kYQ=;
        b=Uz6lZ+6pHGFd+HyWbAnJ9+SP454s1H+Kb6Buh0P5gQJRXp1TI5sKcHj5/0f6WyX14W
         paUkXUawje6NeNubprbHEPjtPlKvl+fnAHSLrCMsX5bfQFAVzhFeRGMbbUgjbh/5+BBb
         bMLIZf2ue6g/ZtbNu1aQFlIg0Xrdz33Xs3DGcM8wSomkbyMkm2WRW5GLXSlHc29i+TlP
         Ewvn92uZfk8XmV8B2yzw7/BL5Epgukq91dYsqmflVD6yHT2ynO3V9f1CwgZtZRH3pqNN
         JsyYcsGLt4khZtwNDPLFh4zRc4DB1MITM2kedOcBZ1+n3e79U89Ed8Vo9Lfia3ma8Tuq
         211g==
X-Forwarded-Encrypted: i=1; AL+hErH3jWdzITwcpPbcPkinCn0amquasMW9qhs8dEpbkFkSjGOnWrLl6/Kbs3TMLk+cak7UMyMP0e3KCMM=@lists.infradead.org
X-Gm-Message-State: APuU4Z8NrQ7o0mXlyVy0kAyyjP/ZKE9AeC24qUsWLeCAfhlxyDeKPk9x
	U6/LfjLszBtVSKBzKn/UxxkiHplxs2H036+nHcTeET9lwt72yso0YJOpiXzVvFSe
X-Gm-Gg: AZFdTZfNjG2bE9FWhPgybDJaatpo1/E9SKnMdzNcZCAbKTrVIXRVR7DP8mlgCAPXcGH
	Gqr0mwJjdpy7HuMnVSoLX838UZdEsjY+JZTsoqfIaU15ynP2kEgbpQCBwJ5g214MNefuwXQS/7a
	aKe2buGNfAwjc4E+kCE4le9h3P1t27HR+HPUDDMOiY0DfYNuxfafx7Vs5XJJf1Vw+PKveMMLiOR
	UOhecvyRdzfEXPz7ZlLa1CesGkgWVLtFMRBTVR/a+NZAkeA+ufW3EZ/oueWm+ik5hpoCL0H3e2t
	OxVWI9LxWd38zwD/qqee0bGmLVorP8gAXF65qy69Aay135EwmVdhscdBhB4MQ6v7MZpRgBdckWK
	LFuFKr3H6ioryzluPD8fjp+kFCdLTVCH+hhM6791Hokk8X3WCRIOyoCBi5+Imqxw5kQcfO7zhUH
	lME9eYtRuXqpHXgn9yc9xIIWUE2OH7HeYsEI+zzlknwvCMs7lssdQqmRCgD6fpv7qbByH13lgdG
	cGtesXpBg0XuQX003Ue0B1FGzCVvyFspy2F8X2LjxjoN+OQGGFxwb9mWrBdRABrg8L8aJ2YH+5n
	moDUzBdGasan9ze0F3e7bJGpMYGimnrlu5K7YzrMLS5t
X-Received: by 2002:a17:90b:3810:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3b41c9cf6famr28284358a91.27.1795956620590;
        Sun, 29 Nov 2026 04:50:20 -0800 (PST)
Received: from localhost.localdomain ([61.255.248.240])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm50677365a91.10.2026.11.29.04.50.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:50:18 -0800 (PST)
From: Song jeonghak <thdwjdgkr123@gmail.com>
To: Richard Weinberger <richard@nod.at>,
	David Woodhouse <dwmw2@infradead.org>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Shuai Liu <847807867@qq.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	syzbot+250fde257a3eebba4426@syzkaller.appspotmail.com
Subject: Re: [PATCH] jffs2: keep alloc_sem held when a write retry cannot reserve space
Date: Sun, 29 Nov 2026 21:48:04 +0900
Message-ID: <20261129124804.93427-1-thdwjdgkr123@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261102173342.314251-1-thdwjdgkr123@gmail.com>
References: <20261102173342.314251-1-thdwjdgkr123@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_045021_820813_BA0703BC 
X-CRM114-Status: UNSURE (   9.40  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.6 (/)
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
X-Spam-Status: No, score=-2.3 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,
	HK_RANDOM_FROM,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Richard, David,

Gentle ping on this patch. It fixes the double unlock of c->alloc_sem
reported by syzbot when the write retry in jffs2_write_dnode() or
jffs2_write_dirent() cannot reserve space.

Shuai Liu has independently reproduced the bug and tested the fix on
v7.4-rc3 and replied with a Tested-by. The patch still applies to
next-20261126.

Zhihao, I have added you to Cc since you have been reviewing recent
jffs2 patches. Any comments would be welcome.

Is there anything else needed from my side?

Thanks,
Song jeonghak

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
