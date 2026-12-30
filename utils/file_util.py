import os
import uuid
from datetime import datetime
from fastapi import UploadFile
from typing import Tuple

# ==================== 简历附件配置 ====================
# 简历文件存储配置
RESUME_ALLOWED_EXTENSIONS = {"pdf", "docx", "doc", "txt", "png", "jpg", "jpeg"}

def allowed_resume_file(filename: str) -> bool:
    """检查简历文件扩展名是否合法"""
    return '.' in filename and filename.rsplit('.', 1)[1].lower() in RESUME_ALLOWED_EXTENSIONS


def get_resume_upload_dir() -> str:
    """
    获取简历附件存储根目录
    :return: 简历附件存储根目录（<UPLOAD_BASE_DIR>/uploads/resume_attachments）绝对路径
    """
    return os.path.join(get_uploads_dir(), "resume_attachments")


def generate_resume_file_path(filename: str) -> Tuple[str, str]:
    """
    生成简历文件存储路径
    :param filename: 原始文件名
    :return: 相对路径、绝对路径
    """
    date_dir = datetime.now().strftime("%Y%m%d")
    save_dir = os.path.join(get_resume_upload_dir(), date_dir)
    os.makedirs(save_dir, exist_ok=True)

    file_ext = get_file_ext(filename)
    unique_filename = f"{uuid.uuid4()}.{file_ext}" if file_ext else str(uuid.uuid4())

    relative_path = os.path.join(date_dir, unique_filename)
    absolute_path = os.path.join(save_dir, unique_filename)

    return relative_path, absolute_path


# ==================== 上传根目录配置 ====================
def get_uploads_dir() -> str:
    """
    获取上传文件根目录
    默认使用程序运行目录下的 uploads，可通过 .env 中 UPLOAD_BASE_DIR 指定根目录
    :return: 上传文件根目录（<UPLOAD_BASE_DIR>/uploads）绝对路径
    """
    base_dir = (os.environ.get('UPLOAD_BASE_DIR') or '').strip() or os.getcwd()
    return os.path.join(os.path.abspath(base_dir), 'uploads')


# ==================== 招投标附件配置 ====================
# 文件存储配置（可放到配置文件中）
ALLOWED_EXTENSIONS = {"jpg", "jpeg", "png", "pdf", "docx", "doc", "xlsx", "xls", "zip", "rar"}


def get_tender_upload_dir() -> str:
    """
    获取招投标附件存储根目录
    :return: 招投标附件存储根目录（<UPLOAD_BASE_DIR>/uploads/tender_attachments）绝对路径
    """
    return os.path.join(get_uploads_dir(), "tender_attachments")

# ==================== 销售合同附件配置 ====================
CONTRACT_UPLOAD_SUB_DIR = "tender_attachments"
CONTRACT_ALLOWED_EXTENSIONS = {"jpg", "jpeg", "png", "pdf", "docx", "doc", "xlsx", "xls", "zip", "rar"}


def get_contract_upload_dir() -> str:
    """
    获取销售合同附件存储根目录
    :return: 合同附件存储根目录（<UPLOAD_BASE_DIR>/uploads/tender_attachments）绝对路径
    """
    return os.path.join(get_uploads_dir(), CONTRACT_UPLOAD_SUB_DIR)

def allowed_file(filename: str) -> bool:
    """检查文件扩展名是否合法"""
    return '.' in filename and filename.rsplit('.', 1)[1].lower() in ALLOWED_EXTENSIONS

def get_file_ext(filename: str) -> str:
    """获取文件扩展名（小写）"""
    return filename.rsplit('.', 1)[1].lower() if '.' in filename else ''

def generate_file_path(project_tender_id: int, filename: str) -> Tuple[str, str]:
    """
    生成文件存储路径（带投标ID）
    :param project_tender_id: 投标ID
    :param filename: 原始文件名
    :return: 相对路径、绝对路径
    """
    # 创建日期目录
    date_dir = datetime.now().strftime("%Y%m%d")
    save_dir = os.path.join(get_tender_upload_dir(), str(project_tender_id), date_dir)
    os.makedirs(save_dir, exist_ok=True)

    # 生成唯一文件名（避免重复）
    file_ext = get_file_ext(filename)
    unique_filename = f"{uuid.uuid4()}.{file_ext}" if file_ext else str(uuid.uuid4())

    # 相对路径（存储到数据库）和绝对路径（实际存储）
    relative_path = os.path.join(str(project_tender_id), date_dir, unique_filename)
    absolute_path = os.path.join(save_dir, unique_filename)

    return relative_path, absolute_path


def generate_file_path_without_id(filename: str) -> Tuple[str, str]:
    """
    生成文件存储路径（不带投标ID，用于预上传）
    :param filename: 原始文件名
    :return: 相对路径、绝对路径
    """
    # 创建日期目录
    date_dir = datetime.now().strftime("%Y%m%d")
    save_dir = os.path.join(get_tender_upload_dir(), "temp", date_dir)
    os.makedirs(save_dir, exist_ok=True)

    # 生成唯一文件名（避免重复）
    file_ext = get_file_ext(filename)
    unique_filename = f"{uuid.uuid4()}.{file_ext}" if file_ext else str(uuid.uuid4())

    # 相对路径（存储到数据库）和绝对路径（实际存储）
    relative_path = os.path.join("temp", date_dir, unique_filename)
    absolute_path = os.path.join(save_dir, unique_filename)

    return relative_path, absolute_path

async def save_upload_file(file: UploadFile, file_path: str) -> int:
    """
    保存上传的文件到指定路径
    :param file: 上传的文件对象
    :param file_path: 存储绝对路径
    :return: 文件大小（字节）
    """
    file_size = 0
    with open(file_path, "wb") as f:
        while chunk := await file.read(1024 * 1024):  # 按1MB分块读取
            f.write(chunk)
            file_size += len(chunk)
    return file_size


# ==================== 销售合同附件相关函数 ====================

def allowed_contract_file(filename: str) -> bool:
    """检查文件扩展名是否合法（销售合同附件）"""
    return '.' in filename and filename.rsplit('.', 1)[1].lower() in CONTRACT_ALLOWED_EXTENSIONS


def generate_contract_file_path(contract_id: int, filename: str) -> Tuple[str, str]:
    """
    生成文件存储路径（带合同ID）
    :param contract_id: 合同ID
    :param filename: 原始文件名
    :return: 相对路径、绝对路径
    """
    # 创建日期目录
    date_dir = datetime.now().strftime("%Y%m%d")
    upload_dir = get_contract_upload_dir()
    save_dir = os.path.join(upload_dir, str(contract_id), date_dir)
    os.makedirs(save_dir, exist_ok=True)

    # 生成唯一文件名（避免重复）
    file_ext = get_file_ext(filename)
    unique_filename = f"{uuid.uuid4()}.{file_ext}" if file_ext else str(uuid.uuid4())

    # 相对路径（存储到数据库）和绝对路径（实际存储）
    relative_path = os.path.join(str(contract_id), date_dir, unique_filename)
    absolute_path = os.path.join(save_dir, unique_filename)

    return relative_path, absolute_path


def generate_contract_file_path_without_id(filename: str) -> Tuple[str, str]:
    """
    生成文件存储路径（不带合同ID，用于预上传）
    :param filename: 原始文件名
    :return: 相对路径、绝对路径
    """
    # 创建日期目录
    date_dir = datetime.now().strftime("%Y%m%d")
    upload_dir = get_contract_upload_dir()
    save_dir = os.path.join(upload_dir, "temp", date_dir)
    os.makedirs(save_dir, exist_ok=True)

    # 生成唯一文件名（避免重复）
    file_ext = get_file_ext(filename)
    unique_filename = f"{uuid.uuid4()}.{file_ext}" if file_ext else str(uuid.uuid4())

    # 相对路径（存储到数据库）和绝对路径（实际存储）
    relative_path = os.path.join("temp", date_dir, unique_filename)
    absolute_path = os.path.join(save_dir, unique_filename)

    return relative_path, absolute_path