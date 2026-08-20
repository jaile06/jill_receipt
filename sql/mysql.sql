CREATE TABLE `jill_receipt` (
  `rsn` int unsigned NOT NULL auto_increment COMMENT '流水號',
  `create_date` datetime NOT NULL COMMENT '建立時間',
  `account` varchar(255) NOT NULL default '' COMMENT '入款帳戶',
  `usn` smallint unsigned NOT NULL default '0' COMMENT '補助單位編號',
  `title` text NOT NULL COMMENT '補助事由',
  `amount` int unsigned NOT NULL default '0' COMMENT '金額',
  `uid` mediumint unsigned NOT NULL default '0' COMMENT '申請人員',
  `in_date` date NOT NULL COMMENT '收入日期',
  `tax_id` varchar(255) NOT NULL default '' COMMENT '統一編號',
  `status` enum('0','1','2','3') NOT NULL COMMENT '是否製單',
  `note` varchar(300) NOT NULL default '' COMMENT '備註',
PRIMARY KEY  (`rsn`),
KEY (`uid`)
) ENGINE=MyISAM;

CREATE TABLE `jill_unit` (
  `usn` smallint unsigned NOT NULL auto_increment COMMENT '補助單位編號',
  `unit` varchar(255) NOT NULL default '' COMMENT '補助單位',
  `unit_code` varchar(255) NOT NULL default '' COMMENT '單位代碼',
  `sort` smallint unsigned NOT NULL default '0' COMMENT '排序',
PRIMARY KEY  (`usn`),
KEY (`sort`)
) ENGINE=MyISAM;

