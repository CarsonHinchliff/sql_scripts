/****** SSMS 的 SelectTopNRows 命令的脚本  ******/
SELECT TOP (1000) [user_id]
      ,[user_name]
      ,[password]
      ,[user_icon]
      ,[real_name]
      ,[age]
      ,[state]
      ,[view_type]
  FROM [zx_sp_2022].[dbo].[system_users]

  truncate table zx_sp_2022.dbo.system_users

  insert into zx_sp_2022.dbo.system_users
  (user_name, password, user_icon, real_name, age, state, view_type)
SELECT TOP (1000) 
--[user_id]
      [user_name]
      ,[password]
      ,[user_icon]
	        ,[real_name]
      ,[age]
      ,[state]
	  , 1 
  FROM [gzz_sp].[dbo].[sys_user_info]


--/****** SSMS 的 SelectTopNRows 命令的脚本  ******/
  --truncate table zx_sp_2022.dbo.menus
--insert into zx_sp_2022.dbo.menus
--(menu_header, target_view, parent_id, menu_icon, [index], menu_type, state)
--SELECT TOP (1000) 
----[menu_id]
----      ,
--	  [menu_header]
--      ,[target_view]
--      ,[parent_id]
--      ,[menu_icon]
--      ,[index]
--      ,[menu_type]
--      ,[state]
--  FROM [gzz_sp].[dbo].[menus]


--/****** SSMS 的 SelectTopNRows 命令的脚本  ******/
  --truncate table zx_sp_2022.dbo.roles
--insert into zx_sp_2022.dbo.roles(role_name, state)
--SELECT TOP (1000) 
----[role_id]
----      ,
--	  [role_name]
--      ,[state]
--  FROM [gzz_sp].[dbo].[roles]



--/****** SSMS 的 SelectTopNRows 命令的脚本  ******/
  --truncate table zx_sp_2022.dbo.role_menu
--insert into zx_sp_2022.dbo.role_menu
--SELECT TOP (1000) [role_id]
--      ,[menu_id]
--  FROM [gzz_sp].[dbo].[role_menu]


--/****** SSMS 的 SelectTopNRows 命令的脚本  ******/
  --truncate table zx_sp_2022.dbo.user_role
--insert into zx_sp_2022.dbo.user_role
--SELECT TOP (1000) [user_id]
--      ,[role_id]
--  FROM [gzz_sp].[dbo].[user_role]