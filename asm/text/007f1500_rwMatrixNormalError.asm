.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
public __rwMatrixNormalError
.text segment byte public use32 'CODE'
__rwMatrixNormalError:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld dword ptr [eax + 8]
fld st(2)
fmulp st(3), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(3), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(3), st(0)
fxch st(2)
fsub dword ptr ds:[fOne]
fstp st(2)
fstp st(0)
fld dword ptr [eax + 014h]
fld dword ptr [eax + 010h]
fld dword ptr [eax + 018h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsub dword ptr ds:[fOne]
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [eax + 024h]
fld dword ptr [eax + 020h]
fld dword ptr [eax + 028h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsub dword ptr ds:[fOne]
fstp st(3)
fstp st(0)
fstp st(0)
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
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
