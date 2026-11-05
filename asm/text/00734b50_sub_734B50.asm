.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpSkinGetSkinToBoneMatrices:near
extern _Z14RwMatrixInvertP11RwMatrixTagPKS_:near
public _sub_734B50
.text segment byte public use32 'CODE'
_sub_734B50:
sub esp, 040h
push esi
push edi
push eax
call near ptr _RpSkinGetSkinToBoneMatrices
mov esi, dword ptr [esp + 054h]
mov edx, dword ptr [esp + 050h]
shl esi, 6
add esi, eax
mov ecx, 010h
lea edi, [esp + 0Ch]
rep movsd
lea ecx, [esp + 0Ch]
push ecx
push edx
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
add esp, 0Ch
pop edi
pop esi
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
