# 使用说明

按以下步骤执行：

1. 选中脚本 copy_admx_policy.bat，右键以管理员身份运行
   作用：复制 ADMX 策略文件。
   只在需要执行一次。出现 `Copy completed.`则执行成功。

2. 修改 whitelist.txt 添加白名单
   参照白名单里的百度配置。

3. 选中脚本 set_chrome_only_policy.bat，右键以管理员身份运行
   作用：设置 Chrome 的 URL 访问策略。
   出现 `Done. Please restart Chrome or open chrome://policy to verify`则执行成功。
   每次修改 whitelist.txt 后都需要执行一次。

4. 选中脚本 clear_chrome_url_policy.bat，右键以管理员身份运行
   作用：清除 Chrome 的 URL 访问策略。
   出现 `[4/4] Done.`则执行成功。
