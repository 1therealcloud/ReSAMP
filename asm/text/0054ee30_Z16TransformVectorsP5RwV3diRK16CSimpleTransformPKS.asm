.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z16TransformVectorsP5RwV3diRK16CSimpleTransformPKS_
public loc_54ee60
public loc_54ee95
.text segment byte public use32 'CODE'
_Z16TransformVectorsP5RwV3diRK16CSimpleTransformPKS_:
push ecx
mov eax, dword ptr [esp + 010h]
fld dword ptr [eax + 0Ch]
mov edx, dword ptr [esp + 0Ch]
test edx, edx
fcos
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [eax + 0Ch]
fsin
fstp dword ptr [esp + 010h]
je short loc_54ee95
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 8]
push esi
jmp short loc_54ee60
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_54ee60:
fld dword ptr [esp + 4]
add ecx, 0Ch
fmul dword ptr [eax]
add eax, 0Ch
dec edx
fld dword ptr [esp + 014h]
fmul dword ptr [eax - 8]
fsubp st(1), st(0)
fstp dword ptr [ecx - 0Ch]
fld dword ptr [esp + 014h]
fmul dword ptr [eax - 0Ch]
fld dword ptr [esp + 4]
fmul dword ptr [eax - 8]
faddp st(1), st(0)
fstp dword ptr [ecx - 8]
mov esi, dword ptr [eax - 4]
mov dword ptr [ecx - 4], esi
jne short loc_54ee60
pop esi
loc_54ee95:
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
