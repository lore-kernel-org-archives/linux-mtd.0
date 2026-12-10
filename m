Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E622606A687
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 23:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EVsYR/k0;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZUUVnQ9N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9Zd5ynME+joriqkaz5NcPQl02CnCe31ocKTHOpoeFPk=; b=EVsYR/k0OqRFYGfB9x+mo6r3XC
	ou2fC9AVxZ54cVmKg18RONtn/Vn/zShcmWTLVs2DsY73Zwb5+jSCTCizQwyCbN9qDm5dYLQggBNyO
	u7qO2rNgY+Wx/+fTkFxUu796FD+rQ91UmiAqd8EaeVh9xaYThmXQrggi+f+erwR4IAipfBZZQc3Sp
	A5f7kxi2aJJMilZ44ZFEiyu9GNyjlKJDLE3j23p+AbZHFMcWsEYMAnnX0/6feGMe2x8wBgWxkHcbD
	q+mDWyOgmQ2mFImAQfQpPw9UB6mAG5MMKXyY22dq6m6ndSxG78CsbIy1XdPkbg9q6oaCNPoitZNMl
	KkGewO9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbngk-0000000GrEN-1gBd;
	Thu, 10 Dec 2026 23:36:38 +0000
Received: from mail-westus3azon11010011.outbound.protection.outlook.com ([52.101.201.11] helo=PH7PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbngi-0000000GrDH-2HfH
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 23:36:37 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fPhPNUJaQhUQWlWiHgEJ46HuoCVlFjGzTp50TMTJZaavwlwWDDn3JVhXFl90B+4sZGYcbTJN69mK+mHSdzGlLFExYcwiaFZVBOyw0r+ak+vkrw+XW1cOyjSew+gf/pprm2/gIzvLjQ/vovLFDaX+U5+8/8nQ8fO6BZdLvvjk3nzFjSrpGHHyDmWITLlr65oBY8injV5dJ57OD+HZ9qofX7QPV5qxO0luVT+zuvVwwtaNHH6dlRbh3JQQj4vgRk4i41+Es+WfepJIi5ObIXAB9i3RbRwSai9hu1yfXT7Jc5TgznHpeWw0/Zkz3c8+hatMTVi2fCRuDAJi2HHKAe905Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WrBdrGZFcmKSr50ZN4OcRSFUygKy0mA10N1aLGcs6BI=;
 b=MpTV+AJOXcHt+XgzAgKBzSjcOGOXFGB6PESL1ECL8Hvmd0I0DpTN0+Dy+xIAOOem0jEAv+D4mLiu2XYoVmaxgrHWZbhROm/WKEkBjdjrJNAIuLKW/cGy3P2uV55lf+NYgSGxj0AuLWVXrxcoNdjPLEnodZWq1e0BeyYYEghTrhGG5G+Szp/zJ7O6AdBBXpGU1BrJ7xWCSuBsnusLZ+7rLWbu9Z2FXzXWI5ZlYP7YagSojRNEIcByynzuj3YBmO67qwj9Fy7W0OtYdx+WbKpyYwbRhHfJHJAVJya5DbG5NODuznm3eaH7wUbfrgazAjyXchLy0SNzqfNWvx3Wu4Y+IQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WrBdrGZFcmKSr50ZN4OcRSFUygKy0mA10N1aLGcs6BI=;
 b=ZUUVnQ9NmkiHYjdv5ZwTgQbGP127fa2iA62ciGwQJyGjecU+EhAAyrnfRkPAgRkxYtrxTEKSxXuCGYx0xGdR9uue2dlNiPGbFQcgseOJ//YLs7Dk5U7aLJmfT7PuLUUHf4d1TZC76ws/RDennpw3+9EKoN+bzkDN+F6toLgL+Rx5vYuYOGJpJPGrqmcJy47xL4s5QJjP5JM6O4Cxy5XSsG6H46wRAailZloVxN00OzijZTT2biPx1atXHP4NayfJiViUPA1lfZpYzyiQWh2fGU42cmHrtD455TKJfNwqfcxcpwCWNwXIX+m+v8ZUAchIpMmnDRqSEmfgpXyStJIQFA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by IA0PR12MB7698.namprd12.prod.outlook.com (2603:10b6:208:432::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 23:36:32 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 23:36:32 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	WeiXiong Liao <gmpy.liaowx@gmail.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/3] mtd: mtdpstore: Ignore other matching MTD devices while one is attached
Date: Fri, 11 Dec 2026 00:36:21 +0100
Message-ID: <20261210233619.1830090-6-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210233619.1830090-5-aambrozewicz@nvidia.com>
References: <20261210233619.1830090-5-aambrozewicz@nvidia.com>
X-ClientProxiedBy: TL0P290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::13) To PH7PR12MB5974.namprd12.prod.outlook.com
 (2603:10b6:510:1d9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|IA0PR12MB7698:EE_
X-MS-Office365-Filtering-Correlation-Id: f02e7b48-84c6-4b2e-0d43-08df57166c00
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: cmE4ocXxSzrk8t+PlGOF49pkQ9fMrwweHfNaCxw03Ridfr88b9rl3kafuvdzc/9NGNJpzIGTgNAKbSV4fxDwt6eCbC4fuwl/f8avRY1KurtAm61syKTbSEUEq3Cd4554TpN/hrJyPlX2XbcjECC4ysA3YtIC8wPiFxEBLlwqSkU5ZqVEImi4Y2f+ExKMErrzKDteEYcJPVUycA0gjg6mlJ8MTbelK6W+xZdowGKAyRMbpFiKwYLYb1IHY8ty2y7TvO35YOfOaGF5E4Uz0sw0ElYPEkleyZnCmhRONxw8LNetlEETuBomp+0Qw9zSfZJVy8JGsNyCN/1rYNabRMnu1Qi1imfUjFnujYiVzbxOjZ4xXj2NUOGre4UT3YVTyxlwAwlsEQIHgAeVtvFc/FJ5kzGu3W3gPO66zDdHWUMK7vuIo86br458T7Ywa3FIib1FaczCqqG3ZOhT4EOUi5U5wabgulZ4gcdfelZifHittgl5B0qBDWXhc0lokXnMOrHfJQYVBepGH585hG3YPBXLmqaeQZ8eSwL2HWd5C1aEcrU3aC2TtvKuohBW9mSl/Y/oootz8j2mdLafFGe2WfDLtf6G84WEMHix4lgzFCaI531lphm6hPGgNCi8tL0zzLdCX+u4IqTt+LiHMjoEFEysmk56U14mzeplX1i7dB5c1qE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?byet3l7yaZ6p/iUDinc5dtVkggY2ARbsQn72mFlAkx2x0qnPrtqY1LBGuXTO?=
 =?us-ascii?Q?tT4fPqBfYp354Ms6tpxE1W+U9Z3qNT/qb+3xTmXHFQp1Z1sJYTe6p5gnsPaf?=
 =?us-ascii?Q?hg5JXX45gEVzCX6KoO563Zyq0F7QPeuZuyDRB+i/GSlT/0zYeOvNzKm8r1mV?=
 =?us-ascii?Q?oVbiVWVi5ktPdHXrnUJQde/vF5xmy7HPF9Qy6U+w4cGAmBERhVOU3iORAk7i?=
 =?us-ascii?Q?bW44Lfm5WUwC93ZT7MR3pfvnM8DetGJ3Va+CYsjLu3sqAfb6RjEBj+8grQiw?=
 =?us-ascii?Q?64fhk+g9rPArOjUcB+Z2uFQ16a2IGmkps458ZULgDbpF9vfFMVxutd+gaPic?=
 =?us-ascii?Q?HTFRiSJuuRoe5RXldjMJKUvvHCpp5bIaGmAqRaPu5ahJLHIy6YvgiJoePSNW?=
 =?us-ascii?Q?N2ltem3PhehkQK2q4ORo6f4ypJ2cfBbaucpdTaMmA4mqUyt+vnoEmq7Yzikg?=
 =?us-ascii?Q?tKuHs/Q0W5mBF8/Lp1+jY8vCSsgPNVRA8Kp/9ZNaSXaFzVaerKQ6IAhV6hcE?=
 =?us-ascii?Q?rRLMK6vlH+GGzPYUnFak7P66r7fJnB5pP6C++/7/ZnI+Xt6wxKpnGaVBcxOl?=
 =?us-ascii?Q?1K5A4ZFmXrv9EGzc3Dn3cW71GEuNpKpvoAKjNRyUQZLxOUBJKnO65PZhs4GC?=
 =?us-ascii?Q?H9k1GjA0wTap83uCxve6/gziVPIuFTE2U+tr7AxYs8sybAhqfSvQXEkxymsD?=
 =?us-ascii?Q?GSGb9oRzKRhg9lfPjfPSQbCIu892B8ZlurpRlEJNec6hh8NDH42tw3A+MZ+p?=
 =?us-ascii?Q?rkH2FOow1YSTTKi12G0OJEkJC+jlZek2XY0uN7PsgVnvJMylwy5vxBYVhud6?=
 =?us-ascii?Q?d5aE43m2O5CU3dOj4DULRD42sfxmCpLfxBbOyIdXEJh8LQJzPpMeiKK7gYil?=
 =?us-ascii?Q?1DVRsqQtEm552ZuP/MWHVLiN3wVlF+FNeZFpOkftRs4X5LgU4tcPMC5FLBWE?=
 =?us-ascii?Q?k8mNWq/ZOHH23/heYKJyC/2Ss2ald+EFgUHR7EQxpLMPeGfUyimIYLvCB4oP?=
 =?us-ascii?Q?yzSFMh9YiR0zNl7xKam/LuMNldXibawTxt7Bvx2pYxT17T4Hs2IFLn1/sYWv?=
 =?us-ascii?Q?1aDqKCtUSXUGhvAmKJMlyFp4Z6Ytp94ECqKupktgMZVrbq4L9azmYjCpXN2Z?=
 =?us-ascii?Q?BJApwe62piocIAykAyUh5u8mPQF/aD/8RYVBtAnepUIKQAKBTYK1CE1h+DIU?=
 =?us-ascii?Q?mhKEJVZtbb3crF3LBsFKNXwqVkszbVmFRWox6e0aqeKhBXfshn/BrXSDrbzp?=
 =?us-ascii?Q?fxlb5M3vPcv1rHuWdTfQLwswsBG60g1SkmRtmbBhBglrP814RQhcENZrmfiA?=
 =?us-ascii?Q?PKMklZ7DRMZrnPd45K0GYsOAZYdqMGnGANUQfABq6GRoRkwKgHl8clBeLFUE?=
 =?us-ascii?Q?Fs8Q56MJHd3+uBfOduB72kjz+Q4DXrw+GAFDmu8WKMAPjIEsStGBbx0093wv?=
 =?us-ascii?Q?cAlrbxgYGSUilDi2ZMeJkE/v0p7WCZT97m+rp1KHdo7UxXEpXwfTb7sK1ekG?=
 =?us-ascii?Q?SjMAIwCC+up5o3e5EagtJyCW2ceU5YHBxD9CQaa536wbZXmlM96FUmDWVfbq?=
 =?us-ascii?Q?U3lswtbI9KObve61IqHsj199Z88ee/hRks8vEF5jEPFvsYoQaHfKZuEuSHCA?=
 =?us-ascii?Q?DEl/Blj0Na+zFk1PalYu3UJ/FBhIvs+wB8TXwmI3zrnwnRugRWBxxHFKjku0?=
 =?us-ascii?Q?kGWSYnwF0yXbPqu+7IyKwLXOS+mIFT4fRmLfW970dMcFhR08wKe9Yz/fsDqg?=
 =?us-ascii?Q?utiP5wiuog=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f02e7b48-84c6-4b2e-0d43-08df57166c00
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 23:36:32.5376
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O7ybdWeX8yFZ5pNTciM+OG0bDXO2nSowe7tAXysHcZpSLqmUEQMYOGKzGLbDLohMM2nFuv0NqDqZgKLOpn6F2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7698
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_153636_586822_EC2F201B 
X-CRM114-Status: GOOD (  14.07  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While an MTD device is attached, mtdpstore_notify_add() still handles a
second device that matches pstore_blk.blkdev, such as a second partition
of the same name. It sets cxt->index to its index and, if the device
passes the geometry checks, points cxt->rmmap, cxt->usedmap and
cxt->badmap at maps sized for it before register_pstore_device() returns
-EBUSY. The attached device can then access them out of bounds if they
are too small for it. Removing the second device first detaches pstore
from the attached one; removing the attached one first leaves pstore on
the freed device, and the second device's removal flushes through it:

  BUG: KASAN: slab-use-after-free in mtdpstore_notify_remove+0x524/0x5a0 [mtdpstore]
  Read of size 4 by task rmmod/163
  Call Trace:
   mtdpstore_notify_remove [mtdpstore]
   del_mtd_device [mtd]
   del_mtd_partitions.cold [mtd]
   mtd_device_unregister [mtd]
   cleanup_mtdram [mtdram]
  Freed by task 163:
   mtd_release [mtd]
   del_mtd_device [mtd]
   del_mtd_partitions.cold [mtd]

Return early from mtdpstore_notify_add() while a device is attached.

Reproduced with two mtdram partitions of the same name under QEMU and
KASAN; with this change the second is ignored, and in either removal
order the first stays attached until it is removed, with no report.

The bug was found and reproduced with an AI coding assistant (Claude Code).

Fixes: 78c08247b9d3 ("mtd: Support kmsg dumper based on pstore/blk")
Cc: stable@vger.kernel.org
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
---
 drivers/mtd/mtdpstore.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mtd/mtdpstore.c b/drivers/mtd/mtdpstore.c
index 9cf3872e37ae..55b5b8a9bc0d 100644
--- a/drivers/mtd/mtdpstore.c
+++ b/drivers/mtd/mtdpstore.c
@@ -385,6 +385,9 @@ static void mtdpstore_notify_add(struct mtd_info *mtd)
 	struct pstore_blk_config *info = &cxt->info;
 	unsigned long longcnt;
 
+	if (cxt->mtd)
+		return;
+
 	if (!strcmp(mtd->name, info->device))
 		cxt->index = mtd->index;
 
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
