Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3CB606A322
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 08:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v32YrJHM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=X+87gHuc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m/07eHc7ruMV/7n/9H9zeqc7jLll4vT837ipDQYIAUU=; b=v32YrJHM2f+kJrpJk44H1e+W6t
	RZga55sgM5ewV8LPxVzaSYnMhdVjGl6TJidMgLHbbzDzyb5fmuPuWRCsJeHdzFMw98WRYhpz6F5f+
	AnyO57T5d3y5MQEYQHt0fO1VoblCuNxrBiG1ogBN/eDhJT5BbZ8Cm5z781aYU6tyIhE8bJJk+BXn6
	NTp3/YqkHpPldctNa7WAptVhcLWfTiBO2qrIkYFoY3igvV7kOMIevenR+keRKSyupLCt9SdoYaK/I
	GcT+qpgPoKFPjC3Ke9ecuy6tWuxaGSYxBr4iMdg/kJr4FLKhM9QIr5SarF+Nd/KJwI5/3ZH0jgofB
	J0EO5qCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa7vi-00000003Q8f-3pD0;
	Sun, 06 Dec 2026 08:49:10 +0000
Received: from out162-62-58-216.mail.qq.com ([162.62.58.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa7vf-00000003Q8K-0ipu
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 08:49:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796546942; bh=JF465L5oPCI7bTS5m5Ro/xJTI6Zr3p90UTjTFY05q7o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=X+87gHuc5RO9zMgSDYnvWW/yjZt1CgfDgOUiQcni6TdMzg2jnoY+EdDrpEyElRMLe
	 qxdx7+foQ86QFBzWqnCZfe2l5Ts3HRTV9M86X4vxUHQ49s9FO9tkOvNII4AE8X8x58
	 xbZqj2fi+YQxzojtsa9hj2dq8x0zuQatqterpyPg=
Received: from [192.168.4.118] ([180.173.165.54])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id C4039EEA; Sun, 06 Dec 2026 16:49:00 +0800
X-QQ-mid: xmsmtpt1796546940thwcybrhv
Message-ID: <tencent_D1C7D789B41EC050D5E659830BB4D4EEE907@qq.com>
X-QQ-XMAILINFO: M2dBUVw0X9hnucn/nl3eVVsERV+Xt/3peggk45srvR7/dAWLPRHwXaegNu6g7C
	 kvVev8qlV0l0OMjIVwefBlHJHAi1tzDpjy4CWzzYxbwY2WvbIhTnRmX6NL+pJCGteICgZGSdkJbT
	 y7U26iz+aSo/zfDuyikkFbtxkjQTParu8k2/Sd1+N1pkLcNMMHt4ob0RCgJaIRu+nEAB4OG6QrcK
	 6zZ0UzKtvZZay+vs00uEEabyoIhH40hhvdTi8UUD6qR66ZfRRezP1OHkPs9sOmNJw8sJX0O/L/9g
	 2hIlovDxG3gBkBCNT8h++09PiJCwjvHAd7zKMe/NiViNIIq3632VtGPhVG2r2SQsYF/j0m5UFlAS
	 t3Ei3RHBRiG0NmT21jzVnX4p5Qz8qQW9cpm0nlLPmehKI5W9KT804Y3tVhHd4Q9KVuBjZBhBnvKc
	 U7CJiOm/iOeyrhJScyrAALgu8z8KicguUznA3bFtR1wcXhoMx4F9Apo+8dwxTmPedTnnF3HFxIRU
	 xLfHywd2AUeUogPbX8G769WFPp9BCOkyFXGNzX29ElcjfBWK8cRtgFVjNAvqVR9IQ63T8QSJVnq+
	 +0aFesq7YkKAsCr9cs0s89Md9mj9KLz2Nxp4IBDLv+hK5QG89hg8CmjHCZZM81IRRTCjC3CO3y4s
	 UW+W7a6VDBM6vW/udtulUXOIyO6AKb2dRd27mC8ELAsiWLK0+NNG0RtAcnrM8O1beU1VMchy4j5t
	 H8PkeB8otzksL/H1SE1Ll6DfK+N31nDS2I6BU2eIlSYXU/yilRy1/h8S6WP3uzlkhhokPw27/DXa
	 fWhCD22pZE1eCV8Py1PT6pzGYKiKqSrx+JnXXXa5t8wQj+Le/lLMLwDbZyihWYXm/d4F5NgJu8gO
	 2APmUn86eNYzWsfCHnMA9GqTelB6+lhbs5Apol5uii4y4jdFWG8ugh4j6dBpvYhFyWk+bOo8WTqS
	 TNiTQEgzseI2tABkCvwmuQK5VHms7IbTeBmbD21KUT/LxdzikHHY9zu1Nv5w4VbGaFv6vjWmZDPE
	 0IcuO92ZG2N8wK52PMXsFGM9Rn4gmVAOyfztdyKurX65zj6UBsjhwkyLxlS1U=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-OQ-MSGID: <587742ec-c10d-464b-8670-56e0aef2294d@qq.com>
Date: Sun, 6 Dec 2026 16:48:59 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mtd: spinand: foresee: Add support for FS35ND01G-S1Y2
To: Daniel Palmer <daniel@0x0f.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, linux-mtd@lists.infradead.org,
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>,
 linux-kernel@vger.kernel.org
References: <tencent_1C2EB0529BA7F35EC3D29801F15479667909@qq.com>
 <CAFr9PX=FkxtxrdO8NojnZ7Qa2QWY2rO0r0msQ3G-4yhgzXb1-A@mail.gmail.com>
Content-Language: en-US
From: Pengji Li <wjjsn@qq.com>
In-Reply-To: <CAFr9PX=FkxtxrdO8NojnZ7Qa2QWY2rO0r0msQ3G-4yhgzXb1-A@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_004907_822381_C9402A6C 
X-CRM114-Status: UNSURE (   8.98  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.2 (/)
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
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_MUA_MOZILLA,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/6/2026 10:23 AM, Daniel Palmer wrote:
 > Hi Pengji,
 >
 > I think since this is based on my earlier patch maybe it should have a
 > co-authored tag.
 > But I don't mind either way. I'm just glad to have one less patch in
 > my personal trees that I have to rebase. :)
 > Hi Daniel,

Sure! Thanks for your earlier work on this.

Would you be happy with the following tags in v2?

Co-developed-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Regards,
Pengji Li


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
