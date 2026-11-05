.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioChannel9SetVolumeEf:near
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern __CIpow:near
extern fZero:byte
extern g_blendDistInv_:byte
extern g_blendDist_:byte
extern unk_858b8c:byte
extern unk_858c98:byte
extern unk_858f08:byte
extern unk_859ea8:byte
extern unk_85f078:byte
extern unk_85f07c:byte
extern unk_85f080:byte
public _ZN16CAEAudioHardware21RescaleChannelVolumesEv
public loc_4d89e0
public loc_4d8a14
public loc_4d8a3b
public loc_4d8a41
public loc_4d8a53
public loc_4d8a8d
public loc_4d8aa4
public loc_4d8aa6
public loc_4d8ae0
public loc_4d8af7
public loc_4d8af9
public loc_4d8b20
public loc_4d8b3f
public loc_4d8b47
public loc_4d8b52
public loc_4d8b56
public loc_4d8b83
public loc_4d8bed
public loc_4d8c02
public loc_4d8c08
public loc_4d8c12
public loc_4d8c16
public loc_4d8c3c
public loc_4d8c79
public loc_4d8cac
public loc_4d8cc4
public loc_4d8cd6
public loc_4d8cdc
public loc_4d8cf0
public loc_4d8cfc
public loc_4d8d0c
public loc_4d8d12
public loc_4d8d36
public loc_4d8d60
public loc_4d8d65
public loc_4d8d7b
public loc_4d8d91
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware21RescaleChannelVolumesEv:
sub esp, 024h
push ebx
push ebp
push esi
push edi
mov edi, ecx
xor ebp, ebp
cmp word ptr [edi + 08Eh], bp
mov byte ptr [esp + 013h], 0
mov byte ptr [esp + 012h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 024h], 0
jbe near ptr loc_4d8a53
lea esi, [edi + 0110h]
lea ebx, [edi + 6]
jmp short loc_4d89e0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4d89e0:
mov ecx, dword ptr [esi + 0D54h]
test ecx, ecx
je short loc_4d8a3b
mov eax, dword ptr [ecx]
call dword ptr [eax + 0Ch]
cmp eax, -1
je short loc_4d8a3b
fld dword ptr [esi]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_4d8a14
mov ecx, dword ptr [esi]
xor eax, eax
mov al, byte ptr [ebx]
mov dword ptr [esp + 018h], ecx
shr eax, 7
and al, 1
mov byte ptr [esp + 013h], al
loc_4d8a14:
mov cx, word ptr [ebx]
test cl, 1
je short loc_4d8a41
fld dword ptr [esi]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_4d8a41
mov edx, dword ptr [esi]
shr ecx, 7
and cl, 1
mov dword ptr [esp + 014h], edx
mov byte ptr [esp + 012h], cl
jmp short loc_4d8a41
loc_4d8a3b:
mov dword ptr [esi], 0C2C80000h
loc_4d8a41:
movzx eax, word ptr [edi + 08Eh]
inc ebp
add ebx, 2
add esi, 4
cmp ebp, eax
jl short loc_4d89e0
loc_4d8a53:
fld dword ptr [esp + 018h]
fcomp dword ptr [edi + 042Ch]
fnstsw ax
test ah, 5
jp short loc_4d8aa6
mov al, byte ptr [edi + 3]
fld dword ptr [edi + 042Ch]
test al, al
je short loc_4d8a8d
fsub dword ptr ds:[unk_858b8c]
fcom dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_4d8aa4
fstp dword ptr [esp + 018h]
mov byte ptr [esp + 013h], 1
jmp short loc_4d8aa6
loc_4d8a8d:
fsub dword ptr ds:[unk_858f08]
fcom dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_4d8aa4
fstp dword ptr [esp + 018h]
jmp short loc_4d8aa6
loc_4d8aa4:
fstp st(0)
loc_4d8aa6:
fld dword ptr [esp + 014h]
fcomp dword ptr [edi + 0428h]
fnstsw ax
test ah, 5
jp short loc_4d8af9
mov al, byte ptr [edi + 2]
fld dword ptr [edi + 0428h]
test al, al
je short loc_4d8ae0
fsub dword ptr ds:[unk_858b8c]
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_4d8af7
fstp dword ptr [esp + 014h]
mov byte ptr [esp + 012h], 1
jmp short loc_4d8af9
loc_4d8ae0:
fsub dword ptr ds:[unk_858f08]
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_4d8af7
fstp dword ptr [esp + 014h]
jmp short loc_4d8af9
loc_4d8af7:
fstp st(0)
loc_4d8af9:
cmp word ptr [edi + 08Eh], 0
mov dword ptr [esp + 028h], 0
jbe near ptr loc_4d8c3c
lea ecx, [edi + 6]
mov dword ptr [esp + 020h], ecx
lea esi, [edi + 0110h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4d8b20:
mov edx, dword ptr [esp + 020h]
fld dword ptr [esi]
mov bx, word ptr [edx]
test bl, 4
je short loc_4d8b47
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4d8b3f
fld dword ptr [esi]
jmp short loc_4d8b56
loc_4d8b3f:
fld dword ptr ds:[fZero]
jmp short loc_4d8b56
loc_4d8b47:
test bl, 1
je short loc_4d8b52
fsub dword ptr [esp + 014h]
jmp short loc_4d8b56
loc_4d8b52:
fsub dword ptr [esp + 018h]
loc_4d8b56:
fstp dword ptr [esi]
fld qword ptr ds:[unk_859ea8]
fld dword ptr [esi]
fmul dword ptr ds:[g_blendDistInv_]
call near ptr __CIpow
fst dword ptr [esi + 0100h]
test bl, 2
je short loc_4d8b83
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
jmp near ptr loc_4d8c16
loc_4d8b83:
test bl, 040h
fstp st(0)
je near ptr loc_4d8c08
mov ecx, dword ptr [esi + 0D54h]
test ecx, ecx
je short loc_4d8c08
mov eax, dword ptr [ecx]
call dword ptr [eax + 0Ch]
test eax, eax
jl short loc_4d8c08
mov ecx, dword ptr [esi + 0D54h]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
mov ecx, dword ptr [esi + 0D54h]
movsx ebp, ax
mov eax, dword ptr [ecx]
mov dword ptr [esp + 030h], ebp
call dword ptr [eax + 0Ch]
sub ebp, eax
mov dword ptr [esp + 02Ch], ebp
fild dword ptr [esp + 02Ch]
fmul dword ptr [esi + 0100h]
fidiv dword ptr [esp + 030h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4d8bed
fstp st(0)
fld dword ptr ds:[fZero]
fadd dword ptr [esp + 01Ch]
jmp short loc_4d8c12
loc_4d8bed:
fcom dword ptr [esi + 0100h]
fnstsw ax
test ah, 041h
jne short loc_4d8c02
fstp st(0)
fld dword ptr [esi + 0100h]
loc_4d8c02:
fadd dword ptr [esp + 01Ch]
jmp short loc_4d8c12
loc_4d8c08:
fld dword ptr [esp + 01Ch]
fadd dword ptr [esi + 0100h]
loc_4d8c12:
fstp dword ptr [esp + 01Ch]
loc_4d8c16:
mov eax, dword ptr [esp + 028h]
mov ebp, dword ptr [esp + 020h]
movzx ecx, word ptr [edi + 08Eh]
inc eax
add ebp, 2
add esi, 4
cmp eax, ecx
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 020h], ebp
jl near ptr loc_4d8b20
loc_4d8c3c:
fld dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
mov edx, dword ptr [esp + 014h]
mov cl, byte ptr [esp + 012h]
mov dword ptr [edi + 042Ch], eax
mov dword ptr [edi + 0428h], edx
mov dl, byte ptr [esp + 013h]
fnstsw ax
mov byte ptr [edi + 2], cl
test ah, 044h
mov byte ptr [edi + 3], dl
jp short loc_4d8c79
mov dword ptr [esp + 01Ch], 0
jmp short loc_4d8cac
loc_4d8c79:
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c98]
fsubr dword ptr ds:[unk_85f080]
fmul dword ptr ds:[unk_85f07c]
fdiv dword ptr [esp + 01Ch]
fst dword ptr [esp + 01Ch]
fcomp dword ptr ds:[unk_85f07c]
fnstsw ax
test ah, 041h
jne short loc_4d8cac
mov dword ptr [esp + 01Ch], 0467FFC00h
loc_4d8cac:
xor ebx, ebx
cmp word ptr [edi + 08Eh], bx
jbe near ptr loc_4d8d91
lea esi, [edi + 0210h]
lea ebp, [edi + 6]
loc_4d8cc4:
mov ax, word ptr [ebp]
test al, 2
je short loc_4d8cd6
fld dword ptr [esi]
fmul dword ptr ds:[unk_85f07c]
jmp short loc_4d8cdc
loc_4d8cd6:
fld dword ptr [esp + 01Ch]
fmul dword ptr [esi]
loc_4d8cdc:
test al, 010h
fstp dword ptr [esi]
je short loc_4d8cf0
fld dword ptr [edi + 0418h]
fmul dword ptr [edi + 0410h]
jmp short loc_4d8cfc
loc_4d8cf0:
fld dword ptr [edi + 041Ch]
fmul dword ptr [edi + 0414h]
loc_4d8cfc:
test al, 020h
fmul dword ptr [esi]
fstp dword ptr [esi]
je short loc_4d8d0c
fld dword ptr [edi + 0420h]
jmp short loc_4d8d12
loc_4d8d0c:
fld dword ptr [edi + 0424h]
loc_4d8d12:
fmul dword ptr [esi]
fstp dword ptr [esi]
fld dword ptr [esi]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4d8d36
mov ecx, dword ptr [esi + 0C54h]
test ecx, ecx
je short loc_4d8d65
push 0C2C80000h
jmp short loc_4d8d60
loc_4d8d36:
mov eax, dword ptr [esi + 0C54h]
test eax, eax
je short loc_4d8d65
fld dword ptr [esi]
push ecx
fmul dword ptr ds:[unk_85f078]
fstp dword ptr [esp]
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
mov ecx, dword ptr [esi + 0C54h]
fstp dword ptr [esp]
loc_4d8d60:
call near ptr _ZN15CAEAudioChannel9SetVolumeEf
loc_4d8d65:
mov ecx, dword ptr [esi + 0C54h]
test ecx, ecx
je short loc_4d8d7b
mov edx, dword ptr [esi + 0100h]
mov eax, dword ptr [ecx]
push edx
call dword ptr [eax + 020h]
loc_4d8d7b:
movzx eax, word ptr [edi + 08Eh]
inc ebx
add ebp, 2
add esi, 4
cmp ebx, eax
jl near ptr loc_4d8cc4
loc_4d8d91:
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
