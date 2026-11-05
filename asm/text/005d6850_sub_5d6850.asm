.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpGeometryLock:near
extern _Z16RpGeometryUnlockP10RpGeometry:near
extern _ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE:byte
extern __ftol2:near
extern fOne:byte
extern fZero:byte
public sub_5d6850
public loc_5d68b9
public loc_5d68d2
public loc_5d6926
public loc_5d6bfc
public loc_5d6c30
public loc_5d6cf6
.text segment byte public use32 'CODE'
sub_5d6850:
sub esp, 028h
mov eax, dword ptr [esp + 02Ch]
fld dword ptr [esp + 030h]
mov eax, dword ptr [eax + 018h]
mov ecx, dword ptr ds:[_ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE]
push ebx
fstp dword ptr [ecx + eax*1 + 8]
mov ecx, dword ptr ds:[_ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE]
mov edx, dword ptr [ecx + eax*1]
mov ebx, dword ptr [eax + 014h]
push ebp
push esi
mov esi, dword ptr [eax + 030h]
push edi
mov edi, dword ptr [ecx + eax*1 + 4]
push 8
push eax
mov dword ptr [esp + 01Ch], esi
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 034h], edi
mov dword ptr [esp + 02Ch], ebx
call near ptr _RpGeometryLock
fld dword ptr [esp + 048h]
fcomp dword ptr ds:[fZero]
mov dword ptr [esp + 03Ch], eax
add esp, 8
fnstsw ax
test ah, 5
jp short loc_5d68b9
mov dword ptr [esp + 040h], 0
jmp short loc_5d68d2
loc_5d68b9:
fld dword ptr [esp + 040h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_5d68d2
mov dword ptr [esp + 040h], 03F800000h
loc_5d68d2:
fld dword ptr ds:[fOne]
xor ebp, ebp
cmp ebx, 4
fsub dword ptr [esp + 040h]
fstp dword ptr [esp + 03Ch]
jl near ptr loc_5d6bfc
mov edx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 010h]
mov eax, edx
sub eax, ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], eax
mov eax, ecx
sub eax, dword ptr [esp + 010h]
lea ebx, [edi + 4]
lea edi, [esi + 1]
mov esi, dword ptr [esp + 010h]
mov dword ptr [esp + 01Ch], eax
mov eax, edx
add esi, 2
sub eax, ecx
mov dword ptr [esp + 028h], 3
mov dword ptr [esp + 020h], eax
loc_5d6926:
movzx eax, byte ptr [esi - 2]
movzx ecx, byte ptr [ebx - 4]
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], ecx
fmul dword ptr [esp + 040h]
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 03Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov edx, dword ptr [esp + 018h]
mov byte ptr [edi - 1], al
movzx eax, byte ptr [edx + esi*1]
movzx ecx, byte ptr [esi]
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], ecx
fmul dword ptr [esp + 03Ch]
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 040h]
faddp st(1), st(0)
call near ptr __ftol2
mov edx, dword ptr [esp + 01Ch]
mov byte ptr [edx + esi*1], al
mov eax, dword ptr [esp + 020h]
movzx ecx, byte ptr [edi + eax*1]
movzx edx, byte ptr [esi - 1]
mov dword ptr [esp + 030h], ecx
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], edx
fmul dword ptr [esp + 03Ch]
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 040h]
faddp st(1), st(0)
call near ptr __ftol2
mov byte ptr [edi], al
movzx eax, byte ptr [esi + 1]
movzx ecx, byte ptr [ebx - 1]
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], ecx
fmul dword ptr [esp + 040h]
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 03Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov byte ptr [edi + 2], al
movzx edx, byte ptr [esi + 2]
movzx eax, byte ptr [ebx]
mov dword ptr [esp + 030h], edx
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], eax
fmul dword ptr [esp + 040h]
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 03Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov byte ptr [edi + 3], al
movzx ecx, byte ptr [esi + 4]
movzx edx, byte ptr [ebx + 2]
mov dword ptr [esp + 030h], ecx
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], edx
fmul dword ptr [esp + 040h]
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 03Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov byte ptr [edi + 5], al
movzx eax, byte ptr [esi + 3]
movzx ecx, byte ptr [ebx + 1]
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], ecx
fmul dword ptr [esp + 040h]
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 03Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov byte ptr [edi + 4], al
movzx edx, byte ptr [esi + 5]
movzx eax, byte ptr [ebx + 3]
mov dword ptr [esp + 030h], edx
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], eax
fmul dword ptr [esp + 040h]
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 03Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov byte ptr [edi + 6], al
movzx ecx, byte ptr [esi + 6]
movzx edx, byte ptr [ebx + 4]
mov dword ptr [esp + 030h], ecx
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], edx
fmul dword ptr [esp + 040h]
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 03Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov byte ptr [edi + 7], al
movzx eax, byte ptr [esi + 8]
movzx ecx, byte ptr [ebx + 6]
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], ecx
fmul dword ptr [esp + 040h]
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 03Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov byte ptr [edi + 9], al
movzx edx, byte ptr [esi + 7]
movzx eax, byte ptr [ebx + 5]
mov dword ptr [esp + 030h], edx
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], eax
fmul dword ptr [esp + 040h]
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 03Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov byte ptr [edi + 8], al
movzx ecx, byte ptr [esi + 9]
movzx edx, byte ptr [ebx + 7]
mov dword ptr [esp + 030h], ecx
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], edx
fmul dword ptr [esp + 040h]
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 03Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov byte ptr [edi + 0Ah], al
movzx eax, byte ptr [esi + 0Ah]
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
movzx ecx, byte ptr [ebx + 8]
fmul dword ptr [esp + 040h]
mov dword ptr [esp + 030h], ecx
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 03Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov byte ptr [edi + 0Bh], al
movzx edx, byte ptr [esi + 0Ch]
movzx eax, byte ptr [ebx + 0Ah]
mov dword ptr [esp + 030h], edx
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], eax
fmul dword ptr [esp + 040h]
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 03Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov byte ptr [edi + 0Dh], al
movzx ecx, byte ptr [esi + 0Bh]
movzx edx, byte ptr [ebx + 9]
mov dword ptr [esp + 030h], ecx
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], edx
fmul dword ptr [esp + 040h]
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 03Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov byte ptr [edi + 0Ch], al
movzx eax, byte ptr [esi + 0Dh]
movzx ecx, byte ptr [ebx + 0Bh]
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], ecx
fmul dword ptr [esp + 040h]
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 03Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov ecx, dword ptr [esp + 024h]
mov byte ptr [edi + 0Eh], al
mov eax, dword ptr [esp + 028h]
add eax, 4
add ebp, 4
add ebx, 010h
add esi, 010h
add edi, 010h
cmp eax, ecx
mov dword ptr [esp + 028h], eax
jl near ptr loc_5d6926
mov edi, dword ptr [esp + 02Ch]
mov esi, dword ptr [esp + 014h]
mov ebx, ecx
loc_5d6bfc:
cmp ebp, ebx
jge near ptr loc_5d6cf6
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
mov eax, edi
sub eax, edx
mov dword ptr [esp + 018h], eax
mov eax, ecx
sub eax, edx
mov dword ptr [esp + 01Ch], eax
mov eax, edi
sub eax, ecx
lea ebx, [esi + ebp*4 + 1]
lea esi, [edx + ebp*4 + 2]
mov dword ptr [esp + 020h], eax
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5d6c30:
movzx eax, byte ptr [edi + ebp*4]
movzx ecx, byte ptr [esi - 2]
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], ecx
fmul dword ptr [esp + 03Ch]
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 040h]
faddp st(1), st(0)
call near ptr __ftol2
mov edx, dword ptr [esp + 018h]
mov byte ptr [ebx - 1], al
movzx eax, byte ptr [edx + esi*1]
movzx ecx, byte ptr [esi]
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], ecx
fmul dword ptr [esp + 03Ch]
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 040h]
faddp st(1), st(0)
call near ptr __ftol2
mov edx, dword ptr [esp + 01Ch]
mov byte ptr [edx + esi*1], al
mov eax, dword ptr [esp + 020h]
movzx ecx, byte ptr [ebx + eax*1]
movzx edx, byte ptr [esi - 1]
mov dword ptr [esp + 030h], ecx
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], edx
fmul dword ptr [esp + 03Ch]
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 040h]
faddp st(1), st(0)
call near ptr __ftol2
mov byte ptr [ebx], al
movzx eax, byte ptr [edi + ebp*4 + 3]
movzx ecx, byte ptr [esi + 1]
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], ecx
fmul dword ptr [esp + 03Ch]
fild dword ptr [esp + 030h]
fmul dword ptr [esp + 040h]
faddp st(1), st(0)
call near ptr __ftol2
mov byte ptr [ebx + 2], al
mov eax, dword ptr [esp + 024h]
inc ebp
add esi, 4
add ebx, 4
cmp ebp, eax
jl near ptr loc_5d6c30
loc_5d6cf6:
mov edx, dword ptr [esp + 034h]
push edx
call near ptr _Z16RpGeometryUnlockP10RpGeometry
add esp, 4
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret
db 090h,090h,090h,090h,090h
.text ends
end
