.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern unk_8e4cc6:byte
extern unk_8e4cd0:byte
public _sub_4080B0
public loc_4080e0
.text segment byte public use32 'CODE'
_sub_4080B0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp word ptr [ecx + 8], 0
jne short loc_4080e0
lea eax, [eax + eax*4]
shl eax, 2
test byte ptr [eax + unk_8e4cc6], 6
jne short loc_4080e0
cmp byte ptr [eax + unk_8e4cd0], 1
jne short loc_4080e0
mov eax, 1
ret
loc_4080e0:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
