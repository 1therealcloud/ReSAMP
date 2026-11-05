.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwMatrixOrthogonalError
.text segment byte public use32 'CODE'
__rwMatrixOrthogonalError:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 024h]
fmul dword ptr [eax + 014h]
fld dword ptr [eax + 020h]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fld dword ptr [eax + 028h]
fmul dword ptr [eax + 018h]
faddp st(1), st(0)
fld dword ptr [eax + 024h]
fmul dword ptr [eax + 4]
fld dword ptr [eax + 020h]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [eax + 028h]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fld dword ptr [eax + 014h]
fmul dword ptr [eax + 4]
fld dword ptr [eax + 010h]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [eax + 018h]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
ret
db 090h,090h,090h,090h,090h
.text ends
end
