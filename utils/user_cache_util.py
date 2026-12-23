from collections.abc import Iterable

from redis.asyncio import Redis

from common.enums import RedisInitKeyConfig
from utils.log_util import logger


async def clear_user_info_cache(redis_client: Redis, user_ids: Iterable[int | str]) -> None:
    """
    清除指定用户的信息缓存（其中含权限标识），使其下次请求时重新从数据库加载最新权限。

    :param redis_client: Redis客户端
    :param user_ids: 需要清除缓存的用户id集合
    :return: None
    """
    unique_user_ids = list(dict.fromkeys(user_ids))
    if not unique_user_ids:
        return
    cache_keys = [f'{RedisInitKeyConfig.USER_INFO.key}:{user_id}' for user_id in unique_user_ids]
    try:
        await redis_client.delete(*cache_keys)
        logger.info(f'已清除用户信息缓存: {cache_keys}')
    except Exception as e:
        logger.warning(f'清除用户信息缓存失败: {e}')
