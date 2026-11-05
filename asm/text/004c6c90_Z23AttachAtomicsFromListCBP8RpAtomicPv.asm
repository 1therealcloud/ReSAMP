.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
extern _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic:near
extern _Z19RpClumpRemoveAtomicP7RpClumpP8RpAtomic:near
public _Z23AttachAtomicsFromListCBP8RpAtomicPv
.text segment byte public use32 'CODE'
_Z23AttachAtomicsFromListCBP8RpAtomicPv:
push ebx
mov ebx, dword ptr [esp + 8]
mov edx, dword ptr [ebx + 4]
push ebp
mov ebp, dword ptr [ebx + 03Ch]
push esi
push edi
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [edi]
mov esi, dword ptr [eax]
mov ecx, dword ptr [esi + 03Ch]
push edx
push esi
mov dword ptr [esp + 020h], ecx
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
mov eax, dword ptr [esp + 020h]
push esi
push eax
call near ptr _Z19RpClumpRemoveAtomicP7RpClumpP8RpAtomic
push esi
push ebp
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
mov eax, dword ptr [edi]
add esp, 018h
add eax, 4
mov dword ptr [edi], eax
pop edi
pop esi
pop ebp
mov eax, ebx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
