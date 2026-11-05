.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CDecision4FromERKS_:near
public _sub_5BD510
public loc_5bd524
.text segment byte public use32 'CODE'
_sub_5BD510:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
lea esi, [ecx + 0C1B4h]
sub edi, esi
mov ebx, 029h
loc_5bd524:
lea eax, [edi + esi*1]
push eax
mov ecx, esi
call near ptr _ZN9CDecision4FromERKS_
add esi, 03Ch
dec ebx
jne short loc_5bd524
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
