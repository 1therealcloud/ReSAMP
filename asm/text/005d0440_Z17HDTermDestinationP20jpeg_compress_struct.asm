.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr5WriteEiPci:near
extern _screenshotFileBuf:byte
extern _screenshotFileHandle:byte
public _Z17HDTermDestinationP20jpeg_compress_struct
public loc_5d0467
.text segment byte public use32 'CODE'
_Z17HDTermDestinationP20jpeg_compress_struct:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 018h]
mov eax, dword ptr [ecx]
sub eax, offset _screenshotFileBuf
test eax, eax
jle short loc_5d0467
mov edx, dword ptr ds:[_screenshotFileHandle]
push eax
push offset _screenshotFileBuf
push edx
call near ptr _ZN8CFileMgr5WriteEiPci
add esp, 0Ch
loc_5d0467:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
