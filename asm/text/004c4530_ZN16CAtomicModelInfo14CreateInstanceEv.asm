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
public _ZN16CAtomicModelInfo14CreateInstanceEv
public loc_4c453e
.text segment byte public use32 'CODE'
_ZN16CAtomicModelInfo14CreateInstanceEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 01Ch]
test eax, eax
jne short loc_4c453e
xor eax, eax
pop esi
ret
loc_4c453e:
push edi
mov ecx, esi
call near ptr _ZN14CBaseModelInfo6AddRefEv
mov eax, dword ptr [esi + 01Ch]
push eax
call near ptr _Z13RpAtomicCloneP8RpAtomic
mov edi, eax
call near ptr _Z13RwFrameCreatev
push eax
push edi
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
add esp, 0Ch
mov ecx, esi
call near ptr _ZN14CBaseModelInfo9RemoveRefEv
mov eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
