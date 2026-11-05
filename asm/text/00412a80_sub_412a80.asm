.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_412a80
.text segment byte public use32 'CODE'
sub_412a80:
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 4]
fmul dword ptr [esp + 0Ch]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 8]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
ret
db 090h,090h,090h,090h,090h
.text ends
end
