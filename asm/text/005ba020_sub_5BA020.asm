.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CDecision4FromERKS_:near
public _sub_5BA020
public loc_5ba030
.text segment byte public use32 'CODE'
_sub_5BA020:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov esi, ecx
sub edi, esi
mov ebx, 029h
loc_5ba030:
lea eax, [edi + esi*1]
push eax
mov ecx, esi
call near ptr _ZN9CDecision4FromERKS_
add esi, 03Ch
dec ebx
jne short loc_5ba030
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
