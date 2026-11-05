.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c17054:byte
public DInput8_GetMouseState
public loc_746ee2
public loc_746f24
public loc_746f3a
public loc_746f60
.text segment byte public use32 'CODE'
DInput8_GetMouseState:
mov eax, dword ptr ds:[unk_c17054]
mov ecx, dword ptr [eax + 01Ch]
test ecx, ecx
jne short loc_746ee2
mov eax, 1
ret
loc_746ee2:
push esi
mov esi, dword ptr [esp + 8]
xor ecx, ecx
mov edx, esi
mov dword ptr [edx], ecx
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], ecx
mov dword ptr [edx + 0Ch], ecx
mov dword ptr [edx + 010h], ecx
mov eax, dword ptr ds:[unk_c17054]
mov eax, dword ptr [eax + 01Ch]
mov ecx, dword ptr [eax]
push esi
push 014h
push eax
call dword ptr [ecx + 024h]
test eax, eax
jge short loc_746f60
mov edx, dword ptr ds:[unk_c17054]
mov eax, dword ptr [edx + 01Ch]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 01Ch]
cmp eax, 08007001Eh
jne short loc_746f3a
loc_746f24:
mov edx, dword ptr ds:[unk_c17054]
mov eax, dword ptr [edx + 01Ch]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 01Ch]
cmp eax, 08007001Eh
je short loc_746f24
loc_746f3a:
xor edx, edx
mov eax, esi
mov dword ptr [eax], edx
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], edx
mov dword ptr [eax + 0Ch], edx
mov dword ptr [eax + 010h], edx
mov ecx, dword ptr ds:[unk_c17054]
mov eax, dword ptr [ecx + 01Ch]
mov edx, dword ptr [eax]
push esi
push 014h
push eax
call dword ptr [edx + 024h]
pop esi
ret
loc_746f60:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
