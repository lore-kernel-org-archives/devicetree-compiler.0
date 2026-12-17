Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797519334;
	b=snEMNA4piBNUkJaiA/HUpOd2JFVZ7dpeQv4fb5NvJyt07RdMKdEg66dysoJRiYl4jNQY
	 j3NF86Pf79xxPWmLjZSMRx3LFf4YNWCwNnJbZzIq+yqFoGnfyT9FWdy1x6pz7987QAFE8
	 eOX1PPdE9Nf0tru5d945tu4yH+oLKxEno51/iB1HjDxgJmLoSl2ovYNqeJE+A58Vc3Sso
	 aFZ2bOQD4Q8nKe41IXXTed+P6MTtusNLk6tob0R0/b3Nr3Etg5C8ZT4WmmmjnfFnrSXcj
	 wNSGU1v3YNqy4uZaBSE0ziMWVpOBhDvfs0xnA8zMcg+VW09QY2D3A2W4j6LMsrgOu9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519334;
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
	bh=a0Dl1N1jZIeaP7bC02wQ5CmtcQrIphFJHIlm5fXi6vw=;
	b=CU8feWwk2m9iDS7Jj1pfYDppZck4+CmBfsXVHqWlY6yDJS6cv0PEIVEfWSBzD9O2x0M+
	 ujJgGG8DTdZAlM8HvRsiWuuH/LUikvfTNEe18SPK2RcCxGa/9zywvaXovDynEwX3QR5d2
	 GIx07wXH2uWL8vrJogwX5Gpm/JPiHOvbu0QQv9xIJuLgXu/c5gEbt3w41m+L9D7tLAjkg
	 oxZZbubb4OVJNCNqibfzI/tjqe1r1rrNNNhY7/CAmQHyv/raMpacTAxP0DHn2aDYFY5Bf
	 XqUoF6cDQOwZoi2UgJ0ykZ7860Gb1SXw9jGbHnOVZJsOQF/BrjLPKBIcPM/pCa/pTqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AkY3aFRy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.0
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013000.outbound.protection.outlook.com [40.93.201.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E5AE606A31D;
	Thu, 17 Dec 2026 14:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E5AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AkY3aFRy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t1GZHQm31x6RnPsqD0l1//qQEomm5+seXdthAJzdgyqUSYS/yp/AjudjsDThd/UbCa4NZjwHfJ1tXyeKj9Fv1DRNmNMg+BIToMLngSUOwDqDV+O3dDB2984jsTFLjCGdEmX1lAEuZCO0U75w+1ip6oNSaBCwpwRB6Le3MuDtqpSHaB1eZexoDLkVheI6hbejJV0nVUYotHsHWhtERFAc1wJuVwFX8nIoIm0FxSbNLxIt3jwZEzQipB5a8cRMubAx5I7Fbv66eAt/tL+EDbuA9+fIByypmn84JeM3mzHXGBO5shJ09MN/Ej4N9C/pDJ8qzzmcKnH0GI8Jb/kU5hoWVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a0Dl1N1jZIeaP7bC02wQ5CmtcQrIphFJHIlm5fXi6vw=;
 b=WCCuYmhlJqhd1xKUgzffEYLSJ6fDeutphHxfka07LLro3LqT2KYCFb1D+kWTqA6SicTjL1VMzHcyKpitZ0ZINzPCyHMUfsTbi/AvnoJPZTuSqDj5jjIS6k5SaiRcSw2IOoG6HhexBLjrZMJZjNGUSQVXheav9loLITS487SvKwVCG63ed2yEyARdtxAC5GT4yT9jh8J8p1CObdwOua1REwUkpw+aQUcVV1s25ulaAm/fmTq3GaPzRkOBji4LACWa+swnohLFiW3P0V8aUdTPP0p7khmYZR7tPtAlSg+TD/4P9Zb3TusR3qLUpxL9UYKuyK4Bgks842uXx8MC4BcELg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a0Dl1N1jZIeaP7bC02wQ5CmtcQrIphFJHIlm5fXi6vw=;
 b=AkY3aFRyntLLv+OmGQeaP6rp096s9BXW/RhbXWsSrkXSkVsTC+Og5vQJYGsM6iVjjRGLNWkUgQyaXne8CVYPwFq/k5d6xH/m6HoxTWe6xQlH6FYvI5yJNZuD0gPiPZM7HvMTisRX8gWDGWSwdS8NSDa6Kum4xDIED6V/2BXDlyQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by CH3PR12MB7498.namprd12.prod.outlook.com (2603:10b6:610:143::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 14:55:19 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 14:55:19 +0000
Message-ID: <e1cfd37c-5f51-4292-b05b-008828909610@amd.com>
Date: Thu, 17 Dec 2026 15:55:11 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: Doug Anderson <dianders@chromium.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
In-Reply-To: <CAD=FV=WuirD+ADZW+jhvYRdif4_FfEFDctgYRmEGXxCCowNwUw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0197.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::22) To DS5PR12MB052986.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|CH3PR12MB7498:EE_
X-MS-Office365-Filtering-Correlation-Id: f9e86987-bfe1-4c5c-1709-08df5c4dc4fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|4143699003|11063799006|56012099006|6133799003|18002099003|22082099003|261022105027099003|261022075727099003|261021121427099003|261022115727099003|261028144727099003|261102123227099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	BZnGyMld3FzEndVMhBvjMDB/iE++8J2j3tSUebL5lPdFoB/eoqOl0xX31MQQya9lwAjqo346VOYh3cxZXgYVTJfIk27qQfrktJ4Jau19HHiV3kG366FUon/AywqXdo2WTo+SWZE987uXdd7yNbtdvRIQPRx+dSkQgY8k9yEiZqZ3DAzBwnym/Nq+2tcG2793jlbY6MpFiH8vo4/8SUkWOTfh8WMX/pzXfOKsNzJ1oQVVPUIRABvQ+0gDuicyJAJDEW5kB3fpmO6GM0B3ZBMLkif6AoPoVpZjnJcp6Y9k5idBO8ZrkDzx4WkQtiZ35yHMbpatDbtWozu2Y5CqCiejPbm6Zd7sbEsrWL/rbweBAbW7tQnK4lhTsGRUMqGb9Safr3rJXhaIMZiO/W6NIx/Zf+2bydMHDOyCNBIIansa9bruwpYJpKjzmbhI6hgP6nljdgflhCo1Z6ShgPlmPG6OnxLfkJkbH/84Vd+fKp32VzPmZ3A0h34xk0WDo3wTET3jyqh9bO4CGeIYGjhIGSw4+QVDt3MP+pNOf/T3VIVgdKI5v/hp2AwEbuwuDLd467qUo2P4iYydy8wzN3Ypbb0ALoWQIrX8PdVCm1M7fNOekQgUoH7ddgmmD972t0je0YB4gFAiFsISofc/4ltrqtGeYYtyUMhyMZwZlV8WB9UFZBA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PR12MB052986.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(4143699003)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261021121427099003)(261022115727099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MUZpeFE3Z3pGdDU1VlRpdC95Nkx0Q095MEIxc1NWWlVPUkRzYVdMTWVQbHdi?=
 =?utf-8?B?L3BRVnVCUmgzVWlGWElZQ3hucllYWTk0Z0pDYkZadUNoeFhhYmZUeVFOYm1u?=
 =?utf-8?B?TjBZMUc2Z2tvTXBCM2RzczZReXFJYlJQa0pHakl0WEdmSk9PNzM0TGx3am1h?=
 =?utf-8?B?NUJrL0Q4d0VFeEtvWXdrYXpUNHQvemZUVnF5SDJKcXhCRnVFS2xEZWJBTE4y?=
 =?utf-8?B?d0ZVbi9iRVJzNENMSHYvbFlMMWVFYzhmQVAwL0lFOHJ0enZEa1pzLy9Bc3c1?=
 =?utf-8?B?bE9jOElkSGw2UXkyeEJXandVOGNSQ2RTbzJVcm91Vkl3TTNyZC9mRnpKM01l?=
 =?utf-8?B?bmVPcStlVXZiUkpQc3ZteTF2SGwzaHlLbHRTc29odlpwOTRqa2c2a04wUk9N?=
 =?utf-8?B?QWJpekx0Q1hvM1hDL0F3MWJkZ0xzUHhVdGhNRW80L0lVWE1XN1J6MVBld3NC?=
 =?utf-8?B?K1VwM2pocTZmRUlDNWUyalgrN28rdU9XTytqdjUrUlQvT21XVHlhc1E3aFFo?=
 =?utf-8?B?TEZ0MFFnOGJiTW9scllyc1JSMFFrQ3I0ZFlPc24vSUd1Mnk5UktMcFpqek5L?=
 =?utf-8?B?NnZHN0hnc2tReVhMT2VCNUxDWjZkQXA2SUQ4NGN4c1JBUGYvSVVrdDVwNmUz?=
 =?utf-8?B?VzR3dnZ0REdxODhRMld3d0hJWHc3amtqSW9OMDh5SGN5YUpOVS83TXZpWDFp?=
 =?utf-8?B?SXl6ckE2TWNxcWEzQ0FUdUw1dVRXR1cvRkxtRWROK1h2NW5CNklGRDBBcnRP?=
 =?utf-8?B?UGJ1bHN5eHE3dXBpZUtSdXZJYUxkM2lFeDhhWFdtYWRmbHFiY0lmK0Z3YnI1?=
 =?utf-8?B?TEpsQmhJSVpGVzVGQWdFdVVkQWFwN1RzVTVTOUhFTTREMUVSVkg1M3VaOGt4?=
 =?utf-8?B?dzdrMEU1NW1sdVRaQ3N4M2tBYks0amlYVDlMeHQzejVtSHY4aUdDS3NrVjRX?=
 =?utf-8?B?Q3RwY0cxMWlXak5mQWMycGlqWktyRUsxbkRsU1puMlBWOTliSk1kZ3RUVkx5?=
 =?utf-8?B?TlZ6dnpnbVZBM2FjZy9Ubm5yZEQyZ2lVMzVybkhwME91RXQ3L2UwN1ZnT0M4?=
 =?utf-8?B?cHNvalRRWHUxUUdqWEdkcmF2TG5rZnhQdHY5bk5hTEd6SGtKcWw3ZzRRUnVO?=
 =?utf-8?B?cjc3ZnlWbThEelN3a2pQR0ZxTXgxRlJxeDh0WDNKekQ5eVVCcGJWR1F5Zmpm?=
 =?utf-8?B?Rng4QVJRZ1JucDBidCtJOUtFMWRFVyt6V01lWEJXRWo5SVNDdGlhUFk3Y0sz?=
 =?utf-8?B?ZGw3dHFGWWtVayt0WERybWZodC9SWkxFY0lhSkNNaitNWlRHd0N6MzlmRFA4?=
 =?utf-8?B?WmUvRnlkRTFtRytQaFBZSURHS095Q3hGajFHdndSUjhNNXZFT1BvU3R6eTln?=
 =?utf-8?B?VDExR25RcE1PWDl2R0h2S2gwZDZON3gxVUJITENxV2tBNFJDQWRZdExGZ0tE?=
 =?utf-8?B?TGwxdDh5SW94QTlGbkNSeTlBR3lITmcybkdCZGhFN3BvRThOeklza0JTVU1Z?=
 =?utf-8?B?Sm1LNEovQjFvZVB6azMzaDR3U2ZiYnp5QTdHZFJidHA5L0lVZnY2VW9mR0NC?=
 =?utf-8?B?bXhZTkxHRHNtT28velVPemVDRGEzaFJUN3h5d1BzUGpnUWI5d1plM21FbThz?=
 =?utf-8?B?dmZsbUhYSkNyN0d3emhZVTR0Q2tkY3BJbGZrOEhsV3JPQXRaTGtud0UyUWpM?=
 =?utf-8?B?ME5tM0s5R1FWeG1nWFdvdlkwU2VqVkdaRmZMY1EvaFVsd0NLbXFkaVdiQ0Yw?=
 =?utf-8?B?R0FreXp4cEF2UjVnM3JhY3VkOFY1cUFja2dCckVFUFNWblludUNveW1yL2VY?=
 =?utf-8?B?YkUrLzltV1RTQi9rSFFYTHZNUXQ1bW1LUHFZekU5aWQ2alVrU3owSXVSSllC?=
 =?utf-8?B?b21xS1RWSHFkUjEvdUpoRlBySDlhSXRqRmYwYzNNb2xHbE9VdWFIMVJHR0lp?=
 =?utf-8?B?dE96OEpTRnh4R0ZUVFFVVDFBeDIvMmtOL2pWaWNXWjViem5nV2NibVpodVNM?=
 =?utf-8?B?SUdoRzBKVlg5cXJlOUlRQ3g2T09VbmRGQTI1WEVQMXptbGF0MnFJYnJZVDhv?=
 =?utf-8?B?OXVpcGtYVFExcGFCWlBTaERQVzUrOStGR08wNWVpU3ZHU2tKVzA1VTVoRlRr?=
 =?utf-8?B?SksyYmhmMW1WeW5STTY2Z2NOM0Qrc084d29hc1JjWnBZSVY0bGZ2M285S0p5?=
 =?utf-8?B?QkdUOVlNb1RPc3Jxdmx2YXEvZU14WGJ3cFEvV1dTblE5Snc0L1pkWDA1bkVS?=
 =?utf-8?B?VTcva2ViVzQvNldrNFBpSmQrNHpNU1ZyRGdDL09JYXJtK0NjbDZSalkyN0s4?=
 =?utf-8?B?eXJTOWNDU0VHOWdOWU4za2JqN0E0M2c4ZzJObUVLZDhTd2Q0a0hXQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f9e86987-bfe1-4c5c-1709-08df5c4dc4fe
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:55:19.8265
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DtJObXnatpw6P5KEb/5JaU6eWBwKUkZ2JnYirGbdK7iqU0HMYQNpdTClRvQxSY3G
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7498



On 12/14/26 20:34, Doug Anderson wrote:
> Hi,
> 
> On Mon, Dec 14, 2026 at 3:13 AM Konrad Dybcio
> <konrad.dybcio@oss.qualcomm.com> wrote:
>>
>> On 11/30/26 11:48 PM, Doug Anderson wrote:
>>> Konrad,
>>>
>>> On Fri, Nov 27, 2026 at 4:13 AM Konrad Dybcio
>>> <konrad.dybcio@oss.qualcomm.com> wrote:
>>>>
>>>> On 11/13/26 10:09 PM, Douglas Anderson wrote:
>>>>> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
>>>>> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
>>>>> FIT image to be built with:
>>>>>
>>>>>    make \
>>>>>      FIT_CONFIG=qcom/sc7180-trogdor.fitconfig \
>>>>>      FIT_COMPRESSION=lz4 \
>>>>>      FIT_FACTOR_DTBS=1 \
>>>>>      image.fit
>>>>>
>>>>> Having an in-tree `.fitconfig` configuration file for Trogdor produces a
>>>>> FIT image matching what downstream ChromeOS build scripts
>>>>> programmatically generate, makes it easy to use `fdtfactor` on the
>>>>> Trogdor kernel image, serves as a template for future Chromebooks (which
>>>>> could encode board/SKU matching metadata in configuration match subnodes
>>>>> rather than combinatorial `compatible` strings), and helps community
>>>>> users building upstream kernels for `sc7180-trogdor` devices.
>>>>>
>>>>> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>>>>> ---
>>>>
>>>> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>>
>>> Thanks for the Ack! One thing I just realized is that I messed up and
>>> totally disregarded Michal's feedback from v1 [1], where he said:
>>>
>>>> I would consider in this case to put it to any folder. There are a lot of
>>>> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMHO better
>>>> structure.
>>>
>>> I don't have a strong opinion either way. Do you? If I put it in a
>>> sub-folder, do you have an opinion of what you'd like it called?
>>
>> I'm not quite sure what's the subfolder supposed to do here - just
>> hold the ITS file?
> 
> I think so? Maybe Michal would want to clarify?

Yes. Just its files. But up2you.

Thanks,
Michal


