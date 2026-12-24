# 可选：用 pywebview 打包为单个 exe（依赖 Windows 自带的 WebView2 运行时）
import os
import sys
import webview

def app_dir():
    # 打包后取 exe 所在目录，便于数据保存在程序旁边
    if getattr(sys, 'frozen', False):
        return os.path.dirname(sys.executable)
    return os.path.dirname(os.path.abspath(__file__))

def resource_dir():
    # PyInstaller 解压临时目录或源码目录
    return getattr(sys, '_MEIPASS', os.path.dirname(os.path.abspath(__file__)))

def main():
    data_dir = os.path.join(app_dir(), 'data')
    os.makedirs(data_dir, exist_ok=True)
    html = os.path.join(resource_dir(), 'app', '刀具系统.html')
    webview.create_window('硬质合金刀具库与 3D 预览系统', html,
                          width=1280, height=860, min_size=(390, 640))
    webview.start(storage_path=data_dir)

if __name__ == '__main__':
    main()
