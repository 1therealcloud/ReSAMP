.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwFreeListDestroy:near
extern unk_c9b8cc:byte
public _HAnimClose
public loc_7c473c
.text segment byte public use32 'CODE'
_HAnimClose:
mov eax, dword ptr ds:[unk_c9b8cc]
test eax, eax
je short loc_7c473c
push eax
call near ptr _RwFreeListDestroy
add esp, 4
mov dword ptr ds:[unk_c9b8cc], 0
loc_7c473c:
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
