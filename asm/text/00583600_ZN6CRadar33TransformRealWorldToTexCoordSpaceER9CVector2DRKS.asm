.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858f44:byte
extern unk_859a94:byte
public _ZN6CRadar33TransformRealWorldToTexCoordSpaceER9CVector2DRKS0_ii
.text segment byte public use32 'CODE'
_ZN6CRadar33TransformRealWorldToTexCoordSpaceER9CVector2DRKS0_ii:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
imul eax, eax, 01F4h
push esi
mov esi, dword ptr [esp + 014h]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 8]
mov edx, 0Ch
fild dword ptr [esp + 010h]
sub edx, esi
imul edx, edx, 01F4h
fsub dword ptr ds:[unk_859a94]
mov dword ptr [esp + 010h], edx
fsubr dword ptr [ecx]
pop esi
fstp dword ptr [eax]
fild dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_859a94]
fsubr dword ptr [ecx + 4]
fchs
fstp dword ptr [eax + 4]
fld dword ptr [eax]
fmul dword ptr ds:[unk_858f44]
fstp dword ptr [eax]
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_858f44]
fstp dword ptr [eax + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
