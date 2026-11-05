.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CAEDataStream4SeekEli:near
public _vorbisSeekCB
public loc_5025bc
.text segment byte public use32 'CODE'
_vorbisSeekCB:
mov ecx, dword ptr [esp + 4]
test ecx, ecx
jne short loc_5025bc
or eax, 0FFFFFFFFh
ret
loc_5025bc:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 8]
push eax
push edx
call near ptr _ZN13CAEDataStream4SeekEli
ret
db 090h,090h,090h,090h
.text ends
end
