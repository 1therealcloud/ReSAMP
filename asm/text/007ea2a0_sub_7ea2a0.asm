.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7ea2a0
public loc_7ea2d8
.text segment byte public use32 'CODE'
sub_7ea2a0:
mov eax, dword ptr [esp + 014h]
push 01Ch
push 1
mov ecx, dword ptr [eax + 028h]
push ecx
call dword ptr [eax + 020h]
add esp, 0Ch
test eax, eax
je short loc_7ea2d8
mov dl, byte ptr [esp + 4]
mov cl, byte ptr [esp + 8]
mov byte ptr [eax + 010h], dl
mov edx, dword ptr [esp + 0Ch]
mov byte ptr [eax + 011h], cl
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax], 0
mov dword ptr [eax + 014h], edx
mov dword ptr [eax + 018h], ecx
loc_7ea2d8:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
