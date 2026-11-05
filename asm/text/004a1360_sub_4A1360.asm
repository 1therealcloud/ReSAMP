.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_859a44:byte
extern unk_85a778:byte
extern unk_bb3e00:byte
public _sub_4A1360
.text segment byte public use32 'CODE'
_sub_4A1360:
fld dword ptr [esp + 4]
fmul dword ptr ds:[unk_85a778]
fadd dword ptr ds:[unk_859a44]
call near ptr __ftol2
and eax, 0FFh
fld dword ptr [eax*4 + unk_bb3e00]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
