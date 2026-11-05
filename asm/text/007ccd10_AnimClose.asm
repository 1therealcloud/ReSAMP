.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwFreeListDestroy:near
extern unk_c97900:byte
extern unk_c9bc20:byte
public _AnimClose
public loc_7ccd36
.text segment byte public use32 'CODE'
_AnimClose:
mov eax, dword ptr ds:[unk_c9bc20]
mov dword ptr ds:[unk_c97900], 0
test eax, eax
je short loc_7ccd36
push eax
call near ptr _RwFreeListDestroy
add esp, 4
mov dword ptr ds:[unk_c9bc20], 0
loc_7ccd36:
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h
.text ends
end
