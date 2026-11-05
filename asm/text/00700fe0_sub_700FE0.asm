.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_c4015c:byte
extern unk_c40160:byte
extern unk_c401ec:byte
extern unk_c401f0:byte
extern unk_c40208:byte
extern unk_c4020c:byte
extern unk_c40224:byte
extern unk_c40228:byte
extern unk_c40240:byte
extern unk_c40244:byte
public _sub_700FE0
.text segment byte public use32 'CODE'
_sub_700FE0:
fild dword ptr ds:[unk_c4015c]
fdivr dword ptr ds:[fOne]
fild dword ptr ds:[unk_c40160]
fdivr dword ptr ds:[fOne]
fld st(1)
fmul dword ptr [esp + 4]
fstp dword ptr ds:[unk_c401ec]
fld dword ptr [esp + 8]
fmul st(0), st(1)
fstp dword ptr ds:[unk_c401f0]
fld st(1)
fmul dword ptr [esp + 0Ch]
fstp dword ptr ds:[unk_c40208]
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fstp dword ptr ds:[unk_c4020c]
fld st(1)
fmul dword ptr [esp + 01Ch]
fstp dword ptr ds:[unk_c40224]
fld dword ptr [esp + 020h]
fmul st(0), st(1)
fstp dword ptr ds:[unk_c40228]
fxch st(1)
fmul dword ptr [esp + 014h]
fstp dword ptr ds:[unk_c40240]
fmul dword ptr [esp + 018h]
fstp dword ptr ds:[unk_c40244]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
