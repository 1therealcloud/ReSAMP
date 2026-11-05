.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RpAtomicCloneP8RpAtomic:near
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
extern _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic:near
public dummy_537290
.text segment byte public use32 'CODE'
dummy_537290:
push esi
mov esi, dword ptr [esp + 8]
push edi
push esi
call near ptr _Z13RpAtomicCloneP8RpAtomic
mov edi, eax
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 0A0h]
push ecx
push edi
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
mov edx, dword ptr [esp + 01Ch]
push edi
push edx
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
add esp, 014h
pop edi
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
