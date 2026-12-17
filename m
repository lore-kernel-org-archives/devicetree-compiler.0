Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797520894;
	b=F7DJD0PDRmswlYs+ebuFOUhqz5UL27lYnYyL3ZiDMkcciAc642pmT93euFQi2fbthYAC
	 zbTlfUakcs+ck6mKX105G9zmexj9EoF7lbJrhEQCFof5JwCMhhF0zk6UpmJ5q38DUPanH
	 4CsGUe15LFa/fQKQlfCWG+rMRB4N2ztsZIvNcjJbHp6pYmmS1jevC67y1fIUeZ5wlqeRg
	 1ocS6QIqfjO4Ihfg15SKrnoGXygcodOBkfhbxQzfJUR9bWCk/L8VE4+CJCIc2hccAk7Zs
	 z82XeQ0r3vvT4zuKxYqgrbh4yxcngNigGOfk+afOzCTMsE1Ur8D1cPms0PAGbCnW+QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520894;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1dL4hJhjO/vrtJKFMbUAWeZ4g1IEG73QfGdepInupG4=;
	b=zd/Hu3Jq8kBUok3M8nxGKeJpl7fqIa2B03l/0Dx23bbxCuNuLB5BxHdSQ5xgEyOqwz5X
	 xttvt95IkZseLt5EPzMy+8TI43IhJfSMbqCqKUrP0LA/WLZabSEH2mjjtjci8Wl7yBTeR
	 OUaNMff7pM+2WB0CXHuVfMu8GrudnGAjcAnhBXyjtPNvfTZ9mNNGTovRzTWlOq2G8xENu
	 3gLPQG9XzQaSoOC0IzPYfhGRl37n1THGnfMLZykB+GB7j4oZx02kg7i0vjVKrtJDtMvfz
	 ++m2bcCn8s2Yl5aozdIjyZzYVbLnQKVQ44Tg8ty8agVdfLReTG9Uckv7uSEVcFZ16kA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uxde42oW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.55
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011055.outbound.protection.outlook.com [40.93.194.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE34606A31D;
	Thu, 17 Dec 2026 15:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uxde42oW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g2rU155iBzGOQndWkT7j3KcMGhOvGwPX0wpUmd3OmEA508ac42a1HfjlfsnUJYNOX0DMYf+cIPXAj+4GeWMUke4ia+ZYH6SN/uayyg7+/zTIoEH/Xku1LHpMWsLZAWfmoReZ0hNjzcRaxm1T2AOOfNzwSEaDgj35JO4eRHaht8BGnnB0eI64mDcscRdSW2o6f3PfH4a4/v7uqXBZHmFojkcw3yv5HEjEaMw5IfCoZA20kTzA+EQtyid3tQ7Ork947rocBLsWksoTIZ1ZD1Sy4Estnc2EWR/o3445KxjG/P/D0yYuDBHOXVHbDpG3TKbnF10MxUpMItgOjj/BIjzitQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1dL4hJhjO/vrtJKFMbUAWeZ4g1IEG73QfGdepInupG4=;
 b=yJHz1OMCVDo672fxN66aZH9B0oC3f+Q9JxOYZpIY39cgkH6ZOsTtctIt6eU0flD9c8PirBG6+y/HC2g9CfISp1WvwUNCTDlJ82qX/0lpfUVa5cVo4kbcUltAj9n/Et2xGSmo0GbmvQNP7gjCLWWt4+xtO8ZBDEG3QC7DiwcbOmbYVPmXAQhA/JOOiPF/gs+YwdxvRovrZ/pCb+f7hf9orpjTTee2tBmkkOUdJ1NSnwFw7iTHbPEqLVStbJJ3pb8kHHqGHW6x2W+Usu3mQ3RiEcaN+oZ9yImHSAtga+AATpGQdmF8G+WtI8CN3LWWduosefpxbsb5zWlM3pR2WY2utw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1dL4hJhjO/vrtJKFMbUAWeZ4g1IEG73QfGdepInupG4=;
 b=uxde42oWNhMNZraqosxS4EQ1lljYxe0UdvkmKguHhuwjIwcZYv5CeY8LO0aasnIFpIKwYTyuqepiM2yi2W6xXDlXaSOQv/GmLud3/vtL6nyUcCvoe92Q2jcUP6Tnuc7qXvPTCn/AKorD7GN2fq17fOnXgfhbjOPYTdyuNEWznPg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by IA4PR12MB674123.namprd12.prod.outlook.com (2603:10b6:207:10f::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 15:21:30 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 15:21:30 +0000
Message-ID: <391a6f4e-634a-4521-957e-564f850fb7bc@amd.com>
Date: Thu, 17 Dec 2026 16:21:21 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Doug Anderson <dianders@chromium.org>
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 linux-arm-msm@vger.kernel.org, Julius Werner <jwerner@chromium.org>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>,
 Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org,
 Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>,
 Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>,
 Devicetree@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>,
 Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org,
 Saravana Kannan <saravanak@kernel.org>,
 Brian Norris <briannorris@chromium.org>, Abel Vesa <abelvesa@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>, cros-qcom-dts-watchers@chromium.org
References: <20261113210918.356261-1-dianders@chromium.org>
 <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
 <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
 <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
 <716a7ff2-b4cb-4d5e-b23c-7417d66cfdc5@oss.qualcomm.com>
 <CAD=FV=WuirD+ADZW+jhvYRdif4_FfEFDctgYRmEGXxCCowNwUw@mail.gmail.com>
 <e1cfd37c-5f51-4292-b05b-008828909610@amd.com>
 <eed1da5e-a790-4448-89d0-ff64831c0d81@oss.qualcomm.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
In-Reply-To: <eed1da5e-a790-4448-89d0-ff64831c0d81@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR13CA0206.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::31) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|IA4PR12MB674123:EE_
X-MS-Office365-Filtering-Correlation-Id: 4d6853eb-916c-4ff2-a49e-08df5c516d1b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|18002099003|22082099003|10067099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261022115727099003|261026140227099003|261022075727099003|261026121527099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	9YQPlgsHyOrxJOg/utAs1zjcszr2TU2j1qQex/Olntp37WUVjW/uIV9PgCPnqXTUw86yB2EWnwthFWgroLd9QAPaBvYOcbFBM3L/f3KaEplenoIZF+ju5qpGazMusr6JrMvWr5CIHFLSkeP1ML1Eb7bfmVqNPxmCIkpNs3oS0esfrxE1ZGhXAuShzYiJQ+Lyg2VXKPt3pN3pe7rsjm5M65dlkGpLe3u3TkjSFLaHgD2kUGRDV7S24pCPMH6i1lLjCEUlGjwkx1K5ucymRz4eqT8LXP2ig2FNIh16WPcVP9D1vKWcqbqPdhGFhW+Qn7h1yXszPU+8cTImWVb2MGPoC7U0Veg6FBwuzEy8rvtq175Lm9oBCxvrpwGtwi+tLqW6lqsb04IcNbZZ9Q1GN46Nr14DuldiqeiRCt51ostMAlv6sHctxiVgcRG/XNLOwd7RuEo+3fZiBO5dkEA2cRUm0rMvfReKnmSnC3viInyepvpqvJcJMBswlQ/Na208J3/Bp5UN0AfE9psg6rNk+yHwrV9+QkjklEpuMWx/FpXr/D16BW5qiYu/rDAZ3idtEakeczxayOnb96TPQrzlrgNpJsMKQTaeMSKCmcJqkoYNlfjq+61axut5YjUobDNuRKfPjoagbiRNMQs6VyVzDWg1zfP8dtb5e0sC9AhOc4jmWzs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PR12MB052986.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261022115727099003)(261026140227099003)(261022075727099003)(261026121527099003)(6133799003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VEYvVkZJazBNYVc2Ylg3RGlyN2hBYUk0U281Q2pPKzM5SDhBaWVaelhrVlgr?=
 =?utf-8?B?dzhkd21mV2I3VUltbnBrekFpeVEzZmNEVGJFSEw0V2JtaThLRzVIK2p4OExJ?=
 =?utf-8?B?NERQT3F3alJaZ2xKWFNDbWFoS2NqRDUvaDZoUEVCb0dBUFlRekFCdWJpcEM3?=
 =?utf-8?B?ZzN0U3B3K1YxOTNBWnl5bG1pZFNMc2dGZE1MYXBwTGFxd3pnZExPYm5tdnN2?=
 =?utf-8?B?UGVxZzV2VVJzMjk3YXJ4TGFNNHVtMzhLRVFIZE9NZWIvd2RSL3AvbkZWb0Nr?=
 =?utf-8?B?akhxYzBOWEt0ZTl6VVRHMGhQVXdOWlJmaGpTUEpVcXpGTWRnOXRFNUZ4QmVh?=
 =?utf-8?B?aVYwRkRmMElYMU8vaVNiR1FWby9Temtwekc0UHM0aXlIRlFaTXlJRnlxRm94?=
 =?utf-8?B?WTh6VmJjeEpmVFBMM1FKdzhRR0orZGx2WlFHOGVzUU95S0c2Rk9ydmI3RDlV?=
 =?utf-8?B?Y3hYY3JDWWxEOG1Bd0QxU2s5ZUlva2x2d1RndGRqdS9Md0tRR2ZKaHRrcW5s?=
 =?utf-8?B?TzZRbEx3aVBZT0pjczkvQ3NvMjVwZXFzY3FHTnNTTkw2Q1J2cm51aGZQNi9r?=
 =?utf-8?B?bTNtUXpMaDZMTmhwSTFGQ01hWmRkMElFYm5LOWN4SFgwbE9qV1o3UHFnbHIz?=
 =?utf-8?B?OEhweEFmTGl0MC91UW5ZOG5zQUFaZ3Q4OFgyK080bHBscEZocmZOdUVrSVkw?=
 =?utf-8?B?MWpsN0NsTjlJN2RwY3ZNQ2lxMnVQRVltbXh4cWl4OERiSGlDR29FeTZXTDdo?=
 =?utf-8?B?UHZCTXV1SXZPZitjM29MY2tRM0N4MkxCWXVScUprMTN1MVVMdmZXZHN3UGRO?=
 =?utf-8?B?aEx0VzY3Y0U5K2wxdDZOU2ZpdUg4TW1VOEJKaWo2emZLM3ZtV012K2xYUVRo?=
 =?utf-8?B?ZnJhdW1ER0wwYzlrdktrYXV0QnoyTmo3eHFWZ2VqKzdYcmE4V2NTSHFFemFo?=
 =?utf-8?B?OFFucnVmMUJ6djRnSUNwdlZla2Jxcm9YZmxhK00renBTSGtJV1BVT0NET2Z3?=
 =?utf-8?B?aVpYOU93RGZFd1dRdjZNSFRReStEdDk1VnhzbGcrZC9yM045QVJWdS9DLzlz?=
 =?utf-8?B?MHliTHdvZVJDUlU1TmkvdkE3cnNNRU5aclg0VDk1VFpKQ1FyVWU2clZRak44?=
 =?utf-8?B?V3pUSnNaSExkVnV6MHQ4Uml3QTd4QnIvTzNOTzMwYWUxTUF5OERFdFFCS1NY?=
 =?utf-8?B?OHdvdlV5SGR5MGJxYnVyWTNtSXdXUkJjY052UkhTVlQ4Y2R3QWRVMVhtVVQ3?=
 =?utf-8?B?U2RkbGpKRjh2Uk1aUitiTlN4VnZvbWhOY3MvZGVmcUYvRHBPOGRxbm5uYUFE?=
 =?utf-8?B?RjZGc0xKK1dndnhWc3V5aEx6MmdQY1BrVnIxNVZ4WXVGanR6VmlUckxLemw4?=
 =?utf-8?B?YmxiZU5yVFJUTEhNMWVXbkpsZlk3TElDWU5ESy8wRjVBcmZuT1NwbnVDNVRm?=
 =?utf-8?B?V3E3VDd1ZkFwL1A2TVRhSW54NUp0eGNRQVZqNFlveU0wYjVqUGg4VGVkZDRI?=
 =?utf-8?B?N3pMRzdib0RjVi9JVlZPKzU2S25XRi9qd1NnSEFxQmxyT0p1dGZXZmFaMDYz?=
 =?utf-8?B?TzJHQS9OMVVqYm9BbEpUMjV0VnV6bFpyUm9IeE02b3RjK1NROWFJOG9aOXU3?=
 =?utf-8?B?SmMyNU5VWjVkamVVRHI2TFNmWDZ5Njk4TVJuWFZaWXh3a3gvb3ZwUlA4OW5P?=
 =?utf-8?B?QW80RjlnVTRmamwyWHZxaXUvTEpqZTBnNXI1c044cFQ0M2NKUXdNVDNQMktD?=
 =?utf-8?B?SUVGMWM0bUw3S0V4VFRLN2VYeW5DOGpUN2dsQU4veWIvYkw2UmFBUDZCbVVL?=
 =?utf-8?B?MU5lSExkRWM5TXJ2Q1JGbWIrY21zS2k1RlFTcStRMjhXcGhsUDVlRUpQQy9l?=
 =?utf-8?B?Y1M5V2VZMGZHUE1JTkxwMXQrbDh1MnNFdUpSWmhtaDVoejJtZzZhVi9xR1Zz?=
 =?utf-8?B?K2pxY0xUa2VHcGdOZnYzMGtoaThwSWpKRmhlaDhYQksyOUxwRUpkeWpPVFVD?=
 =?utf-8?B?ZS9qWVltR1UzWmg3d0UvbFd5eklSd3Bja0dpdWpQbkdtS1Q5NnVURTNFL3Jw?=
 =?utf-8?B?bXRxRnF4dklBVXRObFRtZ0tnRW9pdkNrYmR0UFYwSGlvYVBwU3hJc3ZYQ2Vh?=
 =?utf-8?B?N09GNW5QTmlJVjQ1Q085aU5qeE5ZeHAybzAyZlFaZ3cvUjBRckZyVmRPTlVw?=
 =?utf-8?B?L3JVR3ovQTJqci9wUkROeFN4ZU5VWXQrbmRISVBFMzREV3NKbEZCNWlOTndj?=
 =?utf-8?B?SEZvNGFkU2ZnUGluSWczdVAvYUlheUg4UFB3bEs1S1A4blNWNnc4UUQzb2U3?=
 =?utf-8?B?MUVPM0tmWVFYNU1QNis1UmhGYmJhQmxHNDFSRmN6RFdKeU83SVo3dz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d6853eb-916c-4ff2-a49e-08df5c516d1b
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:21:30.3771
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PMB940lRrW2McSeGI2xSJTJ0Lo/zF5cAC/gjbFcwijoElC1MYzARIWVsSi7HHTiX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB674123



On 12/17/26 15:57, Konrad Dybcio wrote:
> On 12/17/26 3:55 PM, Michal Simek wrote:
>>
>>
>> On 12/14/26 20:34, Doug Anderson wrote:
>>> Hi,
>>>
>>> On Mon, Dec 14, 2026 at 3:13 AM Konrad Dybcio
>>> <konrad.dybcio@oss.qualcomm.com> wrote:
>>>>
>>>> On 11/30/26 11:48 PM, Doug Anderson wrote:
>>>>> Konrad,
>>>>>
>>>>> On Fri, Nov 27, 2026 at 4:13 AM Konrad Dybcio
>>>>> <konrad.dybcio@oss.qualcomm.com> wrote:
>>>>>>
>>>>>> On 11/13/26 10:09 PM, Douglas Anderson wrote:
>>>>>>> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
>>>>>>> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
>>>>>>> FIT image to be built with:
>>>>>>>
>>>>>>>     make \
>>>>>>>       FIT_CONFIG=qcom/sc7180-trogdor.fitconfig \
>>>>>>>       FIT_COMPRESSION=lz4 \
>>>>>>>       FIT_FACTOR_DTBS=1 \
>>>>>>>       image.fit
>>>>>>>
>>>>>>> Having an in-tree `.fitconfig` configuration file for Trogdor produces a
>>>>>>> FIT image matching what downstream ChromeOS build scripts
>>>>>>> programmatically generate, makes it easy to use `fdtfactor` on the
>>>>>>> Trogdor kernel image, serves as a template for future Chromebooks (which
>>>>>>> could encode board/SKU matching metadata in configuration match subnodes
>>>>>>> rather than combinatorial `compatible` strings), and helps community
>>>>>>> users building upstream kernels for `sc7180-trogdor` devices.
>>>>>>>
>>>>>>> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>>>>>>> ---
>>>>>>
>>>>>> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>>>>
>>>>> Thanks for the Ack! One thing I just realized is that I messed up and
>>>>> totally disregarded Michal's feedback from v1 [1], where he said:
>>>>>
>>>>>> I would consider in this case to put it to any folder. There are a lot of
>>>>>> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMHO better
>>>>>> structure.
>>>>>
>>>>> I don't have a strong opinion either way. Do you? If I put it in a
>>>>> sub-folder, do you have an opinion of what you'd like it called?
>>>>
>>>> I'm not quite sure what's the subfolder supposed to do here - just
>>>> hold the ITS file?
>>>
>>> I think so? Maybe Michal would want to clarify?
>>
>> Yes. Just its files. But up2you.
> 
> In that case I think it's fine to leave it in qcom/ itself. If some
> day we face the problem of them becoming too numerous, we'll just
> move them.

Fine for me.

M
