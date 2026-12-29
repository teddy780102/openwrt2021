#!/bin/bash
#
# Copyright (c) 2019-2020 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#

# Modify default IP
sed -i 's/192.168.6.1/192.168.2.1/g' package/base-files/files/bin/config_generate
sed -i 's/192.168.1.1/192.168.2.1/g' package/base-files/files/bin/config_generate
rm -rf  feeds/packages/net/lucky
rm -rf  feeds/luci/applications/luci-app-openclash
#rm -rf  feeds/small8/luci-app-lucky
#rm -rf  feeds/small8/lucky
git clone  https://github.com/gdy666/luci-app-lucky.git package/lucky
git -C package/lucky checkout 6a45642e369c70d8eb4ecb7aba092e2787d42dfb
git clone -b master --single-branch https://github.com/vernesong/OpenClash.git package/openclash
git -C package/openclash checkout e553e82e01c697aefbe1555261a503f425e00ccd
#rm -rf feeds/packages/lang/golang
#git clone https://github.com/sbwml/packages_lang_golang -b 22.x feeds/packages/lang/golang
