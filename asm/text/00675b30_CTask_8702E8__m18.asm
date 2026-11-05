.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_8702E8__m18
public loc_675b48
.text segment byte public use32 'CODE'
CTask_8702E8__m18:
mov eax, dword ptr [ecx + 0Ch]
mov edx, dword ptr [eax + 01Ch]
test edx, edx
mov eax, dword ptr [esp + 4]
je short loc_675b48
mov dword ptr [eax + 0128h], 0
loc_675b48:
mov ecx, dword ptr [ecx + 8]
mov edx, dword ptr [ecx]
push esi
mov esi, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 010h]
push esi
push eax
call dword ptr [edx + 018h]
pop esi
ret 0Ch
.text ends
end
