.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8595ec:byte
extern unk_859e2c:byte
public _sub_50E260
.text segment byte public use32 'CODE'
_sub_50E260:
fld dword ptr [esp + 4]
fsub dword ptr [esp + 8]
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 8]
fdivp st(1), st(0)
fmul dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859e2c]
fmul dword ptr ds:[unk_8595ec]
fsin
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
