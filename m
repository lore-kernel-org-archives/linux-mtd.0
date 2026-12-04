Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2969F606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4EUPbiEX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=LKG001nv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DVdI8mz0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5aBXLC5VKJcg87N8Kz8T7MSM6kChOAGif/pkpU6IHD4=; b=4EUPbiEXytrxyQmA1koOyG9b3P
	OXORbwFLDcX/GWvWy/XRKKwyGwxDbQXYIrOYA226Nd5deOgISIEgv0tdjwP6Ad+VFH6xV/RE7Yq4g
	3dnLfWnIka38sE+EPf9WoVFETvIovtSpSEgSDWBUADyIdVDkl9xDgsYVEjOsR7GLi8KgWNv2DhcUu
	tMO8bdNt0p/5rHpCVoRLajgYEXudM6AvOpuXaL1qnLoWB/hVOWgfLNmR1CVGVaSI7LhyBJ/Ztn62/
	PoBIBUnBTtxoir3Ec6ZZSW5gvq8GPostEEmcK3mt6r/vaE+zuxLcEY8GyAeCj/CmVKShIi/B3UzxB
	NqAUvGCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZawJ-00000001YW4-3PcO;
	Fri, 04 Dec 2026 21:35:35 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZavT-00000001Xvy-3zxt
	for linux-mtd@bombadil.infradead.org;
	Fri, 04 Dec 2026 21:34:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=XLUclEZFGui0PjM+VQTg1jbHGhVaw1p7dkO3581aK0E=; b=LKG001nvS+3gZLYE3ff4uEtauo
	9t0rObNyGbenvP3RFhk8oV2+2s0klX1YKNjW5yQ3mRwKDCrVMt3zpb99K5/aeFiqkVXuaMq2U39mS
	aWAxmrPemM5PqPSRl53/olnhBud1GKrnSz/y3lFI6JP2S4eo+4xm0sI+cy+fxyQLDxt2y4nzj6FPF
	ZlaukZomoVjWkQUc7gScd9ClqhDA/FU32ao7v3zJ9E+VsQQU9V94CUTiczKAa7OwSTmMBiQrfX+Y0
	SfjzKN643mK//HhPiqNlJ3bzalpcB8KOl6zHUmz2Njhx9hBHXrfOIHl7jvGxUAJWlm5Bz0kBQ0Ig1
	Gke2SLWA==;
Received: from mail-pl1-x663.google.com ([2607:f8b0:4864:20::663])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZavK-0000000EoFM-04Z2
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:34:37 +0000
Received: by mail-pl1-x663.google.com with SMTP id d9443c01a7336-2f045b921caso10121595ad.3
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 13:34:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796420068; x=1797024868;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XLUclEZFGui0PjM+VQTg1jbHGhVaw1p7dkO3581aK0E=;
        b=B9uIXKbcEpr3Qh4mv5WfmkptlAcO4ozd/QTrp3mE7GPDohCvF+mlLO+lnx/5qKk/6v
         2SutM9Ah7ucqh9pt4sbT38aIGtox4mcMk8Dw7/xQwemqEy0LRhEQou6QeOxwuV5MGa/C
         /YEUkXQ9ctJdbZe/0dmhEDEr1Jt+6Vk+8YZsfVQeE/xEXKfKqRnFdBqvpuXumNXoU0fR
         HgUuZCyA9yuaK+U6gmfUk+0YSo9khNAPLSw6YdH8g8DSS7mipUAvkLbIEGhBLZ6cPzmV
         5KwweNOyzgF2iyrMWRlHe8+891ABfIu7Bhp6ibOe4v5RYnJ6/97wpv5JGuMbx1F4vqdF
         +R1g==
X-Gm-Message-State: AB4q+uFySaqVDI/UFuFQrMetGJyomHo/UvM1zc5I5P8V3M1sfqi/4T+J
	wVHMjrj4JYKSyObVYycfGscQN1IgTpFkSOnUUSTh3a9jGDLSP2FXD1Qpyqyh31NxyOr0nNZeQdU
	uaiF8Mdi6RtjMUfIWlVpHUaXK10zVkwPYN0g95ClXFL7XKJprIfWw0dIh4GEZfit4wx6WUcCrXq
	m3M9byRWMG0cBtZxn93uFFFUUDkANswbXw72HQja4YsNjaSDIyoKAyRSxyxn83M6GCVx6K99ofL
	I4WNlCy5kEch10/MTjT3BRkTg==
X-Gm-Gg: AZFdTZeUcT46ia4NhT54POYV/79U72wq/xd8g9JSyu11dadKSzDoQHIZdupg/c4qETG
	DqicnRVefs+TaDPBxKU/o3tf4W4yupcxrJIJ2SB5AA+g8NYLUuNuVgRLZVAtMk/Cq4vDAx/SC8m
	gdGEAX6oIY2ZZfdotps+PuN6006y2yJ9FqM5Tk4iqLb734mCgwRXGdZ7NjcVMdtvrrE0oPSAxom
	Cyvp5MFYcpGm0Z7fpHz3rOyWKGzd0wLt9GA9qyoyvdC1YsORBdSmHB4BlYMyiPoHBUDVCiLzb4c
	VHZihkXxJwOxhVPesfvsswOfcp25JJPV3Vi2DT0HarprftfGqjc7efCBvo+k9X3XlDnpnathlBY
	gd+wJOquxb0bRPxvMrJyqyJvrn5NyYa/bkQujZmOctvN34Hl8vDnjR5AuDj2t+7GBdmiBuKZt49
	rYJhHC1lJR0AUV9Qt3b47YNNvCT9K2ds6R19otLPR/
X-Received: by 2002:a17:90b:2590:b0:3a4:6f38:f2a2 with SMTP id 98e67ed59e1d1-3b5e067ec05mr2782847a91.25.1796420068243;
        Fri, 04 Dec 2026 13:34:28 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b616610855sm144474a91.1.2026.12.04.13.34.27
        for <linux-mtd@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 13:34:28 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5a5c05993so1302174a91.3
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 13:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796420066; x=1797024866; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XLUclEZFGui0PjM+VQTg1jbHGhVaw1p7dkO3581aK0E=;
        b=DVdI8mz0aHSh8/vujR3jqPQ8FWnqvgFmuaVT1FfthmI0ZADZUKmSM9RTw5V7AU0IdQ
         fcnjKelR2g1Ih9nQoKUSasODz2dLM07+EVSirJRKJutoq5s03NVx9HYkmai922WXkF7X
         +eTVMyGhOKhkd59gEnB+f5ZZ1Z2HKLM7kbmn8=
X-Received: by 2002:a17:90b:56cd:b0:3b5:3606:f7a with SMTP id 98e67ed59e1d1-3b5e054cc77mr2844932a91.1.1796420066393;
        Fri, 04 Dec 2026 13:34:26 -0800 (PST)
X-Received: by 2002:a17:90b:56cd:b0:3b5:3606:f7a with SMTP id 98e67ed59e1d1-3b5e054cc77mr2844920a91.1.1796420065933;
        Fri, 04 Dec 2026 13:34:25 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12db4e13sm2314333b3a.36.2026.12.04.13.34.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 13:34:25 -0800 (PST)
Message-ID: <abf3167f-10ac-4ef4-befd-61e1a0611caf@broadcom.com>
Date: Fri, 4 Dec 2026 13:34:24 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mtd: nand: spi: fmsh: add FM25S01 support
To: Miquel Raynal <miquel.raynal@bootlin.com>, Jie Feng <hjf3108@gmail.com>
Cc: linux-mtd@lists.infradead.org, bcm-kernel-feedback-list@broadcom.com,
 David Regan <david.regan@broadcom.com>, Richard Weinberger <richard@nod.at>,
 Vignesh Raghavendra <vigneshr@ti.com>,
 open list <linux-kernel@vger.kernel.org>
References: <20261201175120.3131416-1-florian.fainelli@broadcom.com>
 <CABOQOSVB6gDDLMfp8nyYpZjyib+ZtnBwKYZewX1OhD0H=OY4qQ@mail.gmail.com>
 <87a4mk68au.fsf@bootlin.com>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <87a4mk68au.fsf@bootlin.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_213434_606955_B4D1EF11 
X-CRM114-Status: UNSURE (   9.47  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.4 (/)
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 13:32, Miquel Raynal wrote:
> 
>> Interesting, I have the same patch, byte for byte at:
>> https://lore.kernel.org/linux-mtd/20261123165702.641230-1-hjf3108@gmail.com/
> 
> Since I was happy with the patch from Jie Feng that was earlier in my
> list (in order), I took his, but thanks a lot for the contribution!

Yes all good, I had not found Jie's patch before. Thank you both!
-- 
Florian

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
