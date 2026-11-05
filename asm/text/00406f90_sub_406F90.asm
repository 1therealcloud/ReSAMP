.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
public _sub_406F90
.text segment byte public use32 'CODE'
_sub_406F90:
mov eax, dword ptr [esp + 4]
shl eax, 5
add eax, offset _ZN12CAnimManager14ms_aAnimBlocksE
ret
db 090h,090h,090h
.text ends
end
