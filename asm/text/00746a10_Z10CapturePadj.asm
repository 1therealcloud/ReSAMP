.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ControlsManager:byte
extern _Z17RsPadEventHandler7RsEventPv:near
extern _ZN4CPad20m_bMapPadOneToPadTwoE:byte
extern _ZN4CPad6GetPadEi:near
extern __ftol2:near
extern _padX1:byte
extern _padX2:byte
extern _padY1:byte
extern _padY2:byte
extern fMinusOne:byte
extern unk_858bf4:byte
extern unk_858c54:byte
extern unk_858c58:byte
extern unk_8595ec:byte
extern unk_859978:byte
extern unk_874af8:byte
extern unk_b7019c:byte
extern unk_b702ac:byte
extern unk_ba67f9:byte
extern unk_ba67fa:byte
extern unk_ba67fb:byte
extern unk_ba67fc:byte
extern unk_ba67fd:byte
extern unk_ba67fe:byte
extern unk_c17054:byte
extern unk_c92149:byte
extern unk_c9214a:byte
public _Z10CapturePadj
public loc_746a2c
public loc_746a3a
public loc_746a60
public loc_746a6f
public loc_746a87
public loc_746ad5
public loc_746aec
public loc_746b44
public loc_746b68
public loc_746ba6
public loc_746c22
public loc_746c45
public loc_746c51
public loc_746c7d
public loc_746ca0
public loc_746cac
public loc_746cd8
public loc_746cfb
public loc_746d07
public loc_746d33
public loc_746d60
public loc_746d6c
public loc_746d6e
public loc_746d70
.text segment byte public use32 'CODE'
_Z10CapturePadj:
mov eax, dword ptr [esp + 4]
sub esp, 0114h
push ebx
xor ebx, ebx
test eax, eax
jne short loc_746a2c
mov ebx, dword ptr ds:[unk_c17054]
add ebx, 020h
jmp short loc_746a3a
loc_746a2c:
cmp eax, 1
jne short loc_746a3a
mov ebx, dword ptr ds:[unk_c17054]
add ebx, 024h
loc_746a3a:
mov eax, dword ptr [ebx]
test eax, eax
je near ptr loc_746d6e
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 064h]
test eax, eax
jge short loc_746a87
mov eax, dword ptr [ebx]
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 01Ch]
cmp eax, 08007001Eh
jne short loc_746a6f
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_746a60:
mov eax, dword ptr [ebx]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 01Ch]
cmp eax, 08007001Eh
je short loc_746a60
loc_746a6f:
test eax, eax
jl near ptr loc_746d70
mov eax, dword ptr [ebx]
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 064h]
test eax, eax
jl near ptr loc_746d70
loc_746a87:
mov eax, dword ptr [ebx]
mov ecx, dword ptr [eax]
lea edx, [esp + 8]
push edx
push 0110h
push eax
call dword ptr [ecx + 024h]
test eax, eax
jl near ptr loc_746d70
cmp byte ptr ds:[ControlsManager], 1
push esi
push edi
mov edi, offset unk_b7019c
mov ecx, 044h
jne short loc_746ad5
lea esi, [esp + 010h]
rep movsd
mov ecx, 044h
lea esi, [esp + 010h]
mov edi, offset unk_b702ac
rep movsd
mov byte ptr ds:[ControlsManager], 0
jmp short loc_746aec
loc_746ad5:
mov esi, offset unk_b702ac
rep movsd
mov ecx, 044h
lea esi, [esp + 010h]
mov edi, offset unk_b702ac
rep movsd
loc_746aec:
lea eax, [esp + 0124h]
push eax
push 020h
call near ptr _Z17RsPadEventHandler7RsEventPv
mov eax, dword ptr [ebx]
add esp, 8
test eax, eax
je near ptr loc_746ba6
fild dword ptr [esp + 010h]
mov eax, dword ptr [esp + 030h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
fmul dword ptr ds:[unk_859978]
fstp dword ptr ds:[_padX1]
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859978]
fstp dword ptr ds:[_padY1]
je short loc_746b68
test eax, eax
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
jge short loc_746b44
fadd dword ptr ds:[unk_858c54]
loc_746b44:
fmul dword ptr ds:[unk_858c58]
fmul dword ptr ds:[unk_8595ec]
fld st(0)
fsin
fstp dword ptr ds:[_padX1]
fcos
fmul dword ptr ds:[fMinusOne]
fstp dword ptr ds:[_padY1]
loc_746b68:
mov eax, dword ptr [esp + 0124h]
shl eax, 4
mov cl, byte ptr [eax + unk_c9214a]
test cl, cl
je short loc_746ba6
mov cl, byte ptr [eax + unk_c92149]
test cl, cl
je short loc_746ba6
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_859978]
fstp dword ptr ds:[_padX2]
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_859978]
fstp dword ptr ds:[_padY2]
loc_746ba6:
mov al, byte ptr ds:[_ZN4CPad20m_bMapPadOneToPadTwoE]
xor ecx, ecx
test al, al
setne cl
lea edx, [esp + 0124h]
push edx
push 020h
mov dword ptr [esp + 012Ch], ecx
call near ptr _Z17RsPadEventHandler7RsEventPv
lea eax, [esp + 012Ch]
push eax
push 01Fh
call near ptr _Z17RsPadEventHandler7RsEventPv
mov bl, byte ptr ds:[_ZN4CPad20m_bMapPadOneToPadTwoE]
xor eax, eax
test bl, bl
setne al
push eax
mov dword ptr [esp + 0138h], eax
call near ptr _ZN4CPad6GetPadEi
fld dword ptr ds:[_padX1]
fabs
mov esi, eax
fcomp qword ptr ds:[unk_874af8]
add esp, 014h
fnstsw ax
test ah, 041h
jne short loc_746c51
mov al, byte ptr ds:[unk_ba67f9]
test al, al
je short loc_746c22
fld dword ptr ds:[_padX1]
fchs
fstp dword ptr ds:[_padX1]
loc_746c22:
mov al, byte ptr ds:[unk_ba67fd]
fld dword ptr ds:[_padX1]
test al, al
fmul dword ptr ds:[unk_858bf4]
jne short loc_746c45
call near ptr __ftol2
mov word ptr [esi + 0A8h], ax
jmp short loc_746c51
loc_746c45:
call near ptr __ftol2
mov word ptr [esi + 0AAh], ax
loc_746c51:
fld dword ptr ds:[_padY1]
fabs
fcomp qword ptr ds:[unk_874af8]
fnstsw ax
test ah, 041h
jne short loc_746cac
mov al, byte ptr ds:[unk_ba67fa]
test al, al
je short loc_746c7d
fld dword ptr ds:[_padY1]
fchs
fstp dword ptr ds:[_padY1]
loc_746c7d:
mov al, byte ptr ds:[unk_ba67fd]
fld dword ptr ds:[_padY1]
test al, al
fmul dword ptr ds:[unk_858bf4]
jne short loc_746ca0
call near ptr __ftol2
mov word ptr [esi + 0AAh], ax
jmp short loc_746cac
loc_746ca0:
call near ptr __ftol2
mov word ptr [esi + 0A8h], ax
loc_746cac:
fld dword ptr ds:[_padX2]
fabs
fcomp qword ptr ds:[unk_874af8]
fnstsw ax
test ah, 041h
jne short loc_746d07
mov al, byte ptr ds:[unk_ba67fb]
test al, al
je short loc_746cd8
fld dword ptr ds:[_padX2]
fchs
fstp dword ptr ds:[_padX2]
loc_746cd8:
mov al, byte ptr ds:[unk_ba67fe]
fld dword ptr ds:[_padX2]
test al, al
fmul dword ptr ds:[unk_858bf4]
jne short loc_746cfb
call near ptr __ftol2
mov word ptr [esi + 0ACh], ax
jmp short loc_746d07
loc_746cfb:
call near ptr __ftol2
mov word ptr [esi + 0AEh], ax
loc_746d07:
fld dword ptr ds:[_padY2]
fabs
fcomp qword ptr ds:[unk_874af8]
fnstsw ax
test ah, 041h
jne short loc_746d6c
mov al, byte ptr ds:[unk_ba67fc]
test al, al
je short loc_746d33
fld dword ptr ds:[_padY2]
fchs
fstp dword ptr ds:[_padY2]
loc_746d33:
mov al, byte ptr ds:[unk_ba67fe]
fld dword ptr ds:[_padY2]
test al, al
fmul dword ptr ds:[unk_858bf4]
jne short loc_746d60
call near ptr __ftol2
pop edi
mov word ptr [esi + 0AEh], ax
pop esi
xor eax, eax
pop ebx
add esp, 0114h
ret
loc_746d60:
call near ptr __ftol2
mov word ptr [esi + 0ACh], ax
loc_746d6c:
pop edi
pop esi
loc_746d6e:
xor eax, eax
loc_746d70:
pop ebx
add esp, 0114h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
