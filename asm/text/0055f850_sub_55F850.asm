.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
public _sub_55F850
.text segment byte public use32 'CODE'
_sub_55F850:
fild dword ptr [esp + 4]
fmul dword ptr [esp + 8]
fild dword ptr [esp + 0Ch]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
jmp near ptr __ftol2
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
