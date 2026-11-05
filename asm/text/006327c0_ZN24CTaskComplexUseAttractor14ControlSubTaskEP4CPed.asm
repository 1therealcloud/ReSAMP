.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CTaskComplexUseAttractor14ControlSubTaskEP4CPed
public loc_6327f8
.text segment byte public use32 'CODE'
_ZN24CTaskComplexUseAttractor14ControlSubTaskEP4CPed:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_6327f8
mov eax, dword ptr [eax + 8]
test eax, eax
je short loc_6327f8
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 4
jne short loc_6327f8
mov ecx, dword ptr [eax + 0140h]
test ch, 4
je short loc_6327f8
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [ecx]
push 0
push 0
push eax
call dword ptr [edx + 018h]
loc_6327f8:
mov eax, dword ptr [esi + 8]
pop esi
ret 4
db 090h
.text ends
end
