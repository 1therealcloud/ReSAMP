.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern sub_690cc0:near
public CTask_870AB8__m18
public loc_692e75
.text segment byte public use32 'CODE'
CTask_870AB8__m18:
mov eax, dword ptr [ecx + 014h]
push eax
call near ptr sub_690cc0
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [ecx + 018h]
push eax
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 0Ch
test eax, eax
je short loc_692e75
mov dword ptr [eax + 01Ch], 0C0800000h
loc_692e75:
mov al, 1
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
