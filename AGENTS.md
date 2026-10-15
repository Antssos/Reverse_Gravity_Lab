# 项目工作约定

仅在用户明确要求测试时运行测试，不要在每次修改后自动跑完整五关通关测试。
未要求测试时，构建使用 `python src/tools/build_game.py --skip-runtime-check`，跳过自动启动检查；构建容量校验与素材生成照常执行。
