.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_673BA0
.text segment byte public use32 'CODE'
dummy_673BA0:
sub esp, 0Ch
push esi
mov eax, ecx
mov edx, dword ptr [eax + 040h]
lea ecx, [eax + 040h]
mov eax, dword ptr [eax + 0Ch]
lea esi, [esp + 4]
push esi
push eax
mov eax, dword ptr [esp + 020h]
push eax
call dword ptr [edx]
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 4]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 8], edx
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h
.text ends
end
