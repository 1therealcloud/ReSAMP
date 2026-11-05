.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_544100
.text segment byte public use32 'CODE'
_sub_544100:
sub esp, 0Ch
mov eax, dword ptr [esp + 020h]
fld dword ptr [eax + 4]
push ebx
mov ebx, dword ptr [esp + 020h]
push esi
mov esi, dword ptr [esp + 020h]
fmul dword ptr [esi + 4]
push edi
fld dword ptr [eax + 8]
mov edi, ecx
fmul dword ptr [esi + 8]
sub esp, 0Ch
mov ecx, esp
faddp st(1), st(0)
fld dword ptr [esi]
fmul dword ptr [eax]
mov eax, ebx
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
faddp st(1), st(0)
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
lea ecx, [esp + 018h]
push ecx
.text ends
end
