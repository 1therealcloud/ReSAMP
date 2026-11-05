.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_872618:byte
public sub_793005
public loc_793022
public loc_793027
public loc_79303c
public loc_79303f
public loc_793046
public loc_793050
public loc_793052
public loc_79305b
public loc_79305d
.text segment byte public use32 'CODE'
sub_793005:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [eax]
sub ecx, 0
je short loc_793046
dec ecx
je short loc_79303c
dec ecx
je short loc_793027
dec ecx
je short loc_793022
mov eax, 080004005h
jmp short loc_79305d
loc_793022:
fld qword ptr [eax + 8]
jmp short loc_79303f
loc_793027:
mov eax, dword ptr [eax + 8]
test eax, eax
mov dword ptr [ebp + 0Ch], eax
fild dword ptr [ebp + 0Ch]
jge short loc_79303f
fadd qword ptr ds:[unk_872618]
jmp short loc_79303f
loc_79303c:
fild dword ptr [eax + 8]
loc_79303f:
mov eax, dword ptr [ebp + 8]
fstp qword ptr [eax]
jmp short loc_79305b
loc_793046:
cmp dword ptr [eax + 8], 0
je short loc_793050
fld1
jmp short loc_793052
loc_793050:
fldz
loc_793052:
mov eax, dword ptr [ebp + 8]
fld st(0)
fstp qword ptr [eax]
fstp st(0)
loc_79305b:
xor eax, eax
loc_79305d:
pop ebp
ret 0Ch
.text ends
end
