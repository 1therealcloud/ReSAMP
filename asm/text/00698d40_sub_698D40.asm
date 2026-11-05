.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_85a778:byte
public _sub_698D40
.text segment byte public use32 'CODE'
_sub_698D40:
fld dword ptr [esp + 4]
fchs
fld dword ptr [esp + 8]
fpatan
fmul dword ptr ds:[unk_85a778]
jmp near ptr __ftol2
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
