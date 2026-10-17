const vscode = require('vscode');
const path = require('path');
const fs = require('fs');
const { spawn } = require('child_process');

function activate(context) {
  context.subscriptions.push(vscode.commands.registerCommand('gamejam.pico8.run', async () => {
    const editor = vscode.window.activeTextEditor;
    const currentCart = editor && editor.document.uri.scheme === 'file' && path.extname(editor.document.fileName).toLowerCase() === '.p8';
    if (!vscode.workspace.isTrusted) {
      vscode.window.showErrorMessage('请先确认信任此项目，然后运行卡带。');
      return;
    }
    const folder = (editor && vscode.workspace.getWorkspaceFolder(editor.document.uri)) ||
      (vscode.workspace.workspaceFolders || []).find(item => fs.existsSync(path.join(item.uri.fsPath, 'src', 'carts', 'practice.p8')));
    if (!folder) {
      vscode.window.showErrorMessage('请在 VS Code 中打开 GameJam 文件夹。');
      return;
    }
    const executable = process.env.PICO8_EXE || path.join(folder.uri.fsPath, 'pico-8', 'pico8.exe');
    if (!fs.existsSync(executable)) {
      vscode.window.showErrorMessage('当前项目中没有找到 pico-8/pico8.exe。请打开 GameJam 根目录。');
      return;
    }
    if (!(await vscode.workspace.saveAll(false))) return;
    const filename = currentCart ? editor.document.fileName : path.join(folder.uri.fsPath, 'src', 'carts', 'practice.p8');
    if (!fs.existsSync(filename)) {
      vscode.window.showErrorMessage('没有找到游戏卡带，请先构建完整游戏。');
      return;
    }
    const child = spawn(executable, ['-windowed', '1', '-width', '640', '-height', '640', '-run', path.basename(filename)], {
      cwd: path.dirname(filename), detached: true, stdio: 'ignore', windowsHide: false
    });
    child.on('error', error => vscode.window.showErrorMessage('PICO-8 启动失败：' + error.message));
    child.unref();
  }));
}
exports.activate = activate;
