.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CDecision4FromERKS_:near
public _sub_5BD4E0
public loc_5bd4f3
.text segment byte public use32 'CODE'
_sub_5BD4E0:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov ebp, ecx
mov esi, ebp
sub edi, ebp
mov ebx, 029h
loc_5bd4f3:
lea eax, [edi + esi*1]
push eax
mov ecx, esi
call near ptr _ZN9CDecision4FromERKS_
add esi, 03Ch
dec ebx
jne short loc_5bd4f3
pop edi
pop esi
mov eax, ebp
pop ebp
pop ebx
ret 4
db 090h,090h,090h
.text ends
end
