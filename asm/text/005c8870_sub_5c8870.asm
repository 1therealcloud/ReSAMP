.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5c8870
.text segment byte public use32 'CODE'
sub_5c8870:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 4]
push esi
mov esi, dword ptr [eax + 018h]
push 01000h
push 1
push eax
call dword ptr [ecx]
add esp, 0Ch
mov dword ptr [esi + 018h], eax
mov dword ptr [esi], eax
mov dword ptr [esi + 4], 01000h
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
