.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8595ec:byte
public _ZN16cHandlingDataMgr26ConvertBikeDataToGameUnitsEP17tBikeHandlingData
.text segment byte public use32 'CODE'
_ZN16cHandlingDataMgr26ConvertBikeDataToGameUnitsEP17tBikeHandlingData:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 014h]
fmul dword ptr ds:[unk_8595ec]
fsin
fstp dword ptr [eax + 014h]
fld dword ptr [eax + 018h]
fmul dword ptr ds:[unk_8595ec]
fstp dword ptr [eax + 018h]
fld dword ptr [eax + 02Ch]
fmul dword ptr ds:[unk_8595ec]
fsin
fstp dword ptr [eax + 02Ch]
fld dword ptr [eax + 030h]
fmul dword ptr ds:[unk_8595ec]
fsin
fstp dword ptr [eax + 030h]
ret 4
db 090h,090h,090h
.text ends
end
