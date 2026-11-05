.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern unk_c979bc:byte
extern unk_c979c0:byte
public __rwMatrixClose
public loc_7f168d
.text segment byte public use32 'CODE'
__rwMatrixClose:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c979bc]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
je short loc_7f168d
push eax
call near ptr _RwFreeListDestroy
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c979bc]
add esp, 4
mov dword ptr [eax + edx*1], 0
loc_7f168d:
mov eax, dword ptr ds:[unk_c979c0]
dec eax
mov dword ptr ds:[unk_c979c0], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h
.text ends
end
