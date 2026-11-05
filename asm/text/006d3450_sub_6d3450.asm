.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RpAtomicCloneP8RpAtomic:near
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
extern _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic:near
extern unk_c1cb58:byte
public sub_6d3450
public loc_6d347e
.text segment byte public use32 'CODE'
sub_6d3450:
push edi
mov edi, dword ptr [esp + 8]
cmp byte ptr [edi], 1
jne short loc_6d347e
push esi
push edi
call near ptr _Z13RpAtomicCloneP8RpAtomic
mov esi, eax
mov eax, dword ptr ds:[unk_c1cb58]
push esi
push eax
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
mov ecx, dword ptr [esp + 01Ch]
push ecx
push esi
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
add esp, 014h
pop esi
loc_6d347e:
mov eax, edi
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
