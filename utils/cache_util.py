from common.context import RequestContext


class CacheUtil:
    """
    缓存工具类
    """

    @staticmethod
    def is_super_admin(user_id: int) -> bool:
        """
        从缓存的当前用户信息中判断指定用户是否为超级管理员

        :param user_id: 用户 ID
        :return: 是否为超级管理员
        """
        cached_user = RequestContext.get_current_user()
        return (
                cached_user.user is not None
                and cached_user.user.user_id == user_id
                and cached_user.user.user_name == 'admin'
                and cached_user.user.nick_name == '超级管理员'
        )

    @staticmethod
    def should_filter_by_owner(user_id: int | None) -> bool:
        """
        是否需要按归属人过滤数据（超级管理员返回 False，即查看全部）

        :param user_id: 用户 ID
        :return: 是否需要按归属人过滤
        """
        return not user_id or not CacheUtil.is_super_admin(user_id)
