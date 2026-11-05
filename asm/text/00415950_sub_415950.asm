.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_415950
public loc_415a03
public loc_415a27
.text segment byte public use32 'CODE'
_sub_415950:
mov ecx, dword ptr [esp + 8]
fld dword ptr [ecx]
push esi
mov esi, dword ptr [esp + 8]
fsub dword ptr [esi]
push edi
fld dword ptr [ecx + 4]
lea edi, [esi + 0Ch]
fsub dword ptr [esi + 4]
lea edx, [esi + 018h]
fld dword ptr [ecx + 8]
fsub dword ptr [esi + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [ecx]
fsub dword ptr [edi]
fld dword ptr [ecx + 4]
fsub dword ptr [edi + 4]
fld dword ptr [ecx + 8]
fsub dword ptr [edi + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 010h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [ecx]
fsub dword ptr [edx]
fld dword ptr [ecx + 4]
fsub dword ptr [edx + 4]
fld dword ptr [ecx + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 0Ch]
fstp st(0)
fstp st(0)
fstp st(0)
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_415a03
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_415a27
mov eax, dword ptr [esi]
mov dword ptr [ecx], eax
mov edx, dword ptr [esi + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [esi + 8]
pop edi
mov dword ptr [ecx + 8], eax
pop esi
ret
loc_415a03:
fstp st(0)
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_415a27
mov eax, dword ptr [edi]
mov dword ptr [ecx], eax
mov edx, dword ptr [edi + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [edi + 8]
pop edi
mov dword ptr [ecx + 8], eax
pop esi
ret
loc_415a27:
mov eax, dword ptr [edx]
mov dword ptr [ecx], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [edx + 8]
pop edi
mov dword ptr [ecx + 8], edx
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
