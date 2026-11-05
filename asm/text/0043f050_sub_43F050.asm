.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager13LinkEntryExitEP10CEntryExit:near
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
public _sub_43F050
public loc_43f07a
public loc_43f081
public loc_43f08e
public loc_43f096
.text segment byte public use32 'CODE'
_sub_43F050:
push esi
mov esi, dword ptr [esp + 8]
push 4
push 0
push esi
call near ptr _ZN17CEntryExitManager13LinkEntryExitEP10CEntryExit
add esp, 0Ch
cmp eax, -1
je short loc_43f096
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
mov edx, dword ptr [ecx + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_43f07a
xor eax, eax
jmp short loc_43f081
loc_43f07a:
mov edx, dword ptr [ecx]
imul eax, eax, 03Ch
add eax, edx
loc_43f081:
mov dword ptr [esi + 038h], eax
mov ecx, dword ptr [eax + 038h]
test ecx, ecx
jne short loc_43f08e
mov dword ptr [eax + 038h], esi
loc_43f08e:
mov byte ptr [eax + 034h], 0
mov byte ptr [eax + 035h], 018h
loc_43f096:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
