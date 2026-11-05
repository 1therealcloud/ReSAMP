.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CDecision4FromERKS_:near
public _sub_5BD570
public loc_5bd584
.text segment byte public use32 'CODE'
_sub_5BD570:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
lea esi, [ecx + 0D4ECh]
sub edi, esi
mov ebx, 029h
loc_5bd584:
lea eax, [edi + esi*1]
push eax
mov ecx, esi
call near ptr _ZN9CDecision4FromERKS_
add esi, 03Ch
dec ebx
jne short loc_5bd584
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
