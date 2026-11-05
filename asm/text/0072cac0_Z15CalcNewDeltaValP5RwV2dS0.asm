.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z15CalcNewDeltaValP5RwV2dS0_
.text segment byte public use32 'CODE'
_Z15CalcNewDeltaValP5RwV2dS0_:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fdivp st(1), st(0)
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
