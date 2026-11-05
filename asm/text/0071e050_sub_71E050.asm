.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_71E050
public loc_71e078
.text segment byte public use32 'CODE'
_sub_71E050:
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 4]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 8]
fmul dword ptr [esp + 0Ch]
fsubp st(1), st(0)
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_71e078
xor al, al
ret
loc_71e078:
mov al, 1
ret
db 090h,090h,090h,090h,090h
.text ends
end
