.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwFreeListDestroy:near
extern __rpMatFXPipelinesDestroy:near
extern unk_c9ab7c:byte
extern unk_c9ab80:byte
public _MatFXClose
public loc_810bc2
public loc_810bde
.text segment byte public use32 'CODE'
_MatFXClose:
mov eax, dword ptr ds:[unk_c9ab7c]
dec eax
mov dword ptr ds:[unk_c9ab7c], eax
jne short loc_810bc2
call near ptr __rpMatFXPipelinesDestroy
loc_810bc2:
mov eax, dword ptr ds:[unk_c9ab80]
test eax, eax
je short loc_810bde
push eax
call near ptr _RwFreeListDestroy
add esp, 4
mov dword ptr ds:[unk_c9ab80], 0
loc_810bde:
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
