Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5199A606A31F
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 08:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zXOBaiSF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=PbYIAvhf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c7thyzaFFuJ1wFiEKqU8a5EaTIOYbmxYCKjoGcngMbs=; b=zXOBaiSFihNNNtALjYhB3+HuxB
	W1AGgmBOgLEHHuv51v98Q7fNVANLVX2Nz3R8deiEj7PKtcfv+MKIkY0txaYVgwxG25YWuvtEpBfMl
	mh/J0PjylVeRiGMagj4FyDV+P8PmOGpNHEkmMhufDkXb1IJANwKSAuAu0t7/PXR+/T2MZ8yFmHsva
	nxauVE3LOnsNOT8Wdw4Qkqa3DmIEvhP0M0KB01Mu6inCBwiD2UNj0IMmBGMsH1vnryX9pgov03qfJ
	OzRzEP9hvWJoV5kjKk+AScHIIocN4VqyZkEr1TMGaS2b6cVIXq6kDBZcHLtzDmduAvWIF6FZ5xn7F
	DVo+h1qQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa805-00000003QM4-3AZc;
	Sun, 06 Dec 2026 08:53:41 +0000
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa802-00000003QLl-0AUp
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 08:53:39 +0000
Received: by mail-dl1-x122b.google.com with SMTP id a92af1059eb24-1b59dfe466bso3067973c88.1
        for <linux-mtd@lists.infradead.org>; Sun, 06 Dec 2026 00:53:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796547217; cv=none;
        d=google.com; s=arc-20260327;
        b=lCcaO5Lmt2T3flriAzZ2TdeM9uRa5QVMjcwEFqeQF8fyuEVbKCS8rmawntRCRmzSAB
         0l04CItFc1QA6TYAZ4BFACu4WTwZuHLQXMCMBJFeSejAXUykz3R1aubtil5BavAWqrvi
         TpbxHcUZaB3twjxOCnNCBbQpe0PTJV89AfOHPIgkdoWxEs8y3wY+wZxHOjo8lIJ0Fjr0
         eeEdO6h36nemKWCY0buMuCu/UvoJNtSZn4owRZ0Gqx7W6YZf5vWNhzGOeEk67oxZ57zH
         vAzYm53o8y8owVflAIMWRqAo/SaNsaCLRsZZvSrMu1zHhF28MfGfoVT20nraEfGDJrWL
         9zRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5ezKUr1wWQASKg+GQamhZ8UYYG3/xsMyCAHJrSrAYsI=;
        fh=fSCaQwzN2Nvfw6b0D2muvos0O8hnLg/N1kWL5/yAts0=;
        b=gnw3l+6l2crmKEi+oiENs5C+LvcxvGopxIuxnA+z9LlRlVJTxuJeplkxnGaFdGsizx
         eMpehD0MmQFTQEWQgu80Q4lvbJDnh4w8kwsQdc3XYnCzHTvt9kwg2Px0a+eGnBXBBO1P
         /UV1ERrlwZ4TqAMdSqvJyaYXCy7fbBLir//mb2dsuK16hIBhHIdws/wg06u8iUdCrzaT
         RR4xS9CST5gEwCjuqz5vPz5WrG2x9mf/DxtRxZedTmg6GYhiHuWgMYQD/NmisFWic0oh
         j9G7l9y3HYHf5GfiSFZud3w9Zlbf8HBruHwnVs1aFsI6eFO45b2VkWUTFGt9vasGfACg
         zUkQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796547217; x=1797152017; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ezKUr1wWQASKg+GQamhZ8UYYG3/xsMyCAHJrSrAYsI=;
        b=PbYIAvhfLDNkXvMgBK/Wqe5nrDe55qc8kks746OTpGEL+9+N3MF4lUXNVES6bX9kGW
         ZoVrlODBJJXWdaLDb8RtzjPUzeqVVstXR4gs+UknZ3RrYEWpGCc+f1sTodb04cMRyXuv
         TGmbs1HO92o6o0jdwFo43bwrrgSVWvJSxFChU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796547217; x=1797152017;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5ezKUr1wWQASKg+GQamhZ8UYYG3/xsMyCAHJrSrAYsI=;
        b=ewaC0dNBJ7mbyRYL83kRwOlKikHkBmtygWri96hW2AYWZFEwwohkEIKzWyfnzeuMJn
         eFhC1zLdGL/QtJMOV+HZx1rB3KO/x7mydiDCaKYagdK0xFj9RBDCYjWdo8uwaFaUscLz
         OEtZ3G719Rkn1EpJdeWydOtyWf1RRMgSDmITRudVeirChuH5qqc8a8OZ4Db1grSsUvBe
         EQERQTJ28QJntd6IBo7rhwrKC9LIUQXS9XJesCeSWLbKnu8F5FDm1DNi22Ll+tVVfKXP
         OMG8hYIKKsh2JuAw7HDJoyUwpW1BS4arEOvxF5dRoAoq5m3UWAHYGV56tro0qf2zD/hX
         17rw==
X-Forwarded-Encrypted: i=1; AL+hErHm9OFax47QQMVEy0+cFApK5TY7EXGCyzUj3guEvMMOrt/JRmiIyuXdGh2THCyg2Vvvv30T3mkXFog=@lists.infradead.org
X-Gm-Message-State: APuU4Z+w8ioVAfCoV61UGAvNh2avmNnULilD6kRfgKMzKtv5EXBzZTJe
	wp6UegMt5Xtt0NGs1iaxTqNLHvAgjCDhoyzHLu+oCjyTpaL/ghE/VzuFO54WQ6bf8G3uwzEj+cO
	JrE+8VLHDTnfmtt+Did0YkvmJDkk05plyKjwOeixPAA==
X-Gm-Gg: AZFdTZc52zTOHEu/BSC7Ts0Wlt3IkLyZSMCibxFzOIEw3CtxoA8CUu9pcnCjs2nBdQL
	5Z0UqwJdGBjnIjaSuW7SDjiz9j69fbMPXtg47YFk0tb9pNEWUbUy6JBAo1n5PM9j6NDfw46kmzN
	WYsxsPv4g+1m/WIaQdQyjsBT7M63zmgb9siZ0yZjdwYxxOURfDKZtC/yfzAIXdzgELY8ejg8lHc
	QhWJBG4h3LirJ6PqsJJGO14y70Qzjf0ZVmzQrg8/fKnRaE8l22a7ScPwj+ksFkWb9o1QmhNDEvf
	vcOGOlJwCQpTDr2J83jq3mbXE8WkrvNg2rk6WbwSxfq3gH6llyxGLC5M/v/EewByOZIHWLxlW6d
	Ndv/x6tLCe8fegizZo6iZqoMo7b81ldBVgSZuWg==
X-Received: by 2002:a05:701a:845a:20b0:189:d6bf:7eaa with SMTP id
 a92af1059eb24-1b5d70e16c8mr6805694c88.16.1796547216891; Sun, 06 Dec 2026
 00:53:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <tencent_1C2EB0529BA7F35EC3D29801F15479667909@qq.com>
 <CAFr9PX=FkxtxrdO8NojnZ7Qa2QWY2rO0r0msQ3G-4yhgzXb1-A@mail.gmail.com> <tencent_D1C7D789B41EC050D5E659830BB4D4EEE907@qq.com>
In-Reply-To: <tencent_D1C7D789B41EC050D5E659830BB4D4EEE907@qq.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Sun, 6 Dec 2026 17:53:25 +0900
X-Gm-Features: Aa3M54qohr5m3fc2MN50obgjwTSZBEBE6mR7zy0fR_azETH3knQHWIo74VqHzgM
Message-ID: <CAFr9PX==YbzXJ3=XVx8sLacmnudd0PJ4Yx_6+mpbtrSCTJqMew@mail.gmail.com>
Subject: Re: [PATCH] mtd: spinand: foresee: Add support for FS35ND01G-S1Y2
To: Pengji Li <wjjsn@qq.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, linux-mtd@lists.infradead.org, 
	Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_005338_324384_A626C1C8 
X-CRM114-Status: UNSURE (   6.56  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pengji,

On Sun, 6 Dec 2026 at 17:49, Pengji Li <wjjsn@qq.com> wrote:
> Would you be happy with the following tags in v2?
>
> Co-developed-by: Daniel Palmer <daniel@0x0f.com>
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Yep, fine with me.

Thanks,

Daniel

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
