.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinGeometryGetSkin:near
extern _Z14GetFirstAtomicP7RpClump:near
public _sub_4C4DC0
public loc_4c4de4
.text segment byte public use32 'CODE'
_sub_4C4DC0:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _Z14GetFirstAtomicP7RpClump
add esp, 4
test eax, eax
je short loc_4c4de4
mov ecx, dword ptr [eax + 018h]
push ecx
call near ptr RpSkinGeometryGetSkin
add esp, 4
neg eax
sbb eax, eax
neg eax
ret
loc_4c4de4:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
