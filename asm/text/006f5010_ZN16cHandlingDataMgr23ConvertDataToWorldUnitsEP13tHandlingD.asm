.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858b90:byte
extern unk_859978:byte
extern unk_c2b9b4:byte
extern unk_c2b9bc:byte
public _ZN16cHandlingDataMgr23ConvertDataToWorldUnitsEP13tHandlingData
public loc_6f505a
public loc_6f5060
.text segment byte public use32 'CODE'
_ZN16cHandlingDataMgr23ConvertDataToWorldUnitsEP13tHandlingData:
fld dword ptr ds:[fOne]
mov eax, dword ptr [esp + 4]
fdiv dword ptr ds:[unk_c2b9b4]
mov cl, byte ptr [eax + 074h]
cmp cl, 034h
fld st(0)
fmul dword ptr [eax + 07Ch]
fst dword ptr [esp + 4]
fstp dword ptr [eax + 07Ch]
fld dword ptr [eax + 084h]
fdiv dword ptr ds:[unk_c2b9bc]
fstp dword ptr [eax + 084h]
fmul dword ptr [eax + 094h]
fstp dword ptr [eax + 094h]
fld dword ptr [esp + 4]
je short loc_6f505a
db 0DCh,0C0h ; fadd st(0), st(0)
jmp short loc_6f5060
loc_6f505a:
fmul dword ptr ds:[unk_858b90]
loc_6f5060:
fstp dword ptr [eax + 07Ch]
fld dword ptr [eax + 4]
fmul dword ptr [eax + 0C8h]
fmul dword ptr ds:[unk_859978]
fstp dword ptr [eax + 0C8h]
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
