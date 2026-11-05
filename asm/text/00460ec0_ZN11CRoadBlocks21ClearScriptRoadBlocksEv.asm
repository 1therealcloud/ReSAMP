.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_a43ad0:byte
extern unk_a43c90:byte
public _ZN11CRoadBlocks21ClearScriptRoadBlocksEv
public loc_460ec5
.text segment byte public use32 'CODE'
_ZN11CRoadBlocks21ClearScriptRoadBlocksEv:
mov eax, offset unk_a43ad0
loc_460ec5:
mov byte ptr [eax], 0
add eax, 01Ch
cmp eax, offset unk_a43c90
jl short loc_460ec5
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
