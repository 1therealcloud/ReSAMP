.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
public sub_4ceb40
.text segment byte public use32 'CODE'
sub_4ceb40:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 020h]
mov eax, dword ptr [eax + 014h]
fdiv dword ptr [eax + 010h]
mov edx, dword ptr [ecx + 014h]
push ecx
fmul dword ptr [edx + 010h]
fstp dword ptr [esp]
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
ret 4
db 090h
.text ends
end
