.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13BreakObject_c6UpdateEf:near
public _ZN14BreakManager_c6UpdateEf
public loc_59e680
public loc_59e68f
.text segment byte public use32 'CODE'
_ZN14BreakManager_c6UpdateEf:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
mov esi, ecx
mov edi, 040h
mov edi, edi
loc_59e680:
mov al, byte ptr [esi + 1]
test al, al
je short loc_59e68f
push ebx
mov ecx, esi
call near ptr _ZN13BreakObject_c6UpdateEf
loc_59e68f:
add esi, 020h
dec edi
jne short loc_59e680
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
