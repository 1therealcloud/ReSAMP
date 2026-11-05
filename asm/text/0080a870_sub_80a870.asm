.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9a6f8:byte
public sub_80a870
public loc_80a891
.text segment byte public use32 'CODE'
sub_80a870:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_80a891
mov ecx, dword ptr ds:[unk_c9a6f8]
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 8
loc_80a891:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
