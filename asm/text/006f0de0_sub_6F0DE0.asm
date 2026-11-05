.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fMinusOne:byte
extern fOne:byte
public _sub_6F0DE0
public loc_6f0df7
public loc_6f0e15
.text segment byte public use32 'CODE'
_sub_6F0DE0:
mov eax, dword ptr [esp + 4]
fld dword ptr ds:[fMinusOne]
cmp byte ptr [eax], 0
je short loc_6f0df7
fstp st(0)
fld dword ptr ds:[fOne]
loc_6f0df7:
cmp byte ptr [ecx + 063Ch], 4
jne short loc_6f0e15
mov eax, dword ptr [ecx + 0384h]
fadd dword ptr [eax + 0A0h]
fstp dword ptr [eax + 0A0h]
ret 4
loc_6f0e15:
fstp st(0)
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
