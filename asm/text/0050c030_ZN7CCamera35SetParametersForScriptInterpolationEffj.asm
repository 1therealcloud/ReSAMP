.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c58:byte
public _ZN7CCamera35SetParametersForScriptInterpolationEffj
.text segment byte public use32 'CODE'
_ZN7CCamera35SetParametersForScriptInterpolationEffj:
fld dword ptr [esp + 4]
mov eax, dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858c58]
mov dword ptr [ecx + 0C2Ch], eax
mov byte ptr [ecx + 050h], 1
fstp dword ptr [ecx + 0C24h]
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c58]
fstp dword ptr [ecx + 0C28h]
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
