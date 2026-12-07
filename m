Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B2A606A31D
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 08:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PnELDr7u;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjZp/Y8w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References:In-Reply-To:
	Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MC7rIDQUOvefH7puLmJ8WIgyYtGoYqyVAYCxFFugTWY=; b=PnELDr7uY7F+6UeVgd4szJBlpi
	1JsnYq5Pnv2bZ+3HKBZTP0FT+N4HbJvz2jyGODevt9A4wv20wAingN7jAL1pzyH27ga36nilIqRL4
	s5HSpWMYAweshGAfZKXWg2DRfeUqnx88t9UEHiz7kkDsk8A2vKegNqQuOPAGJd/55HbLx9PkygAgC
	z1mShwgwsAA/bHVfkwrIfZexs1vNW16O3QoLdC3hhl22tpVYo1OkUPY0bTMCu6zgMZPSa26AJUN6z
	kP5V6zERRr3VlHy8X4sJUVexDTmjp3KKxy9jMHF3a3/cxNBFyeJKcZOqWiNoFFEIrilvnEPnl6Hic
	KK9T2jLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTqu-00000004t7T-1Sco;
	Mon, 07 Dec 2026 08:13:40 +0000
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTql-00000004t6a-1H5W
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 08:13:32 +0000
Received: by mail-lj1-x22e.google.com with SMTP id 38308e7fff4ca-3b01deb6c53so8592491fa.0
        for <linux-mtd@lists.infradead.org>; Mon, 07 Dec 2026 00:13:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796631209; x=1797236009; darn=lists.infradead.org;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hhZq0S6egwD+LhCE61/jndmVBrrstC57hV4/ZWeusQI=;
        b=sjZp/Y8wRqWUsIYjARBjjpB8Eha/4lSotoGH0NhpVvtoBVhL1ZSWujbVEgabEVqTV7
         4roreSXlWmy7Plud43J84suis6Gau9PfOyEQIXzO91H6ackTBs9nvkItLY5Lkw3mTQx1
         WEptWiLwYLp+CFfbvJyB7HxlhnOKBT0NT6x8ka++QnZuOD0pXuWI3iW8bIMZ3DbPnhx+
         HvJx+UqrjaY6Cvc00piUSJeofj5LRV8+ATYmSeD6GDVX7xURBWy5CcAa3kFgJScp6kgE
         Z1xlBnM1ucZbPK5HCJaZgP6e1SA+C5AdEZv+qig9dgJsKfMIZOiqSjS10UnY8kjkj96m
         WS7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631209; x=1797236009;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hhZq0S6egwD+LhCE61/jndmVBrrstC57hV4/ZWeusQI=;
        b=fYWQY5Yx3T1LSBJuW7HHq7vl/OmnEMv6O2iREexn8F+7Ea2tYQlShxnN2GhytzzB0e
         Kz87M8e0gJ3xIEpGQ0fpGFDwvYX3z5j8uIwR5Cc17GvKrSLjiWOVlOdVRxXilNKEMyqU
         4gGzook81OT6Yv4tdzC+AnWKXZWxpg/TpzlokbGT09U/JY6cQadI1EQI29bEeBfPs17r
         iGAoeBnQXXFKeJoF1UiDYyBcchdZU/sNmux00zcU5FUZmi9UMq9tqCwlf4hn6P8pmRA5
         qkKbAgQNpoNPtsrRiHpjqeoemjkyed+MpSSMWEf0/fYvWtN3Jfeb15g6kNzc9Wfb8+IK
         FHzg==
X-Forwarded-Encrypted: i=1; AL+hErEAxpeU27KfMDb0x4h5kZG9LvjiZcg6HnAAJICXpMelIat5FcB5bcvNroa9KT0WBcMNO3rVbPIC0d8=@lists.infradead.org
X-Gm-Message-State: AB4q+uF1QMRC6CF5WR1XfTMQnsZ0mutIkNSWxC/H1ynC5K0NuBM0GbZx
	NwFdo3CWXhY1TVPIy+2j+z9bkPWWOZzjF8hUlJYtOGzUynypA/LNpGGQ
X-Gm-Gg: AZFdTZcGl5UxpOE+zsVhF3NaoMcQCC2zJUIiKLbLg7bkS5SFWl2Fa1LlwM82RszAzmv
	aR7oNqUKnzZyLmmJpbeoWLHMQHe10znEJKPBo91y0dJz7KankacB6jquPph4X4J83UXW1G1AVqB
	C0cr0URCBr34YNWkq/nFO39qzkWVi1O1xGhJ1BGTLQMbPs2J+npW+oz3XLuc5wFPufYv6smkP2v
	WOV+KhvoDDomsiPEirFS1lfW5NgOyTaAGV+9aPrMdujYFpWi5BcWjUO7j8ZCzKhR+M+6lV87mVB
	jGruW5XHurwcCHCaoFHxAdAjpM26Ct2biFIYsCbvk4P5nFw7fsG5NHXGsMRWWQrTbSOyNWJ/t/f
	P57mapmWEt5s5aRANs0gNlR/w1kzH5FojrlnX16FYSTmPu5q2g8ix14qY87o8qsjjFtxEC2Elhp
	dPTUSTW572EUdTv4Vjlx1+98FrU4fyjp3BOOIXnWXafIepqqTBDy9UJ4vQ5pGYMGUcAx0sot6ZZ
	IFOI/OsXLy/uaL1oqvm77nsQI3WJYAgwyeH1x4iXp2AE8tyYTxocfYPXZszTtvXa1peU0xD6hOD
	97C1rNUJj3y5z/AGrCs2Fuz6rbJLiT3EhHBEFpfLs9J8RvKSSF5gZAyV
X-Received: by 2002:a05:651c:3136:b0:3af:fb7a:36e7 with SMTP id 38308e7fff4ca-3affb7a4ab9mr31791301fa.22.1796631208608;
        Mon, 07 Dec 2026 00:13:28 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b00376fcb5sm35489051fa.12.2026.12.07.00.13.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:13:28 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Markus Elfring <Markus.Elfring@web.de>, Miquel Raynal <miquel.raynal@bootlin.com>,
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 linux-mtd@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v9 3/4] mtd: rawnand: Add Cortina CS7542 controller support
In-Reply-To: <sashiko-outbox-252494@kernel.org>
References: <20261206-b4-cs7542-nand-v9-0-b79bd1478bec@gmail.com>
 <20261206-b4-cs7542-nand-v9-3-b79bd1478bec@gmail.com>
 <sashiko-outbox-252494@kernel.org>
Date: Mon, 07 Dec 2026 11:12:59 +0300
Message-ID: <179663117925.7.3907349401379000360@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_001331_370106_69628BC5 
X-CRM114-Status: UNSURE (   5.50  )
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

Thanks. v10 drops the standalone data patterns. The NAND core
change in patch 1 retains the controller's monolithic raw
page operations with ECC_NONE. In the actual NAND parser, the
first parameter-page read and subsequent Change Read Column
operations pass, and split data transfers are rejected before I/O.

I verified raw reads, writes, erase and OOB with ECC_NONE and software
Hamming on Almond+. Each run restored the original bytes and OOB
of its scratch eraseblock. The device node reference is now
initialized where it is acquired, as Markus suggested.

v10 is at:
https://lore.kernel.org/all/20261207-b4-cs7542-nand-v10-0-cf1eeb051708@gmail.com/


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
