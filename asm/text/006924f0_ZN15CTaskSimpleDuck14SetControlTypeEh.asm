.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN15CTaskSimpleDuck14SetControlTypeEh
public loc_69250c
public loc_692520
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleDuck14SetControlTypeEh:
mov al, byte ptr [ecx + 018h]
test al, al
jne short loc_692520
mov al, byte ptr [ecx + 019h]
test al, al
jne short loc_692520
mov al, byte ptr [esp + 4]
cmp al, 4
jne short loc_69250c
mov word ptr [ecx + 0Ch], 0
loc_69250c:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov byte ptr [ecx + 024h], al
mov al, 1
mov dword ptr [ecx + 8], edx
mov byte ptr [ecx + 01Bh], al
ret 4
loc_692520:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
