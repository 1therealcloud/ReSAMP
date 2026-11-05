.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b743d8:byte
extern unk_b74428:byte
public _ZN10CPlaceable12RemoveMatrixEv
.text segment byte public use32 'CODE'
_ZN10CPlaceable12RemoveMatrixEv:
sub esp, 010h
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 034h]
mov edx, dword ptr [eax + 030h]
fstp dword ptr [esp + 4]
fld dword ptr [eax + 038h]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
fstp dword ptr [esp + 8]
fld dword ptr [eax + 010h]
push esi
fchs
mov esi, dword ptr [esp + 4]
fld dword ptr [eax + 014h]
fpatan
lea edx, [ecx + 4]
mov dword ptr [edx], esi
mov esi, dword ptr [esp + 8]
mov dword ptr [edx + 4], esi
mov esi, dword ptr [esp + 0Ch]
mov dword ptr [edx + 8], esi
fstp dword ptr [esp + 010h]
mov esi, dword ptr [esp + 010h]
mov dword ptr [edx + 0Ch], esi
xor edx, edx
mov dword ptr [ecx + 014h], edx
mov ecx, dword ptr [eax + 050h]
mov dword ptr [eax + 048h], edx
mov edx, dword ptr [eax + 04Ch]
mov dword ptr [ecx + 04Ch], edx
mov ecx, dword ptr [eax + 04Ch]
mov edx, dword ptr [eax + 050h]
mov dword ptr [ecx + 050h], edx
mov ecx, dword ptr ds:[unk_b74428]
mov dword ptr [eax + 050h], ecx
mov edx, dword ptr ds:[unk_b74428]
mov dword ptr [edx + 04Ch], eax
mov dword ptr [eax + 04Ch], offset unk_b743d8
mov dword ptr ds:[unk_b74428], eax
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
