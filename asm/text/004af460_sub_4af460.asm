.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN14CBaseModelInfo11Get2dEffectEi:near
public sub_4af460
public loc_4af481
public loc_4af493
public loc_4af4a2
public loc_4af4a4
.text segment byte public use32 'CODE'
sub_4af460:
mov ecx, dword ptr [esp + 4]
movsx edx, word ptr [ecx + 022h]
push ebp
push esi
push edi
mov edi, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov cl, byte ptr [edi + 0Dh]
xor al, al
xor esi, esi
test cl, cl
jbe short loc_4af4a4
mov ebp, dword ptr [esp + 014h]
loc_4af481:
push esi
mov ecx, edi
call near ptr _ZN14CBaseModelInfo11Get2dEffectEi
cmp byte ptr [ebp + 0Ch], 3
jne short loc_4af493
cmp ebp, eax
je short loc_4af4a2
loc_4af493:
movzx eax, byte ptr [edi + 0Dh]
inc esi
cmp esi, eax
jl short loc_4af481
pop edi
pop esi
xor al, al
pop ebp
ret
loc_4af4a2:
mov al, 1
loc_4af4a4:
pop edi
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
