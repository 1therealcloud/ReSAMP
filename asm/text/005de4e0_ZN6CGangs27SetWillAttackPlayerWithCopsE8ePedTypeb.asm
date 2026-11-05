.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c091d9:byte
public _ZN6CGangs27SetWillAttackPlayerWithCopsE8ePedTypeb
public loc_5de4f8
.text segment byte public use32 'CODE'
_ZN6CGangs27SetWillAttackPlayerWithCopsE8ePedTypeb:
mov eax, dword ptr [esp + 4]
cmp eax, 7
jl short loc_5de4f8
cmp eax, 010h
jg short loc_5de4f8
mov cl, byte ptr [esp + 8]
mov byte ptr [eax + unk_c091d9], cl
loc_5de4f8:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
