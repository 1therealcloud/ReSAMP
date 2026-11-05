.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4f62a0
public loc_4f62f6
public loc_4f62fa
public loc_4f6300
public loc_4f630a
.text segment byte public use32 'CODE'
sub_4f62a0:
mov al, byte ptr [ecx + 0A8h]
test al, al
jne short loc_4f630a
mov al, byte ptr [ecx + 0C8h]
test al, al
je short loc_4f630a
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 010h]
mov dl, byte ptr [ecx + 042Dh]
test dl, dl
jns short loc_4f6300
mov ecx, dword ptr [esp + 4]
mov byte ptr [ecx], 1
mov eax, dword ptr [eax + 010h]
mov dl, byte ptr [eax + 036h]
and dl, 0F8h
cmp dl, 020h
je short loc_4f62fa
mov ecx, dword ptr [eax + 0514h]
test ecx, ecx
je short loc_4f62f6
cmp word ptr [eax + 022h], 01A7h
je short loc_4f62f6
mov eax, dword ptr [esp + 8]
mov byte ptr [eax], 1
ret 0Ch
loc_4f62f6:
mov ecx, dword ptr [esp + 8]
loc_4f62fa:
mov byte ptr [ecx], 0
ret 0Ch
loc_4f6300:
mov edx, dword ptr [esp + 4]
mov byte ptr [edx], 0
ret 0Ch
loc_4f630a:
mov eax, dword ptr [esp + 4]
mov byte ptr [eax], 0
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
