.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z15RpAtomicDestroyP8RpAtomic:near
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
public _sub_4C54E0
public loc_4c5502
public loc_4c550c
.text segment byte public use32 'CODE'
_sub_4C54E0:
push edi
mov edi, dword ptr [esp + 8]
test edi, edi
je short loc_4c550c
push esi
mov esi, dword ptr [edi + 4]
test esi, esi
je short loc_4c5502
push 0
push edi
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
push esi
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 0Ch
loc_4c5502:
push edi
call near ptr _Z15RpAtomicDestroyP8RpAtomic
add esp, 4
pop esi
loc_4c550c:
pop edi
ret
db 090h,090h
.text ends
end
