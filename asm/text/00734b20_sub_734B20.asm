.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpSkinGetSkinToBoneMatrices:near
public _sub_734B20
.text segment byte public use32 'CODE'
_sub_734B20:
push esi
push edi
push eax
call near ptr _RpSkinGetSkinToBoneMatrices
mov esi, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 010h]
shl esi, 6
add esi, eax
add esp, 4
mov ecx, 010h
rep movsd
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
