.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?CCarCtrl__JoinCarWithRoadSystemGotoCoors:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern fZero:byte
extern unk_858c80:byte
public sub_41ce30
public loc_41ce56
public loc_41ce66
public loc_41ce73
public loc_41ce97
public loc_41ce9c
public loc_41cea1
public loc_41cead
public loc_41cec4
public loc_41cee9
public loc_41cef6
public loc_41cf16
public loc_41cf35
public loc_41cf51
public loc_41cf61
public loc_41cf6e
public loc_41cf8e
public loc_41cf93
public loc_41cf98
public loc_41cfa0
.text segment byte public use32 'CODE'
sub_41ce30:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov al, byte ptr [esi + 03BAh]
movsx ecx, al
add ecx, -02Dh
cmp ecx, 5
push edi
db 077h,059h ; ja 0x41cea1
db 0Fh,0B6h,089h ; movzx ecx, byte ptr [ecx + 0x41cfa0]
dd offset loc_41cfa0
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x41cf98]
dd offset loc_41cf98
loc_41ce56:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ebx, [eax + 030h]
jne short loc_41ce97
lea ebx, [esi + 4]
lea edi, [esi + 4]
loc_41ce66:
test eax, eax
lea edx, [eax + 030h]
jne short loc_41ce9c
lea edx, [esi + 4]
lea ecx, [esi + 4]
loc_41ce73:
mov eax, dword ptr [esp + 014h]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [edx + 4]
fsub dword ptr [eax + 4]
fmulp st(1), st(0)
fld dword ptr [edi]
pop edi
fsub dword ptr [eax]
pop esi
fld dword ptr [ebx]
pop ebx
fsub dword ptr [eax]
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
ret
loc_41ce97:
lea edi, [eax + 030h]
jmp short loc_41ce66
loc_41ce9c:
lea ecx, [eax + 030h]
jmp short loc_41ce73
loc_41cea1:
cmp al, 8
mov edi, dword ptr [esp + 014h]
je short loc_41cead
cmp al, 9
jne short loc_41cef6
loc_41cead:
fld dword ptr [edi]
fsub dword ptr [esi + 03ECh]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_41cec4
fchs
loc_41cec4:
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 041h
je short loc_41cef6
fld dword ptr [edi + 4]
fsub dword ptr [esi + 03F0h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_41cee9
fchs
loc_41cee9:
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 041h
jne short loc_41cf51
loc_41cef6:
mov al, byte ptr [esp + 01Ch]
test al, al
mov dl, byte ptr [esp + 018h]
mov byte ptr [esi + 03B9h], dl
mov byte ptr [esi + 03BBh], 0
je short loc_41cf16
mov byte ptr [esi + 03D0h], 014h
loc_41cf16:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 03ACh], eax
mov al, byte ptr [esi + 036h]
mov cl, al
and cl, 0F8h
cmp cl, 060h
je short loc_41cf35
and al, 7
or al, 018h
mov byte ptr [esi + 036h], al
loc_41cf35:
push 0
push 0
push edi
push esi
call near ptr ?CCarCtrl__JoinCarWithRoadSystemGotoCoors
add esp, 010h
test al, al
setne dl
add dl, 8
mov byte ptr [esi + 03BAh], dl
loc_41cf51:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ebx, [eax + 030h]
jne short loc_41cf8e
lea ebx, [esi + 4]
lea edx, [esi + 4]
loc_41cf61:
test eax, eax
lea ecx, [eax + 030h]
jne short loc_41cf93
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_41cf6e:
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld dword ptr [ecx + 4]
fsub dword ptr [edi + 4]
fmulp st(1), st(0)
fld dword ptr [edx]
fsub dword ptr [edi]
fld dword ptr [ebx]
fsub dword ptr [edi]
pop edi
pop esi
fmulp st(1), st(0)
pop ebx
faddp st(1), st(0)
fsqrt
ret
loc_41cf8e:
lea edx, [eax + 030h]
jmp short loc_41cf61
loc_41cf93:
add eax, 030h
jmp short loc_41cf6e
loc_41cf98:
dd offset loc_41ce56
dd offset loc_41cea1
loc_41cfa0:
db 00h,00h,01h,01h,00h,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
