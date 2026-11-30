Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5550606A31A
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 23:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RTSAwNMW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cIMwvAeK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8k67qTp6JpWPexFVlP/tnRs1ZKHsyJyv/1Yy9I96ms0=; b=RTSAwNMWndLhNYqck7atLVvq1k
	JYsVRzjOE0QeEG3kHpdaIKJDMhe51Mrk6XLW/s3aot4FhnuGHAtvrzXeass+RiI5U9wjOEVQKwgK4
	KC61I0xotECkWYOF1ielLKgruiQNTjQj22CUOjb1zTf7BpKjFDq01VqoDPK9fmO8sTTNBaZfKvtIZ
	DVb5x2d6jklgiSFaEJCOvU9Vkxc49wlQDYhcbXHrt7Q8IktQPLmxsBMnL6pqu3Mh8hCOkhxvcWWQs
	/WhsJJtU42iPbnNDIu097p4M6ZE6HKWLveZGNqBoe2oXbA5exrBnKEI7l1b9S6Pqp1IYns/xO1ZD7
	zLXWxvjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAN6-000000061sh-0N41;
	Mon, 30 Nov 2026 23:01:20 +0000
Received: from mail-pg1-x561.google.com ([2607:f8b0:4864:20::561])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAN1-000000061sM-3GRx
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 23:01:18 +0000
Received: by mail-pg1-x561.google.com with SMTP id 41be03b00d2f7-cddc250d815so4216794a12.2
        for <linux-mtd@lists.infradead.org>; Mon, 30 Nov 2026 15:01:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079675; x=1796684475;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AAR5hK6B5EIB15UuDh4hYc03sUAYwY+SjJaw7VHN/Uc=;
        b=YGOVgYfP4RwrlK7uy1eI7tqTaFoLLNK9sWaThu6vsRtG5R1uNzxDD9RxJ91/kk/txz
         t3pwQzrm5rJVD3GLw4KGXFWzXFDCWyD5dt/cw2QqFhddYqHEYUhWSDydOyrmUgn8key0
         4t9qjCpys7UC8PXIJZk/j/S/SDsfG/mNIf8FqrUtqlUJH5XlQBS1Rf2fux/punSTf/2c
         h33VrDR+sK73xkh8yB3p59+3TqxUnHLSeqsHmY8wO7CEyIQZxMqD/M39ppiQ8fIFFIlu
         N6DLOl0s8Dgfgn7YBKUYgChKriRCQ1EEEWxO2h5PjRm5KOmgkYTvEIawDl1LPhMtAFy8
         IQlg==
X-Forwarded-Encrypted: i=1; AL+hErHxiCQ8vVI2y6jlTPHY+vRmE55/UaoIzVzVXd6R2TyMxTBatFBZhQpLeC1loXIRf/6NTLN+Tf4ib4M=@lists.infradead.org
X-Gm-Message-State: APuU4Z9ounm9fYeW9WFk4h4znuaZLoq8ejVZidYrv576+EDCNuFD59ld
	KTM1YwPFNoj/KjwCSn//2zfJE4RiqmZa5ptOuXQKCIarJNwD0vbn054hPTTchhrF+OSlYxCaoE/
	tauPVFtXtEzMJ9gn8yxnBPO/VsrN02Z9z7wtZ601rIQwxb5gUgHUXX4IXjM+q2CoBj/eQt+AqBI
	vi4zTNx+rpKYR6a3MQABp8e9UUUID94r1hig1o8zZNVlRCYQ6mKHhC5hTNrG2+LVbWZo2Zi7j4o
	kEUytKVw8Fb5Hs1wZvyXq7Z9g==
X-Gm-Gg: AZFdTZewWA1KBY8NhS2b6e9SPhYvqMtttw8qIX5yZn/QOPZw+Hpp68BKhelc8Yyo+Ce
	bEukonuTY+LI1CquZKb5+apeo6VhzYrVt3BaGMEnWhbE7RmewQ1VR5GMUuihQLkK0MypzwNECyF
	cqxIr1YuYQg27ZQj9YicHcwKWsJrg9ZgjpRqbR04yYkL1Obpq1jD+LiHq/4az67U3JZWzBgY1L8
	rX/n57jaqcY2c3LVLyg+yXlcLcU8YEWeV7copGsoAfvnhvEqUJ2GcSD7/sBYX9j4dEHdNi3iHDG
	5fAHakxFTmtqeabNnjbn87lBr/3IJXOhtiMUNtXMfcWNPVREcKUuRaVWe4WfoVqTyzHjNGlmTsD
	iY+1CoAyV7HZvtIoZvoRdWEcHUEIjFFoCC2CBhXrFj9Ansl79Y189i0cTVuDfEkMbzOpvzhrvyL
	AM+Vt35X1NK1TRijW3k6sCXn097Chop4wNhNlw9W7V
X-Received: by 2002:a17:90a:d2cf:b0:3aa:f2c4:12e9 with SMTP id 98e67ed59e1d1-3b41c7c22b4mr31984889a91.3.1796079674589;
        Mon, 30 Nov 2026 15:01:14 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b54034daa1sm6781792a91.2.2026.11.30.15.01.13
        for <linux-mtd@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 15:01:14 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5eac74b0596so7366896e0c.3
        for <linux-mtd@lists.infradead.org>; Mon, 30 Nov 2026 15:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796079672; x=1796684472; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AAR5hK6B5EIB15UuDh4hYc03sUAYwY+SjJaw7VHN/Uc=;
        b=cIMwvAeKXxCLFbh1rO/t2o3ePXhJRdJ6PaYLv9TLLnTQrcNUIE04+Kf8hiIQZD4aC8
         5MU6V28+6fq/84FhmwP/QZhcCNAOYUMyWN/BEV7b+04WzgYDOMwOzIQUsbuXwOZ5i7jm
         JCoAZyaEt4C2D2z6AujxENbdLc8dofZn/U02w=
X-Forwarded-Encrypted: i=1; AL+hErHQ9YieLnlN0xrya1LNNCwzcHi+iFBkS+gjVcMFzS6PP8Lv7mwfqng18YoCAAUk0is8sYIAZJ3TPtA=@lists.infradead.org
X-Received: by 2002:a05:6122:e1aa:b0:5ea:e052:2ef0 with SMTP id 71dfb90a1353d-5ee8af38c92mr22582151e0c.9.1796079671576;
        Mon, 30 Nov 2026 15:01:11 -0800 (PST)
X-Received: by 2002:a05:6122:e1aa:b0:5ea:e052:2ef0 with SMTP id 71dfb90a1353d-5ee8af38c92mr22582048e0c.9.1796079670793;
        Mon, 30 Nov 2026 15:01:10 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134796288sm304600666d6.6.2026.11.30.15.01.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 15:01:09 -0800 (PST)
Message-ID: <d3cdec66-1275-4cac-b494-20186de100cf@broadcom.com>
Date: Mon, 30 Nov 2026 15:01:07 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mtd: nand: spi: fmsh: add FM25S01 support
To: sashiko-reviews@lists.linux.dev, linux-mtd@lists.infradead.org
Cc: bcm-kernel-feedback-list@broadcom.com,
 David Regan <david.regan@broadcom.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>,
 Aleksandr Mineev <sanderrrs@gmail.com>, Ziyang Huang <hzyitc@outlook.com>
References: <20261130224944.1690846-1-florian.fainelli@broadcom.com>
 <sashiko-outbox-242151@kernel.org>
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
In-Reply-To: <sashiko-outbox-242151@kernel.org>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_150117_180722_D3696DD4 
X-CRM114-Status: GOOD (  20.92  )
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
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 14:56, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mtd: spinand: fmsh: fm25s01_ooblayout duplicates
>    fm25g01b_ooblayout
> --
> 
> commit 01eac4352ba75888872f9ede79d4df0245a7723e
> Author: David Regan <david.regan@broadcom.com>
> 
> mtd: nand: spi: fmsh: add FM25S01 support
> 
> This commit adds SPI NAND support for the FudanMicro FM25S01 flash chip,
> including its OOB layout callbacks and device table entry.
> 
>> diff --git a/drivers/mtd/nand/spi/fmsh.c b/drivers/mtd/nand/spi/fmsh.c
>> index 6352e9c9e502f..2bf73e6dfb7a6 100644
>> --- a/drivers/mtd/nand/spi/fmsh.c
>> +++ b/drivers/mtd/nand/spi/fmsh.c
>> @@ -112,6 +112,31 @@ static int fm25g01b_ecc_get_status(struct spinand_device *spinand,
>>   	return -EINVAL;
>>   }
>>   
>> +static int fm25s01_ooblayout_ecc(struct mtd_info *mtd, int section,
>> +				 struct mtd_oob_region *region)
>> +{
>> +	if (section)
>> +		return -ERANGE;
>> +
>> +	region->offset = 64;
>> +	region->length = 64;
>> +
>> +	return 0;
>> +}
>> +
>> +static int fm25s01_ooblayout_free(struct mtd_info *mtd, int section,
>> +				  struct mtd_oob_region *region)
>> +{
>> +	if (section)
>> +		return -ERANGE;
>> +
>> +	/* reserve 2 bytes for the BBM */
>> +	region->offset = 2;
>> +	region->length = 62;
>> +
>> +	return 0;
>> +}
>> +
>>   static int fm25s01a_ooblayout_ecc(struct mtd_info *mtd, int section,
>>   				  struct mtd_oob_region *region)
>>   {
>> @@ -185,6 +210,11 @@ static const struct mtd_ooblayout_ops fm25g01b_ooblayout = {
>>   	.free = fm25g01b_ooblayout_free,
>>   };
>>   
>> +static const struct mtd_ooblayout_ops fm25s01_ooblayout = {
>> +	.ecc = fm25s01_ooblayout_ecc,
>> +	.free = fm25s01_ooblayout_free,
>> +};
>> +
>>   static const struct mtd_ooblayout_ops fm25s01a_ooblayout = {
>>   	.ecc = fm25s01a_ooblayout_ecc,
>>   	.free = fm25s01a_ooblayout_free,
>> @@ -216,6 +246,15 @@ static const struct spinand_info fmsh_spinand_table[] = {
>>   		     SPINAND_HAS_QE_BIT,
>>   		     SPINAND_ECCINFO(&fm25g01b_ooblayout,
>>   				     fm25g01b_ecc_get_status)),
>> +	SPINAND_INFO("FM25S01",
>> +		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0xa1),
>> +		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
>> +		     NAND_ECCREQ(1, 512),
>> +		     SPINAND_INFO_OP_VARIANTS(&read_cache_variants,
>> +					      &write_cache_variants,
>> +					      &update_cache_variants),
>> +		     0,
>> +		     SPINAND_ECCINFO(&fm25s01_ooblayout, NULL)),
>>   	SPINAND_INFO("FM25S01A",
>>   		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0xE4),
>>   		     NAND_MEMORG(1, 2048, 64, 64, 1024, 20, 1, 1, 1),
> 
> [Severity: Low]
> Can FM25S01 reuse fm25g01b_ooblayout instead of defining
> fm25s01_ooblayout_ecc(), fm25s01_ooblayout_free(), and fm25s01_ooblayout?
> fm25g01b_ooblayout_ecc() and fm25g01b_ooblayout_free() in this file
> already implement the same 64/64 OOB split with 2 bytes reserved for the
> BBM, and FM25G02B already shares fm25g01b_ooblayout.
> 
> Also, the commit message describes FM25S01 as a lower-density sibling of
> FM25S01A with the same memory geometry, whereas both parts have the same
> 1 Gbit (128 MiB) main array capacity and FM25S01 has a larger 128-byte OOB
> size per page in NAND_MEMORG than FM25S01A's 64 bytes.
> 

Both points are valid and will be addressed in the next revision:

- FM25S01 now uses fm25g01b_ooblayout directly. The 64/64 OOB split with 
2 bytes reserved for the BBM is identical, so the new 
fm25s01_ooblayout_ecc(), fm25s01_ooblayout_free() and fm25s01_ooblayout 
definitions are dropped.

- The commit message no longer describes FM25S01 as a "lower-density" 
sibling with the "same memory geometry". It now says the array 
organization (1 Gbit), cache variants and ECC requirement match 
FM25S01A, that the OOB is 128 bytes per page instead of 64, and that the 
ECC layout is the same as FM25G01B.
-- 
Florian

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
