.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr4ReadEiPci:near
extern _screenshotFileBuf:byte
extern _screenshotFileHandle:byte
public _Z17HDFillInputBufferP22jpeg_decompress_struct
public loc_5d039f
.text segment byte public use32 'CODE'
_Z17HDFillInputBufferP22jpeg_decompress_struct:
mov eax, dword ptr ds:[_screenshotFileHandle]
push 032000h
push offset _screenshotFileBuf
push eax
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 0Ch
test eax, eax
jg short loc_5d039f
xor al, al
ret
loc_5d039f:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx + 018h]
mov dword ptr [edx], offset _screenshotFileBuf
mov ecx, dword ptr [ecx + 018h]
mov dword ptr [ecx + 4], eax
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
