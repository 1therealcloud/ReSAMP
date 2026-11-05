.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol:near
extern unk_859ef8:byte
extern unk_872618:byte
extern unk_87b0f8:byte
public sub_794e2a
public loc_794e5f
public loc_794e63
public loc_794e70
public loc_794e78
public loc_794e7c
public loc_794e94
public loc_794ea9
public loc_794eae
public loc_794ebc
public loc_794ec4
public loc_794eca
public loc_794ed1
public loc_794ed6
public loc_794f03
public loc_794f0b
public loc_794f10
public loc_794f22
public loc_794f29
public loc_794f38
public loc_794f3d
public loc_794f48
public loc_794f4a
.text segment byte public use32 'CODE'
sub_794e2a:
push ebp
mov ebp, esp
push esi
mov esi, dword ptr [ebp + 8]
mov ecx, dword ptr [esi]
xor edx, edx
sub ecx, edx
je near ptr loc_794f10
dec ecx
je near ptr loc_794ed6
dec ecx
je near ptr loc_794ed6
dec ecx
mov eax, dword ptr [ebp + 0Ch]
je short loc_794e7c
dec ecx
push 4
pop edx
je short loc_794e5f
dec ecx
je short loc_794e63
jmp near ptr loc_794f22
loc_794e5f:
cmp dword ptr [eax], edx
je short loc_794e70
loc_794e63:
mov ecx, dword ptr [eax]
sub ecx, edx
je short loc_794e78
dec ecx
jne near ptr loc_794f22
loc_794e70:
mov eax, dword ptr [eax + 8]
jmp near ptr loc_794f0b
loc_794e78:
mov dword ptr [esi], edx
jmp short loc_794e70
loc_794e7c:
mov ecx, dword ptr [eax]
sub ecx, edx
je short loc_794eae
dec ecx
je short loc_794ea9
dec ecx
je short loc_794e94
dec ecx
jne near ptr loc_794f22
fld qword ptr [eax + 8]
jmp short loc_794ebc
loc_794e94:
mov eax, dword ptr [eax + 8]
test eax, eax
mov dword ptr [ebp + 0Ch], eax
fild dword ptr [ebp + 0Ch]
jge short loc_794ebc
fadd qword ptr ds:[unk_872618]
jmp short loc_794ebc
loc_794ea9:
fild dword ptr [eax + 8]
jmp short loc_794ebc
loc_794eae:
xor ecx, ecx
cmp dword ptr [eax + 8], edx
setne cl
mov dword ptr [ebp + 0Ch], ecx
fild dword ptr [ebp + 0Ch]
loc_794ebc:
fstp qword ptr [esi + 8]
jmp near ptr loc_794f48
loc_794ec4:
fsub qword ptr ds:[unk_87b0f8]
loc_794eca:
call near ptr __ftol
jmp short loc_794f0b
loc_794ed1:
mov eax, dword ptr [ecx + 8]
jmp short loc_794f0b
loc_794ed6:
mov ecx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [ecx]
sub eax, edx
je short loc_794f03
dec eax
je short loc_794ed1
dec eax
je short loc_794ed1
dec eax
jne short loc_794f22
fld qword ptr [ecx + 8]
fcomp qword ptr ds:[unk_859ef8]
fld qword ptr [ecx + 8]
fnstsw ax
test ah, 1
jne short loc_794ec4
fadd qword ptr ds:[unk_87b0f8]
jmp short loc_794eca
loc_794f03:
xor eax, eax
cmp dword ptr [ecx + 8], edx
setne al
loc_794f0b:
mov dword ptr [esi + 8], eax
jmp short loc_794f48
loc_794f10:
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [eax]
sub ecx, edx
je short loc_794f3d
dec ecx
je short loc_794f3d
dec ecx
je short loc_794f3d
dec ecx
je short loc_794f29
loc_794f22:
mov eax, 080004005h
jmp short loc_794f4a
loc_794f29:
fldz
fcomp qword ptr [eax + 8]
fnstsw ax
test ah, 044h
jnp short loc_794f38
xor edx, edx
inc edx
loc_794f38:
mov dword ptr [esi + 8], edx
jmp short loc_794f48
loc_794f3d:
xor ecx, ecx
cmp dword ptr [eax + 8], edx
setne cl
mov dword ptr [esi + 8], ecx
loc_794f48:
xor eax, eax
loc_794f4a:
pop esi
pop ebp
ret 0Ch
.text ends
end
