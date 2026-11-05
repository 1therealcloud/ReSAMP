.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16GetFrameNodeNameP7RwFrame:near
extern _ZN18CVisibilityPlugins13SetAtomicFlagEP8RpAtomict:near
extern a_dam:byte
extern a_ok:byte
extern strstr:near
public _ZN17CVehicleModelInfo19HideDamagedAtomicCBEP8RpAtomicPv
public loc_4c7758
public loc_4c777e
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo19HideDamagedAtomicCBEP8RpAtomicPv:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esi + 4]
push offset a_dam
push edi
call near ptr _Z16GetFrameNodeNameP7RwFrame
add esp, 4
push eax
call near ptr strstr
add esp, 8
test eax, eax
je short loc_4c7758
push 2
push esi
mov byte ptr [esi + 2], 0
call near ptr _ZN18CVisibilityPlugins13SetAtomicFlagEP8RpAtomict
add esp, 8
pop edi
mov eax, esi
pop esi
ret
loc_4c7758:
push offset a_ok
push edi
call near ptr _Z16GetFrameNodeNameP7RwFrame
add esp, 4
push eax
call near ptr strstr
add esp, 8
test eax, eax
je short loc_4c777e
push 1
push esi
call near ptr _ZN18CVisibilityPlugins13SetAtomicFlagEP8RpAtomict
add esp, 8
loc_4c777e:
pop edi
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
