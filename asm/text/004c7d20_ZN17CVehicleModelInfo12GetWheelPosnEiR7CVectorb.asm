.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixCreatev:near
extern _Z15RwMatrixDestroyP11RwMatrixTag:near
extern _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType:near
extern _ZN15CClumpModelInfo14GetFrameFromIdEP7RpClumpi:near
extern unk_8a7770:byte
public _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
public loc_4c7d70
public loc_4c7d86
public loc_4c7dad
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb:
mov eax, dword ptr [esp + 4]
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [eax*4 + unk_8a7770]
mov edx, dword ptr [esi + 01Ch]
push ecx
push edx
call near ptr _ZN15CClumpModelInfo14GetFrameFromIdEP7RpClumpi
mov ebp, eax
mov eax, dword ptr [esi + 03Ch]
add esp, 8
cmp eax, 4
jne short loc_4c7dad
mov al, byte ptr [esp + 014h]
test al, al
jne short loc_4c7dad
push ebx
push edi
call near ptr _Z14RwMatrixCreatev
mov ebx, eax
lea esi, [ebp + 010h]
mov ecx, 010h
mov edi, ebx
rep movsd
mov esi, dword ptr [ebp + 4]
test esi, esi
je short loc_4c7d86
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4c7d70:
push 2
lea eax, [esi + 010h]
push eax
push ebx
call near ptr _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType
mov esi, dword ptr [esi + 4]
add esp, 0Ch
test esi, esi
jne short loc_4c7d70
loc_4c7d86:
mov edx, dword ptr [esp + 018h]
lea ecx, [ebx + 030h]
mov eax, dword ptr [ecx]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
mov ecx, dword ptr [ecx + 8]
push ebx
mov dword ptr [edx + 8], ecx
call near ptr _Z15RwMatrixDestroyP11RwMatrixTag
add esp, 4
pop edi
pop ebx
pop esi
pop ebp
ret 0Ch
loc_4c7dad:
mov edx, dword ptr [ebp + 040h]
mov eax, dword ptr [esp + 010h]
mov dword ptr [eax], edx
mov ecx, dword ptr [ebp + 044h]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [ebp + 048h]
pop esi
mov dword ptr [eax + 8], edx
pop ebp
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
