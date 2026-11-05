.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
public __rwMatrixIdentityError
.text segment byte public use32 'CODE'
__rwMatrixIdentityError:
sub esp, 018h
mov eax, dword ptr [esp + 01Ch]
fld dword ptr [eax]
fsub dword ptr ds:[fOne]
fld dword ptr [eax + 014h]
fsub dword ptr ds:[fOne]
fld dword ptr [eax + 028h]
mov ecx, dword ptr [eax + 030h]
mov edx, dword ptr [eax + 8]
fsub dword ptr ds:[fOne]
fld dword ptr [eax + 038h]
fld dword ptr [eax + 034h]
mov dword ptr [esp + 4], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 01Ch], ecx
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
mov edx, dword ptr [eax + 018h]
mov ecx, dword ptr [eax + 010h]
faddp st(1), st(0)
fld st(5)
fmul st(0), st(6)
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [eax + 024h]
mov eax, dword ptr [eax + 020h]
mov dword ptr [esp + 0Ch], edx
faddp st(1), st(0)
fld dword ptr [esp + 4]
fmul dword ptr [esp + 4]
fld st(2)
fmul st(0), st(3)
mov dword ptr [esp + 8], eax
mov dword ptr [esp + 010h], ecx
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
faddp st(1), st(0)
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fld st(5)
fmul st(0), st(6)
faddp st(1), st(0)
faddp st(1), st(0)
fstp st(5)
fstp st(0)
fstp st(0)
fstp st(0)
fstp st(0)
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
