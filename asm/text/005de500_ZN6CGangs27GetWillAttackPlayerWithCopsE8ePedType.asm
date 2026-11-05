.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c091d9:byte
public _ZN6CGangs27GetWillAttackPlayerWithCopsE8ePedType
public loc_5de515
.text segment byte public use32 'CODE'
_ZN6CGangs27GetWillAttackPlayerWithCopsE8ePedType:
mov eax, dword ptr [esp + 4]
cmp eax, 7
jl short loc_5de515
cmp eax, 010h
jg short loc_5de515
mov al, byte ptr [eax + unk_c091d9]
ret
loc_5de515:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
