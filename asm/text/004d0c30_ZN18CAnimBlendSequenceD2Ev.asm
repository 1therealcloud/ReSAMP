.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
public _ZN18CAnimBlendSequenceD2Ev
public loc_4d0c44
.text segment byte public use32 'CODE'
_ZN18CAnimBlendSequenceD2Ev:
test byte ptr [ecx + 4], 8
jne short loc_4d0c44
mov eax, dword ptr [ecx + 8]
test eax, eax
je short loc_4d0c44
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
pop ecx
loc_4d0c44:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
