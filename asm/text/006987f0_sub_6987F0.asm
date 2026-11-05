.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6987F0
public loc_698831
public loc_69884e
public loc_698861
public loc_698874
public loc_698885
public loc_69889a
public loc_6988a9
public loc_6988b9
.text segment byte public use32 'CODE'
_sub_6987F0:
push ecx
mov ecx, dword ptr [esp + 8]
movzx eax, word ptr [ecx]
mov edx, dword ptr [esp + 0Ch]
lea eax, [eax + eax*2]
lea eax, [edx + eax*4]
push esi
fld dword ptr [eax]
fst dword ptr [esp + 0Ch]
fstp dword ptr [esp + 4]
fld dword ptr [eax + 4]
movzx eax, word ptr [ecx + 2]
lea eax, [eax + eax*2]
fst dword ptr [esp + 010h]
fld dword ptr [esp + 0Ch]
lea esi, [edx + eax*4]
fcomp dword ptr [esi]
fnstsw ax
test ah, 5
jnp short loc_698831
mov eax, dword ptr [esi]
mov dword ptr [esp + 4], eax
loc_698831:
movzx eax, word ptr [ecx + 4]
fld dword ptr [esp + 4]
lea ecx, [eax + eax*2]
lea ecx, [edx + ecx*4]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 5
jnp short loc_69884e
mov edx, dword ptr [ecx]
mov dword ptr [esp + 4], edx
loc_69884e:
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esi]
fnstsw ax
test ah, 041h
je short loc_698861
mov eax, dword ptr [esi]
mov dword ptr [esp + 0Ch], eax
loc_698861:
fld dword ptr [esp + 0Ch]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 041h
je short loc_698874
mov edx, dword ptr [ecx]
mov dword ptr [esp + 0Ch], edx
loc_698874:
fcom dword ptr [esi + 4]
fnstsw ax
test ah, 5
jnp short loc_698885
mov eax, dword ptr [esi + 4]
mov dword ptr [esp + 010h], eax
loc_698885:
fld dword ptr [esp + 010h]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 5
jnp short loc_69889a
mov edx, dword ptr [ecx + 4]
mov dword ptr [esp + 010h], edx
loc_69889a:
fcom dword ptr [esi + 4]
fnstsw ax
test ah, 041h
je short loc_6988a9
fstp st(0)
fld dword ptr [esi + 4]
loc_6988a9:
fcom dword ptr [ecx + 4]
pop esi
fnstsw ax
test ah, 041h
je short loc_6988b9
fstp st(0)
fld dword ptr [ecx + 4]
loc_6988b9:
fsub dword ptr [esp + 0Ch]
fld dword ptr [esp + 8]
db 0D8h,064h,024h,00h ; fsub dword ptr [esp]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
