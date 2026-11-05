.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr4SeekEiii:near
extern _screenshotFileHandle:byte
public _Z15HDSkipInputDataP22jpeg_decompress_structl
.text segment byte public use32 'CODE'
_Z15HDSkipInputDataP22jpeg_decompress_structl:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[_screenshotFileHandle]
push 1
push eax
push ecx
call near ptr _ZN8CFileMgr4SeekEiii
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
