.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10CPhoneInfo9GrabPhoneEff
public loc_454037
public loc_454067
public loc_454069
public loc_454071
.text segment byte public use32 'CODE'
_ZN10CPhoneInfo9GrabPhoneEff:
sub esp, 038h
push ebx
mov edx, ecx
mov ecx, dword ptr [edx + 4]
mov eax, dword ptr [edx]
push esi
or esi, 0FFFFFFFFh
cmp ecx, eax
push edi
mov dword ptr [esp + 0Ch], 042C80000h
jge short loc_454071
mov ebx, eax
mov eax, ecx
imul eax, eax, 034h
lea edi, [eax + edx*1 + 0Ch]
loc_454037:
fld dword ptr [edi - 4]
fsub dword ptr [esp + 048h]
fld dword ptr [edi]
fsub dword ptr [esp + 04Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcom dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_454067
fstp dword ptr [esp + 0Ch]
mov esi, ecx
jmp short loc_454069
loc_454067:
fstp st(0)
loc_454069:
inc ecx
add edi, 034h
cmp ecx, ebx
jl short loc_454037
loc_454071:
imul esi, esi, 034h
lea eax, [esi + edx*1]
mov dword ptr [eax + 034h], 3
mov ecx, dword ptr [edx + 4]
imul ecx, ecx, 034h
lea ebx, [ecx + edx*1 + 8]
add eax, 8
mov esi, ebx
mov ecx, 0Dh
lea edi, [esp + 010h]
rep movsd
mov esi, eax
mov edi, ebx
mov ecx, 0Dh
rep movsd
mov edi, eax
mov ecx, 0Dh
lea esi, [esp + 010h]
rep movsd
mov eax, dword ptr [edx + 4]
inc eax
pop edi
mov dword ptr [edx + 4], eax
mov edx, eax
pop esi
lea eax, [edx - 1]
pop ebx
add esp, 038h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
