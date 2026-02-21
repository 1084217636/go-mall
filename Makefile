# 一键启动所有数据库
init:
	docker-compose up -d

# 一键整理依赖
tidy:
	go mod tidy

# 一键运行项目
run:
	go run main.go

# 一键清理无用容器
clean:
	docker-compose down