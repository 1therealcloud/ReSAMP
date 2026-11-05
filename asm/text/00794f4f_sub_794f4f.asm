.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol:near
extern unk_859ef8:byte
extern unk_87b0f8:byte
public sub_794f4f
public loc_794f6c
public loc_794f87
public loc_794f8d
public loc_794f94
public loc_794f99
public loc_794fa1
public loc_794fa8
.text segment byte public use32 'CODE'
sub_794f4f:
push ebp
mov ebp, esp
mov ecx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [ecx]
sub eax, 0
je short loc_794f99
dec eax
je short loc_794f94
dec eax
je short loc_794f94
dec eax
je short loc_794f6c
mov eax, 080004005h
jmp short loc_794fa8
loc_794f6c:
fld qword ptr [ecx + 8]
fcomp qword ptr ds:[unk_859ef8]
fld qword ptr [ecx + 8]
fnstsw ax
test ah, 1
jne short loc_794f87
fadd qword ptr ds:[unk_87b0f8]
jmp short loc_794f8d
loc_794f87:
fsub qword ptr ds:[unk_87b0f8]
loc_794f8d:
call near ptr __ftol
jmp short loc_794fa1
loc_794f94:
mov eax, dword ptr [ecx + 8]
jmp short loc_794fa1
loc_794f99:
xor eax, eax
cmp dword ptr [ecx + 8], eax
setne al
loc_794fa1:
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ecx], eax
xor eax, eax
loc_794fa8:
pop ebp
ret 0Ch
.text ends
end
