.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5e17e0
public loc_5e17fc
public loc_5e1804
public loc_5e181b
public loc_5e181e
public loc_5e182a
public loc_5e182d
public loc_5e1860
public loc_5e1863
public loc_5e1872
public loc_5e1875
public loc_5e187f
public loc_5e18b5
public loc_5e18c4
public loc_5e18c7
public loc_5e18d1
public loc_5e1907
public loc_5e1921
public loc_5e193e
.text segment byte public use32 'CODE'
sub_5e17e0:
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
push edi
mov edi, dword ptr [esp + 014h]
cmp edi, ebx
mov ebp, ecx
jge near ptr loc_5e193e
push esi
mov esi, dword ptr [esp + 014h]
jmp short loc_5e1804
loc_5e17fc:
mov edi, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 01Ch]
loc_5e1804:
lea eax, [edi + ebx*1]
cdq
sub eax, edx
sar eax, 1
mov eax, dword ptr [esi + eax*4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_5e181b
add ecx, 030h
jmp short loc_5e181e
loc_5e181b:
lea ecx, [eax + 4]
loc_5e181e:
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_5e182a
add eax, 030h
jmp short loc_5e182d
loc_5e182a:
lea eax, [ebp + 4]
loc_5e182d:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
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
fstp dword ptr [esp + 014h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5e1860:
mov edx, dword ptr [ebp + 014h]
loc_5e1863:
mov eax, dword ptr [esi + edi*4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_5e1872
add ecx, 030h
jmp short loc_5e1875
loc_5e1872:
lea ecx, [eax + 4]
loc_5e1875:
test edx, edx
lea eax, [edx + 030h]
jne short loc_5e187f
lea eax, [ebp + 4]
loc_5e187f:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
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
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_5e18b5
inc edi
jmp short loc_5e1863
loc_5e18b5:
mov eax, dword ptr [esi + ebx*4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_5e18c4
add ecx, 030h
jmp short loc_5e18c7
loc_5e18c4:
lea ecx, [eax + 4]
loc_5e18c7:
test edx, edx
lea eax, [edx + 030h]
jne short loc_5e18d1
lea eax, [ebp + 4]
loc_5e18d1:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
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
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_5e1907
dec ebx
jmp short loc_5e18b5
loc_5e1907:
cmp edi, ebx
jg short loc_5e1921
mov ecx, dword ptr [esi + ebx*4]
mov eax, dword ptr [esi + edi*4]
mov dword ptr [esi + edi*4], ecx
inc edi
mov dword ptr [esi + ebx*4], eax
dec ebx
cmp edi, ebx
jle near ptr loc_5e1860
loc_5e1921:
mov edx, dword ptr [esp + 018h]
push ebx
push edx
push esi
mov ecx, ebp
call near ptr sub_5e17e0
cmp edi, dword ptr [esp + 01Ch]
mov dword ptr [esp + 018h], edi
jl near ptr loc_5e17fc
pop esi
loc_5e193e:
pop edi
pop ebp
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
