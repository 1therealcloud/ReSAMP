.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5918e0
public loc_591912
.text segment byte public use32 'CODE'
sub_5918e0:
mov edx, dword ptr [ecx + 014h]
mov eax, dword ptr [esp + 4]
push esi
movzx esi, byte ptr [edx + 2]
cmp eax, esi
jge short loc_591912
movzx esi, byte ptr [edx + 3]
mov edx, dword ptr [esp + 0Ch]
cmp edx, esi
jge short loc_591912
test eax, eax
jl short loc_591912
test edx, edx
jl short loc_591912
imul eax, eax, 01Eh
add eax, edx
movzx eax, byte ptr [ecx + eax*1 + 068h]
pop esi
ret 8
loc_591912:
mov eax, 1
pop esi
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
