.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern unk_c9792c:byte
extern unk_c97930:byte
public _Z20_rwStreamModuleClosePvii
public loc_7ec7fb
.text segment byte public use32 'CODE'
_Z20_rwStreamModuleClosePvii:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9792c]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
je short loc_7ec7fb
push eax
call near ptr _RwFreeListDestroy
add esp, 4
loc_7ec7fb:
mov eax, dword ptr ds:[unk_c97930]
dec eax
mov dword ptr ds:[unk_c97930], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h
.text ends
end
