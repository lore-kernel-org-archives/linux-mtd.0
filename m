Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F4B7606A6A4
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 23:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QNofSg0r;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kiMBvLpN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=z1ijEZJWvMQlkasMRj1mbz0pAWX6tHU1pjsK/hGXTq4=; b=QNofSg0rIHM+Zo8k2d7d583UKb
	8XJris5sCXj+Z6EUg0lm7k9Wjq2uPeYauukRNA/teHsre+EO2tcgXvLHZAKo+N8JrzPwzYRRiDs4q
	8jmBayEIzyM4Gl7DhoEAzQhJRlrPC8Q59LtUkqB24yDBvzSm4H6ul03KlZwL5vhI/nE6aef1IRQ7o
	JEn0Zd+gfYufjmOj4KBcHw8MXhIjTKXPh3OwZqHSLKTgyTqU1cQwjXKpqZhx/Pt/LK81xckR/T2PS
	/A581J7c5tP165K6d4HP9JGgworO5dAvJIopcV39d40+RpyBHfoXZDQRne4+J17lPgcM2rSKfjko0
	1SyrSfEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbngj-0000000GrEA-161z;
	Thu, 10 Dec 2026 23:36:37 +0000
Received: from mail-westus3azon11010011.outbound.protection.outlook.com ([52.101.201.11] helo=PH7PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbngg-0000000GrDH-3feI
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 23:36:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hW8ROof9g3JWWik7/Z4zdrOAC4Jz/Ri8ZkPl1LqOtuD1lsoLpIrJ9Z28XTikj04s3p/rohutxDNrq+hh1VPbGpk7TDqUcD4NVJr4JPZEh/BjCs9evQxkj4ynkLcjogO07JWmZ70/Jxmb0uxmkK2+WI6SMIKZs3/N3nUf4YUnBWPTm8S+gn6JY73blzpnyx5+RhbhJi/9XXgIZTxlOehzfACcXsrwpHWmx3aCgZymaP/vLWSnkCLOwPD4jviEqcOeWfZB6IMo9Ue7WwEcKUK/WK61Gxp7DWFnP6ORPcRUAgYDHT2zSSHd1+sMvu6YZpM6ffqWZomWqQ3cZNtIh26ydg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cqFQ8hIkjIOJCZ3AViiv3rE3ybrrBSMi+Xv2xIZbG/Y=;
 b=Y/nssJi5t5ehFS/QnlmyD9G6E2RdMM1nwAx0TJ9LSBGX7S9bmZS2pRAXzRWHwGQXRP6C2CqNLzIalSNXMw2CbHmHUT4YiYcaRWe7EaVOEH52WWZkiqgTKJX7kM633vY7/JSXyk2r4r+ZzSYPmMkuMilTdTgn9axuKbjLdnch+J8nsRDaCut0QTNg25mUjzhrCuLWvBtcZUlqrknP6Y45krYHlSzPVHeEyOawRtesFaPaXc5BN5B1fiSs65vl8ghrAUzBioMZcbTUK+wNpE18zVv0cMbNVaVUl42kf5FzTKmi7tSE1l4H/ycz+FSLBAZMK+kS5vUvRCiYErmXmdj5Fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cqFQ8hIkjIOJCZ3AViiv3rE3ybrrBSMi+Xv2xIZbG/Y=;
 b=kiMBvLpNP+flnX9hhFGdyL00HQqcE8S/EAkk4BjjJ/bV/KwlOJq8PgQQ9PTavUF+hyeE2Sa/MWM/gbdDwfWwxzJT4hc5cmfB6/m09gRtz0TFA8X0x73u0wB9qKRu0be+1d3vLFbwoOcDaB8+EmIQHTLQhD7dMDEo0YndEU/WG9gSBvZkYm/PXBjWViWSY6h2k9PFlSxtmvrNth5JZEcORyVpW0PCCNrfPHKEI54gwOkt9aYDjUw5WA7MtPPAsRyHCK5DmNwXKqZNi2SmCx+q8R28/EtweX8D6j5R/LuS57xSPn1N2ckso/GDA8EG0kSP2CrBL9PPPtEdtZYjSMpfbw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by IA0PR12MB7698.namprd12.prod.outlook.com (2603:10b6:208:432::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 23:36:28 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 23:36:27 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	WeiXiong Liao <gmpy.liaowx@gmail.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] mtd: mtdpstore: Fix attaching to and detaching from MTD devices
Date: Fri, 11 Dec 2026 00:36:20 +0100
Message-ID: <20261210233619.1830090-5-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: TL0P290CA0006.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:5::9)
 To PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|IA0PR12MB7698:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a38600d-e685-4a0f-379b-08df5716690e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|10067099003|261102123227099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: ywQchsCW4KY7NiS3JKqKWSdBgXfGizXAfSVjQG64i5Q/SJgO8axB4gbZODAXHe5K5xqAOY0VQTo0217ggWATnU+teBM2TTYzW4VHTT2cF/1P09+K8YxzKZVGa4fiNmg1Qt1ju6zACyZwRhxI+wzxzeZ3wbhBzdTXevfhYi/3KOgw/IDy+rOb2+A2Vrqz4mWd1jLTUPljmdNYfkD8bYiW8SCzwFS2EhBwV9pS3zDKCpBnnAhv6NaZXcrmZN56iyglPIBCR6+BJPBnJpduMDBjVJHN20xegmEftPbzIJvo2zQzSVVebbPTHbtsm7sGS/3ItgSF672BBEEgeIW6QzdTTCZcle1l1adHUA9kR1LrcdlgzL06bwVDCwkhbwWv7742x7kEukcAW8KXU5zJVo4mI+ihqgHiOEJjIZHUdggRsq+jJsZsghq1xHds57aJHpgDBhbs0b+mFCsEf92SMLznxtxBoOZj51J8LbnEfRdK7T7jsDcryRP/ttDkeY4MJYeaTtmIYlGR4oTSFkdz6ootR6uPLS1vHHxkN/1q2C3nlR7q3Z/b5vD5aBHN1ZSgyoVHZky7err+Dhh5YGnHoCnNfXKWLDdrgOj09iQxf+blq38I80tmc8B9pnKOG7Jg4q2MWLDUnHcXrtg9rW8rXVLgAtd88w3uMEudaksFESYEJ8E=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4qSXol/iuOOkdhjd+82QsJpsROcRGivysMnRNnTId1ufFpe6jK9+01r1yQuE?=
 =?us-ascii?Q?Zn1EzQpHAAMVnXrfHN+mlFtEvYxidbmMZf02swyBWD0772QNiq9vLdGObd7n?=
 =?us-ascii?Q?Y/6EIQ5ZFzIxx8squQD6Od8c54EHuaK4MjzGAl7Xtbk/X/IwUKyy3OAVaq8t?=
 =?us-ascii?Q?loXQWCldbXuqVjmAQgGEcFubQae4oKZ9/SokZh5Km2bSR8T9LMibyMEDTeA1?=
 =?us-ascii?Q?q6zf2dFFQAjiV8iLQ6KvLBHt7hVdiXk1opt9ZlRzolEca85aPH6ZkOxy7odi?=
 =?us-ascii?Q?LgNKY5Pl+AjcJJJixi6NSlWJiryJeszqYxaJNSo/KDN2o08lYMHjy0OHp73p?=
 =?us-ascii?Q?jKoA38doLOrzautuAtPqZqMa/TjLEBmObXu/obCZHLFHlItSkb1G9beKIAy6?=
 =?us-ascii?Q?SXs1OB/CPsseMgSAThCWVIFrBrBj0hYU6jKv33mFbSUL7nO7YDsLLN2ZEt6J?=
 =?us-ascii?Q?xAsIiROZC7YioJELD1Ih5SiyM4k+cAL0iCmzVBDDNdLmO7bmd3bJM9SU3AK3?=
 =?us-ascii?Q?lWW+x8VWeNkCGpc8URGz347j3VaSroGiPSWFownTmm4T8Srp9Y/47AgCfL3/?=
 =?us-ascii?Q?6SuFfCFQG2Xg2jFC1WS8xywRbhUjT+/DnC4JIEeXbi0EFnHfLQQ6vfv95air?=
 =?us-ascii?Q?ubjMYSp67Mz1omLNC3PXNat5dq7dPFGH9hJewNHWPVHZAyFQZPPNJfqiL/jd?=
 =?us-ascii?Q?xRIsmO+vhI1cD+cZyLKzV3P6C3t2/oH04yik1oU2Ris4CxI8ke7QhzeUYFoS?=
 =?us-ascii?Q?ro4tknrkxzAG2Pr2V9pMqoZ2Fpg3P0v/p4BRzUmqMyDAO9Kf+FbwEyHF4/qk?=
 =?us-ascii?Q?KDOmjHXj3wcruDFpOMpJKtqbw4X/jdctTC8MatePEvmOti1//vQwcmVkkjzD?=
 =?us-ascii?Q?PcSVS+miezXA9BShWUgR3X2eARzGQ4YxO6CybIR/GVmxNJlkAA/tv2uWm+IV?=
 =?us-ascii?Q?UDxxuYXM/417rJSsYt4S569jJOyYjHI0LhXxxUxy2UDo+dEPGsIgV8OAfg6o?=
 =?us-ascii?Q?5X0LZRgrE1u/Os4H10c0r7XckiBin9fByxJ8pd1HY8SfgLHVi9RcwzClCJDr?=
 =?us-ascii?Q?/jgYTXqrUC/8/ZmDU3gqddSHMzJVF45B49HvQ/KE9WU32/SQMSol/s65782S?=
 =?us-ascii?Q?aPHBjSKcoPmltNoeyRYq2rrg9niRp2XNuTii1dS4xozi65JyKS772w0cMOxk?=
 =?us-ascii?Q?ijgFt5/SReYZK2wKjVPKX3cQ2vtahMNRs+qTHRZmMyq4eVR33ZkUcneAcFj0?=
 =?us-ascii?Q?2PqhvFhLRJKEB5PRw8TRJBNhma7++ws23g33V7eP1PvBRv8O9yb1Tpoxr2lv?=
 =?us-ascii?Q?F5p1DJslOjU2Sdtejug8L71utIneHSIR8rkZjDhlQz/+u9IaMfVSljf9JdrN?=
 =?us-ascii?Q?SCUD+mUMmTfl45wvqesJLDF+P2L+/rByckN3YIYc7LHIro+vABAAIFqmhRNn?=
 =?us-ascii?Q?3tTNbOT3R5qprg9JDjUje7I29BLeqbx7pJYC5EG/9OMLEuCjbmBzdAL5787N?=
 =?us-ascii?Q?NiO5LO7hpGgEnS75QrEcFgLryjXp1sG1p1LrmBEfFCtT6pmAhoU/l56QLj/9?=
 =?us-ascii?Q?+VGLgV0T/WhR+fgNXls5X4sCWbjjTOWm7Wd3aHMm+ltNehr+90a5bwErJLpt?=
 =?us-ascii?Q?PHTd5yJOSF52z+smglbVNNKzz7DNC4CmvxdRLK0Bl5qY3t7nBtJ0sT/r1+0I?=
 =?us-ascii?Q?dnWkE3Ysq8mSjrRtg8zwIdJslFV22m1cKV75BPXV5fxQwqu2Pb4bxcC7WkZU?=
 =?us-ascii?Q?gSQsIa7FLw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a38600d-e685-4a0f-379b-08df5716690e
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 23:36:27.8087
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IeVEgl/Z7hlAaXYjyHThzbKoGlQ6z5sd6sMqxwUqZLijaFFuuzluRzgn373cXklkbcLgA8YbJOBLk/Gq5AUwbQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7698
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_153634_924011_0AEA4DA9 
X-CRM114-Status: GOOD (  16.49  )
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While a device is attached, a second device that matches
pstore_blk.blkdev, such as a second partition of the same name, takes
the index matched on removal and can replace the attached device's maps
before pstore/blk refuses it. Removing the second device first detaches
pstore from the first; removing the first device first leaves pstore on
the freed device. Patch 1 ignores such a device.

Removing an MTD device that matches pstore_blk.blkdev but was rejected
by mtdpstore (for its size, erase size or write size, or after a failed
allocation or pstore/blk registration), or unloading mtdpstore while
such a device is present, dereferences a NULL cxt->mtd. Patch 2 fixes
that.

Attaching a device while pstore is mounted dereferences a NULL cxt->mtd:
pstore reads the device before register_pstore_device() returns. Patch 3
sets cxt->mtd before the registration.

All three go back to the commit that added mtdpstore (v5.8). Please take
them for stable together and in this order. Patch 2 is written on top of
patch 1 and needs it, or removing the second device first leaves the
attached one on freed maps. Patch 3 applies alone but needs patch 1,
or a second matching device clears cxt->mtd while the first device stays
registered.

Tested on an x86_64 QEMU guest with mtdram and KASAN: a v7.3 kernel with
each patch level's mtdpstore.c built as a module (mtdpstore.c is the
same in v7.3 and v7.4-rc6). Without patch 1, removing two partitions of
the same name, the attached one first, gives a KASAN use-after-free
report; with it, in either order the first stays attached until it is
removed, with no report. Without patch 2, removing a device rejected for
its size, its erase size, a failed allocation (failslab) or a failed
pstore/blk registration (ramoops loaded first) oopses. Without patch 3,
loading mtdpstore with pstore mounted oopses. With all three, none of
these oopses, and a device that passes the checks still attaches and
stores an oops dump; after mtdpstore is reloaded with pstore already
mounted, that dump is read back.

With pstore_blk.blkdev=3 and a partition named "3", the tested layouts
that attach a partition attach the same one with and without the
series: the named partition, or the one at index 3 if the notifier
reports it first and it passes the checks. When the partition named "3"
was rejected (too small, failed allocation or registration), the
differently named partition at index 3 did not attach. Removing the
rejected one oopsed only without the series. With it, in the
size-rejection test, a new layout then added, with mtdpstore still
loaded, attached neither the partition given the rejected one's index
nor the one at index 3. With the series, each run that attached read or
wrote only the attached partition before teardown, and only that
partition held the oops dump.

The series applies to v7.3.8, v6.18.67, v6.12.121, v6.6.164 and
v6.1.194.

Prepared with Claude Code, which helped find the bugs, write the
reproducers and draft the patches; I reviewed and tested every change
(mtdram under QEMU, KASAN).

Adrian Ambrozewicz (3):
  mtd: mtdpstore: Ignore other matching MTD devices while one is
    attached
  mtd: mtdpstore: Do not detach from an MTD device that was never
    attached
  mtd: mtdpstore: Set the MTD device before registering with pstore/blk

 drivers/mtd/mtdpstore.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
