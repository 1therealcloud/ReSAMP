.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e314c:byte
public unknown_libname_44
public loc_828d3e
public loc_828d42
.text segment byte public use32 'CODE'
unknown_libname_44:
cmp byte ptr [edx + 0Eh], 5
jne short loc_828d3e
mov bx, word ptr [ebp - 0A4h]
or bh, 2
and bh, 0FEh
mov bl, 03Fh
jmp short loc_828d42
loc_828d3e:
mov bx, 0133Fh
loc_828d42:
mov word ptr [ebp - 0A2h], bx
fldcw word ptr [ebp - 0A2h]
mov ebx, offset unk_8e314c
fxam
mov dword ptr [ebp - 094h], edx
wait
fnstsw word ptr [ebp - 0A0h]
mov byte ptr [ebp - 090h], 0
fxch st(1)
mov cl, byte ptr [ebp - 09Fh]
fxam
wait
fnstsw word ptr [ebp - 0A0h]
fxch st(1)
mov ch, byte ptr [ebp - 09Fh]
shl ch, 1
sar ch, 1
rol ch, 1
mov al, ch
and al, 0Fh
xlatb
mov ah, al
shl cl, 1
sar cl, 1
rol cl, 1
mov al, cl
and al, 0Fh
xlatb
shl ah, 1
shl ah, 1
or al, ah
movsx eax, al
and ecx, 0404h
mov ebx, edx
add ebx, eax
add ebx, 010h
jmp dword ptr [ebx]
.text ends
end
