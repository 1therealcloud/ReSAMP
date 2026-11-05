.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5f1750
.text segment byte public use32 'CODE'
sub_5f1750:
sub esp, 0Ch
mov eax, dword ptr [esp + 010h]
fld dword ptr [eax]
mov ecx, dword ptr [esp + 014h]
fsub dword ptr [ecx]
mov edx, dword ptr [esp + 018h]
fld dword ptr [eax + 4]
push ebx
fsub dword ptr [ecx + 4]
push ebp
push esi
push edi
fchs
mov esi, edx
fstp dword ptr [esp + 010h]
mov edi, dword ptr [esp + 010h]
mov dword ptr [esi], edi
fstp dword ptr [esp + 014h]
mov edi, dword ptr [esp + 014h]
mov dword ptr [esi + 4], edi
mov dword ptr [esp + 018h], 0
mov edi, dword ptr [esp + 018h]
mov dword ptr [esi + 8], edi
fld dword ptr [eax + 8]
fmul dword ptr [edx + 8]
mov esi, dword ptr [esp + 02Ch]
fld dword ptr [edx + 4]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [eax]
fmul dword ptr [edx]
faddp st(1), st(0)
fchs
fstp dword ptr [esi]
lea esi, [edx + 0Ch]
fld dword ptr [eax + 0Ch]
mov ebx, esi
fsub dword ptr [ecx]
fld dword ptr [eax + 010h]
fsub dword ptr [ecx + 4]
fchs
fstp dword ptr [esp + 010h]
mov ebp, dword ptr [esp + 010h]
mov dword ptr [ebx], ebp
fstp dword ptr [esp + 014h]
mov ebp, dword ptr [esp + 014h]
mov dword ptr [ebx + 4], ebp
mov dword ptr [ebx + 8], edi
fld dword ptr [esi + 8]
fmul dword ptr [eax + 014h]
fld dword ptr [esi + 4]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fld dword ptr [esi]
mov esi, dword ptr [esp + 02Ch]
fmul dword ptr [eax + 0Ch]
faddp st(1), st(0)
fchs
fstp dword ptr [esi + 4]
lea esi, [edx + 018h]
fld dword ptr [eax + 018h]
mov ebx, esi
fsub dword ptr [ecx]
fld dword ptr [eax + 01Ch]
fsub dword ptr [ecx + 4]
fchs
fstp dword ptr [esp + 010h]
mov ebp, dword ptr [esp + 010h]
mov dword ptr [ebx], ebp
fstp dword ptr [esp + 014h]
mov ebp, dword ptr [esp + 014h]
mov dword ptr [ebx + 4], ebp
mov dword ptr [ebx + 8], edi
fld dword ptr [esi + 8]
fmul dword ptr [eax + 020h]
fld dword ptr [esi + 4]
fmul dword ptr [eax + 01Ch]
faddp st(1), st(0)
fld dword ptr [esi]
fmul dword ptr [eax + 018h]
mov esi, dword ptr [esp + 02Ch]
faddp st(1), st(0)
fchs
fstp dword ptr [esi + 8]
fld dword ptr [eax + 024h]
fsub dword ptr [ecx]
fld dword ptr [eax + 028h]
fsub dword ptr [ecx + 4]
lea ecx, [edx + 024h]
mov edx, ecx
fchs
fstp dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 010h]
mov dword ptr [edx], ebx
fstp dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 014h]
mov dword ptr [edx + 4], ebx
mov dword ptr [edx + 8], edi
fld dword ptr [ecx + 8]
fmul dword ptr [eax + 02Ch]
pop edi
fld dword ptr [ecx + 4]
fmul dword ptr [eax + 028h]
faddp st(1), st(0)
fld dword ptr [ecx]
fmul dword ptr [eax + 024h]
faddp st(1), st(0)
fchs
fstp dword ptr [esi + 0Ch]
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h
.text ends
end
