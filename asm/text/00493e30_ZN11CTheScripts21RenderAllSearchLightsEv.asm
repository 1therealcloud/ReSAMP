.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN5CHeli15SearchLightConeEi7CVectorS0_ffhhPS0_S1_S1_bffff:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern unk_a94dac:byte
public _ZN11CTheScripts21RenderAllSearchLightsEv
public loc_493e50
public loc_493ecb
public loc_493efc
public loc_493f32
public loc_493f35
public loc_493fb6
public loc_493fbf
.text segment byte public use32 'CODE'
_ZN11CTheScripts21RenderAllSearchLightsEv:
sub esp, 018h
push ebx
push ebp
push esi
push edi
mov ebx, 0216h
mov esi, offset unk_a94dac
mov ebp, 8
jmp short loc_493e50
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_493e50:
mov al, byte ptr [esi - 044h]
test al, al
je near ptr loc_493fbf
mov edi, dword ptr [esi]
test edi, edi
jne short loc_493ecb
mov edi, dword ptr [esi + 010h]
test edi, edi
jne short loc_493ecb
mov eax, dword ptr [esi - 020h]
push 03F800000h
push edi
push edi
push eax
push 1
lea ecx, [esi + 02Ch]
push ecx
xor ecx, ecx
mov cl, byte ptr [esi - 042h]
lea edx, [esi + 020h]
push edx
xor edx, edx
mov dl, byte ptr [esi - 043h]
lea eax, [esi + 014h]
push eax
mov eax, dword ptr [esi - 024h]
push ecx
lea ecx, [esi - 030h]
push edx
push 03F800000h
push eax
mov eax, dword ptr [ecx]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
lea edx, [esi - 03Ch]
mov ecx, dword ptr [edx]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], edx
jmp near ptr loc_493fb6
loc_493ecb:
lea eax, [esi - 03Ch]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_493efc
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_493efc:
mov eax, dword ptr [edi + 014h]
lea edx, [esp + 010h]
push edx
push eax
lea eax, [esp + 024h]
push eax
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 01Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [edi + 014h]
add esp, 0Ch
test eax, eax
je short loc_493f32
add eax, 030h
jmp short loc_493f35
loc_493f32:
lea eax, [edi + 4]
loc_493f35:
fld dword ptr [esp + 010h]
mov ecx, dword ptr [esi - 020h]
fadd dword ptr [eax]
push 03F800000h
push 0
push 0
push ecx
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 024h]
push 1
fadd dword ptr [eax + 4]
lea edx, [esi + 02Ch]
push edx
xor edx, edx
mov dl, byte ptr [esi - 042h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 030h]
lea ecx, [esi + 014h]
fadd dword ptr [eax + 8]
lea eax, [esi + 020h]
push eax
xor eax, eax
mov al, byte ptr [esi - 043h]
fstp dword ptr [esp + 034h]
push ecx
mov ecx, dword ptr [esi - 024h]
push edx
lea edx, [esi - 030h]
push eax
push 03F800000h
push ecx
mov ecx, dword ptr [edx]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [eax + 8], edx
mov edx, dword ptr [esp + 050h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 060h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
loc_493fb6:
push ebx
call near ptr _ZN5CHeli15SearchLightConeEi7CVectorS0_ffhhPS0_S1_S1_bffff
add esp, 04Ch
loc_493fbf:
add esi, 07Ch
inc ebx
dec ebp
jne near ptr loc_493e50
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
