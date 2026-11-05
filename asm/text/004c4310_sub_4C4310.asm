.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b6f118:byte
public _sub_4C4310
public loc_4c432c
.text segment byte public use32 'CODE'
_sub_4C4310:
fld dword ptr ds:[unk_b6f118]
fmul dword ptr [ecx + 018h]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 041h
jne short loc_4c432c
mov eax, 1
ret 4
loc_4c432c:
xor eax, eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
