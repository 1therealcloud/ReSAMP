.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming16ms_aInfoForModelE:byte
extern unk_8e4cc2:byte
extern unk_8e4cd0:byte
public sub_407f80
public loc_407fa7
public loc_407fad
.text segment byte public use32 'CODE'
sub_407f80:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*4]
shl eax, 2
cmp byte ptr [eax + unk_8e4cd0], 1
jne short loc_407fad
cmp word ptr [eax + _ZN10CStreaming16ms_aInfoForModelE], 0
jge short loc_407fa7
cmp word ptr [eax + unk_8e4cc2], 0
jl short loc_407fad
loc_407fa7:
mov eax, 1
ret
loc_407fad:
xor eax, eax
ret
.text ends
end
