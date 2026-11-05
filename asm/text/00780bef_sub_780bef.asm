.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_780bef
public loc_780c09
.text segment byte public use32 'CODE'
sub_780bef:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 4]
cmp eax, 1
push esi
lea esi, [eax - 1]
mov dword ptr [ecx + 4], esi
jne short loc_780c09
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax + 014h]
loc_780c09:
mov eax, esi
pop esi
ret 4
.text ends
end
