.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c17054:byte
public _sub_746FA0
public loc_746fce
public loc_746ffc
.text segment byte public use32 'CODE'
_sub_746FA0:
mov eax, dword ptr ds:[unk_c17054]
mov eax, dword ptr [eax + 020h]
test eax, eax
je short loc_746fce
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[unk_c17054]
mov eax, dword ptr [edx + 020h]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov edx, dword ptr ds:[unk_c17054]
mov dword ptr [edx + 020h], 0
loc_746fce:
mov eax, dword ptr ds:[unk_c17054]
mov eax, dword ptr [eax + 024h]
test eax, eax
je short loc_746ffc
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[unk_c17054]
mov eax, dword ptr [edx + 024h]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov edx, dword ptr ds:[unk_c17054]
mov dword ptr [edx + 024h], 0
loc_746ffc:
ret
db 090h,090h,090h
.text ends
end
