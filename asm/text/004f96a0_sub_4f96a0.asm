.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbd4c:byte
public sub_4f96a0
public loc_4f96c8
public loc_4f96d4
public loc_4f96d7
public loc_4f96e7
.text segment byte public use32 'CODE'
sub_4f96a0:
mov al, byte ptr [ecx + 080h]
mov ecx, dword ptr [ecx + 4]
sub esp, 0Ch
cmp al, 4
jne short loc_4f96c8
mov eax, dword ptr [ecx]
db 08Dh,054h,024h,00h ; lea edx, [esp]
push edx
movsx edx, word ptr ds:[unk_8cbd4c]
push edx
call dword ptr [eax + 064h]
mov ecx, dword ptr [esp + 8]
jmp short loc_4f96e7
loc_4f96c8:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_4f96d4
add eax, 030h
jmp short loc_4f96d7
loc_4f96d4:
lea eax, [ecx + 4]
loc_4f96d7:
mov ecx, dword ptr [eax]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 4], edx
mov ecx, dword ptr [eax + 8]
loc_4f96e7:
mov eax, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 4]
mov edx, eax
mov dword ptr [edx], esi
mov esi, dword ptr [esp + 8]
mov dword ptr [edx + 4], esi
mov dword ptr [edx + 8], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
