.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b76bb8:byte
extern unk_b784f8:byte
public _ZN6CRopes8FindRopeEj
public loc_556010
public loc_55601b
public loc_55602d
.text segment byte public use32 'CODE'
_ZN6CRopes8FindRopeEj:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov ecx, offset unk_b76bb8
push ebx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_556010:
mov bl, byte ptr [ecx + 025h]
test bl, bl
je short loc_55601b
cmp dword ptr [ecx], edx
je short loc_55602d
loc_55601b:
add ecx, 0328h
inc eax
cmp ecx, offset unk_b784f8
jl short loc_556010
or eax, 0FFFFFFFFh
loc_55602d:
pop ebx
ret
db 090h
.text ends
end
