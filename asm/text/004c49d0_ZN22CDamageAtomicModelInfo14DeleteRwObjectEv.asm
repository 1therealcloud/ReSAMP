.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z15RpAtomicDestroyP8RpAtomic:near
extern _ZN16CAtomicModelInfo14DeleteRwObjectEv:near
public _ZN22CDamageAtomicModelInfo14DeleteRwObjectEv
public loc_4c49f5
.text segment byte public use32 'CODE'
_ZN22CDamageAtomicModelInfo14DeleteRwObjectEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 020h]
test eax, eax
je short loc_4c49f5
push edi
mov edi, dword ptr [eax + 4]
push eax
call near ptr _Z15RpAtomicDestroyP8RpAtomic
push edi
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 8
mov dword ptr [esi + 020h], 0
pop edi
loc_4c49f5:
mov ecx, esi
pop esi
jmp near ptr _ZN16CAtomicModelInfo14DeleteRwObjectEv
db 090h,090h,090h
.text ends
end
