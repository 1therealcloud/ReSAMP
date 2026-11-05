.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7bd3e1:near
extern sub_7c045d:near
extern sub_7c15ea:near
extern sub_7c1675:near
extern unk_881cc0:byte
extern unk_881cc8:byte
extern unk_881cd8:byte
public sub_7c1bef
public loc_7c1c2c
public loc_7c1c37
public loc_7c1c3a
public loc_7c1c3d
public loc_7c1c41
public loc_7c1c44
public loc_7c1c47
public loc_7c1c48
public loc_7c1c4b
public loc_7c1c5b
public loc_7c1c68
public loc_7c1c72
public loc_7c1d0b
public loc_7c1d12
public loc_7c1d21
.text segment byte public use32 'CODE'
sub_7c1bef:
push ebp
mov ebp, esp
sub esp, 040h
mov ecx, dword ptr [ebp + 01Ch]
xor eax, eax
push ebx
mov ebx, dword ptr [ebp + 014h]
push esi
xor esi, esi
cmp ecx, esi
setne al
xor edx, edx
push edi
mov edi, dword ptr [ebp + 018h]
shl eax, 1
cmp edi, esi
setne dl
or eax, edx
xor edx, edx
shl eax, 1
cmp ebx, esi
setne dl
or eax, edx
cmp eax, 7
db 077h,04Dh ; ja 0x7c1c72
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7c1d21]
dd offset loc_7c1d21
loc_7c1c2c:
lea eax, [ebp - 040h]
push eax
call near ptr sub_7bd3e1
jmp short loc_7c1c72
loc_7c1c37:
push ebx
jmp short loc_7c1c68
loc_7c1c3a:
push edi
jmp short loc_7c1c68
loc_7c1c3d:
push ebx
push edi
jmp short loc_7c1c5b
loc_7c1c41:
push ecx
jmp short loc_7c1c68
loc_7c1c44:
push ebx
jmp short loc_7c1c48
loc_7c1c47:
push edi
loc_7c1c48:
push ecx
jmp short loc_7c1c5b
loc_7c1c4b:
push edi
push ecx
lea eax, [ebp - 040h]
push eax
call near ptr sub_7c1675
push ebx
lea eax, [ebp - 040h]
push eax
loc_7c1c5b:
lea eax, [ebp - 040h]
push eax
call near ptr sub_7c1675
lea eax, [ebp - 040h]
push eax
loc_7c1c68:
lea eax, [ebp - 040h]
push esi
push eax
call near ptr sub_7c045d
loc_7c1c72:
cmp dword ptr [ebp + 010h], esi
pop edi
pop esi
pop ebx
je near ptr loc_7c1d0b
femms
mov eax, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [ebp + 8]
movq mm1, qword ptr [eax]
movq mm2, qword ptr [eax + 8]
movq mm0, qword ptr [ecx]
pi2fd mm1, mm1
movq mm4, qword ptr [eax + 010h]
pi2fd mm2, mm2
movq mm3, mm2
punpckhdq mm3, mm3
pfrcp mm5, mm2
pfrcp mm3, mm3
pfsub mm0, mm1
punpckldq mm5, mm3
pfrcpit1 mm2, mm5
movd mm3, dword ptr [ecx + 8]
pfrcpit2 mm2, mm5
pfmul mm2, qword ptr ds:[unk_881cd8]
movq mm5, mm4
pfmul mm0, mm2
punpckhdq mm5, mm5
pfsub mm0, qword ptr ds:[unk_881cc8]
pfsub mm5, mm4
pfrcp mm6, mm5
pxor mm0, qword ptr ds:[unk_881cc0]
pfrcpit1 mm5, mm6
pfrcpit2 mm5, mm6
pfsub mm3, mm4
pfmul mm3, mm5
movq qword ptr [edx], mm0
movd dword ptr [edx + 8], mm3
femms
lea eax, [ebp - 040h]
push eax
push dword ptr [ebp + 8]
jmp short loc_7c1d12
loc_7c1d0b:
lea eax, [ebp - 040h]
push eax
push dword ptr [ebp + 0Ch]
loc_7c1d12:
push dword ptr [ebp + 8]
call near ptr sub_7c15ea
mov eax, dword ptr [ebp + 8]
leave
ret 018h
loc_7c1d21:
dd offset loc_7c1c2c
dd offset loc_7c1c37
dd offset loc_7c1c3a
dd offset loc_7c1c3d
dd offset loc_7c1c41
dd offset loc_7c1c44
dd offset loc_7c1c47
dd offset loc_7c1c4b
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
.text ends
end
