.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RpAtomicCloneP8RpAtomic:near
extern _Z13RwFrameCreatev:near
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
extern _ZN14CBaseModelInfo6AddRefEv:near
extern _ZN14CBaseModelInfo9RemoveRefEv:near
public _ZN16CAtomicModelInfo14CreateInstanceEP11RwMatrixTag
public loc_4c44e0
.text segment byte public use32 'CODE'
_ZN16CAtomicModelInfo14CreateInstanceEP11RwMatrixTag:
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 01Ch]
test eax, eax
jne short loc_4c44e0
xor eax, eax
pop ebx
ret 4
loc_4c44e0:
push ebp
push esi
push edi
mov ecx, ebx
call near ptr _ZN14CBaseModelInfo6AddRefEv
mov eax, dword ptr [ebx + 01Ch]
push eax
call near ptr _Z13RpAtomicCloneP8RpAtomic
mov ebp, eax
call near ptr _Z13RwFrameCreatev
mov esi, dword ptr [esp + 018h]
push eax
lea edi, [eax + 010h]
mov ecx, 010h
push ebp
rep movsd
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
add esp, 0Ch
mov ecx, ebx
call near ptr _ZN14CBaseModelInfo9RemoveRefEv
pop edi
pop esi
mov eax, ebp
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
