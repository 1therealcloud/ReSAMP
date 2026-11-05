.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MI_MONEY:byte
extern _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity:near
extern _ZN8CPickups14GenerateNewOneE7CVectorjhjjbPc:near
extern _rand:near
extern unk_858b8c:byte
extern unk_858ce8:byte
extern unk_859bbc:byte
public _ZN8CPickups15CreateSomeMoneyE7CVectori
public loc_458998
public loc_4589b0
public loc_458a60
public loc_458a6a
.text segment byte public use32 'CODE'
_ZN8CPickups15CreateSomeMoneyE7CVectori:
sub esp, 8
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 024h]
mov eax, 066666667h
imul esi
sar edx, 3
mov eax, edx
shr eax, 01Fh
lea ecx, [edx + eax*1 + 1]
cmp ecx, 7
push edi
jl short loc_458998
mov ecx, 7
loc_458998:
mov eax, esi
cdq
idiv ecx
test ecx, ecx
mov ebp, eax
jle near ptr loc_458a6a
mov ebx, dword ptr [esp + 024h]
mov dword ptr [esp + 010h], ecx
nop
loc_4589b0:
call near ptr _rand
and eax, 0FFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859bbc]
fsin
fmul dword ptr ds:[unk_858ce8]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
call near ptr _rand
and eax, 0FFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
mov edi, dword ptr [esp + 01Ch]
push 0
lea ecx, [esp + 02Ch]
fmul dword ptr ds:[unk_859bbc]
push ecx
push ebx
fcos
fmul dword ptr ds:[unk_858ce8]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 02Ch]
mov esi, dword ptr [esp + 02Ch]
push esi
push edi
call near ptr _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity
fadd dword ptr ds:[unk_858b8c]
mov al, byte ptr [esp + 03Ch]
add esp, 014h
test al, al
fstp dword ptr [esp + 024h]
mov ebx, dword ptr [esp + 024h]
je short loc_458a60
push 0
push 0
push 0
call near ptr _rand
movzx edx, word ptr ds:[MI_MONEY]
and eax, 3
add eax, ebp
push eax
push 8
push edx
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], edi
mov dword ptr [eax + 4], esi
mov dword ptr [eax + 8], ebx
call near ptr _ZN8CPickups14GenerateNewOneE7CVectorjhjjbPc
add esp, 024h
loc_458a60:
dec dword ptr [esp + 010h]
jne near ptr loc_4589b0
loc_458a6a:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
