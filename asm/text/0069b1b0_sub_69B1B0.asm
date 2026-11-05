.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86d270:byte
extern unk_c1a318:byte
extern unk_c1a324:byte
extern unk_c1a43c:byte
public _sub_69B1B0
public loc_69b1d0
public loc_69b21b
public loc_69b223
.text segment byte public use32 'CODE'
_sub_69B1B0:
push ecx
fld dword ptr ds:[unk_86d270]
push esi
mov esi, dword ptr ds:[unk_c1a318]
push edi
or edi, 0FFFFFFFFh
xor ecx, ecx
test esi, esi
jle short loc_69b223
mov edx, offset unk_c1a324
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_69b1d0:
mov al, byte ptr [ecx + unk_c1a43c]
test al, al
jne short loc_69b21b
fld dword ptr [edx - 8]
fsub dword ptr [esp + 010h]
fld dword ptr [edx - 4]
fsub dword ptr [esp + 014h]
fld dword ptr [edx]
fsub dword ptr [esp + 018h]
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
fst dword ptr [esp + 8]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_69b21b
fstp st(0)
mov edi, ecx
fld dword ptr [esp + 8]
loc_69b21b:
inc ecx
add edx, 0Ch
cmp ecx, esi
jl short loc_69b1d0
loc_69b223:
mov eax, dword ptr [esp + 01Ch]
fadd dword ptr [eax]
fstp dword ptr [eax]
mov eax, edi
pop edi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
