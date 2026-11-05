.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z22GetPedAttractorManagerv:near
extern _ZN7CMatrix8SetScaleEf:near
extern _ZN7CMatrixD2Ev:near
extern _eh_handler_634740:near
extern sub_5ebb00:near
extern unk_c3a1a0:byte
extern unk_c3a200:byte
extern unk_c3ab00:byte
public sub_634740
public loc_634780
public loc_6347a0
public loc_6347b3
public loc_6347bf
public loc_6347ca
public loc_6347d6
public loc_6347d9
public loc_634847
public loc_63485a
.text segment byte public use32 'CODE'
sub_634740:
push -1
push offset _eh_handler_634740
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 050h
push ebx
push ebp
mov ebp, dword ptr [esp + 068h]
push esi
xor edx, edx
push edi
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 010h], 07F7FFFFFh
xor ebx, ebx
mov edi, offset unk_c3ab00
mov esi, offset unk_c3a200
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_634780:
mov al, byte ptr [ebx + unk_c3a1a0]
test al, al
je near ptr loc_63485a
mov al, byte ptr [esi + 020h]
test al, al
je short loc_6347ca
movsx ecx, word ptr [ebp + 022h]
xor eax, eax
jmp short loc_6347a0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6347a0:
cmp ecx, dword ptr [esi + eax*4]
je short loc_6347ca
inc eax
cmp eax, 4
jl short loc_6347a0
mov ecx, dword ptr [ebp + 0598h]
xor eax, eax
loc_6347b3:
cmp dword ptr [esi + eax*4], -2
jne short loc_6347bf
cmp dword ptr [esi + eax*4 + 010h], ecx
je short loc_6347ca
loc_6347bf:
inc eax
cmp eax, 4
jl short loc_6347b3
jmp near ptr loc_63485a
loc_6347ca:
mov eax, dword ptr [ebp + 014h]
cmp eax, edx
je short loc_6347d6
add eax, 030h
jmp short loc_6347d9
loc_6347d6:
lea eax, [ebp + 4]
loc_6347d9:
fld dword ptr [eax]
fsub dword ptr [edi]
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edi + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fst dword ptr [esp + 070h]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_63485a
mov dword ptr [esp + 058h], edx
mov dword ptr [esp + 05Ch], edx
push 03F800000h
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 06Ch], edx
call near ptr _ZN7CMatrix8SetScaleEf
push 0
push edi
call near ptr _Z22GetPedAttractorManagerv
mov ecx, eax
call near ptr sub_5ebb00
test al, al
je short loc_634847
mov eax, dword ptr [esp + 070h]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], edi
loc_634847:
lea ecx, [esp + 018h]
mov dword ptr [esp + 068h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
xor edx, edx
loc_63485a:
add esi, 024h
inc ebx
add edi, 040h
cmp esi, offset unk_c3ab00
jl near ptr loc_634780
mov ecx, dword ptr [esp + 060h]
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 05Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
