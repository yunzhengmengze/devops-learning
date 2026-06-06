#!/usr/bin/env python3
"""
服务健康检查脚本
功能：检查多个 URL 的健康状态，失败时发送告警
用法：python health_check.py
"""

import requests
import sys
from datetime import datetime

# 配置检查的服务列表
SERVICES = [
    {"name": "Flask App", "url": "http://localhost:5000/health"},
    {"name": "Nginx", "url": "http://localhost/health"},
]

TIMEOUT = 5


def check_service(service):
    """检查单个服务"""
    try:
        response = requests.get(service["url"], timeout=TIMEOUT)
        status = "✅ 健康" if response.status_code == 200 else f"❌ 异常 (状态码: {response.status_code})"
    except requests.exceptions.RequestException as e:
        status = f"❌ 异常 ({str(e)})"

    return {
        "name": service["name"],
        "url": service["url"],
        "status": status,
        "time": datetime.now().strftime("%Y-%m-%d %H:%M:%S"),
    }


def main():
    print(f"{'='*50}")
    print(f"服务健康检查 - {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    print(f"{'='*50}")

    has_error = False
    for service in SERVICES:
        result = check_service(service)
        print(f"[{result['time']}] {result['name']} ({result['url']}): {result['status']}")
        if "❌" in result["status"]:
            has_error = True

    print(f"{'='*50}")

    # 如果有异常，退出码非 0（方便脚本/Jenkins 判断）
    sys.exit(1 if has_error else 0)


if __name__ == "__main__":
    main()
