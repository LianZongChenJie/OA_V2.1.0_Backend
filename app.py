import os

import uvicorn

from config.env import AppConfig
from server import create_app
from utils.log_util import logger

if __name__ != '__main__':
    app = create_app()

if __name__ == '__main__':
    logger.info(f'服务启动监听地址: {AppConfig.app_host}:{AppConfig.app_port}')
    env_file_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), f'.env.{AppConfig.app_env}')
    logger.info(f'当前运行配置文件: {env_file_path}')
    uvicorn.run(
        app='server:create_app',
        host=AppConfig.app_host,
        port=AppConfig.app_port,
        root_path=AppConfig.app_root_path,
        reload=AppConfig.app_reload,
        workers=AppConfig.app_workers,
        factory=True,
    )
