.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCamera__IsSphereVisible:near
extern TheCamera:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CReplay4ModeE:byte
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_c79aa8:byte
extern unk_c79aac:byte
extern unk_c79ab0:byte
extern unk_c79be8:byte
extern unk_c79bec:byte
extern unk_c79bfc:byte
extern unk_c79bff:byte
extern unk_c79d56:byte
extern unk_c7c6e8:byte
extern unk_c7c856:byte
public _ZN10CSkidmarks11RegisterOneEjRK7CVectorff13eSkidmarkTypePbf
public loc_720950
public loc_720962
public loc_720977
public loc_72098c
public loc_7209a1
public loc_7209b6
public loc_7209cb
public loc_7209e0
public loc_7209f5
public loc_720a0c
public loc_720a20
public loc_720a9f
public loc_720aa2
public loc_720aa7
public loc_720aac
public loc_720ab1
public loc_720ab6
public loc_720abb
public loc_720abe
public loc_720b16
public loc_720bb3
public loc_720bcf
public loc_720bfa
public loc_720c16
public loc_720c8a
public loc_720c9e
public loc_720ccc
public loc_720cf4
public loc_720cf7
public loc_720cfc
public loc_720d01
public loc_720d06
public loc_720d0b
public loc_720d10
public loc_720d13
public loc_720d1c
public loc_720d30
public loc_720df8
public loc_720e16
public loc_720e21
public loc_720e98
public loc_720ea9
public loc_720eb0
public loc_720eb3
.text segment byte public use32 'CODE'
_ZN10CSkidmarks11RegisterOneEjRK7CVectorff13eSkidmarkTypePbf:
mov al, byte ptr ds:[_ZN7CReplay4ModeE]
sub esp, 020h
cmp al, 1
je near ptr loc_720eb3
push ebx
push esi
xor esi, esi
push edi
xor ecx, ecx
mov eax, offset unk_c79be8
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_720950:
cmp byte ptr [eax + 016h], 1
mov edx, dword ptr [esp + 030h]
jne short loc_720962
cmp dword ptr [eax], edx
je near ptr loc_720abe
loc_720962:
cmp byte ptr [eax + 016Eh], 1
jne short loc_720977
cmp dword ptr [eax + 0158h], edx
je near ptr loc_720a9f
loc_720977:
cmp byte ptr [eax + 02C6h], 1
jne short loc_72098c
cmp dword ptr [eax + 02B0h], edx
je near ptr loc_720aa2
loc_72098c:
cmp byte ptr [eax + 041Eh], 1
jne short loc_7209a1
cmp dword ptr [eax + 0408h], edx
je near ptr loc_720aa7
loc_7209a1:
cmp byte ptr [eax + 0576h], 1
jne short loc_7209b6
cmp dword ptr [eax + 0560h], edx
je near ptr loc_720aac
loc_7209b6:
cmp byte ptr [eax + 06CEh], 1
jne short loc_7209cb
cmp dword ptr [eax + 06B8h], edx
je near ptr loc_720ab1
loc_7209cb:
cmp byte ptr [eax + 0826h], 1
jne short loc_7209e0
cmp dword ptr [eax + 0810h], edx
je near ptr loc_720ab6
loc_7209e0:
cmp byte ptr [eax + 097Eh], 1
jne short loc_7209f5
cmp dword ptr [eax + 0968h], edx
je near ptr loc_720abb
loc_7209f5:
add eax, 0AC0h
add ecx, 8
cmp eax, offset unk_c7c6e8
jl near ptr loc_720950
mov edx, dword ptr [esp + 030h]
loc_720a0c:
xor edi, edi
mov eax, offset unk_c79d56
jmp short loc_720a20
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_720a20:
mov cl, byte ptr [eax - 0158h]
test cl, cl
je near ptr loc_720d13
cmp byte ptr [eax], 0
je near ptr loc_720cf4
mov cl, byte ptr [eax + 0158h]
test cl, cl
je near ptr loc_720cf7
mov cl, byte ptr [eax + 02B0h]
test cl, cl
je near ptr loc_720cfc
mov cl, byte ptr [eax + 0408h]
test cl, cl
je near ptr loc_720d01
mov cl, byte ptr [eax + 0560h]
test cl, cl
je near ptr loc_720d06
mov cl, byte ptr [eax + 06B8h]
test cl, cl
je near ptr loc_720d0b
mov cl, byte ptr [eax + 0810h]
test cl, cl
je near ptr loc_720d10
add eax, 0AC0h
add edi, 8
cmp eax, offset unk_c7c856
jl short loc_720a20
jmp near ptr loc_720d1c
loc_720a9f:
inc ecx
jmp short loc_720abe
loc_720aa2:
add ecx, 2
jmp short loc_720abe
loc_720aa7:
add ecx, 3
jmp short loc_720abe
loc_720aac:
add ecx, 4
jmp short loc_720abe
loc_720ab1:
add ecx, 5
jmp short loc_720abe
loc_720ab6:
add ecx, 6
jmp short loc_720abe
loc_720abb:
add ecx, 7
loc_720abe:
cmp ecx, 020h
jge near ptr loc_720a0c
mov esi, dword ptr [esp + 044h]
imul ecx, ecx, 0158h
movzx edx, byte ptr [esi]
add ecx, offset unk_c79aa8
mov ebx, dword ptr [ecx + 0150h]
xor eax, eax
cmp ebx, 3
sete al
cmp eax, edx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
je short loc_720b16
pop edi
lea edx, [eax + 02710h]
add eax, 04E20h
pop esi
mov byte ptr [ecx + 0156h], 2
mov dword ptr [ecx + 0148h], edx
mov dword ptr [ecx + 014Ch], eax
pop ebx
add esp, 020h
ret
loc_720b16:
mov ebx, dword ptr [ecx + 0144h]
mov edx, eax
sub edx, ebx
cmp edx, 064h
mov byte ptr [ecx + 0157h], 1
jbe near ptr loc_720ccc
xor edx, edx
mov dx, word ptr [ecx + 0154h]
cmp dx, 0Fh
mov dword ptr [ecx + 0144h], eax
jge near ptr loc_720c9e
lea eax, [edx + 1]
mov word ptr [ecx + 0154h], ax
movsx eax, ax
lea eax, [eax + eax*2]
lea edx, [ecx + eax*4]
mov eax, dword ptr [esp + 034h]
mov edi, dword ptr [eax]
mov dword ptr [edx], edi
mov edi, dword ptr [eax + 4]
mov dword ptr [edx + 4], edi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
movsx edx, word ptr [ecx + 0154h]
lea eax, [edx + edx*2]
lea eax, [ecx + eax*4]
fld dword ptr [eax + 4]
fsub dword ptr [eax - 8]
fstp dword ptr [esp + 010h]
fld dword ptr [eax - 0Ch]
fsub dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_720bb3
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_720bcf
loc_720bb3:
fld dword ptr ds:[fOne]
fdiv st(0), st(1)
fstp dword ptr [esp + 0Ch]
fstp st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 0Ch]
fmulp st(2), st(0)
loc_720bcf:
fld dword ptr [esp + 03Ch]
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 038h]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_720bfa
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_720c16
loc_720bfa:
fld dword ptr ds:[fOne]
fdiv st(0), st(1)
fstp dword ptr [esp + 0Ch]
fstp st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 038h]
fld dword ptr [esp + 0Ch]
fmulp st(2), st(0)
loc_720c16:
fld st(2)
fmul st(0), st(1)
fld st(4)
fmul st(0), st(3)
faddp st(1), st(0)
fabs
fstp st(2)
fstp st(0)
fadd dword ptr ds:[fOne]
fst dword ptr [esp + 010h]
fmul st(0), st(1)
fmul dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [ecx + edx*4 + 0C0h]
movsx edx, word ptr [ecx + 0154h]
fstp st(0)
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fmul dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [ecx + edx*4 + 0100h]
mov ax, word ptr [ecx + 0154h]
db 066h,03Dh,01h,00h ; cmp ax, 1
fstp st(0)
jne short loc_720c8a
mov edx, dword ptr [ecx + 0C4h]
mov dword ptr [ecx + 0C0h], edx
mov edx, dword ptr [ecx + 0104h]
mov dword ptr [ecx + 0100h], edx
loc_720c8a:
db 066h,03Dh,08h,00h ; cmp ax, 8
jle near ptr loc_720eb0
pop edi
mov byte ptr [esi], 0
pop esi
pop ebx
add esp, 020h
ret
loc_720c9e:
mov dword ptr [ecx + 0144h], eax
lea edx, [eax + 02710h]
add eax, 04E20h
pop edi
mov byte ptr [ecx + 0156h], 2
mov dword ptr [ecx + 0148h], edx
mov dword ptr [ecx + 014Ch], eax
mov byte ptr [esi], 0
pop esi
pop ebx
add esp, 020h
ret
loc_720ccc:
movsx eax, word ptr [ecx + 0154h]
mov edx, dword ptr [esp + 034h]
lea eax, [eax + eax*2]
lea ecx, [ecx + eax*4]
mov eax, dword ptr [edx]
mov dword ptr [ecx], eax
mov eax, dword ptr [edx + 4]
pop edi
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [edx + 8]
pop esi
mov dword ptr [ecx + 8], edx
pop ebx
add esp, 020h
ret
loc_720cf4:
inc edi
jmp short loc_720d13
loc_720cf7:
add edi, 2
jmp short loc_720d13
loc_720cfc:
add edi, 3
jmp short loc_720d13
loc_720d01:
add edi, 4
jmp short loc_720d13
loc_720d06:
add edi, 5
jmp short loc_720d13
loc_720d0b:
add edi, 6
jmp short loc_720d13
loc_720d10:
add edi, 7
loc_720d13:
cmp edi, 020h
jl near ptr loc_720e21
loc_720d1c:
or ebx, 0FFFFFFFFh
push ebp
mov dword ptr [esp + 014h], ebx
xor ebp, ebp
jmp short loc_720d30
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_720d30:
mov al, byte ptr [esi + unk_c79bff]
test al, al
jne near ptr loc_720df8
cmp dword ptr [esi + unk_c79bec], ebx
jae near ptr loc_720df8
movsx eax, word ptr [esi + unk_c79bfc]
lea eax, [eax + eax*2]
lea eax, [esi + eax*4 + unk_c79aa8]
push ecx
lea ecx, [esp + 01Ch]
fld dword ptr [eax]
fadd dword ptr [esi + unk_c79aa8]
fld dword ptr [eax + 4]
fadd dword ptr [esi + unk_c79aac]
fld dword ptr [eax + 8]
fadd dword ptr [esi + unk_c79ab0]
fstp dword ptr [esp + 030h]
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 024h]
fld dword ptr [esi + unk_c79aa8]
fsub dword ptr [esp + 01Ch]
fld dword ptr [esi + unk_c79aac]
fsub dword ptr [esp + 020h]
fld dword ptr [esi + unk_c79ab0]
fsub dword ptr [esp + 024h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fstp dword ptr [esp]
push ecx
mov ecx, offset TheCamera
call near ptr CCamera__IsSphereVisible
test al, al
mov edx, dword ptr [esp + 034h]
jne short loc_720df8
mov ebx, dword ptr [esi + unk_c79bec]
mov dword ptr [esp + 014h], ebp
loc_720df8:
add esi, 0158h
inc ebp
cmp esi, 02B00h
jl near ptr loc_720d30
mov eax, dword ptr [esp + 014h]
test eax, eax
pop ebp
jl short loc_720e16
mov edi, eax
loc_720e16:
cmp edi, 020h
jge near ptr loc_720ea9
xor esi, esi
loc_720e21:
imul edi, edi, 0158h
add edi, offset unk_c79aa8
mov eax, edi
mov dword ptr [eax + 0140h], edx
mov edx, dword ptr [esp + 034h]
mov byte ptr [eax + 0156h], 1
mov edi, dword ptr [edx]
mov ecx, eax
mov dword ptr [ecx], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edx, dword ptr [esp + 044h]
add ecx, 0FFFFFC18h
mov dword ptr [eax + 0C0h], esi
mov dword ptr [eax + 0100h], esi
mov byte ptr [eax + 0157h], 1
mov word ptr [eax + 0154h], si
mov dword ptr [eax + 0144h], ecx
cmp byte ptr [edx], 0
je short loc_720e98
pop edi
pop esi
mov dword ptr [eax + 0150h], 3
pop ebx
add esp, 020h
ret
loc_720e98:
mov ecx, dword ptr [esp + 040h]
pop edi
pop esi
mov dword ptr [eax + 0150h], ecx
pop ebx
add esp, 020h
ret
loc_720ea9:
mov edx, dword ptr [esp + 044h]
mov byte ptr [edx], 0
loc_720eb0:
pop edi
pop esi
pop ebx
loc_720eb3:
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
