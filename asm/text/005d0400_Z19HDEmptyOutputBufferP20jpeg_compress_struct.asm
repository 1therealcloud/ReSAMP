.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr5WriteEiPci:near
extern _screenshotFileBuf:byte
extern _screenshotFileHandle:byte
public _Z19HDEmptyOutputBufferP20jpeg_compress_struct
.text segment byte public use32 'CODE'
_Z19HDEmptyOutputBufferP20jpeg_compress_struct:
mov eax, dword ptr ds:[_screenshotFileHandle]
push 032000h
push offset _screenshotFileBuf
push eax
call near ptr _ZN8CFileMgr5WriteEiPci
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + 018h]
mov dword ptr [ecx], offset _screenshotFileBuf
mov edx, dword ptr [eax + 018h]
add esp, 0Ch
mov dword ptr [edx + 4], 032000h
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
